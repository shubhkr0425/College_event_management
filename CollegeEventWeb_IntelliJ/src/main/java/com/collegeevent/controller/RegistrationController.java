package com.collegeevent.controller;

import com.collegeevent.model.Event;
import com.collegeevent.model.EventRegistration;
import com.collegeevent.model.User;
import com.collegeevent.service.EventRegistrationService;
import com.collegeevent.service.EventService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
public class RegistrationController {

    @Autowired
    private EventRegistrationService registrationService;

    @Autowired
    private EventService eventService;

    // Show registration form
    @GetMapping("/registerEvent/{eventId}")
    public String showRegistrationForm(@PathVariable Long eventId, HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User student = (User) session.getAttribute("loggedInUser");
        Event event = eventService.getEventById(eventId);

        if (event == null) {
            model.addAttribute("error", "Event not found!");
            return "redirect:/viewEvents";
        }

        // Check if already registered
        if (registrationService.isStudentRegistered(event, student)) {
            model.addAttribute("error", "You are already registered for this event!");
            return "redirect:/viewEvents";
        }

        model.addAttribute("event", event);
        model.addAttribute("student", student);
        return "eventRegistration";
    }

    // Process registration form
    @PostMapping("/registerEvent/{eventId}")
    public String processRegistration(@PathVariable Long eventId,
                                      @RequestParam String department,
                                      @RequestParam String year,
                                      @RequestParam String phone,
                                      @RequestParam String skills,
                                      @RequestParam String expectations,
                                      HttpSession session,
                                      Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User student = (User) session.getAttribute("loggedInUser");
        Event event = eventService.getEventById(eventId);

        try {
            registrationService.registerForEvent(event, student, department, year, phone, skills, expectations);
            model.addAttribute("success", "Successfully registered for " + event.getName() + "!");
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("event", event);
            return "eventRegistration";
        }

        return "redirect:/viewEvents";
    }

    // View all registrations for an event (Teachers only)
    @GetMapping("/viewRegistrations/{eventId}")
    public String viewRegistrations(@PathVariable Long eventId, HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if (!"TEACHER".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("error", "Only teachers can view registrations!");
            return "redirect:/viewEvents";
        }

        Event event = eventService.getEventById(eventId);
        if (event == null) {
            model.addAttribute("error", "Event not found!");
            return "redirect:/viewEvents";
        }

        List<EventRegistration> registrations = registrationService.getRegistrationsByEvent(event);

        model.addAttribute("event", event);
        model.addAttribute("registrations", registrations);
        model.addAttribute("registrationCount", registrations.size());

        return "viewRegistrations";
    }

    // Edit registration form (Teachers only)
    @GetMapping("/editRegistration/{registrationId}")
    public String editRegistrationForm(@PathVariable Long registrationId, HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if (!"TEACHER".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("error", "Only teachers can edit registrations!");
            return "redirect:/viewEvents";
        }

        Optional<EventRegistration> registration = registrationService.getRegistrationById(registrationId);
        if (registration.isPresent()) {
            model.addAttribute("registration", registration.get());
            return "editRegistration";
        } else {
            model.addAttribute("error", "Registration not found!");
            return "redirect:/viewEvents";
        }
    }

    // Update registration
    @PostMapping("/updateRegistration/{registrationId}")
    public String updateRegistration(@PathVariable Long registrationId,
                                     @RequestParam String department,
                                     @RequestParam String year,
                                     @RequestParam String phone,
                                     @RequestParam String skills,
                                     @RequestParam String expectations,
                                     HttpSession session,
                                     Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if (!"TEACHER".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("error", "Only teachers can edit registrations!");
            return "redirect:/viewEvents";
        }

        Optional<EventRegistration> registrationOpt = registrationService.getRegistrationById(registrationId);
        if (registrationOpt.isPresent()) {
            EventRegistration registration = registrationOpt.get();
            registration.setDepartment(department);
            registration.setYear(year);
            registration.setPhone(phone);
            registration.setSkills(skills);
            registration.setExpectations(expectations);

            registrationService.updateRegistration(registration);
            model.addAttribute("success", "Registration updated successfully!");

            return "redirect:/viewRegistrations/" + registration.getEvent().getId();
        } else {
            model.addAttribute("error", "Registration not found!");
            return "redirect:/viewEvents";
        }
    }

    // Delete registration
    @PostMapping("/deleteRegistration/{registrationId}")
    public String deleteRegistration(@PathVariable Long registrationId, HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        if (!"TEACHER".equalsIgnoreCase(user.getRole())) {
            model.addAttribute("error", "Only teachers can delete registrations!");
            return "redirect:/viewEvents";
        }

        Optional<EventRegistration> registration = registrationService.getRegistrationById(registrationId);
        if (registration.isPresent()) {
            Long eventId = registration.get().getEvent().getId();
            registrationService.deleteRegistration(registrationId);
            model.addAttribute("success", "Registration deleted successfully!");
            return "redirect:/viewRegistrations/" + eventId;
        } else {
            model.addAttribute("error", "Registration not found!");
            return "redirect:/viewEvents";
        }
    }
}