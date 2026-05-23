package util;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class FixData {
    public static void main(String[] args) {
        String[] queries = {
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500' WHERE name LIKE '%MacBook%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1605236453806-6ff36851218e?w=500' WHERE name LIKE '%iPhone%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500' WHERE name LIKE '%Samsung%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500' WHERE name LIKE '%Tişört%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=500' WHERE name LIKE '%Pantolon%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500' WHERE name LIKE '%Mont%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1517668808822-9ebb02f2a0e6?w=500' WHERE name LIKE '%Kahve%'",
                "UPDATE products SET image_url='https://images.unsplash.com/photo-1518455027359-f3f8164ba6bd?w=500' WHERE name LIKE '%Masa%'"
        };

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement("SELECT id, name, is_active FROM products")) {
                try (java.sql.ResultSet rs = ps.executeQuery()) {
                    while(rs.next()) {
                        System.out.println(rs.getInt("id") + " - " + rs.getString("name") + " - active: " + rs.getBoolean("is_active"));
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
