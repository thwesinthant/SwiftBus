package com.tst.swiftbus.expressbusbooking.model.repo;

import java.util.List;

import org.springframework.data.jpa.repository.Query;

import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.Bus;

public interface BusRepo extends BaseRepository<Bus, String> {

	boolean existsByRoute_RouteId(Integer routeId);

	@Query("""
			SELECT b FROM Bus b
			JOIN FETCH b.busType
			JOIN FETCH b.route
			ORDER BY b.busNo
			""")
	List<Bus> findAllWithDetails();

	@Query("""
			SELECT b FROM Bus b
			JOIN FETCH b.busType
			JOIN FETCH b.route
			WHERE b.active = true
			ORDER BY b.busNo
			""")
	List<Bus> findAllActiveWithDetails();

}