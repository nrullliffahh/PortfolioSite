import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

public class CertificateMigration {
    private static String required(String name) {
        String value = System.getenv(name);
        if (value == null || value.trim().isEmpty()) {
            throw new IllegalStateException(name + " is required");
        }
        return value;
    }

    private static boolean empty(Connection connection, String table) throws Exception {
        try (Statement statement = connection.createStatement();
             ResultSet result = statement.executeQuery("SELECT COUNT(*) FROM " + table)) {
            result.next();
            return result.getLong(1) == 0;
        }
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 1) {
            throw new IllegalArgumentException("Provide the local certificate files directory");
        }
        File directory = new File(args[0]).getCanonicalFile();
        if (!directory.isDirectory()) {
            throw new IOException("Certificate files directory does not exist");
        }
        String host = required("PORTFOLIO_DB_HOST");
        if (!host.matches("[A-Za-z0-9.-]+")) {
            throw new IllegalArgumentException("PORTFOLIO_DB_HOST must be a hostname only");
        }
        String url = "jdbc:mysql://" + host + ":4000/portfolio_site?sslMode=VERIFY_IDENTITY&connectTimeout=10000&socketTimeout=30000";
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection source = DriverManager.getConnection(
                 "jdbc:mysql://127.0.0.1:3306/portfolio_site?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "");
             Connection target = DriverManager.getConnection(url, required("PORTFOLIO_DB_USER"), required("PORTFOLIO_DB_PASSWORD"))) {
            try (Statement statement = target.createStatement()) {
                statement.executeUpdate("CREATE TABLE IF NOT EXISTS certificate_admin (id TINYINT UNSIGNED NOT NULL PRIMARY KEY, password_salt VARBINARY(16) NOT NULL, password_hash VARBINARY(32) NOT NULL, password_iterations INT UNSIGNED NOT NULL, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP)");
                statement.executeUpdate("CREATE TABLE IF NOT EXISTS certificates (id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, title VARCHAR(180) NOT NULL, category VARCHAR(40) NOT NULL, level VARCHAR(80) NOT NULL DEFAULT '', year_label VARCHAR(40) NOT NULL, sort_year SMALLINT UNSIGNED NOT NULL, issuer VARCHAR(160) NOT NULL DEFAULT '', description VARCHAR(1000) NOT NULL, storage_name VARCHAR(80) NOT NULL, file_type VARCHAR(32) NOT NULL, created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, file_content LONGBLOB NOT NULL, KEY idx_certificates_sort (sort_year, created_at))");
            }
            if (!empty(target, "certificates") || !empty(target, "certificate_admin")) {
                throw new IllegalStateException("Target tables must be empty; no data was copied");
            }
            source.setAutoCommit(false);
            source.setReadOnly(true);
            target.setAutoCommit(false);
            try {
                try (Statement query = source.createStatement();
                     ResultSet rows = query.executeQuery("SELECT id,password_salt,password_hash,password_iterations,created_at FROM certificate_admin");
                     PreparedStatement insert = target.prepareStatement("INSERT INTO certificate_admin(id,password_salt,password_hash,password_iterations,created_at) VALUES(?,?,?,?,?)")) {
                    if (!rows.next()) {
                        throw new IllegalStateException("Local certificate administrator is missing");
                    }
                    if (rows.getLong(1) != 1) {
                        throw new IllegalStateException("Local administrator ID must be 1");
                    }
                    insert.setLong(1, rows.getLong(1));
                    insert.setBytes(2, rows.getBytes(2));
                    insert.setBytes(3, rows.getBytes(3));
                    insert.setInt(4, rows.getInt(4));
                    insert.setTimestamp(5, rows.getTimestamp(5));
                    insert.executeUpdate();
                    if (rows.next()) {
                        throw new IllegalStateException("Unexpected multiple local administrators");
                    }
                }
                int count = 0;
                try (Statement query = source.createStatement();
                     ResultSet rows = query.executeQuery("SELECT id,title,category,level,year_label,sort_year,issuer,description,storage_name,file_type,created_at FROM certificates");
                     PreparedStatement insert = target.prepareStatement("INSERT INTO certificates(id,title,category,level,year_label,sort_year,issuer,description,storage_name,file_type,created_at,file_content) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)")) {
                    while (rows.next()) {
                        String name = rows.getString("storage_name");
                        if (name == null || !name.matches("[A-Za-z0-9.-]+")) {
                            throw new IOException("Invalid certificate filename");
                        }
                        File file = new File(directory, name).getCanonicalFile();
                        if (!directory.equals(file.getParentFile()) || !file.isFile()) {
                            throw new IOException("A certificate file is missing or outside the upload directory");
                        }
                        insert.setLong(1, rows.getLong("id"));
                        insert.setString(2, rows.getString("title"));
                        insert.setString(3, rows.getString("category"));
                        insert.setString(4, rows.getString("level"));
                        insert.setString(5, rows.getString("year_label"));
                        insert.setInt(6, rows.getInt("sort_year"));
                        insert.setString(7, rows.getString("issuer"));
                        insert.setString(8, rows.getString("description"));
                        insert.setString(9, name);
                        insert.setString(10, rows.getString("file_type"));
                        insert.setTimestamp(11, rows.getTimestamp("created_at"));
                        try (InputStream input = new FileInputStream(file)) {
                            insert.setBinaryStream(12, input, file.length());
                            insert.executeUpdate();
                        }
                        count++;
                    }
                }
                target.commit();
                System.out.println("Migrated " + count + " certificates and the administrator.");
            } catch (Exception e) {
                target.rollback();
                throw e;
            }
        }
    }
}
