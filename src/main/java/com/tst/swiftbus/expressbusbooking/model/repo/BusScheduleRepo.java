
package com.tst.swiftbus.expressbusbooking.model.repo;

import java.time.LocalDateTime;
import java.util.List;

import org.springframework.data.jpa.repository.Query;

import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSchedule;

public interface BusScheduleRepo extends BaseRepository<BusSchedule, Integer> {

	boolean existsByRoute_RouteId(Integer routeId);

	boolean existsByBus_BusNoAndArrivalTimeAfter(String busNo, LocalDateTime now);

	@Query("""
			SELECT s
			FROM BusSchedule s
			JOIN FETCH s.bus
			JOIN FETCH s.route
			ORDER BY s.departureTime DESC
			""")
	List<BusSchedule> findAllWithDetails();

}
