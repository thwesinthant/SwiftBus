
package com.tst.swiftbus.expressbusbooking.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ViewControllerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebApplicationConfig implements WebMvcConfigurer {

	@Override
	public void addViewControllers(ViewControllerRegistry registry) {

		// Redirect root to /signin
		registry.addRedirectViewController("/", "/signin");

		// Login page
		registry.addViewController("/signin").setViewName("anonymous/signin");

		// Admin dashboard
		registry.addViewController("/admin/home").setViewName("admin/home");

		// Member home
		registry.addViewController("/member/home").setViewName("member/home");
	}

}
