
package com.tst.swiftbus.expressbusbooking.controller.admin;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.BusFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.Bus;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.model.repo.BusTypeRepo;
import com.tst.swiftbus.expressbusbooking.service.BusService;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/bus")
public class AdminBusController {

	private final BusService busService;
	private final BusTypeRepo busTypeRepo;
	private final BusRouteRepo busRouteRepo;
	private final BusRepo busRepo;

	@GetMapping
	public String list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size,
			@RequestParam(required = false) String keyword, @RequestParam(required = false) String category,
			ModelMap model) {

		page = Math.max(page, 0);
		size = Math.max(1, Math.min(size, 100));

		PageResult<Bus> result = busService.getBuses(page, size, keyword, category);

		if (result.getTotalPage() > 0 && page >= result.getTotalPage()) {
			return "redirect:/admin/bus?page=" + (result.getTotalPage() - 1) + "&size=" + size;
		}

		model.put("buses", result.contents());

		// Total buses in the database (without search/filter)
		model.put("totalBuses", busRepo.count());

		// Search/filter result count
		model.put("totalResults", result.count());

		model.put("currentPage", result.page());
		model.put("pageSize", result.size());
		model.put("totalPages", result.getTotalPage());
		model.put("pageLinks", result.getPageLinks());

		model.put("keyword", keyword);
		model.put("selectedCategory", category);

		return "admin/bus/list";
	}

	@GetMapping("/create")
	public String create(ModelMap model) {

		model.put("form", new BusFormDTO());
		loadDropdownData(model);

		return "admin/bus/create";
	}

	@PostMapping("/create")
	public String save(@Valid @ModelAttribute("form") BusFormDTO form, BindingResult bindingResult, ModelMap model,
			RedirectAttributes redirectAttributes) {

		// Check validation errors first.
		if (bindingResult.hasErrors()) {
			loadDropdownData(model);
			return "admin/bus/create";
		}

		try {
			busService.createBus(form);
			redirectAttributes.addFlashAttribute("successMessage", "Bus created successfully!");
			return "redirect:/admin/bus";
		} catch (Exception e) {
			model.put("errorMessage", e.getMessage());
			loadDropdownData(model);
			return "admin/bus/create";
		}
	}

	private void loadDropdownData(ModelMap model) {
		model.put("busTypes", busTypeRepo.findAll());
		model.put("busRoutes", busRouteRepo.findAll());
	}

	@GetMapping("/edit/{busNo}")
	public String edit(@PathVariable String busNo, ModelMap model) {

		Bus bus = busService.findBusByBusNo(busNo);

		BusFormDTO form = new BusFormDTO();
		form.setBusNo(bus.getBusNo());
		form.setBusName(bus.getBusName());
		form.setBusTypeName(bus.getBusType().getTypeName());
		form.setCapacity(bus.getCapacity());
		form.setRouteId(bus.getRoute().getRouteId());

		model.put("form", form);
		loadDropdownData(model);

		return "admin/bus/edit";
	}

	@PostMapping("/edit/{busNo}")
	public String update(@PathVariable String busNo, @Valid @ModelAttribute("form") BusFormDTO form,
			BindingResult bindingResult, ModelMap model, RedirectAttributes redirectAttributes) {

		if (bindingResult.hasErrors()) {
			loadDropdownData(model);
			return "admin/bus/edit";
		}

		try {
			busService.updateBus(busNo, form);
			redirectAttributes.addFlashAttribute("successMessage", "Bus updated successfully!");
			return "redirect:/admin/bus";
		} catch (Exception e) {
			model.put("errorMessage", e.getMessage());
			loadDropdownData(model);
			return "admin/bus/edit";
		}
	}

	@PostMapping("/deactivate/{busNo}")
	public String deactivate(@PathVariable String busNo, RedirectAttributes redirectAttributes) {

		try {
			busService.deactivateBus(busNo);

			redirectAttributes.addFlashAttribute("successMessage", "Bus deactivated successfully!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/admin/bus";
	}

	@PostMapping("/activate/{busNo}")
	public String activate(@PathVariable String busNo, RedirectAttributes redirectAttributes) {

		try {
			busService.activateBus(busNo);

			redirectAttributes.addFlashAttribute("successMessage", "Bus activated successfully!");

		} catch (Exception e) {
			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
		}

		return "redirect:/admin/bus";
	}
}
