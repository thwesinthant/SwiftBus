package com.tst.swiftbus.expressbusbooking.model.repo;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleSeatDTO;
import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.Booking;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;

@Repository
public interface BookingRepo extends BaseRepository<Booking, Long> {

	@EntityGraph(attributePaths = { "member", "passenger", "schedule", "schedule.bus", "schedule.bus.busType",
			"schedule.route", "bookedSeats", "bookedSeats.busSeat" })
	Optional<Booking> findTicketDetailsById(Long id);

	// Count all bookings belonging to a member
	long countByMember_Id(Long memberId);

	@Query("""
			SELECT COUNT(bs)
			FROM BookedSeat bs
			WHERE bs.booking.schedule.scheduleId = :scheduleId
			  AND bs.booking.status IN :statuses
			  AND bs.isCancelled = false
			""")
	long countBookedSeatsBySchedule(@Param("scheduleId") Integer scheduleId,
			@Param("statuses") List<BookingStatus> statuses);

	// Count completed bookings
	long countByMember_IdAndStatus(Long memberId, BookingStatus status);

	// Count confirmed bookings with future departure time
	long countByMember_IdAndStatusAndSchedule_DepartureTimeAfter(Long memberId, BookingStatus status,
			java.time.LocalDateTime departureTime);

	// Retrieve all bookings belonging to a member
	@EntityGraph(attributePaths = { "schedule", "schedule.bus", "schedule.bus.busType", "schedule.route", "bookedSeats",
			"bookedSeats.busSeat" })
	List<Booking> findAllByMember_IdOrderByBookingTimeDesc(Long memberId);

	@Modifying(clearAutomatically = true, flushAutomatically = true)
	@Query("""
			    UPDATE Booking b
			    SET b.status = :completedStatus
			    WHERE b.status = :confirmedStatus
			    AND b.schedule.arrivalTime <= :cutoffTime
			""")
	int completeArrivedBookings(@Param("confirmedStatus") BookingStatus confirmedStatus,
			@Param("completedStatus") BookingStatus completedStatus, @Param("cutoffTime") LocalDateTime cutoffTime);

	boolean existsBySchedule_ScheduleId(Integer scheduleId);

	@Query("""
			    SELECT new com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleSeatDTO(
			        b.schedule.scheduleId,
			        bs.busSeat.id.busNo,
			        bs.busSeat.id.seatNo
			    )
			    FROM BookedSeat bs
			    JOIN bs.booking b
			    WHERE b.schedule.scheduleId IN :scheduleIds
			      AND b.status IN :statuses
			      AND bs.isCancelled = false
			""")
	List<ScheduleSeatDTO> findOccupiedSeatsByScheduleIds(@Param("scheduleIds") List<Integer> scheduleIds,
			@Param("statuses") List<BookingStatus> statuses);

}