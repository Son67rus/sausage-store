package com.yandex.practicum.devops.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

import java.time.LocalDateTime;
import java.util.Objects;

@Document(collection = "reports")  // явно указываем коллекцию
public class Report {

    @Id
    private String id;                 // MongoDB-идентификатор (автогенерируемый)
    private String content;            // текст отчёта
    private LocalDateTime timestamp;   // дата/время генерации

    // Конструктор по умолчанию — обязателен для Spring Data
    public Report() {}

    // ✅ Конструктор, который вызывается в ReportService: new Report(content)
    public Report(String content) {
        this.content = content;
        this.timestamp = LocalDateTime.now();
    }

    // Getters & Setters
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public LocalDateTime getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(LocalDateTime timestamp) {
        this.timestamp = timestamp;
    }

    // equals & hashCode — по содержимому и времени (id игнорируем при сравнении отчётов)
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Report report = (Report) o;
        return Objects.equals(content, report.content) &&
               Objects.equals(timestamp, report.timestamp);
    }

    @Override
    public int hashCode() {
        return Objects.hash(content, timestamp);
    }

    @Override
    public String toString() {
        return "Report{" +
                "id='" + id + '\'' +
                ", content='" + content + '\'' +
                ", timestamp=" + timestamp +
                '}';
    }
}