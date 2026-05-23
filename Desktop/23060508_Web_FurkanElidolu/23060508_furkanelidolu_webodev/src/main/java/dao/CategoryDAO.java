package dao;

import model.Category;
import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * CategoryDAO (Data Access Object) Sınıfı
 * 'categories' tablosu ile ilgili veritabanı işlemlerini yönetir.
 * Anasayfa veya menülerde kategorileri listelemek için kullanılır.
 */
public class CategoryDAO {
    
    /**
     * Veritabanındaki tüm kategorileri liste halinde getirir.
     * @return İçinde Category nesneleri olan bir Java Listesi (List<Category>) döndürür.
     */
    public List<Category> getAllCategories() {
        // Dönecek verileri depolayacağımız boş bir liste oluşturuyoruz
        List<Category> categories = new ArrayList<>();
        
        // Tüm kategorileri getiren SQL sorgusu
        String query = "SELECT * FROM categories";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) { // Sorguyu veritabanında çalıştır ve sonucu al
            
            // ResultSet içinde satır olduğu sürece döngüyü çalıştır (while döngüsü)
            while (rs.next()) {
                // Her bir satır için yeni bir Category (Kategori) nesnesi yarat
                Category cat = new Category();
                
                // Veritabanı sütunlarındaki ('id', 'name', vs.) verileri nesnenin içine doldur
                cat.setId(rs.getInt("id"));
                cat.setName(rs.getString("name"));
                cat.setDescription(rs.getString("description"));
                cat.setActive(rs.getBoolean("is_active"));
                
                // İçi dolu kategori nesnesini ana listemize ekle
                categories.add(cat);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        // İşlem bittiğinde dolmuş olan kategori listesini geri gönder
        return categories;
    }

    public Category findById(int id) {
        Category cat = null;
        String query = "SELECT * FROM categories WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    cat = new Category();
                    cat.setId(rs.getInt("id"));
                    cat.setName(rs.getString("name"));
                    cat.setDescription(rs.getString("description"));
                    cat.setActive(rs.getBoolean("is_active"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cat;
    }

    public boolean insert(Category c) {
        String query = "INSERT INTO categories (name, description, is_active) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, c.getName());
            ps.setString(2, c.getDescription());
            ps.setBoolean(3, c.isActive());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean update(Category c) {
        String query = "UPDATE categories SET name=?, description=?, is_active=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, c.getName());
            ps.setString(2, c.getDescription());
            ps.setBoolean(3, c.isActive());
            ps.setInt(4, c.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean setActive(int id, boolean status) {
        String query = "UPDATE categories SET is_active=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setBoolean(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int countCategories() {
        String query = "SELECT COUNT(*) FROM categories";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
