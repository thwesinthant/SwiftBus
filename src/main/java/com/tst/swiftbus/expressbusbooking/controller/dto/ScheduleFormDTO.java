package com.tst.swiftbus.expressbusbooking.controller.dto;

import java.time.LocalDateTime;

import org.springframework.format.annotation.DateTimeFormat;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class ScheduleFormDTO {

	@NotBlank(message = "Please select a bus.")
	private String busNo;

	@NotNull(message = "Please select a route.")
	private Integer routeId;

	@NotNull(message = "Departure date and time are required.")
	@DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
	private LocalDateTime departureTime;

	@NotNull(message = "Arrival date and time are required.")
	@DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
	private LocalDateTime arrivalTime;

	@Size(max = 255, message = "Promo code must not exceed 255 characters.")
	private String promoCode;
}