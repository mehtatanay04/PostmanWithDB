package com.java.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DbConnection {

static Connection connection;

public static Connection getConnection() {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        connection = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/aws?useSSL=false&serverTimezone=UTC",
            "root",
            "tanay@04"
        );

    } catch (Exception e) {
        System.out.println(e);
    }
    return connection;
}
}
