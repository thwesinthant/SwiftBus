package com.tst.swiftbus.expressbusbooking.model.entity;

import java.util.List;

import com.tst.swiftbus.expressbusbooking.model.entity.embeddables.BusSeatPk;

import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinColumns;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Data
@Table(name = "bus_seat")
public class BusSeat {

	@EmbeddedId
	private BusSeatPk id;

	@ManyToOne(fetch = FetchType.LAZY)
	@MapsId("busNo")
	@JoinColumn(name = "bus_no", nullable = false)
	private Bus bus;

	@OneToMany(mappedBy = "busSeat")
	private List<BookedSeat> bookedSeats;

	@OneToMany
	@JoinColumns({ @JoinColumn(name = "bus_no", referencedColumnName = "bus_no", insertable = false, updatable = false),
			@JoinColumn(name = "seat_no", referencedColumnName = "seat_no", insertable = false, updatable = false) })
	private List<SeatHold> holds;
}
