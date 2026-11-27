package com.tst.swiftbus.expressbusbooking.service;

import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSchedule;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusScheduleRepo;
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
	public PageResult<BusSchedule> getSchedules(int page, int size, String keyword, Integer routeId,
			LocalDate travelDate) {

		String searchText = keyword == null ? "" : keyword.trim().toLowerCase();

		return busScheduleRepo.search(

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
}
