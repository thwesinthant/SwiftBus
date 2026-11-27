
package com.tst.swiftbus.expressbusbooking.controller.admin;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.tst.swiftbus.expressbusbooking.controller.dto.RouteFormDTO;
import com.tst.swiftbus.expressbusbooking.model.PageResult;
import com.tst.swiftbus.expressbusbooking.model.entity.BusRoute;
import com.tst.swiftbus.expressbusbooking.model.repo.BusRouteRepo;
import com.tst.swiftbus.expressbusbooking.service.RouteService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor
@RequestMapping("/admin/route")
public class AdminRouteController {

	private final RouteService routeService;
	private final BusRouteRepo busRouteRepo;

	@GetMapping
	public String list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size,
			@RequestParam(required = false) String keyword, ModelMap model) {

		page = Math.max(page, 0);
		size = Math.max(1, Math.min(size, 100));

		PageResult<BusRoute> result = routeService.getRoutes(page, size, keyword);

		if (result.getTotalPage() > 0 && page >= result.getTotalPage()) {
			return "redirect:/admin/route?page=" + (result.getTotalPage() - 1) + "&size=" + size + "&keyword="
					+ (keyword == null ? "" : keyword);
		}

		model.put("routes", result.contents());
		model.put("totalRoutes", busRouteRepo.count());
		model.put("totalResults", result.count());

		model.put("currentPage", result.page());
		model.put("pageSize", result.size());
		model.put("totalPages", result.getTotalPage());
		model.put("pageLinks", result.getPageLinks());

		model.put("keyword", keyword);

		return "admin/route/list";
	}

	@GetMapping("/create")
	public String createForm(ModelMap model) {

		model.put("form", new RouteFormDTO());

		return "admin/route/create";
	}

	@PostMapping("/create")
	public String create(@Validated @ModelAttribute("form") RouteFormDTO form, BindingResult result,
			RedirectAttributes redirectAttributes, ModelMap model) {

		if (result.hasErrors()) {
			return "admin/route/create";
		}

		try {
			routeService.createRoute(form);
		} catch (IllegalArgumentException e) {
			model.put("errors", e.getMessage());
			return "admin/route/create";
		}

		redirectAttributes.addFlashAttribute("successMessage", "Route created successfully!");

		return "redirect:/admin/route";
	}

	@GetMapping("/edit/{routeId}")
	public String editForm(@PathVariable Integer routeId, ModelMap model) {

		BusRoute route = routeService.getRouteById(routeId);

		RouteFormDTO form = new RouteFormDTO();
		form.setStartLocation(route.getStartLocation());
		form.setEndLocation(route.getEndLocation());
		form.setDistance(route.getDistance());

		model.put("form", form);
		model.put("routeId", routeId);

		return "admin/route/edit";
	}

	@PostMapping("/edit/{routeId}")
	public String update(@PathVariable Integer routeId, @Validated @ModelAttribute("form") RouteFormDTO form,
			BindingResult result, RedirectAttributes redirectAttributes, ModelMap model) {

		if (result.hasErrors()) {
			model.put("routeId", routeId);
			return "admin/route/edit";
		}

		try {
			routeService.updateRoute(routeId, form);
		} catch (IllegalArgumentException e) {
			model.put("routeId", routeId);
			model.put("errors", e.getMessage());
			return "admin/route/edit";
		}

		redirectAttributes.addFlashAttribute("successMessage", "Route updated successfully!");

		return "redirect:/admin/route";
	}

	@PostMapping("/delete/{routeId}")
	public String delete(@PathVariable Integer routeId, RedirectAttributes redirectAttributes) {

		try {
			routeService.deleteRoute(routeId);

			redirectAttributes.addFlashAttribute("successMessage", "Route deleted successfully!");

		} catch (IllegalArgumentException e) {

			redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());

		} catch (org.springframework.dao.DataIntegrityViolationException e) {

			redirectAttributes.addFlashAttribute("errorMessage",
					"Cannot delete this route because it is being used by another record.");
		}

		return "redirect:/admin/route";
	}

}
