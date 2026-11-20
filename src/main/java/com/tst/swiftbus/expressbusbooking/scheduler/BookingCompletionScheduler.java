package com.tst.swiftbus.expressbusbooking.scheduler;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import com.tst.swiftbus.expressbusbooking.service.BookingService;

@Component
public class BookingCompletionScheduler {

	private static final Logger log = LoggerFactory.getLogger(BookingCompletionScheduler.class);

	private final BookingService bookingService;

	public BookingCompletionScheduler(BookingService bookingService) {
		this.bookingService = bookingService;
	}

	@Scheduled(fixedDelay = 300000)
	public void completeArrivedBookings() {

		int completedCount = bookingService.completeArrivedBookings();

		if (completedCount > 0) {
			log.info("{} bookings have been marked as COMPLETED.", completedCount);
		}
	}
}