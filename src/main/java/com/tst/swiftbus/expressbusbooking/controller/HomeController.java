package com.tst.swiftbus.expressbusbooking.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.tst.swiftbus.expressbusbooking.service.TestimonialService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
public class HomeController {

	private final TestimonialService testimonialService;

	@GetMapping("/home")
	public String showHomePage(Model model) {
		model.addAttribute("approvedTestimonials", testimonialService.getApprovedTestimonials());

		return "home";
	}

	@GetMapping("/searchdetail")
	public String searchdetail() {

		return "searchdetail"; // This means /WEB-INF/views/searchdetail.jsp
	}

}
