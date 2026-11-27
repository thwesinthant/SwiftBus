package com.tst.swiftbus.expressbusbooking.controller.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class BusFormDTO {

	@NotBlank(message = "Bus number is required")
	@Size(max = 20, message = "Bus number must not exceed 20 characters")
	private String busNo;

	@NotBlank(message = "Bus name is required")
	@Size(max = 100, message = "Bus name must not exceed 100 characters")
	private String busName;

	@NotBlank(message = "Please select a bus type")
	private String busTypeName;

	@NotNull(message = "Seat capacity is required")
	@Min(value = 1, message = "Seat capacity must be at least 1")
	private Integer capacity;

	@NotNull(message = "Please select a bus route")
	private Integer routeId;
}
