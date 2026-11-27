package com.tst.swiftbus.expressbusbooking.model.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Data
@Table(name = "bus_schedule")
public class BusSchedule {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "schedule_id")
	private Integer scheduleId;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "bus_no", referencedColumnName = "bus_no", nullable = false)
	private Bus bus;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumn(name = "route_id", referencedColumnName = "route_id", nullable = false)
	private BusRoute route;

	// Route snapshot
	@Column(name = "route_start_location", nullable = false, length = 100)
	private String routeStartLocation;

	@Column(name = "route_end_location", nullable = false, length = 100)
	private String routeEndLocation;

	@Column(name = "route_distance", nullable = false, precision = 10, scale = 2)
	private BigDecimal routeDistance;

	@Column(name = "available_seats")
	private Integer availableSeats;

	@Column(name = "departure_time", nullable = false)
	private LocalDateTime departureTime;

	@Column(name = "arrival_time", nullable = false)
	private LocalDateTime arrivalTime;

	@Column(name = "estimated_duration", nullable = false)
	private Long estimatedDuration;

	@Column(name = "promo_code")
	private String promoCode;

	@Column(nullable = false)
	private Integer capacity;

	@Column(nullable = false, precision = 10, scale = 2)
	private BigDecimal price;

}
