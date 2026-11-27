package com.tst.swiftbus.expressbusbooking.controller.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class ScheduleListDTO {

	private Integer scheduleId;

	private String busNo;

	private String routeStartLocation;

	private String routeEndLocation;

	private LocalDateTime departureTime;

	private LocalDateTime arrivalTime;

	private Long estimatedDuration;

	private BigDecimal price;

	private Integer capacity;

	private Integer availableSeats;
}