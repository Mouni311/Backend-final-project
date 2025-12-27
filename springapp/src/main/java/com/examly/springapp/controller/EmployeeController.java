package com.examly.springapp.controller;

import com.examly.springapp.model.Employee;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/employees")
public class EmployeeController {

    private final Map<Long, Employee> employees = new HashMap<>();
    private long idCounter = 1;

    @PostMapping
    public Employee add(@RequestBody Employee e) {
        e.setId(idCounter++);
        employees.put(e.getId(), e);
        return e;
    }

    @GetMapping("/{id}")
    public Employee get(@PathVariable Long id) {
        return employees.get(id);
    }

    @PutMapping("/{id}")
    public Employee update(@PathVariable Long id, @RequestBody Employee e) {
        e.setId(id);
        employees.put(id, e);
        return e;
    }

    @GetMapping
    public Collection<Employee> getAll() {
        return employees.values();
    }
}

