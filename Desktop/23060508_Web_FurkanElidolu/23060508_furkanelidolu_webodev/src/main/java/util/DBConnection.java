package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection Sınıfı
 * Bu sınıf, Java uygulamamız ile MySQL veritabanımız arasındaki köprüyü kurar.
 * Singleton tasarım desenine benzer bir yapıyla, veritabanına her ihtiyaç
 * duyduğumuzda
 * yeni bir bağlantı oluşturmak yerine, bağlantıyı merkezi olarak buradan
 * alırız.
 */
public class DBConnection {
    // MySQL veritabanına bağlanmak için gerekli olan URL adresi.
    // 'ecommerce_mvc' bağlanacağımız veritabanının adıdır.
    // useSSL=false ve serverTimezone ayarları olası güvenlik ve saat dilimi
    // hatalarını önler.
    private static final String URL = "jdbc:mysql://localhost:3306/ecommerce_mvc?useSSL=false&serverTimezone=Europe/Istanbul&allowPublicKeyRetrieval=true";

    // Veritabanı kullanıcı adı (XAMPP'ta varsayılan olarak 'root'tur)
    private static final String USER = "root";

    // Veritabanı şifresi (XAMPP'ta varsayılan olarak boştur)
    private static final String PASSWORD = "";

    // Aktif veritabanı bağlantısını hafızada tutacağımız değişken
    private static Connection connection = null;

    /**
     * Veritabanı bağlantısını döndürür. Eğer bağlantı yoksa veya kapalıysa yeni
     * bağlantı oluşturur.
     * DAO sınıfları SQL sorgusu çalıştıracağı zaman hep bu metodu çağırır.
     */
    public static Connection getConnection() {
        try {
            // Bağlantı nesnesi daha önce hiç oluşturulmamışsa VEYA herhangi bir sebeple
            // kapatılmışsa:
            if (connection == null || connection.isClosed()) {
                // MySQL JDBC Sürücüsünü (Driver) projeye dahil edip hafızaya yüklüyoruz.
                Class.forName("com.mysql.cj.jdbc.Driver");

                // Belirttiğimiz URL, kullanıcı adı ve şifre ile veritabanına bağlanıyoruz.
                connection = DriverManager.getConnection(URL, USER, PASSWORD);
                System.out.println("Veritabanı bağlantısı başarılı: ecommerce_mvc");
            }
        } catch (ClassNotFoundException e) {
            // Eğer pom.xml'de MySQL bağımlılığı eksikse bu hata fırlatılır.
            System.err.println("MySQL JDBC Driver bulunamadı. Lütfen kütüphaneyi eklediğinizden emin olun.");
            e.printStackTrace();
        } catch (SQLException e) {
            // Veritabanı kapalıysa veya şifre/URL yanlışsa bu hata fırlatılır.
            System.err.println("Veritabanı bağlantı hatası!");
            e.printStackTrace();
        }

        // Açılan veya halihazırda açık olan bağlantıyı geri döndür.
        return connection;
    }

    /**
     * Açık olan veritabanı bağlantısını güvenli bir şekilde kapatır.
     * Uygulama durdurulurken veya kaynakları serbest bırakmak istediğimizde
     * kullanılır.
     */
    public static void closeConnection() {
        try {
            // Eğer bağlantı varsa ve henüz kapatılmamışsa
            if (connection != null && !connection.isClosed()) {
                connection.close(); // Bağlantıyı kapat
                System.out.println("Veritabanı bağlantısı kapatıldı.");
            }
        } catch (SQLException e) {
            System.err.println("Bağlantı kapatma sırasında hata oluştu!");
            e.printStackTrace();
        }
    }
}
