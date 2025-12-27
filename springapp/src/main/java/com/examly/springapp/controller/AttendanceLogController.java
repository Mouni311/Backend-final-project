package com.examly.springapp.controller;

import com.examly.springapp.model.AttendanceLog;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/attendancelogs")
public class AttendanceLogController {

    private final Map<Long, AttendanceLog> logs = new HashMap<>();
    private long idCounter = 1;

    @PostMapping
    public ResponseEntity<AttendanceLog> add(@RequestBody AttendanceLog log) {
        log.setId(idCounter++);
        logs.put(log.getId(), log);
        return new ResponseEntity<>(log, HttpStatus.CREATED); 
    }

    @PutMapping("/{id}")
    public AttendanceLog update(@PathVariable Long id, @RequestBody AttendanceLog log) {
        log.setId(id);
        logs.put(id, log);
        return log;
    }

    @GetMapping
    public Collection<AttendanceLog> getAll() {
        return logs.values();
    }
}

