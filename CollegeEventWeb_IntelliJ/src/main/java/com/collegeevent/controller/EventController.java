package com.collegeevent.controller;

import com.collegeevent.model.Event;
import com.collegeevent.model.User;
import com.collegeevent.service.EventService;
import com.collegeevent.service.EventRegistrationService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class EventController {

    @Autowired
    private EventService eventService;

    @Autowired
    private EventRegistrationService registrationService;

    @GetMapping("/viewEvents")
    public String viewEvents(Model model, HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        User user = (User) session.getAttribute("loggedInUser");
        List<Event> events = eventService.getAllEvents();

        // Add registration info for each event
        for (Event event : events) {
            int count = registrationService.getRegistrationCountForEvent(event);
            event.setRegistrationCount(count);

            if ("STUDENT".equalsIgnoreCase(user.getRole())) {
                boolean isRegistered = registrationService.isStudentRegistered(event, user);
                model.addAttribute("registered_" + event.getId(), isRegistered);
            }
        }

        model.addAttribute("events", events);
        model.addAttribute("userRole", session.getAttribute("userRole"));
        return "viewEvents";
    }

    @GetMapping("/addEvent")
    public String addEventPage(HttpSession session, Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"TEACHER".equalsIgnoreCase(userRole)) {
            model.addAttribute("error", "Only teachers can add events!");
            return "redirect:/viewEvents";
        }

        return "addEvent";
    }

    @PostMapping("/addEvent")
    public String addEvent(@RequestParam String name,
                           @RequestParam String date,
                           @RequestParam String location,
                           @RequestParam String description,
                           HttpSession session,
                           Model model) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        try {
            Event event = new Event(name, date, location, description);
            eventService.saveEvent(event);
            model.addAttribute("message", "Event added successfully!");
            return "redirect:/viewEvents";
        } catch (Exception e) {
            model.addAttribute("error", "Failed to add event: " + e.getMessage());
            return "addEvent";
        }
    }

    @PostMapping("/deleteEvent")
    public String deleteEvent(@RequestParam Long eventId, HttpSession session) {
        if (session.getAttribute("loggedInUser") == null) {
            return "redirect:/login";
        }

        String userRole = (String) session.getAttribute("userRole");
        if (!"TEACHER".equalsIgnoreCase(userRole)) {
            return "redirect:/viewEvents";
        }

        eventService.deleteEvent(eventId);
        return "redirect:/viewEvents";
    }
}