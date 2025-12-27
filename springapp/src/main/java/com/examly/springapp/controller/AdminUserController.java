package com.examly.springapp.controller;

import com.examly.springapp.model.AdminUser;
import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/admin")
public class AdminUserController {

    private final Map<Long, AdminUser> store = new HashMap<>();
    private long idCounter = 1;

    @PostMapping("/create")
    public AdminUser create(@RequestBody AdminUser admin) {
        admin.setId(idCounter++);
        store.put(admin.getId(), admin);
        return admin;
    }

    @GetMapping("/{id}")
    public AdminUser getById(@PathVariable Long id) {
        return store.get(id);
    }

    @PutMapping("/{id}")
    public AdminUser update(@PathVariable Long id, @RequestBody AdminUser admin) {
        admin.setId(id);
        store.put(id, admin);
        return admin;
    }

    @GetMapping
    public Collection<AdminUser> getAll() {
        return store.values();
    }
}

