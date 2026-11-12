package com.tst.swiftbus.expressbusbooking.controller.dto;

import com.tst.swiftbus.expressbusbooking.model.entity.consts.Gender;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class ProfileUpdateDTO {

	@NotBlank(message = "Name is required")
	private String name;

	@NotBlank(message = "Phone number is required")
	private String phone;

	@NotNull(message = "Please select your gender")
	private Gender gender;

	private String nrcRegion;
	private String nrcTownship;
	private String nrcType;
	private String nrcNumber;
}
