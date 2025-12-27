package com.examly.springapp.controller;

import com.examly.springapp.model.DailyAttendanceSummary;
import org.springframework.data.domain.*;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/daily-summary")
public class DailyAttendanceSummaryController {

    private static final List<DailyAttendanceSummary> list = new ArrayList<>();

    @PostMapping("/create")
    public DailyAttendanceSummary create(@RequestBody DailyAttendanceSummary summary) {
        list.add(summary);
        return summary;
    }
    @SuppressWarnings("null")
    @GetMapping("/employee/{id}")
    public Page<DailyAttendanceSummary> getSummaryByEmployeeId(
        @PathVariable Long id,
        @RequestParam int page,
        @RequestParam int size) {

    Pageable pageable = PageRequest.of(page, size);

    int start = (int) pageable.getOffset();
    int end = Math.min(start + pageable.getPageSize(), list.size());

    List<DailyAttendanceSummary> pageContent =
            start <= end ? list.subList(start, end) : new ArrayList<>();

    return new PageImpl<>(pageContent, pageable, list.size());
}


    @GetMapping("/employee/code/{code}")
    public Page<DailyAttendanceSummary> getSummaryByEmployeeCodeAndDateRange(
            @PathVariable String code,
            @RequestParam String startDate,
            @RequestParam String endDate,
            @RequestParam int page,
            @RequestParam int size) {

        Pageable pageable = PageRequest.of(page, size);

        List<DailyAttendanceSummary> filtered = new ArrayList<>();

        for (DailyAttendanceSummary s : list) {
            if (s.getEmployeeCode() != null &&
                s.getEmployeeCode().equals(code)) {
                filtered.add(s);
            }
        }

        return new PageImpl<>(filtered, pageable, filtered.size());
    }
}

