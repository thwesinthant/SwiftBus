package com.tst.swiftbus.expressbusbooking.model.entity;

import com.tst.swiftbus.expressbusbooking.model.entity.consts.TestimonialStatus;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

@Data
@Entity
@Table(name = "testimonial", uniqueConstraints = {
		@UniqueConstraint(name = "uk_testimonial_booking", columnNames = "booking_id") })
@EqualsAndHashCode(callSuper = false)
public class Testimonial extends AbstractEntity {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	// The member who submitted this testimonial
	@ToString.Exclude
	@EqualsAndHashCode.Exclude
	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "member_id", nullable = false)
	private Member member;

	// The booking this testimonial belongs to
	@ToString.Exclude
	@EqualsAndHashCode.Exclude
	@OneToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "booking_id", nullable = false)
	private Booking booking;

	// Rating from 1 to 5
	@NotNull(message = "Rating is required")
	@Min(1)
	@Max(5)
	@Column(nullable = false)
	private Integer rating;

	// Customer's experience
	@NotBlank
	@Size(max = 500)
	@Column(nullable = false, length = 500)
	private String comment;

	// Admin moderation status
	@Enumerated(EnumType.STRING)
	@Column(nullable = false, length = 20)
	private TestimonialStatus status = TestimonialStatus.PENDING;

}
