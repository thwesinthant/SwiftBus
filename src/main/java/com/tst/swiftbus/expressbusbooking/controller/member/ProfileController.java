package com.tst.swiftbus.expressbusbooking.controller.member;

import java.time.format.DateTimeFormatter;

import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.ChangePasswordDTO;
import com.tst.swiftbus.expressbusbooking.controller.dto.ProfileUpdateDTO;
import com.tst.swiftbus.expressbusbooking.model.entity.Account;
import com.tst.swiftbus.expressbusbooking.model.entity.Member;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.Gender;
import com.tst.swiftbus.expressbusbooking.model.repo.AccountRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.MemberRepo;
import com.tst.swiftbus.expressbusbooking.service.BookingService;
import com.tst.swiftbus.expressbusbooking.service.TestimonialService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/member")
public class ProfileController {

	private final MemberRepo memberRepo;
	private final AccountRepo accountRepo;
	private final PasswordEncoder passwordEncoder;
	private final BookingService bookingService;
	private final TestimonialService testimonialService;

	@GetMapping("/profile")
	public String profile(Authentication authentication, ModelMap model) {

		String email = authentication.getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new RuntimeException("Member not found"));

		model.addAttribute("member", member);
		model.addAttribute("genders", Gender.values());
		addBookingStatistics(model, member);

		ProfileUpdateDTO profileForm = new ProfileUpdateDTO();
		profileForm.setName(member.getName());
		profileForm.setPhone(member.getPhone());
		profileForm.setGender(member.getGender());
		profileForm.setNrcRegion(member.getNrcRegion());
		profileForm.setNrcTownship(member.getNrcTownship());
		profileForm.setNrcType(member.getNrcType());
		profileForm.setNrcNumber(member.getNrcNumber());

		model.addAttribute("profileForm", profileForm);
		model.addAttribute("passwordForm", new ChangePasswordDTO());

		if (member.getCreatedAt() != null) {
			String memberSince = member.getCreatedAt().format(DateTimeFormatter.ofPattern("MMMM yyyy"));

			model.addAttribute("memberSince", memberSince);
		}

		return "profile";
	}

	@GetMapping("/bookings")
	public String myBookings(Authentication authentication, @RequestParam(defaultValue = "all") String filter,
			ModelMap model) {

		String email = authentication.getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new RuntimeException("Member not found"));

		model.addAttribute("testimonialByBookingId", testimonialService.getMemberTestimonials(member.getId()));

		String activeFilter = switch (filter == null ? "all" : filter.trim().toLowerCase()) {

		case "all" -> "all";
		case "upcoming" -> "upcoming";
		case "pending" -> "pending";
		case "past" -> "past";
		case "cancelled" -> "cancelled";
		default -> "all";
		};

		model.addAttribute("member", member);
		model.addAttribute("bookings", bookingService.getMemberBookings(member.getId(), activeFilter));
		model.addAttribute("activeFilter", activeFilter);
		model.addAttribute("submittedBookingIds", testimonialService.getSubmittedBookingIds(member.getId()));

		return "member/mybookings";
	}

	@PostMapping("/profile/update")
	public String updateProfile(@Valid ProfileUpdateDTO profileForm, BindingResult result,
			Authentication authentication, ModelMap model, RedirectAttributes redirectAttributes) {

		String email = authentication.getName();

		Member member = memberRepo.findOneByAccountEmail(email)
				.orElseThrow(() -> new RuntimeException("Member not found"));

		if (result.hasErrors()) {

			model.addAttribute("member", member);
			model.addAttribute("genders", Gender.values());

			addBookingStatistics(model, member);

			// Keep submitted form values
			model.addAttribute("profileForm", profileForm);

			// Send validation errors to JSP
			model.addAttribute("profileErrors", result.getAllErrors());

			// Keep edit mode active
			model.addAttribute("editMode", true);

			if (member.getCreatedAt() != null) {
				String memberSince = member.getCreatedAt().format(DateTimeFormatter.ofPattern("MMMM yyyy"));

				model.addAttribute("memberSince", memberSince);
			}

			return "profile";
		}

		// Update allowed Member fields only
		member.setName(profileForm.getName());
		member.setPhone(profileForm.getPhone());
		member.setGender(profileForm.getGender());

		member.setNrcRegion(profileForm.getNrcRegion());
		member.setNrcTownship(profileForm.getNrcTownship());
		member.setNrcType(profileForm.getNrcType());
		member.setNrcNumber(profileForm.getNrcNumber());

		memberRepo.save(member);

		redirectAttributes.addFlashAttribute("successMessage", "Profile updated successfully!");

		return "redirect:/member/profile";
	}

	@PostMapping("/profile/change-password")
	public String changePassword(@Valid ChangePasswordDTO passwordForm, BindingResult result,
			Authentication authentication, ModelMap model, RedirectAttributes redirectAttributes) {

		// Get the currently logged-in user's email
		String email = authentication.getName();

		// Find the account using the authenticated email
		Account account = accountRepo.findByEmail(email).orElseThrow(() -> new RuntimeException("Account not found"));

		// 1. Check current password
		if (StringUtils.hasText(passwordForm.getCurrentPassword())
				&& !passwordEncoder.matches(passwordForm.getCurrentPassword(), account.getPassword())) {

			result.rejectValue("currentPassword", "password.invalid", "Current password is incorrect");
		}

		// 2. Check whether new password and confirm password match
		if (StringUtils.hasText(passwordForm.getNewPassword()) && StringUtils.hasText(passwordForm.getConfirmPassword())
				&& !passwordForm.getNewPassword().equals(passwordForm.getConfirmPassword())) {

			result.rejectValue("confirmPassword", "password.mismatch",
					"New password and confirm password do not match");
		}

		// 3. Prevent using the current password as the new password
		if (StringUtils.hasText(passwordForm.getCurrentPassword()) && StringUtils.hasText(passwordForm.getNewPassword())
				&& passwordEncoder.matches(passwordForm.getNewPassword(), account.getPassword())) {

			result.rejectValue("newPassword", "password.same", "New password must be different from current password");
		}

		// 4. If validation fails, return to profile page
		if (result.hasErrors()) {

			Member member = memberRepo.findOneByAccountEmail(email)
					.orElseThrow(() -> new RuntimeException("Member not found"));

			model.addAttribute("member", member);
			model.addAttribute("genders", Gender.values());

			addBookingStatistics(model, member);
			model.addAttribute("passwordForm", passwordForm);
			model.addAttribute("passwordErrors", result.getAllErrors());
			model.addAttribute("passwordEditMode", true);

			ProfileUpdateDTO profileForm = new ProfileUpdateDTO();
			profileForm.setName(member.getName());
			profileForm.setPhone(member.getPhone());
			profileForm.setGender(member.getGender());
			profileForm.setNrcRegion(member.getNrcRegion());
			profileForm.setNrcTownship(member.getNrcTownship());
			profileForm.setNrcType(member.getNrcType());
			profileForm.setNrcNumber(member.getNrcNumber());

			model.addAttribute("profileForm", profileForm);

			if (member.getCreatedAt() != null) {
				String memberSince = member.getCreatedAt().format(DateTimeFormatter.ofPattern("MMMM yyyy"));
				model.addAttribute("memberSince", memberSince);
			}

			return "profile";
		}

		// 5. Encode the new password before saving
		String encodedPassword = passwordEncoder.encode(passwordForm.getNewPassword());

		account.setPassword(encodedPassword);

		accountRepo.save(account);

		redirectAttributes.addFlashAttribute("successMessage", "Password changed successfully!");

		return "redirect:/member/profile";
	}

	private void addBookingStatistics(ModelMap model, Member member) {

		Long memberId = member.getId();

		model.addAttribute("totalBookings", bookingService.getTotalBookings(memberId));

		model.addAttribute("completedTrips", bookingService.getCompletedTrips(memberId));

		model.addAttribute("upcomingTrips", bookingService.getUpcomingTrips(memberId));
	}

}