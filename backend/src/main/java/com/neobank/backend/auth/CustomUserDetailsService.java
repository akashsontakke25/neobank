package com.neobank.backend.auth;

import com.neobank.backend.user.User;
import com.neobank.backend.user.UserRepository;
import com.neobank.backend.user.UserStatus;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {

    private final UserRepository userRepository;

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
        User user = userRepository.findByEmail(email.trim().toLowerCase())
                .orElseThrow(() -> new UsernameNotFoundException("User not found"));

        return org.springframework.security.core.userdetails.User
                .withUsername(user.getEmail())
                .password(user.getPasswordHash())
                .roles(user.getRole().name())                       // becomes ROLE_CUSTOMER, etc.
                .disabled(user.getStatus() == UserStatus.DISABLED)
                .accountLocked(user.getStatus() == UserStatus.LOCKED)
                .build();
    }
}