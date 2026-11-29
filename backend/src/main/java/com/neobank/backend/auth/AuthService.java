package com.neobank.backend.auth;

import com.neobank.backend.common.DuplicateResourceException;
import com.neobank.backend.user.Role;
import com.neobank.backend.user.User;
import com.neobank.backend.user.UserRepository;
import com.neobank.backend.user.UserStatus;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    @Transactional
    public User register(String fullName, String email, String phone, String rawPassword) {
        String normalizedEmail = email.trim().toLowerCase();
        String normalizedPhone = phone.trim();

        if (userRepository.existsByEmail(normalizedEmail)) {
            throw new DuplicateResourceException("email", "Email is already registered");
        }
        if (userRepository.existsByPhone(normalizedPhone)) {
            throw new DuplicateResourceException("phone", "Phone number is already registered");
        }

        User user = User.builder()
                .fullName(fullName.trim())
                .email(normalizedEmail)
                .phone(normalizedPhone)
                .passwordHash(passwordEncoder.encode(rawPassword))
                .role(Role.CUSTOMER)          // public sign-up can only create customers
                .status(UserStatus.ACTIVE)
                .build();

        return userRepository.save(user);
    }
}