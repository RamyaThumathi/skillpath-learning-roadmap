package com.skillpath.service;

import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    private final JavaMailSender mailSender;

    public EmailService(JavaMailSender mailSender) {
        this.mailSender = mailSender;
    }

    public void sendOtpEmail(String email, String otp) {

        System.out.println("========================================");
        System.out.println("OTP for " + email + ": " + otp);
        System.out.println("========================================");

        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setTo(email);
            message.setSubject("SkillPath - OTP Verification");
            message.setText("Your OTP is: " + otp + "\n\nValid for 5 minutes.");

            mailSender.send(message);

            System.out.println("Email sent successfully to " + email);

        } catch (Exception e) {
            System.err.println("Email sending failed. OTP printed above.");
        }
    }
}

