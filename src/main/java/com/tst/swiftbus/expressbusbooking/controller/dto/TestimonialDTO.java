
package com.tst.swiftbus.expressbusbooking.controller.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class TestimonialDTO {

	@NotNull(message = "Booking is required.")
	private Long bookingId;

	@NotNull(message = "Please select a rating.")
	@Min(value = 1, message = "Rating must be at least 1.")
	@Max(value = 5, message = "Rating cannot exceed 5.")
	private Integer rating;

	@NotBlank(message = "Please write your experience.")
	@Size(max = 500, message = "Comment must not exceed 500 characters.")
	private String comment;
}
