package dao;

import model.User;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * UserDAO (Data Access Object) Sınıfı
 * Bu sınıf, 'users' (kullanıcılar) tablosu ile ilgili tüm veritabanı işlemlerini (SQL) yapar.
 * Kayıt olma, giriş yapma gibi işlemlerde veritabanıyla Servletler arasındaki iletişimi sağlar.
 */
public class UserDAO {

    /**
     * Kullanıcının giriş yapabilmesi için e-posta ve şifresinin doğru olup olmadığını kontrol eder.
     *
     * @param email          Kullanıcının girdiği e-posta adresi
     * @param hashedPassword Kullanıcının girdiği şifrenin SHA-256 ile şifrelenmiş hali
     * @return Eşleşme varsa User nesnesi döndürür, yoksa null döndürür.
     */
    public User getUserByEmailAndPassword(String email, String hashedPassword) {
        User user = null;
        // E-posta ve şifresi eşleşen kullanıcıyı getiren SQL sorgusu
        String query = "SELECT * FROM users WHERE email = ? AND password = ?";
        
        // try-with-resources yapısı: İşlem bitince veritabanı kaynaklarını otomatik olarak kapatır (memory leak'i önler).
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Soru işaretleri (?) yerine parametre olarak gelen değerleri güvenli bir şekilde yerleştiriyoruz (SQL Injection koruması)
            ps.setString(1, email);
            ps.setString(2, hashedPassword);
            
            // Sorguyu çalıştır ve dönen sonuçları ResultSet içine al
            try (ResultSet rs = ps.executeQuery()) {
                // Eğer ResultSet'te bir sonraki satır (next) varsa, yani kullanıcı bulunduysa:
                if (rs.next()) {
                    // Bulunan satırdaki verileri okuyup bir User nesnesine çeviriyoruz
                    user = extractUser(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace(); // Veritabanı hatası olursa konsola yazdır
        }
        return user; // Kullanıcıyı (veya bulunamadıysa null) geri döndür
    }

    /**
     * Yeni kayıt olunurken, girilen e-posta adresinin veritabanında daha önce kullanılıp kullanılmadığını kontrol eder.
     */
    public boolean isEmailExists(String email) {
        String query = "SELECT id FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                // Eğer rs.next() true dönerse, bu e-postaya ait bir kayıt var demektir.
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Yeni bir kullanıcıyı veritabanına kaydeder (INSERT işlemi).
     */
    public boolean registerUser(User user) {
        // Yeni kayıt eklemek için SQL INSERT sorgusu
        String query = "INSERT INTO users (full_name, email, password, phone, address, role) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            
            // Model'den gelen verileri SQL sorgusundaki soru işaretlerinin yerine koyuyoruz
            ps.setString(1, user.getFullName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getAddress());
            // Eğer rol belirtilmemişse varsayılan olarak "customer" (müşteri) yap
            ps.setString(6, user.getRole() != null ? user.getRole() : "customer");
            
            // Güncelleme sorgusunu çalıştır. Etkilenen satır sayısını döndürür.
            int rowsAffected = ps.executeUpdate();
            
            // Eğer etkilenen satır 0'dan büyükse işlem başarılıdır (true).
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * ResultSet (SQL sonucu) içerisindeki ham veriyi alıp, Java'daki User sınıfına dönüştüren yardımcı metot.
     * Kod tekrarını önlemek için ayrı bir metot olarak yazılmıştır.
     */
    private User extractUser(ResultSet rs) throws SQLException {
        User user = new User();
        user.setId(rs.getInt("id"));
        user.setFullName(rs.getString("full_name"));
        user.setEmail(rs.getString("email"));
        user.setPassword(rs.getString("password"));
        user.setPhone(rs.getString("phone"));
        user.setAddress(rs.getString("address"));
        user.setRole(rs.getString("role"));
        user.setCreatedAt(rs.getTimestamp("created_at"));
        return user;
    }

    public List<User> findAllUsers() {
        List<User> users = new ArrayList<>();
        String query = "SELECT * FROM users ORDER BY created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                users.add(extractUser(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    public int countUsers() {
        String query = "SELECT COUNT(*) FROM users";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
