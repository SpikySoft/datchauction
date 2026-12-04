package by.students.grsu.config;

import org.springframework.jdbc.datasource.DriverManagerDataSource;

import javax.sql.DataSource;

final class DataSources {
    private DataSources() {
    }

    static DataSource mysql() {
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        dataSource.setUrl(env("JDBC_URL", "jdbc:mysql://localhost/dutchAuction"));
        dataSource.setUsername(env("JDBC_USER", "defaultDao"));
        dataSource.setPassword(env("JDBC_PASSWORD", "1111"));
        return dataSource;
    }

    private static String env(String key, String fallback) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            return fallback;
        }
        return value;
    }
}
