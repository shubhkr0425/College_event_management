package com.collegeevent.controller;

import com.collegeevent.model.User;
import com.collegeevent.service.UserService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthController {
    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        Model model) {
        try {
            User user = userService.login(email, password);
            if (user != null) {
                session.setAttribute("loggedInUser", user);
                session.setAttribute("userRole", user.getRole());

                if ("TEACHER".equalsIgnoreCase(user.getRole())) {
                    return "redirect:/addEvent";
                } else {
                    return "redirect:/viewEvents";
                }
            } else {
                model.addAttribute("error", "Invalid email or password!");
                return "login";
            }
        } catch (Exception e) {
            model.addAttribute("error", "Login failed: " + e.getMessage());
            return "login";
        }
    }

    @GetMapping("/signup")
    public String signupPage() {
        return "signup";
    }

    @PostMapping("/signup")
    public String signup(@RequestParam String name,
                         @RequestParam String email,
                         @RequestParam String password,
                         @RequestParam String role,
                         Model model) {
        try {
            User newUser = new User(name, email, password, role.toUpperCase());
            userService.register(newUser);
            model.addAttribute("success", "Account created successfully! Please login.");
            return "login";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            return "signup";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}