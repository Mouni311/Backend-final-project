package com.examly.springapp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class LoginController {

    @GetMapping("/Login")
    public String loginPage() {
        return "login"; 
    }

    @PostMapping("/Login")
    public String login() {
        // For now, just redirect to employees or something
        return "redirect:/employees";
    }
}
