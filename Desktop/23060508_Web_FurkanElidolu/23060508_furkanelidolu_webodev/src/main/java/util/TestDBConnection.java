package util;

import java.sql.Connection;

public class TestDBConnection {
    public static void main(String[] args) {
        Connection conn = null;

        try {
            conn = DBConnection.getConnection();

            if (conn != null && !conn.isClosed()) {
                System.out.println("Veritabanı bağlantısı başarılı!");
            } else {
                System.out.println("Bağlantı başarısız!");
            }

        } catch (Exception e) {
            System.out.println("Hata oluştu:");
            e.printStackTrace();

        } finally {
            try {
                if (conn != null && !conn.isClosed()) {
                    conn.close();
                    System.out.println("Bağlantı kapatıldı.");
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}