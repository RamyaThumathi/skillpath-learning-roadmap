package com.skillpath.service;

import com.skillpath.entity.Otp;
import com.skillpath.repository.OtpRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Optional;
import java.util.Random;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class OtpService {

    private final OtpRepository otpRepository;
    private final EmailService emailService;

    @Value("${otp.expiration:300000}") // 5 minutes
    private long otpExpiration;

    @Value("${otp.length:6}")
    private int otpLength;

    @Transactional
    public void sendOtp(String email, String phone) {

        String otpCode = generateOtp();

        // Invalidate previous OTPs
        otpRepository.findByEmailAndVerifiedFalse(email)
                .forEach(old -> {
                    old.setVerified(true);
                    otpRepository.save(old);
                });

        Otp otp = new Otp();
        otp.setId(UUID.randomUUID().toString());
        otp.setEmail(email);
        otp.setOtpCode(otpCode);
        otp.setExpiresAt(LocalDateTime.now().plusSeconds(otpExpiration / 1000));
        otp.setVerified(false);
        otp.setCreatedAt(LocalDateTime.now());

        otpRepository.save(otp);

        emailService.sendOtpEmail(email, otpCode);
    }

    public Otp verifyOtp(String email, String otpCode) {

        Optional<Otp> otpOptional = otpRepository.findByEmailAndOtpCodeAndVerifiedFalse(email, otpCode);

        if (otpOptional.isEmpty()) {
            throw new RuntimeException("Invalid OTP");
        }

        Otp otp = otpOptional.get();

        if (otp.getExpiresAt().isBefore(LocalDateTime.now())) {
            throw new RuntimeException("OTP expired");
        }

        return otp;
    }

    @Transactional
    public void resendOtp(String email) {
        sendOtp(email, null);
    }

    private String generateOtp() {
        Random random = new Random();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < otpLength; i++)
            sb.append(random.nextInt(10));
        return sb.toString();
    }
}

