package com.tst.swiftbus.expressbusbooking.service;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleFormDTO;
import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleListDTO;
import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleSeatDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSchedule;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BookingStatus;
import com.tst.swiftbus.expressbusbooking.model.repo.BookingRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusScheduleRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.SeatHoldRepo;
import com.tst.swiftbus.expressbusbooking.utils.exceptions.AppBusinessException;

import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class BusScheduleService {

	private final BusRepo busRepo;
	private final BusRouteRepo busRouteRepo;
	private final BusScheduleRepo busScheduleRepo;
	private final BookingRepo bookingRepo;
	private final SeatHoldRepo seatHoldRepo;

	@Transactional(readOnly = true)
	public List<BusSchedule> getAllSchedules() {
		return busScheduleRepo.findAllWithDetails();
	}

	@Transactional
	public BusSchedule createSchedule(ScheduleFormDTO form) {

		// 1. Validate departure and arrival time
		if (!form.getArrivalTime().isAfter(form.getDepartureTime())) {
			throw new AppBusinessException("Arrival time must be after departure time.");
		}

		// 2. Find the selected bus
		var bus = busRepo.findById(form.getBusNo()).orElseThrow(() -> new AppBusinessException("Bus not found."));

		if (!bus.isActive()) {
			throw new AppBusinessException("Cannot create schedule. This bus is deactivated.");
		}

		// 3. Find the selected route
		var route = busRouteRepo.findById(form.getRouteId())
				.orElseThrow(() -> new AppBusinessException("Route not found."));

		// 4. Calculate estimated duration in minutes
		long estimatedDuration = Duration.between(form.getDepartureTime(), form.getArrivalTime()).toMinutes();

		// 5. Create a new schedule
		var schedule = new BusSchedule();

		// Set relationships
		schedule.setBus(bus);
		schedule.setRoute(route);

		// Snapshot route information
		schedule.setRouteStartLocation(route.getStartLocation());
		schedule.setRouteEndLocation(route.getEndLocation());
		schedule.setRouteDistance(route.getDistance());

		// Set travel information
		schedule.setDepartureTime(form.getDepartureTime());
		schedule.setArrivalTime(form.getArrivalTime());

		schedule.setEstimatedDuration(estimatedDuration);
		schedule.setPromoCode(form.getPromoCode());

		// 6. Snapshot bus capacity
		schedule.setCapacity(bus.getCapacity());

		// 7. Snapshot bus type price
		schedule.setPrice(bus.getBusType().getPrice());

		// 8. Initialize available seats
		schedule.setAvailableSeats(bus.getCapacity());

		// 9. Save schedule
		return busScheduleRepo.save(schedule);
	}

	@Transactional(readOnly = true)
	public BusSchedule getScheduleById(Integer scheduleId) {

		var schedule = busScheduleRepo.findById(scheduleId)
				.orElseThrow(() -> new AppBusinessException("Schedule not found."));

		// Initialize lazy relationships before leaving the transaction
		schedule.getBus().getBusNo();
		schedule.getRoute().getRouteId();

		return schedule;
	}

	@Transactional(readOnly = true)
	public boolean canEditTripDetails(Integer scheduleId) {

		var schedule = busScheduleRepo.findById(scheduleId)
				.orElseThrow(() -> new AppBusinessException("Schedule not found."));

		boolean hasBookings = bookingRepo.existsBySchedule_ScheduleId(scheduleId);

		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		boolean hasActiveHolds = seatHoldRepo.existsByScheduleIdAndHoldUntilAfter(scheduleId, now);

		// Check whether the trip has already departed
		boolean tripAlreadyStarted = !schedule.getDepartureTime().isAfter(now);

		return !hasBookings && !hasActiveHolds && !tripAlreadyStarted;
	}

	@Transactional
	public BusSchedule updateSchedule(Integer scheduleId, ScheduleFormDTO form) {

		// 1. Find existing schedule
		var schedule = busScheduleRepo.findById(scheduleId)
				.orElseThrow(() -> new AppBusinessException("Schedule not found."));

		// 2. Check whether this schedule has any booking records
		boolean hasBookings = bookingRepo.existsBySchedule_ScheduleId(scheduleId);

		// 3. Check whether this schedule has active seat holds
		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		boolean hasActiveHolds = seatHoldRepo.existsByScheduleIdAndHoldUntilAfter(scheduleId, now);

		boolean tripAlreadyStarted = !schedule.getDepartureTime().isAfter(now);

		// 4. Determine whether trip details are locked
		boolean tripDetailsLocked = hasBookings || hasActiveHolds || tripAlreadyStarted;

		if (tripDetailsLocked) {

			// Do not allow changes to bus, route or travel time
			boolean tripDetailsChanged = !Objects.equals(schedule.getBus().getBusNo(), form.getBusNo())
					|| !Objects.equals(schedule.getRoute().getRouteId(), form.getRouteId())
					|| !Objects.equals(schedule.getDepartureTime(), form.getDepartureTime())
					|| !Objects.equals(schedule.getArrivalTime(), form.getArrivalTime());

			if (tripDetailsChanged) {
				throw new AppBusinessException(
						"Trip details cannot be changed because this schedule has booking history, "
								+ "active seat holds, or has already departed. " + "Only promo code can be updated.");
			}

		} else {

			// 5. Validate departure and arrival time
			if (form.getDepartureTime() == null || form.getArrivalTime() == null
					|| !form.getArrivalTime().isAfter(form.getDepartureTime())) {

				throw new AppBusinessException("Arrival time must be after departure time.");
			}

			// 6. Find selected bus
			String currentBusNo = schedule.getBus().getBusNo();

			if (!Objects.equals(currentBusNo, form.getBusNo())) {

				var newBus = busRepo.findById(form.getBusNo())
						.orElseThrow(() -> new AppBusinessException("Bus not found."));

				if (!newBus.isActive()) {
					throw new AppBusinessException("Cannot assign this schedule to a deactivated bus.");
				}

				schedule.setBus(newBus);

				// Update bus-related snapshot information
				schedule.setCapacity(newBus.getCapacity());
				schedule.setPrice(newBus.getBusType().getPrice());
				schedule.setAvailableSeats(newBus.getCapacity());
			}

			// 7. Find selected route
			var route = busRouteRepo.findById(form.getRouteId())
					.orElseThrow(() -> new AppBusinessException("Route not found."));

			schedule.setRoute(route);

			// Update route snapshot information
			schedule.setRouteStartLocation(route.getStartLocation());
			schedule.setRouteEndLocation(route.getEndLocation());
			schedule.setRouteDistance(route.getDistance());

			// 8. Update travel information
			schedule.setDepartureTime(form.getDepartureTime());
			schedule.setArrivalTime(form.getArrivalTime());

			long estimatedDuration = Duration.between(form.getDepartureTime(), form.getArrivalTime()).toMinutes();

			schedule.setEstimatedDuration(estimatedDuration);
		}

		// 9. Promo code can always be updated
		schedule.setPromoCode(form.getPromoCode());

		// 10. Save updated schedule
		return busScheduleRepo.save(schedule);
	}

	@Transactional(readOnly = true)
	public PageResult<ScheduleListDTO> getSchedules(int page, int size, String keyword, Integer routeId,
			LocalDate travelDate) {

		// 1. Get schedules for current page
		String searchText = keyword == null ? "" : keyword.trim().toLowerCase();

		PageResult<BusSchedule> result = busScheduleRepo.search(

				// Schedule data query
				cb -> {
					var cq = cb.createQuery(BusSchedule.class);
					var root = cq.from(BusSchedule.class);

					root.fetch("bus");
					root.fetch("route");

					List<Predicate> predicates = buildPredicates(cb, root, searchText, routeId, travelDate);

					cq.select(root);
					cq.where(predicates.toArray(new Predicate[0]));
					cq.orderBy(cb.desc(root.get("departureTime")));

					return cq;
				},

				// Count query
				cb -> {
					var cq = cb.createQuery(Long.class);
					var root = cq.from(BusSchedule.class);

					List<Predicate> predicates = buildPredicates(cb, root, searchText, routeId, travelDate);

					cq.select(cb.count(root));
					cq.where(predicates.toArray(new Predicate[0]));

					return cq;
				},

				page, size);

		// 2. Get schedule IDs from current page
		List<Integer> scheduleIds = result.contents().stream().map(BusSchedule::getScheduleId).toList();

		// No schedule found
		if (scheduleIds.isEmpty()) {

			return PageResult.<ScheduleListDTO>builder().contents(List.of()).count(result.count()).size(result.size())
					.page(result.page()).build();
		}

		// 3. Define booking statuses that occupy seats
		List<BookingStatus> occupiedStatuses = List.of(BookingStatus.CONFIRMED, BookingStatus.COMPLETED);

		// 4. Get confirmed/completed booked seats
		List<ScheduleSeatDTO> bookedSeats = bookingRepo.findOccupiedSeatsByScheduleIds(scheduleIds, occupiedStatuses);

		// 5. Get active seat holds
		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		List<ScheduleSeatDTO> activeHolds = seatHoldRepo.findActiveSeatKeysByScheduleIds(scheduleIds, now);

		// 6. Store unique occupied seats by schedule
		Map<Integer, Set<SeatIdentity>> occupiedSeatsMap = new HashMap<>();

		// Add booked seats
		for (ScheduleSeatDTO seat : bookedSeats) {

			occupiedSeatsMap.computeIfAbsent(seat.getScheduleId(), key -> new HashSet<>())
					.add(new SeatIdentity(seat.getBusNo(), seat.getSeatNo()));
		}

		// Add active holds
		for (ScheduleSeatDTO hold : activeHolds) {

			occupiedSeatsMap.computeIfAbsent(hold.getScheduleId(), key -> new HashSet<>())
					.add(new SeatIdentity(hold.getBusNo(), hold.getSeatNo()));
		}

		// 7. Convert BusSchedule entities into ScheduleListDTO
		List<ScheduleListDTO> scheduleDTOs = result.contents().stream().map(schedule -> {

			Integer scheduleId = schedule.getScheduleId();

			Set<SeatIdentity> occupiedSeats = occupiedSeatsMap.getOrDefault(scheduleId, Set.of());

			int occupiedCount = occupiedSeats.size();

			int availableSeats = Math.max(0, schedule.getCapacity() - occupiedCount);

			return new ScheduleListDTO(schedule.getScheduleId(), schedule.getBus().getBusNo(),
					schedule.getRouteStartLocation(), schedule.getRouteEndLocation(), schedule.getDepartureTime(),
					schedule.getArrivalTime(), schedule.getEstimatedDuration(), schedule.getPrice(),
					schedule.getCapacity(), availableSeats);
		}).toList();

		// 8. Return DTO page with original pagination information
		return PageResult.<ScheduleListDTO>builder().contents(scheduleDTOs).count(result.count()).size(result.size())
				.page(result.page()).build();
	}

	private List<Predicate> buildPredicates(jakarta.persistence.criteria.CriteriaBuilder cb, Root<BusSchedule> root,
			String searchText, Integer routeId, LocalDate travelDate) {

		List<Predicate> predicates = new ArrayList<>();

		// Search by Bus Number or Route Location
		if (!searchText.isEmpty()) {

			String pattern = "%" + searchText + "%";

			predicates.add(cb.or(cb.like(cb.lower(root.get("bus").get("busNo")), pattern),
					cb.like(cb.lower(root.get("routeStartLocation")), pattern),
					cb.like(cb.lower(root.get("routeEndLocation")), pattern)));
		}

		// Filter by Route
		if (routeId != null) {
			predicates.add(cb.equal(root.get("route").get("routeId"), routeId));
		}

		// Filter by Departure Date
		if (travelDate != null) {

			LocalDateTime start = travelDate.atStartOfDay();
			LocalDateTime end = travelDate.plusDays(1).atStartOfDay();

			predicates.add(cb.greaterThanOrEqualTo(root.<LocalDateTime>get("departureTime"), start));

			predicates.add(cb.lessThan(root.<LocalDateTime>get("departureTime"), end));
		}

		return predicates;
	}

	@Transactional(readOnly = true)
	public long countAllSchedules() {
		return busScheduleRepo.count();
	}

	@Transactional
	public void deleteSchedule(Integer scheduleId) {

		BusSchedule schedule = busScheduleRepo.findById(scheduleId)
				.orElseThrow(() -> new AppBusinessException("Schedule not found."));

		// 1. Check existing bookings
		boolean hasBookings = bookingRepo.existsBySchedule_ScheduleId(scheduleId);

		if (hasBookings) {
			throw new AppBusinessException("This schedule cannot be deleted because bookings already exist.");
		}

		// 2. Check active seat holds
		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		boolean hasActiveHolds = seatHoldRepo.existsByScheduleIdAndHoldUntilAfter(scheduleId, now);

		if (hasActiveHolds) {
			throw new AppBusinessException("This schedule cannot be deleted because seats are currently being held.");
		}

		// 3. Delete expired and remaining seat holds
		seatHoldRepo.deleteAllByScheduleId(scheduleId);

		// 4. Delete schedule
		busScheduleRepo.delete(schedule);
	}

	private record SeatIdentity(String busNo, Integer seatNo) {
	}
}
