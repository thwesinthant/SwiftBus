
package com.tst.swiftbus.expressbusbooking.service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;
import java.util.UUID;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.model.entity.Booking;
import com.tst.swiftbus.expressbusbooking.model.entity.BookingPassenger;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.Payment;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.PaymentStatus;
import com.tst.swiftbus.expressbusbooking.model.repo.PaymentRepo;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PaymentService {

	private final PaymentRepo paymentRepo;
	private final BookingService bookingService;

	private static final List<String> ALLOWED_METHODS = List.of("WAVE_PAY", "MOBILE_BANKING", "BANK_TRANSFER");

	@Transactional
	public Payment createMockPayment(String busNo, Integer scheduleId, List<String> selectedSeats, String paymentMethod,
			Member member, BookingPassenger passenger) {
		if (paymentMethod == null || !ALLOWED_METHODS.contains(paymentMethod)) {
			throw new IllegalArgumentException("Please select a valid payment method.");
		}

		Booking booking = bookingService.createPendingBooking(busNo, scheduleId, selectedSeats, member, passenger);

		if (booking.getTotalPrice() == null || booking.getTotalPrice() <= 0) {
			throw new IllegalStateException("The booking total is invalid.");
		}

		Payment payment = new Payment();
		payment.setBooking(booking);
		payment.setPaymentMethod(paymentMethod);
		payment.setAmount(BigDecimal.valueOf(booking.getTotalPrice()));
		payment.setStatus(PaymentStatus.PENDING);

		return paymentRepo.saveAndFlush(payment);
	}

	/**
	 * Loads a pending payment only if it belongs to the logged-in member.
	 */
	@Transactional(readOnly = true)
	public Payment getPendingMockPayment(Long paymentId, Member member) {

		Payment payment = paymentRepo.findById(paymentId)
				.orElseThrow(() -> new IllegalStateException("Payment was not found."));

		validatePaymentOwner(payment, member);

		if (payment.getStatus() != PaymentStatus.PENDING) {
			throw new IllegalStateException("This payment is no longer pending.");
		}

		return payment;
	}

	/**
	 * Completes a mock payment. This is for local development only, not real
	 * payment verification.
	 */
	@Transactional
	public Payment completeMockPayment(Long paymentId, boolean simulatedSuccess, Member member, String busNo,
			Integer scheduleId, List<String> selectedSeats) {

		Payment payment = paymentRepo.findById(paymentId)
				.orElseThrow(() -> new IllegalStateException("Payment was not found."));

		validatePaymentOwner(payment, member);

		if (payment.getStatus() != PaymentStatus.PENDING) {
			throw new IllegalStateException("This payment has already been processed.");
		}

		Booking booking = payment.getBooking();

		if (booking.getStatus() != BookingStatus.PENDING) {
			throw new IllegalStateException("This booking is no longer pending.");
		}

		if (simulatedSuccess) {
			// Revalidates the active seat holds before confirming the booking.
			bookingService.confirmAfterVerifiedPayment(booking.getId(), member);

			payment.setStatus(PaymentStatus.SUCCESS);
			payment.setTransactionReference("MOCK-" + UUID.randomUUID());
			payment.setPaidAt(LocalDateTime.now());
		} else {
			payment.setStatus(PaymentStatus.FAILED);

			// Cancel the pending booking and release its seat holds.
			bookingService.cancelPendingBooking(booking.getId(), member, busNo, scheduleId, selectedSeats);
		}

		return paymentRepo.saveAndFlush(payment);
	}

	private void validatePaymentOwner(Payment payment, Member member) {
		if (payment.getBooking() == null || payment.getBooking().getMember() == null
				|| !Objects.equals(payment.getBooking().getMember().getId(), member.getId())) {
			throw new IllegalStateException("You are not allowed to access this payment.");
		}
	}

	@Transactional(readOnly = true)
	public Payment getSuccessfulPayment(Long bookingId, Member member) {

		return paymentRepo
				.findFirstByBooking_IdAndBooking_Member_IdAndStatusOrderByPaidAtDesc(bookingId, member.getId(),
						PaymentStatus.SUCCESS)
				.orElseThrow(() -> new IllegalArgumentException("Successful payment was not found for this booking."));
	}
}
