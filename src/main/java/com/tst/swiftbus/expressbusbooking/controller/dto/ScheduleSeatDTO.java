package com.tst.swiftbus.expressbusbooking.controller.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class ScheduleSeatDTO {

	private Integer scheduleId;
	private String busNo;
	private Integer seatNo;
}