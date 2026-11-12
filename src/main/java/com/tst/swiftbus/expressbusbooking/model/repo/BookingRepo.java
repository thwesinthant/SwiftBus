package com.tst.swiftbus.expressbusbooking.model.repo;

import java.util.Optional;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.stereotype.Repository;

import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.Booking;

@Repository
public interface BookingRepo extends BaseRepository<Booking, Long> {

	@EntityGraph(attributePaths = { "member", "passenger", "schedule", "schedule.bus", "schedule.bus.busType",
			"schedule.route", "bookedSeats", "bookedSeats.busSeat" })
	Optional<Booking> findTicketDetailsById(Long id);
}