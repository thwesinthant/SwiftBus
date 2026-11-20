package com.tst.swiftbus.expressbusbooking.model.repo;

import java.util.List;

import org.springframework.data.jpa.repository.Query;

import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.Bus;

public interface BusRepo extends BaseRepository<Bus, String> {

	@Query("""
			SELECT b FROM Bus b
			JOIN FETCH b.busType
			JOIN FETCH b.route
			ORDER BY b.busNo
			""")
	List<Bus> findAllWithDetails();
}