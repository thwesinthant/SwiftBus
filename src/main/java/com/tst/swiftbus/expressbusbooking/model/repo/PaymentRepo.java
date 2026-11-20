package com.tst.swiftbus.expressbusbooking.model.repo;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Repository;

import com.tst.swiftbus.expressbusbooking.model.BaseRepository;
import com.tst.swiftbus.expressbusbooking.model.entity.Payment;
import com.tst.swiftbus.expressbusbooking.model.entity.consts.PaymentStatus;

@Repository
public interface PaymentRepo extends BaseRepository<Payment, Long> {

	Optional<Payment> findByTransactionReference(String transactionReference);

	List<Payment> findAllByBooking_IdAndStatusOrderByPaidAtDesc(Long bookingId, PaymentStatus status);

	Optional<Payment> findFirstByBooking_IdAndBooking_Member_IdAndStatusOrderByPaidAtDesc(Long bookingId, Long memberId,
			PaymentStatus status);

}