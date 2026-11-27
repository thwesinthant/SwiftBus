package com.tst.swiftbus.expressbusbooking.service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.model.entity.BookedSeat;
import com.tst.swiftbus.expressbusbooking.model.entity.Booking;
import com.tst.swiftbus.expressbusbooking.model.entity.BookingPassenger;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSchedule;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSeat;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;
import com.tst.swiftbus.expressbusbooking.model.entity.embeddables.BusSeatPk;
import com.tst.swiftbus.expressbusbooking.model.repo.BookingRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusScheduleRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusSeatRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.SeatHoldRepo;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class BookingService {

	private final BookingRepo bookingRepo;
	private final BusScheduleRepo busScheduleRepo;
	private final BusSeatRepo busSeatRepo;
	private final SeatHoldRepo seatHoldRepo;
	private final SeatService seatService;

	@Transactional
	public Booking createPendingBooking(String busNo, Integer scheduleId, List<String> selectedSeats, Member member,
			BookingPassenger passenger) {
		if (selectedSeats == null || selectedSeats.isEmpty()) {
			throw new IllegalArgumentException("At least one seat must be selected.");
		}

		if (member == null || member.getAccount() == null) {
			throw new IllegalArgumentException("A valid logged-in member is required.");
		}

		List<Integer> seatNos = selectedSeats.stream().map(String::trim).map(Integer::parseInt).toList();

		Set<Integer> uniqueSeats = new HashSet<>(seatNos);

		if (uniqueSeats.size() != seatNos.size()) {
			throw new IllegalArgumentException("Duplicate seat selections are not allowed.");
		}

		// Find the exact schedule selected by the user.
		BusSchedule schedule = busScheduleRepo.findById(scheduleId)
				.orElseThrow(() -> new IllegalArgumentException("The selected bus schedule was not found."));

		if (schedule.getBus() == null || !busNo.equals(schedule.getBus().getBusNo())) {
			throw new IllegalArgumentException("The selected schedule does not belong to this bus.");
		}

		Long accountId = member.getAccount().getId();

		// Get the price from the database, not from the browser.
		BigDecimal price = schedule.getPrice();

		if (price == null || price.signum() <= 0) {
			throw new IllegalStateException("The bus ticket price is invalid.");
		}

		BigDecimal totalPrice = price.multiply(BigDecimal.valueOf(seatNos.size()));

		Booking booking = new Booking();
		booking.setMember(member);
		booking.setSchedule(schedule);
		booking.setTotalPrice(totalPrice);
		booking.setStatus(BookingStatus.PENDING);

		List<BookedSeat> bookedSeats = new ArrayList<>();

		for (Integer seatNo : seatNos) {

			if (seatNo < 1 || seatNo > schedule.getCapacity()) {
				throw new IllegalArgumentException("Seat " + seatNo + " is outside this schedule's capacity.");
			}

			// Verify that every selected seat still has an active hold.
			seatService.getActiveHoldExpiry(busNo, scheduleId, seatNos, accountId);

			BusSeatPk seatPk = new BusSeatPk(busNo, seatNo);

			BusSeat busSeat = busSeatRepo.findById(seatPk)
					.orElseThrow(() -> new IllegalArgumentException("Seat " + seatNo + " does not exist."));

			BookedSeat bookedSeat = new BookedSeat();
			bookedSeat.setBooking(booking);
			bookedSeat.setBusSeat(busSeat);
			bookedSeat.setCancelled(false);

			bookedSeats.add(bookedSeat);
		}

		booking.setBookedSeats(bookedSeats);

		if (passenger == null || passenger.getTravellerName() == null || passenger.getTravellerName().isBlank()
				|| passenger.getGender() == null || passenger.getGender().isBlank() || passenger.getNrc() == null
				|| passenger.getNrc().isBlank() || passenger.getPhone() == null || passenger.getPhone().isBlank()
				|| passenger.getEmail() == null || passenger.getEmail().isBlank()) {
			throw new IllegalArgumentException("Complete passenger information is required.");
		}

		passenger.setBooking(booking);
		booking.setPassenger(passenger);

		// Cascade persists the booking and its booked-seat records.
		return bookingRepo.saveAndFlush(booking);
	}

	@Transactional
	public Booking confirmAfterVerifiedPayment(Long bookingId, Member member) {

		Booking booking = bookingRepo.findById(bookingId)
				.orElseThrow(() -> new IllegalArgumentException("Booking was not found."));

		if (member == null || booking.getMember() == null
				|| !java.util.Objects.equals(booking.getMember().getId(), member.getId())) {

			throw new IllegalArgumentException("You are not authorized to confirm this booking.");
		}

		if (booking.getStatus() != BookingStatus.PENDING) {
			throw new IllegalStateException("This booking is not awaiting payment confirmation.");
		}

		String busNo = booking.getSchedule().getBus().getBusNo();

		Integer scheduleId = booking.getSchedule().getScheduleId();

		Long accountId = member.getAccount().getId();

		List<Integer> seatNos = booking.getBookedSeats().stream().filter(seat -> !seat.isCancelled())
				.map(seat -> seat.getBusSeat().getId().getSeatNo()).toList();

		// Recheck holds immediately before confirmation.
		// If a hold expired, do not confirm the booking.
		seatService.getActiveHoldExpiry(busNo, scheduleId, seatNos, accountId);

		booking.setStatus(BookingStatus.CONFIRMED);

		Booking confirmedBooking = bookingRepo.saveAndFlush(booking);

		// Release the user's holds after successful confirmation.
		seatHoldRepo.releaseHolds(busNo, scheduleId, seatNos, accountId);

		return confirmedBooking;
	}

	@Transactional
	public Booking cancelPendingBooking(Long bookingId, Member member, String busNo, Integer scheduleId,
			List<String> selectedSeats) {

		if (member == null || member.getAccount() == null) {
			throw new IllegalArgumentException("A valid logged-in member is required.");
		}

		Booking booking = bookingRepo.findById(bookingId)
				.orElseThrow(() -> new IllegalStateException("Booking was not found."));

		if (booking.getMember() == null || !java.util.Objects.equals(booking.getMember().getId(), member.getId())) {
			throw new IllegalStateException("You are not allowed to cancel this booking.");
		}

		if (booking.getStatus() != BookingStatus.PENDING) {
			throw new IllegalStateException("Only pending bookings can be cancelled.");
		}

		if (booking.getSchedule() == null
				|| !java.util.Objects.equals(booking.getSchedule().getScheduleId(), scheduleId)
				|| booking.getSchedule().getBus() == null
				|| !java.util.Objects.equals(booking.getSchedule().getBus().getBusNo(), busNo)) {
			throw new IllegalStateException("Booking details do not match.");
		}

		// Derive the seat list from the saved booking, not the browser.
		List<Integer> seatNos = booking.getBookedSeats().stream().filter(seat -> !seat.isCancelled())
				.map(seat -> seat.getBusSeat().getId().getSeatNo()).distinct().toList();

		if (seatNos.isEmpty()) {
			throw new IllegalStateException("No active booked seats were found.");
		}

		booking.setStatus(BookingStatus.CANCELLED);

		Booking cancelledBooking = bookingRepo.saveAndFlush(booking);

		// Release only holds owned by this member for this trip.
		seatHoldRepo.releaseHolds(busNo, scheduleId, seatNos, member.getAccount().getId());

		return cancelledBooking;
	}

	// Get total bookings for a member
	@Transactional(readOnly = true)
	public long getTotalBookings(Long memberId) {
		return bookingRepo.countByMember_Id(memberId);
	}

	// Get completed trips for a member
	@Transactional(readOnly = true)
	public long getCompletedTrips(Long memberId) {
		return bookingRepo.countByMember_IdAndStatus(memberId, BookingStatus.COMPLETED);
	}

	// Get upcoming trips for a member
	@Transactional(readOnly = true)
	public long getUpcomingTrips(Long memberId) {
		return bookingRepo.countByMember_IdAndStatusAndSchedule_DepartureTimeAfter(memberId, BookingStatus.CONFIRMED,
				LocalDateTime.now(ZoneId.of("Asia/Yangon")));
	}

	// Get all bookings for a member
	@Transactional(readOnly = true)
	public List<Booking> getMemberBookings(Long memberId) {
		return bookingRepo.findAllByMember_IdOrderByBookingTimeDesc(memberId);
	}

	// Get filtered bookings for a member
	@Transactional(readOnly = true)
	public List<Booking> getMemberBookings(Long memberId, String filter) {

		List<Booking> bookings = bookingRepo.findAllByMember_IdOrderByBookingTimeDesc(memberId);

		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		String normalizedFilter = (filter == null || filter.isBlank()) ? "all" : filter.trim().toLowerCase();

		return bookings.stream().filter(booking -> {
			LocalDateTime departureTime = booking.getSchedule().getDepartureTime();

			return switch (normalizedFilter) {
			case "upcoming" ->
				booking.getStatus() == BookingStatus.CONFIRMED && departureTime != null && departureTime.isAfter(now);

			case "pending" -> booking.getStatus() == BookingStatus.PENDING;

			case "past" ->
				booking.getStatus() == BookingStatus.COMPLETED || (booking.getStatus() == BookingStatus.CONFIRMED
						&& departureTime != null && !departureTime.isAfter(now));

			case "cancelled" -> booking.getStatus() == BookingStatus.CANCELLED;

			default -> true;
			};
		}).toList();
	}

	@Transactional
	public int completeArrivedBookings() {

		LocalDateTime cutoffTime = LocalDateTime.now(ZoneId.of("Asia/Yangon")).minusMinutes(30);

		return bookingRepo.completeArrivedBookings(BookingStatus.CONFIRMED, BookingStatus.COMPLETED, cutoffTime);
	}

}
