package com.tst.swiftbus.expressbusbooking;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.support.SpringBootServletInitializer;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableJpaAuditing(auditorAwareRef = "auditorAwareImpl")
@EnableScheduling
public class ExpressbusbookingApplication extends SpringBootServletInitializer {

	public static void main(String[] args) {
		SpringApplication.run(ExpressbusbookingApplication.class, args);
	}

}