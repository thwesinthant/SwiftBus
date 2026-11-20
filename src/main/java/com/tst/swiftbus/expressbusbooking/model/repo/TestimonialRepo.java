
package com.tst.swiftbus.expressbusbooking.model.repo;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

import com.tst.swiftbus.expressbusbooking.model.entity.Testimonial;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.TestimonialStatus;

public interface TestimonialRepo extends JpaRepository<Testimonial, Long> {

	// Check whether a booking already has a testimonial
	boolean existsByBooking_Id(Long bookingId);

	// Find a member's testimonial for a particular booking
	Optional<Testimonial> findByBooking_IdAndMember_Id(Long bookingId, Long memberId);

	// Get all testimonials submitted by a member
	@EntityGraph(attributePaths = { "booking" })
	List<Testimonial> findAllByMember_IdOrderByCreatedAtDesc(Long memberId);

	// Get testimonials by status, newest first
	@EntityGraph(attributePaths = { "member", "booking" })
	Page<Testimonial> findAllByStatusOrderByCreatedAtDesc(TestimonialStatus status, Pageable pageable);
}
