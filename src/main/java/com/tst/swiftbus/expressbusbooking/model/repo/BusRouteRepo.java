package com.tst.swiftbus.expressbusbooking.model.repo;

import org.springframework.data.jpa.repository.JpaRepository;

import com.tst.swiftbus.expressbusbooking.model.entity.BusRoute;

public interface BusRouteRepo extends JpaRepository<BusRoute, Integer> {

}
