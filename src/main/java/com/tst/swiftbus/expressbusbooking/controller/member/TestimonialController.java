
package com.tst.swiftbus.expressbusbooking.controller.member;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.TestimonialDTO;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.repo.MemberRepo;
import com.tst.swiftbus.expressbusbooking.service.TestimonialService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/member/testimonial")
public class TestimonialController {

	private final MemberRepo memberRepo;
	private final TestimonialService testimonialService;

	@PostMapping("/submit")
	public String submitTestimonial(@Valid @ModelAttribute("testimonialForm") TestimonialDTO testimonialForm,
			BindingResult result, Authentication authentication, ModelMap model,
			RedirectAttributes redirectAttributes) {

		// 1. Find the currently logged-in Member
		String email = authentication.getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new RuntimeException("Member not found"));

		// 2. Check DTO validation errors
		if (result.hasErrors()) {
			redirectAttributes.addFlashAttribute("errorMessage",
					"Please provide a valid rating and comment (maximum 500 characters).");

			return "redirect:/member/bookings";
		}

		// 3. Submit testimonial through Service
		try {
			testimonialService.submitTestimonial(testimonialForm.getBookingId(), member, testimonialForm.getRating(),
					testimonialForm.getComment());

			redirectAttributes.addFlashAttribute("successMessage",
					"Your testimonial has been submitted for admin approval.");

		} catch (IllegalArgumentException | IllegalStateException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/member/bookings";
	}

	@PostMapping("/update")
	public String updateTestimonial(@Valid @ModelAttribute("testimonialForm") TestimonialDTO testimonialForm,
			BindingResult result, Authentication authentication, RedirectAttributes redirectAttributes) {

		String email = authentication.getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new RuntimeException("Member not found"));

		if (result.hasErrors()) {
			redirectAttributes.addFlashAttribute("errorMessage",
					"Please provide a valid rating and comment (maximum 500 characters).");

			return "redirect:/member/bookings";
		}

		try {
			testimonialService.updateTestimonial(testimonialForm.getBookingId(), member, testimonialForm.getRating(),
					testimonialForm.getComment());

			redirectAttributes.addFlashAttribute("successMessage",
					"Your testimonial has been updated and sent for admin approval.");

		} catch (IllegalArgumentException | IllegalStateException e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/member/bookings";
	}
}
