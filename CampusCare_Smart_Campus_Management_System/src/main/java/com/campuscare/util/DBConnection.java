package com.campuscare.util;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Central database configuration.
 * Environment variables can override the local development defaults.
 */
public final class DBConnection {
    private static final String URL = env("CAMPUSCARE_DB_URL",
            "jdbc:mysql://localhost:3306/campuscare?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8");
    private static final String USER = env("CAMPUSCARE_DB_USER", "root");
    private static final String PASSWORD = env("CAMPUSCARE_DB_PASSWORD", "root");

    private DBConnection() {}

    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        return value == null || value.isBlank() ? fallback : value;
    }

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
