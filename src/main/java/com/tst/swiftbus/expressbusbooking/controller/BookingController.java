
package com.tst.swiftbus.expressbusbooking.controller;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.BookingDTO;
import com.tst.swiftbus.expressbusbooking.model.entity.BookingPassenger;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.PaymentStatus;
import com.tst.swiftbus.expressbusbooking.model.repo.MemberRepo;
import com.tst.swiftbus.expressbusbooking.service.BusSearchService;
import com.tst.swiftbus.expressbusbooking.service.PaymentService;
import com.tst.swiftbus.expressbusbooking.service.SeatService;
import com.tst.swiftbus.expressbusbooking.service.TicketPdfService;
import com.tst.swiftbus.expressbusbooking.utils.exceptions.AppBusinessException;

import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/booking")
public class BookingController {

	private final BusSearchService busSearchService;
	private final MemberRepo memberRepo;
	private final SeatService seatService;
	private final PaymentService paymentService;
	private final TicketPdfService ticketPdfService;

	// --------------------------------------------------
	// STEP 2: Confirm selected seats and display traveller form
	// --------------------------------------------------

	@PostMapping("/steptwo")
	public String bookingStepTwo(@RequestParam String busNo, @RequestParam Integer scheduleId,
			@RequestParam String selectedSeats, ModelMap model, HttpSession session,
			RedirectAttributes redirectAttributes) {

		String email = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		List<Integer> seatNos;

		try {
			seatNos = Arrays.stream(selectedSeats.split(",")).map(String::trim).map(Integer::parseInt).distinct()
					.toList();

			if (seatNos.isEmpty()) {
				throw new IllegalArgumentException("Please select at least one seat.");
			}

		} catch (IllegalArgumentException e) {
			redirectAttributes.addFlashAttribute("error", "Invalid seat selection. Please select seats again.");

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}

		try {
			seatService.tryHoldSeats(busNo, scheduleId, seatNos, member.getAccount().getId());

		} catch (DataIntegrityViolationException e) {
			redirectAttributes.addFlashAttribute("error",
					"One or more selected seats are no longer available. " + "Please choose replacement seats.");

			redirectAttributes.addFlashAttribute("previouslySelectedSeats", seatNos);

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}

		var result = busSearchService.findByBusNo(busNo);

		if (result.isEmpty()) {
			redirectAttributes.addFlashAttribute("error", "The selected bus could not be found.");

			return "redirect:/bus";
		}

		BookingDTO dto = new BookingDTO();
		dto.setBusNo(busNo);
		dto.setScheduleId(scheduleId);
		dto.setSelectedSeats(seatNos.stream().map(String::valueOf).toList());

		session.setAttribute("booking", dto);

		LocalDateTime holdUntil;

		try {
			holdUntil = seatService.getActiveHoldExpiry(busNo, scheduleId, seatNos, member.getAccount().getId());

		} catch (IllegalStateException e) {
			redirectAttributes.addFlashAttribute("error", "Your seat hold has expired. Please select seats again.");

			session.removeAttribute("booking");

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}

		long holdUntilEpochMillis = holdUntil.atZone(ZoneId.of("Asia/Yangon")).toInstant().toEpochMilli();

		model.addAttribute("result", result.get());
		model.addAttribute("scheduleId", scheduleId);
		String selectedSeatsString = dto.getSelectedSeats().stream().collect(Collectors.joining(","));
		model.addAttribute("selectedSeats", dto.getSelectedSeats());
		model.addAttribute("selectedSeatsString", selectedSeatsString);
		model.addAttribute("member", member);
		model.addAttribute("holdUntilEpochMillis", holdUntilEpochMillis);

		return "bookingsteptwo";
	}

	// --------------------------------------------------
	// STEP 3: Save traveller details and display payment page
	// --------------------------------------------------

	@PostMapping("/stepthree")
	public String bookingStepThree(@RequestParam String busNo, @RequestParam Integer scheduleId,
			@RequestParam String selectedSeats, @RequestParam String name, @RequestParam String gender,
			@RequestParam String nrc, @RequestParam String phone, @RequestParam String email,
			@RequestParam(required = false) String request, HttpSession session, ModelMap model,
			RedirectAttributes redirectAttributes) {

		BookingDTO dto = (BookingDTO) session.getAttribute("booking");

		if (dto == null) {
			redirectAttributes.addFlashAttribute("error",
					"Your booking session has expired. Please select seats again.");

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}

		List<String> requestedSeats = Arrays.stream(selectedSeats.split(",")).map(String::trim).toList();

		List<String> sessionSeats = dto.getSelectedSeats();

		boolean bookingMismatch = !busNo.equals(dto.getBusNo()) || !scheduleId.equals(dto.getScheduleId())
				|| sessionSeats == null || !new HashSet<>(requestedSeats).equals(new HashSet<>(sessionSeats));

		if (bookingMismatch) {
			redirectAttributes.addFlashAttribute("error",
					"Your booking information has changed. Please select your seats again.");

			return "redirect:/bus/booking/" + dto.getBusNo() + "?scheduleId=" + dto.getScheduleId();
		}

		List<Integer> seatNos;

		try {
			seatNos = requestedSeats.stream().map(Integer::parseInt).distinct().toList();

			if (seatNos.isEmpty()) {
				throw new IllegalArgumentException("No seats selected.");
			}

		} catch (IllegalArgumentException e) {
			redirectAttributes.addFlashAttribute("error", "Invalid seat selection. Please select seats again.");

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}

		String currentEmail = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(currentEmail)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		try {
			LocalDateTime holdUntil = seatService.getActiveHoldExpiry(busNo, scheduleId, seatNos,
					member.getAccount().getId());

			dto.setBusNo(busNo);
			dto.setScheduleId(scheduleId);
			dto.setSelectedSeats(requestedSeats);
			dto.setTravellerName(name);
			dto.setTravellerGender(gender);
			dto.setTravellerNrc(nrc);
			dto.setTravellerPhone(phone);
			dto.setTravellerEmail(email);
			dto.setRequest(request);

			session.setAttribute("booking", dto);

			long holdUntilEpochMillis = holdUntil.atZone(ZoneId.of("Asia/Yangon")).toInstant().toEpochMilli();

			var result = busSearchService.findByBusNo(busNo);

			if (result.isEmpty()) {
				redirectAttributes.addFlashAttribute("error", "The selected bus could not be found.");

				return "redirect:/bus";
			}

			model.addAttribute("trip", dto);
			model.addAttribute("result", result.get());
			model.addAttribute("scheduleId", scheduleId);
			String selectedSeatsString = String.join(",", requestedSeats);

			model.addAttribute("selectedSeats", requestedSeats);
			model.addAttribute("selectedSeatsString", selectedSeatsString);

			model.addAttribute("member", member);
			model.addAttribute("holdUntilEpochMillis", holdUntilEpochMillis);

			return "bookingstepthree";

		} catch (IllegalStateException e) {
			session.removeAttribute("booking");

			redirectAttributes.addFlashAttribute("error", "Your seat hold has expired. Please select seats again.");

			return "redirect:/bus/booking/" + busNo + "?scheduleId=" + scheduleId;
		}
	}

	// --------------------------------------------------
	// STEP 4: Create pending booking and mock payment
	// --------------------------------------------------

	@PostMapping("/stepfour")
	public String bookingStepFour(@RequestParam String paymentMethod, HttpSession session,
			RedirectAttributes redirectAttributes) {

		BookingDTO dto = (BookingDTO) session.getAttribute("booking");

		if (dto == null) {
			redirectAttributes.addFlashAttribute("error",
					"Your booking session has expired. Please select seats again.");

			return "redirect:/bus";
		}

		if (session.getAttribute("mockPaymentId") != null) {
			return "redirect:/booking/mock-payment";
		}

		String currentEmail = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(currentEmail)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		try {
			BookingPassenger passenger = new BookingPassenger();

			passenger.setTravellerName(dto.getTravellerName());
			passenger.setGender(dto.getTravellerGender());
			passenger.setNrc(dto.getTravellerNrc());
			passenger.setPhone(dto.getTravellerPhone());
			passenger.setEmail(dto.getTravellerEmail());
			passenger.setRequest(dto.getRequest());

			var payment = paymentService.createMockPayment(dto.getBusNo(), dto.getScheduleId(), dto.getSelectedSeats(),
					paymentMethod, member, passenger);

			session.setAttribute("mockPaymentId", payment.getId());
			session.setAttribute("mockBusNo", dto.getBusNo());
			session.setAttribute("mockScheduleId", dto.getScheduleId());
			session.setAttribute("mockSelectedSeats", dto.getSelectedSeats());

			session.removeAttribute("booking");

			return "redirect:/booking/mock-payment";

		} catch (IllegalArgumentException | IllegalStateException e) {
			redirectAttributes.addFlashAttribute("error", e.getMessage());

			return "redirect:/bus/booking/" + dto.getBusNo() + "?scheduleId=" + dto.getScheduleId();
		}
	}

	// --------------------------------------------------
	// Display mock payment page
	// --------------------------------------------------

	@GetMapping("/mock-payment")
	public String showMockPayment(HttpSession session, ModelMap model, RedirectAttributes redirectAttributes) {

		Long paymentId = (Long) session.getAttribute("mockPaymentId");

		if (paymentId == null) {
			redirectAttributes.addFlashAttribute("error", "No pending mock payment was found.");

			return "redirect:/bus";
		}

		String currentEmail = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(currentEmail)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		try {
			var payment = paymentService.getPendingMockPayment(paymentId, member);

			model.addAttribute("payment", payment);
			model.addAttribute("mockBusNo", session.getAttribute("mockBusNo"));
			model.addAttribute("mockScheduleId", session.getAttribute("mockScheduleId"));

			return "mockpayment";

		} catch (IllegalArgumentException | IllegalStateException e) {
			clearMockPaymentSession(session);

			redirectAttributes.addFlashAttribute("error", e.getMessage());

			return "redirect:/bus";
		}
	}

	// --------------------------------------------------
	// Process mock payment result
	// --------------------------------------------------

	@PostMapping("/mock-payment/result")
	public String processMockPaymentResult(@RequestParam String result, HttpSession session,
			RedirectAttributes redirectAttributes) {

		Long paymentId = (Long) session.getAttribute("mockPaymentId");
		String busNo = (String) session.getAttribute("mockBusNo");
		Integer scheduleId = (Integer) session.getAttribute("mockScheduleId");

		@SuppressWarnings("unchecked")
		List<String> selectedSeats = (List<String>) session.getAttribute("mockSelectedSeats");

		if (paymentId == null || busNo == null || scheduleId == null || selectedSeats == null) {

			clearMockPaymentSession(session);

			redirectAttributes.addFlashAttribute("error", "Your payment session has expired.");

			return "redirect:/bus";
		}

		if (!"SUCCESS".equals(result) && !"FAILURE".equals(result)) {
			redirectAttributes.addFlashAttribute("error", "Invalid mock payment result.");

			return "redirect:/booking/mock-payment";
		}

		String currentEmail = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(currentEmail)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		try {
			var payment = paymentService.completeMockPayment(paymentId, "SUCCESS".equals(result), member, busNo,
					scheduleId, selectedSeats);

			if (payment.getStatus() == PaymentStatus.SUCCESS) {
				Long bookingId = payment.getBooking().getId();

				clearMockPaymentSession(session);

				return "redirect:/booking/confirmation?bookingId=" + bookingId;
			}

			clearMockPaymentSession(session);

			redirectAttributes.addFlashAttribute("error",
					"Mock payment failed. Your pending booking was cancelled " + "and the seat holds were released.");

			return "redirect:/bus";

		} catch (IllegalArgumentException | IllegalStateException e) {
			redirectAttributes.addFlashAttribute("error", e.getMessage());

			return "redirect:/bus";
		}
	}

	// --------------------------------------------------
	// Clear mock payment session attributes
	// --------------------------------------------------

	private void clearMockPaymentSession(HttpSession session) {
		session.removeAttribute("mockPaymentId");
		session.removeAttribute("mockBusNo");
		session.removeAttribute("mockScheduleId");
		session.removeAttribute("mockSelectedSeats");
	}

	// --------------------------------------------------
	// Booking confirmation page
	// --------------------------------------------------

	@GetMapping("/confirmation")
	public String bookingConfirmation(@RequestParam Long bookingId, ModelMap model) {

		model.addAttribute("bookingId", bookingId);

		return "bookingconfirm";
	}

	// --------------------------------------------------
	// Download confirmed ticket as PDF
	// --------------------------------------------------

	@GetMapping("/{bookingId}/ticket.pdf")
	public ResponseEntity<byte[]> downloadTicket(@PathVariable Long bookingId) {

		String email = SecurityContextHolder.getContext().getAuthentication().getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new AppBusinessException("Member not found."));

		byte[] pdf = ticketPdfService.generateTicket(bookingId, member);

		return ResponseEntity.ok().contentType(MediaType.APPLICATION_PDF)
				.header(HttpHeaders.CONTENT_DISPOSITION,
						"attachment; filename=\"SwiftBus-Ticket-" + bookingId + ".pdf\"")
				.contentLength(pdf.length).body(pdf);
	}
}
