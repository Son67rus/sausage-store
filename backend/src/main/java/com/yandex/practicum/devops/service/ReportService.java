// src/main/java/com/yandex/practicum/devops/service/ReportService.java
package com.yandex.practicum.devops.service;

import com.yandex.practicum.devops.model.Report;
import com.yandex.practicum.devops.repository.ReportRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

@Service
public class ReportService {

    private final ReportRepository reportRepository;
    private final Logger reporter = LoggerFactory.getLogger("ReportGenerator");
    private final Logger logger = LoggerFactory.getLogger(ReportService.class);

    public ReportService(ReportRepository reportRepository) {
        this.reportRepository = reportRepository;
    }

    @Scheduled(fixedDelay = 300_000) // ← 5 минут
    public void generateAndSaveReport() {
        logger.info("Generate report");

        String report = """
                VERY IMPORTANT REPORT START
                ___________________________
                >>>>>>>>>>> 42 <<<<<<<<<<<<
                ___________________________
                VERY IMPORTANT REPORT END
                """;

        // Логируем, как раньше
        for (String line : report.split("\n")) {
            if (!line.trim().isEmpty()) {
                reporter.info(line);
            }
        }

        // Сохраняем в MongoDB
        reportRepository.save(new Report(report));
    }
}