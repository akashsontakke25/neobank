package com.neobank.backend.web;

import com.neobank.backend.user.User;
import com.neobank.backend.user.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.security.Principal;

@Controller
@RequiredArgsConstructor
public class DashboardController {

    private final UserRepository userRepository;

    @GetMapping("/customer/dashboard")
    public String customerDashboard(Principal principal, Model model) {
        model.addAttribute("user", loadUser(principal));
        return "customer/dashboard";
    }

    @GetMapping("/employee/dashboard")
    public String employeeDashboard(Principal principal, Model model) {
        model.addAttribute("user", loadUser(principal));
        return "employee/dashboard";
    }

    private User loadUser(Principal principal) {
        return userRepository.findByEmail(principal.getName()).orElseThrow();
    }
}