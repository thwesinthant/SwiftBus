
package com.tst.swiftbus.expressbusbooking.controller.admin;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.HashMap;
import java.util.Map;

import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.ScheduleFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.BusSchedule;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.service.BusScheduleService;
import com.tst.swiftbus.expressbusbooking.utils.exceptions.AppBusinessException;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/schedule")
public class AdminScheduleController {

	private final BusScheduleService busScheduleService;
	private final BusRepo busRepo;
	private final BusRouteRepo busRouteRepo;

	// 1. Display all schedules
	@GetMapping
	public String list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size,
			@RequestParam(required = false) String keyword, @RequestParam(required = false) Integer routeId,
			@RequestParam(required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate travelDate,
			ModelMap model) {

		page = Math.max(page, 0);
		size = Math.max(1, Math.min(size, 100));

		PageResult<BusSchedule> result = busScheduleService.getSchedules(page, size, keyword, routeId, travelDate);

		// Correct an invalid page number
		if (result.getTotalPage() > 0 && page >= result.getTotalPage()) {
			page = result.getTotalPage() - 1;
			result = busScheduleService.getSchedules(page, size, keyword, routeId, travelDate);
		}

		// Format LocalDateTime before sending data to JSP
		DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, HH:mm");

		Map<Integer, String> departureTimes = new HashMap<>();
		Map<Integer, String> arrivalTimes = new HashMap<>();

		for (BusSchedule schedule : result.contents()) {
			departureTimes.put(schedule.getScheduleId(), schedule.getDepartureTime().format(formatter));
			arrivalTimes.put(schedule.getScheduleId(), schedule.getArrivalTime().format(formatter));
		}

		model.put("schedules", result.contents());

		// Total schedules without filters
		model.put("totalSchedules", busScheduleService.countAllSchedules());

		// Filtered result information
		model.put("totalResults", result.count());
		model.put("currentPage", result.page());
		model.put("pageSize", result.size());
		model.put("totalPages", result.getTotalPage());

		// Search and filter values
		model.put("keyword", keyword);
		model.put("selectedRouteId", routeId);
		model.put("travelDate", travelDate);

		// Dropdown data
		model.put("busRoutes", busRouteRepo.findAll());

		// Formatted date-time values
		model.put("departureTimes", departureTimes);
		model.put("arrivalTimes", arrivalTimes);

		return "admin/schedule/list";
	}

	// 2. Display schedule creation form
	@GetMapping("/create")
	public String create(ModelMap model) {

		model.put("form", new ScheduleFormDTO());

		loadDropdownData(model);

		return "admin/schedule/create";
	}

	// 3. Save a new schedule
	@PostMapping("/create")
	public String save(@Valid @ModelAttribute("form") ScheduleFormDTO form, BindingResult bindingResult, ModelMap model,
			RedirectAttributes redirectAttributes) {

		// Check validation errors first
		if (bindingResult.hasErrors()) {
			loadDropdownData(model);
			return "admin/schedule/create";
		}

		try {

			busScheduleService.createSchedule(form);

			redirectAttributes.addFlashAttribute("successMessage", "Schedule created successfully!");

			return "redirect:/admin/schedule";

		} catch (AppBusinessException e) {

			model.put("errorMessage", e.getMessage());

			loadDropdownData(model);

			return "admin/schedule/create";
		}
	}

	// 4. Load dropdown data
	private void loadDropdownData(ModelMap model) {
		model.put("buses", busRepo.findAllActiveWithDetails());
		model.put("busRoutes", busRouteRepo.findAll());
	}
}
