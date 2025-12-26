package com.collegeevent.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") != null) {
            model.addAttribute("userRole", session.getAttribute("userRole"));
        }
        return "index";
    }
}