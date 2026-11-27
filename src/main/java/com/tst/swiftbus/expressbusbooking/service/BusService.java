package com.tst.swiftbus.expressbusbooking.service;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tst.swiftbus.expressbusbooking.controller.dto.BusFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.Bus;
import com.tst.swiftbus.expressbusbooking.model.entity.BusRoute;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSeat;
import com.tst.swiftbus.expressbusbooking.model.entity.BusType;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.BusCategory;
import com.tst.swiftbus.expressbusbooking.model.entity.embeddables.BusSeatPk;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusScheduleRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusSeatRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusTypeRepo;
import com.tst.swiftbus.expressbusbooking.utils.exceptions.AppBusinessException;

import jakarta.persistence.criteria.Predicate;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class BusService {

	private final BusRepo busRepo;
	private final BusTypeRepo busTypeRepo;
	private final BusRouteRepo busRouteRepo;
	private final BusSeatRepo busSeatRepo;
	private final BusScheduleRepo busScheduleRepo;

	@Transactional
	public void createBus(BusFormDTO form) {

		// 1. Check duplicate bus number
		String busNo = form.getBusNo().trim();

		if (busRepo.existsById(busNo)) {
			throw new AppBusinessException("Bus number already exists");
		}

		// 2. Find existing BusType
		BusType busType = busTypeRepo.findById(form.getBusTypeName())
				.orElseThrow(() -> new AppBusinessException("Selected bus type not found"));

		// 3. Find existing BusRoute
		BusRoute route = busRouteRepo.findById(form.getRouteId())
				.orElseThrow(() -> new AppBusinessException("Selected bus route not found"));

		// 4. Create Bus entity
		Bus bus = new Bus();
		bus.setBusNo(busNo);
		bus.setBusName(form.getBusName().trim());

		bus.setBusType(busType);
		bus.setRoute(route);
		bus.setCapacity(form.getCapacity());

		// Image upload will be integrated separately.
		bus.setImageUrl(null);

		// 5. Save Bus first
		busRepo.save(bus);

		// 6. Generate seats based on individual Bus capacity
		List<BusSeat> seats = new ArrayList<>();

		for (int seatNo = 1; seatNo <= bus.getCapacity(); seatNo++) {
			BusSeat seat = new BusSeat();

			seat.setId(new BusSeatPk(bus.getBusNo(), seatNo));
			seat.setBus(bus);

			seats.add(seat);
		}

		// 7. Save generated seats
		busSeatRepo.saveAll(seats);
	}

	@Transactional(readOnly = true)
	public List<Bus> getAllBuses() {
		return busRepo.findAllWithDetails();
	}

	@Transactional(readOnly = true)
	public PageResult<Bus> getBuses(int page, int size, String keyword, String category) {

		String searchText = keyword == null ? "" : keyword.trim().toLowerCase();

		BusCategory selectedCategory = null;

		if (category != null && !category.isBlank()) {
			try {
				selectedCategory = BusCategory.valueOf(category.trim().toUpperCase());
			} catch (IllegalArgumentException e) {
				selectedCategory = null;
			}
		}

		final BusCategory filterCategory = selectedCategory;

		return busRepo.search(

				// Bus data query
				cb -> {
					var cq = cb.createQuery(Bus.class);
					var root = cq.from(Bus.class);

					root.fetch("busType");
					root.fetch("route");

					List<Predicate> predicates = new ArrayList<>();

					if (!searchText.isEmpty()) {
						String pattern = "%" + searchText + "%";

						predicates.add(cb.or(cb.like(cb.lower(root.get("busNo")), pattern),
								cb.like(cb.lower(root.get("busName")), pattern)));
					}

					if (filterCategory != null) {
						predicates.add(cb.equal(root.get("busType").get("category"), filterCategory));
					}

					cq.select(root);
					cq.where(predicates.toArray(new Predicate[0]));
					cq.orderBy(cb.asc(root.get("busNo")));

					return cq;
				},

				// Count query
				cb -> {
					var cq = cb.createQuery(Long.class);
					var root = cq.from(Bus.class);

					List<Predicate> predicates = new ArrayList<>();

					if (!searchText.isEmpty()) {
						String pattern = "%" + searchText + "%";

						predicates.add(cb.or(cb.like(cb.lower(root.get("busNo")), pattern),
								cb.like(cb.lower(root.get("busName")), pattern)));
					}

					if (filterCategory != null) {
						predicates.add(cb.equal(root.get("busType").get("category"), filterCategory));
					}

					cq.select(cb.count(root));
					cq.where(predicates.toArray(new Predicate[0]));

					return cq;
				},

				page, size);

	}

	@Transactional(readOnly = true)
	public Bus findBusByBusNo(String busNo) {
		return busRepo.findById(busNo).orElseThrow(() -> new AppBusinessException("Bus not found: " + busNo));
	}

	@Transactional
	public void updateBus(String busNo, BusFormDTO form) {

		// 1. Find existing Bus
		Bus bus = busRepo.findById(busNo).orElseThrow(() -> new AppBusinessException("Bus not found: " + busNo));

		// 2. Find selected BusType
		BusType busType = busTypeRepo.findById(form.getBusTypeName())
				.orElseThrow(() -> new AppBusinessException("Selected bus type not found"));

		// 3. Find selected BusRoute
		BusRoute route = busRouteRepo.findById(form.getRouteId())
				.orElseThrow(() -> new AppBusinessException("Selected bus route not found"));

		// 4. Update editable fields
		bus.setBusName(form.getBusName().trim());
		bus.setBusType(busType);
		bus.setRoute(route);

		// Bus number and capacity remain unchanged.
	}

	@Transactional

	public void deactivateBus(String busNo) {

		// 1. Find the bus
		Bus bus = busRepo.findById(busNo).orElseThrow(() -> new AppBusinessException("Bus not found: " + busNo));

		// 2. Check whether the bus is already inactive
		if (!bus.isActive()) {
			throw new AppBusinessException("This bus is already deactivated.");
		}

		// 3. Get current Myanmar time
		LocalDateTime now = LocalDateTime.now(ZoneId.of("Asia/Yangon"));

		// 4. Check unfinished schedules
		boolean hasUnfinishedSchedule = busScheduleRepo.existsByBus_BusNoAndArrivalTimeAfter(busNo, now);

		if (hasUnfinishedSchedule) {
			throw new AppBusinessException("Bus cannot be deactivated while a trip is ongoing or upcoming.");
		}

		// 5. Deactivate the bus
		bus.setActive(false);
	}

	@Transactional
	public void activateBus(String busNo) {

		Bus bus = busRepo.findById(busNo).orElseThrow(() -> new AppBusinessException("Bus not found: " + busNo));

		if (bus.isActive()) {
			throw new AppBusinessException("This bus is already active.");
		}

		bus.setActive(true);

	}

	public List<Bus> getActiveBuses() {
		return busRepo.findAllActiveWithDetails();
	}
}
