
package com.tst.swiftbus.expressbusbooking.controller.dto;

import java.math.BigDecimal;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class RouteFormDTO {

	@NotBlank(message = "Start location is required")
	@Size(max = 100, message = "Start location must not exceed 100 characters")
	private String startLocation;

	@NotBlank(message = "End location is required")
	@Size(max = 100, message = "End location must not exceed 100 characters")
	private String endLocation;

	@NotNull(message = "Distance is required")
	@DecimalMin(value = "0.01", message = "Distance must be greater than 0")
	private BigDecimal distance;
}
