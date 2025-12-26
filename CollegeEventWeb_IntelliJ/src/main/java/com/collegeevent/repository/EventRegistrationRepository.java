package com.collegeevent.repository;

import com.collegeevent.model.Event;
import com.collegeevent.model.EventRegistration;
import com.collegeevent.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface EventRegistrationRepository extends JpaRepository<EventRegistration, Long> {
    List<EventRegistration> findByEvent(Event event);
    List<EventRegistration> findByStudent(User student);
    Optional<EventRegistration> findByEventAndStudent(Event event, User student);
    boolean existsByEventAndStudent(Event event, User student);
    int countByEvent(Event event);
}