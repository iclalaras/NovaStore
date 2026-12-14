# NovaStore E-Ticaret Veri Yönetim Sistemi

Software Persona ve TNC Group SQL eğitimi kapsamında, NovaStore'un ürün, müşteri ve sipariş kayıtlarını SQL Server'da modelleyen ve bu kayıtlardan yönetim raporları üreten sertifika projesi.

## 1. Veri tabanı şeması

[Proje SQL dosyasının](AdSoyad_NovaStore_Proje.sql) ilk bölümü `NovaStoreDB` veri tabanını ve aşağıdaki beş tabloyu oluşturur.

| Tablo | Sütunlar | Yönergedeki kurallar |
| --- | --- | --- |
| `Categories` | `CategoryID INT`, `CategoryName VARCHAR(50)` | Otomatik artan birincil anahtar, zorunlu kategori adı |
| `Products` | `ProductID INT`, `ProductName VARCHAR(100)`, `Price DECIMAL(10,2)`, `Stock INT`, `CategoryID INT` | Otomatik artan birincil anahtar, zorunlu ürün adı, varsayılan stok `0`, kategoriye yabancı anahtar |
| `Customers` | `CustomerID INT`, `FullName VARCHAR(50)`, `City VARCHAR(20)`, `Email VARCHAR(100)` | Otomatik artan birincil anahtar, benzersiz e-posta |
| `Orders` | `OrderID INT`, `CustomerID INT`, `OrderDate DATETIME`, `TotalAmount DECIMAL(10,2)` | Otomatik artan birincil anahtar, müşteriye yabancı anahtar, varsayılan tarih `GETDATE()` |
| `OrderDetails` | `DetailID INT`, `OrderID INT`, `ProductID INT`, `Quantity INT` | Otomatik artan birincil anahtar, siparişe ve ürüne yabancı anahtar |

```mermaid
erDiagram
    Categories ||--o{ Products : icerir
    Customers ||--o{ Orders : verir
    Orders ||--o{ OrderDetails : icerir
    Products ||--o{ OrderDetails : yer_alir
```

`OrderDetails` bir siparişin birden fazla ürün içermesini ve bir ürünün birden fazla siparişte yer almasını sağlar. `VARCHAR` sütunlarında Türkçe karakterleri saklayabilmek için `Turkish_CI_AS` kullanılır. Yönergede boş bırakılabilirliği belirtilmeyen alanlar da proje kapsamında zorunlu tutulmuştur. SQL dosyası, `NovaStoreDB` henüz oluşturulmamışken ilk kurulum için baştan sona bir kez çalıştırılır.

## 2. Örnek veriler

SQL dosyasının ikinci bölümü `INSERT INTO ... VALUES` ile 5 kategori, 12 ürün, 6 müşteri, 10 farklı tarihli sipariş ve 21 sipariş detay satırı ekler. Ürünler Elektronik, Giyim, Kitap, Kozmetik ve Ev ve Yaşam kategorilerine dağılır. Stok miktarları 20'nin altındaki, tam 20 olan ve üzerindeki kayıtları kapsar. Pamuklu Battaniye için varsayılan stok değeri kullanılır. Selin Koç, ciro raporunda sıfır tutarın gösterilebilmesi için sipariş vermemiş örnek müşteridir.

Sipariş toplamları ilgili ürünlerin fiyatı ile adetlerinin çarpımından hesaplanmıştır. Örneğin ilk siparişte 1 kablosuz kulaklık ve 2 şarj kablosu vardır. Toplam tutar 1.299,90 + (2 × 149,90) = 1.599,70 TL'dir.

## 3. Yönetim raporları

| Görev | Beklenen sonuç | İstenen SQL yapısı |
| --- | --- | --- |
| Düşük stok | Stok miktarı 20'nin altındaki ürünlerin adı ve stoku, stok azalan sırada | `SELECT`, `WHERE`, `ORDER BY` |
| Müşteri siparişleri | Müşteri adı, şehir, sipariş tarihi ve toplam tutar | `INNER JOIN` |
| Müşteri ürünleri | Örnek müşterinin aldığı ürünlerin adı, fiyatı ve kategorisi | Beş tablonun zincirleme `JOIN` ile birleştirilmesi |
| Kategori ürün sayısı | Her kategorideki ürün kaydı sayısı | `LEFT JOIN`, `GROUP BY`, `COUNT()` |
| Müşteri cirosu | Her müşterinin toplam sipariş tutarı, yüksekten düşüğe | `SUM()`, `GROUP BY`, `ORDER BY` |
| Sipariş yaşı | Her siparişin üzerinden geçen gün sayısı | `DATEDIFF()`, `GETDATE()` |

## 4. Görünüm ve yedekleme

- `vw_SiparisOzet` görünümü her sipariş satırı için müşteri adı, sipariş tarihi, ürün adı ve adedi gösterir.
- `BACKUP DATABASE` komutu tam yedeği SQL Server'ın çalıştığı bilgisayardaki `C:\Yedek\NovaStoreDB.bak` dosyasına yazar. Klasör önceden oluşturulmalı ve SQL Server hizmeti klasöre yazabilmelidir.

## 5. Teslim dosyaları

- `AdSoyad_NovaStore_Proje.sql` tüm adımları içeren tek SQL dosyası. `--` yorumları görevleri belirtecek.
- `AdSoyad_NovaStore_Proje.docx` kod kutuları, SQL sonuçlarının ekran görüntüleri ve her görselin altında bir açıklama.
- `AdSoyad_NovaStore_Proje.png` beş tabloyu ve ilişkilerini aynı ekranda gösteren görüntü.

Şema, örnek veriler, altı sorgu ve sipariş özeti görünümü 6 Aralık 2026 tarihinde SQL Server üzerinde çalıştırıldı. Tam yedek alma işlemi geçici sunucunun dosya yoluyla `RESTORE VERIFYONLY` kullanılarak doğrulandı. Teslim SQL dosyası Windows için yönergede verilen `C:\Yedek\` yolunu kullanır.

Teslim dosyaları `teslim` klasöründedir. SQL dosyası, açıklamalı Word belgesi ve ilişki diyagramı `IclalAras_NovaStore_Proje` adını taşır.
