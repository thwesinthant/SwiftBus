package com.tst.swiftbus.expressbusbooking.model.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Entity
@Data
@NoArgsConstructor
@Table(name = "booking_passenger")
public class BookingPassenger {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	// Each passenger record belongs to exactly one booking.
	@ToString.Exclude
	@EqualsAndHashCode.Exclude
	@OneToOne(fetch = FetchType.LAZY, optional = false)
	@JoinColumn(name = "booking_id", nullable = false, unique = true)
	private Booking booking;

	@Column(name = "traveller_name", nullable = false, length = 100)
	private String travellerName;

	@Column(name = "gender", nullable = false, length = 20)
	private String gender;

	@Column(name = "nrc", nullable = false, length = 50)
	private String nrc;

	@Column(name = "phone", nullable = false, length = 30)
	private String phone;

	@Column(name = "email", nullable = false, length = 100)
	private String email;

	@Column(name = "special_request", length = 500)
	private String request;
}
