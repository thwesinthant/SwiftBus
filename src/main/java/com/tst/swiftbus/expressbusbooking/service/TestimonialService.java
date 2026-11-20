
package com.tst.swiftbus.expressbusbooking.service;

import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.model.entity.Booking;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.Testimonial;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.TestimonialStatus;
import com.tst.swiftbus.expressbusbooking.model.repo.BookingRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.TestimonialRepo;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class TestimonialService {

	private final TestimonialRepo testimonialRepo;
	private final BookingRepo bookingRepo;

	@Transactional
	public Testimonial submitTestimonial(Long bookingId, Member member, Integer rating, String comment) {

		// 1. Validate the authenticated member
		if (member == null || member.getId() <= 0) {
			throw new IllegalArgumentException("A valid logged-in member is required.");
		}

		// 2. Find the booking
		Booking booking = bookingRepo.findById(bookingId)
				.orElseThrow(() -> new IllegalArgumentException("Booking was not found."));

		// 3. Verify booking ownership
		if (booking.getMember() == null || !Objects.equals(booking.getMember().getId(), member.getId())) {

			throw new IllegalStateException("You are not allowed to review this booking.");
		}

		// 4. Only completed bookings are eligible
		if (booking.getStatus() != BookingStatus.COMPLETED) {
			throw new IllegalStateException("You can only review completed trips.");
		}

		// 5. Prevent duplicate testimonials
		if (testimonialRepo.existsByBooking_Id(bookingId)) {
			throw new IllegalStateException("You have already submitted a testimonial for this booking.");
		}

		// 6. Validate rating
		if (rating == null || rating < 1 || rating > 5) {
			throw new IllegalArgumentException("Rating must be between 1 and 5.");
		}

		// 7. Validate comment
		if (comment == null || comment.isBlank()) {
			throw new IllegalArgumentException("Comment is required.");
		}

		String trimmedComment = comment.trim();

		if (trimmedComment.length() > 500) {
			throw new IllegalArgumentException("Comment must not exceed 500 characters.");
		}

		// 8. Create testimonial
		Testimonial testimonial = new Testimonial();

		testimonial.setMember(member);
		testimonial.setBooking(booking);
		testimonial.setRating(rating);
		testimonial.setComment(trimmedComment);
		testimonial.setStatus(TestimonialStatus.PENDING);

		return testimonialRepo.saveAndFlush(testimonial);
	}

	@Transactional(readOnly = true)
	public Set<Long> getSubmittedBookingIds(Long memberId) {

		return testimonialRepo.findAllByMember_IdOrderByCreatedAtDesc(memberId).stream()
				.map(testimonial -> testimonial.getBooking().getId()).collect(Collectors.toSet());
	}

	@Transactional
	public Testimonial updateTestimonial(Long bookingId, Member member, Integer rating, String comment) {

		// 1. Validate authenticated member
		if (member == null || member.getId() <= 0) {
			throw new IllegalArgumentException("A valid logged-in member is required.");
		}

		// 2. Find testimonial belonging to this member and booking
		Testimonial testimonial = testimonialRepo.findByBooking_IdAndMember_Id(bookingId, member.getId())
				.orElseThrow(() -> new IllegalArgumentException("Testimonial was not found."));

		// 3. Check booking eligibility
		if (testimonial.getBooking().getStatus() != BookingStatus.COMPLETED) {
			throw new IllegalStateException("You can only edit testimonials for completed trips.");
		}

		// 4. Validate rating
		if (rating == null || rating < 1 || rating > 5) {
			throw new IllegalArgumentException("Rating must be between 1 and 5.");
		}

		// 5. Validate comment
		if (comment == null || comment.isBlank()) {
			throw new IllegalArgumentException("Comment is required.");
		}

		String trimmedComment = comment.trim();

		if (trimmedComment.length() > 500) {
			throw new IllegalArgumentException("Comment must not exceed 500 characters.");
		}

		// 6. Update existing testimonial
		testimonial.setRating(rating);
		testimonial.setComment(trimmedComment);

		// 7. Require admin re-approval
		testimonial.setStatus(TestimonialStatus.PENDING);

		return testimonialRepo.saveAndFlush(testimonial);
	}

	@Transactional(readOnly = true)
	public Map<Long, Testimonial> getMemberTestimonials(Long memberId) {

		return testimonialRepo.findAllByMember_IdOrderByCreatedAtDesc(memberId).stream().collect(Collectors.toMap(
				testimonial -> testimonial.getBooking().getId(), testimonial -> testimonial, (first, second) -> first));
	}

	@Transactional(readOnly = true)
	public List<Testimonial> getApprovedTestimonials() {

		return testimonialRepo.findAllByStatusOrderByCreatedAtDesc(TestimonialStatus.APPROVED, PageRequest.of(0, 3))
				.getContent();
	}
}
