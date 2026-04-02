package com.skillpath.repository;

import com.skillpath.entity.Otp;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface OtpRepository extends JpaRepository<Otp, String> {

    List<Otp> findByEmailAndVerifiedFalse(String email);

    Optional<Otp> findByEmailAndOtpCodeAndVerifiedFalse(String email, String otpCode);
}

