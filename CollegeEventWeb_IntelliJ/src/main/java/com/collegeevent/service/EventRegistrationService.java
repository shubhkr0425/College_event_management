package com.collegeevent.service;

import com.collegeevent.model.Event;
import com.collegeevent.model.EventRegistration;
import com.collegeevent.model.User;
import com.collegeevent.repository.EventRegistrationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class EventRegistrationService {

    @Autowired
    private EventRegistrationRepository registrationRepository;

    public EventRegistration registerForEvent(Event event, User student, String department,
                                              String year, String phone, String skills, String expectations) {
        // Check if already registered
        if (registrationRepository.existsByEventAndStudent(event, student)) {
            throw new RuntimeException("You are already registered for this event!");
        }

        EventRegistration registration = new EventRegistration(event, student, department, year, phone, skills, expectations);
        return registrationRepository.save(registration);
    }

    public List<EventRegistration> getRegistrationsByEvent(Event event) {
        return registrationRepository.findByEvent(event);
    }

    public List<EventRegistration> getRegistrationsByStudent(User student) {
        return registrationRepository.findByStudent(student);
    }

    public Optional<EventRegistration> getRegistrationById(Long id) {
        return registrationRepository.findById(id);
    }

    public EventRegistration updateRegistration(EventRegistration registration) {
        return registrationRepository.save(registration);
    }

    public void deleteRegistration(Long id) {
        registrationRepository.deleteById(id);
    }

    public int getRegistrationCountForEvent(Event event) {
        return registrationRepository.countByEvent(event);
    }

    public boolean isStudentRegistered(Event event, User student) {
        return registrationRepository.existsByEventAndStudent(event, student);
    }
}