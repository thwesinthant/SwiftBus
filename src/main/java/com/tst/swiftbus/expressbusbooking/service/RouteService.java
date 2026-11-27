
package com.tst.swiftbus.expressbusbooking.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.controller.dto.RouteFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.BusRoute;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusScheduleRepo;

import jakarta.persistence.criteria.Predicate;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class RouteService {

	private final BusRouteRepo busRouteRepo;
	private final BusRepo busRepo;
	private final BusScheduleRepo busScheduleRepo;

	@Transactional(readOnly = true)
	public PageResult<BusRoute> getRoutes(int page, int size, String keyword) {

		String searchText = keyword == null ? "" : keyword.trim().toLowerCase();

		return busRouteRepo.search(

				// Route data query
				cb -> {
					var cq = cb.createQuery(BusRoute.class);
					var root = cq.from(BusRoute.class);

					List<Predicate> predicates = new ArrayList<>();

					if (!searchText.isEmpty()) {
						String pattern = "%" + searchText + "%";

						predicates.add(cb.or(cb.like(cb.lower(root.get("startLocation")), pattern),
								cb.like(cb.lower(root.get("endLocation")), pattern)));
					}

					cq.select(root);
					cq.where(predicates.toArray(new Predicate[0]));
					cq.orderBy(cb.asc(root.get("routeId")));

					return cq;
				},

				// Count query
				cb -> {
					var cq = cb.createQuery(Long.class);
					var root = cq.from(BusRoute.class);

					List<Predicate> predicates = new ArrayList<>();

					if (!searchText.isEmpty()) {
						String pattern = "%" + searchText + "%";

						predicates.add(cb.or(cb.like(cb.lower(root.get("startLocation")), pattern),
								cb.like(cb.lower(root.get("endLocation")), pattern)));
					}

					cq.select(cb.count(root));
					cq.where(predicates.toArray(new Predicate[0]));

					return cq;
				},

				page, size);
	}

	@Transactional
	public void createRoute(RouteFormDTO form) {

		// Check whether start and end locations are the same
		if (form.getStartLocation().trim().equalsIgnoreCase(form.getEndLocation().trim())) {

			throw new IllegalArgumentException("Start location and end location cannot be the same");
		}

		// Create a new BusRoute entity
		BusRoute route = new BusRoute();

		route.setStartLocation(form.getStartLocation().trim());
		route.setEndLocation(form.getEndLocation().trim());
		route.setDistance(form.getDistance());

		// Save route into database
		busRouteRepo.save(route);
	}

	@Transactional(readOnly = true)
	public BusRoute getRouteById(Integer routeId) {

		return busRouteRepo.findById(routeId).orElseThrow(() -> new IllegalArgumentException("Route not found"));
	}

	@Transactional
	public void updateRoute(Integer routeId, RouteFormDTO form) {

		// Find existing route
		BusRoute route = busRouteRepo.findById(routeId)
				.orElseThrow(() -> new IllegalArgumentException("Route not found"));

		// Validate business rule
		if (form.getStartLocation().trim().equalsIgnoreCase(form.getEndLocation().trim())) {

			throw new IllegalArgumentException("Start location and end location cannot be the same");
		}

		// Update existing route fields
		route.setStartLocation(form.getStartLocation().trim());
		route.setEndLocation(form.getEndLocation().trim());
		route.setDistance(form.getDistance());

		// Save updated route
		busRouteRepo.save(route);
	}

	@Transactional
	public void deleteRoute(Integer routeId) {

		// Find the route
		BusRoute route = busRouteRepo.findById(routeId)
				.orElseThrow(() -> new IllegalArgumentException("Route not found"));

		// Check whether any bus is using this route
		if (busRepo.existsByRoute_RouteId(routeId)) {
			throw new IllegalArgumentException("Cannot delete this route because it is assigned to a bus.");
		}

		// Check whether any schedule is using this route
		if (busScheduleRepo.existsByRoute_RouteId(routeId)) {
			throw new IllegalArgumentException("Cannot delete this route because it is used by a schedule.");
		}

		// Delete route if it is not being used
		busRouteRepo.delete(route);

		// Execute deletion immediately to detect database constraint violations
		busRouteRepo.flush();
	}

}
