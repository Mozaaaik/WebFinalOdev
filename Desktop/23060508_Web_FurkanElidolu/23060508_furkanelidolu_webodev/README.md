# TuruncuSepet E-Ticaret Uygulaması (Java MVC)

Bu proje, Java Servlet ve JSP teknolojileri kullanılarak geliştirilmiş, Model-View-Controller (MVC) mimarisine sahip bir e-ticaret uygulamasıdır. 

## Özellikler

*   **Kullanıcı Tarafı (Müşteri)**
    *   Ürün listeleme, arama ve kategorilere göre filtreleme
    *   Sayfalama (Pagination)
    *   Sepete ürün ekleme, çıkarma ve sepeti güncelleme
    *   Sipariş oluşturma ve sipariş geçmişini görüntüleme
    *   Kullanıcı kaydı ve giriş sistemi (SHA-256 şifreleme)
*   **Yönetim Paneli (Admin)**
    *   Dashboard istatistikleri (Toplam satış, bekleyen sipariş vb.)
    *   Ürün Ekleme / Güncelleme / Soft Delete
    *   Kategori Yönetimi
    *   Sipariş durumunu güncelleme (Hazırlanıyor, Kargoya Verildi vb.)

## Kurulum ve Çalıştırma

1.  **Veritabanı Kurulumu:**
    *   MySQL sunucunuzu çalıştırın.
    *   Proje dizinindeki `database.sql` dosyasını içe aktararak (import) `ecommerce_mvc` veritabanını ve örnek verileri oluşturun.

2.  **Veritabanı Bağlantısı:**
    *   `src/main/java/util/DBConnection.java` dosyasındaki kullanıcı adı (`root`) ve şifre (`12345678`) ayarlarınızı kendi MySQL sunucunuza göre güncelleyin.

3.  **Projeyi Çalıştırma:**
    *   Proje klasöründe terminali açın ve Maven ile Tomcat üzerinde çalıştırın:
        ```bash
        mvn clean package cargo:run
        ```
    *   Uygulamaya tarayıcıdan `http://localhost:8080/` adresinden ulaşabilirsiniz.

## Test Kullanıcıları

*   **Admin Girişi:** `admin@turuncusepet.com` / `123456`
*   **Müşteri Girişi:** `musteri@mail.com` / `123456`
