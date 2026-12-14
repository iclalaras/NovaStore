# NovaStore

NovaStore, ürün kataloğunu, müşterileri ve siparişleri yöneten bir SQL Server projesidir. T-SQL raporlarıyla düşük stoklu ürünler, müşteri siparişleri ve satış cirosu incelenebilir. Proje, Software Persona ve TNC Group Veri Tabanı ve SQL Eğitimi kapsamında İclal Aras tarafından hazırlanmıştır.

[SQL dosyası](IclalAras_NovaStore_Proje.sql)

## Veri tabanı şeması

`NovaStoreDB` beş tablodan oluşur. `Products` ürünleri kategorilere, `Orders` siparişleri müşterilere bağlar. `OrderDetails`, her siparişte yer alan ürünleri ve adetlerini kaydeder.

![VS Code şema tasarımcısında NovaStoreDB’nin beş tablosu ve dört yabancı anahtar ilişkisi](https://github.com/user-attachments/assets/2c8c2bc2-62f5-4e84-a247-74d41b87f833)

## Örnek veriler

Veri setinde 5 kategori, 12 ürün, 6 müşteri, 10 sipariş ve 21 sipariş detay satırı bulunur.

<details>
<summary>Kategori, ürün, müşteri ve sipariş kayıtları</summary>

### Kategoriler

![Categories tablosundaki beş kategori](https://github.com/user-attachments/assets/4232e2b0-9e92-4a5a-a923-9a24392ecfc1)

### Ürünler

![Products tablosundaki on iki ürün, fiyatları, stokları ve kategorileri](https://github.com/user-attachments/assets/1d91f608-cf9f-4527-8d98-c7ce367536aa)

### Müşteriler

![Customers tablosundaki altı örnek müşteri](https://github.com/user-attachments/assets/972edf8c-3c5b-4308-9f32-941d5cb841a7)

### Siparişler

![Orders tablosundaki farklı tarihli on sipariş](https://github.com/user-attachments/assets/2843c0fd-c0d2-49b0-b392-d5dfbbc9b75e)

</details>

## Sorgu sonuçları

### Düşük stok

Stoku 20’nin altında olan altı ürün azalan sırada listelenir. El Kremi 19 adetle listenin başında yer alır.

![Düşük stok sorgusunun VS Code sonuç tablosu](https://github.com/user-attachments/assets/e1234daf-d272-48f1-b088-37b2b6ea9b7e)

### Müşteri cirosu

Ahmet Yılmaz 2.019,50 TL ile ilk sıradadır. Siparişi olmayan Selin Koç da 0 TL ile listede yer alır.

![Toplam harcamaya göre sıralanan altı müşteri](https://github.com/user-attachments/assets/47fb8f1a-210f-4dfc-baa9-4abc56171ff7)

<details>
<summary>Diğer dört rapor ve sipariş özeti</summary>

### Müşteri siparişleri

On sipariş, müşteri adı, şehir, sipariş tarihi ve toplam tutarla birlikte listelenir.

![Müşteri ve sipariş tablolarını birleştiren sorgunun sonuçları](https://github.com/user-attachments/assets/947c16a0-d13a-4121-80f9-745f79fd1f6b)

### Bir müşterinin aldığı ürünler

Ahmet Yılmaz’ın iki siparişindeki dört ürün, fiyatları ve kategorileriyle gösterilir.

![Ahmet Yılmaz’ın aldığı dört ürün](https://github.com/user-attachments/assets/3c20f720-993d-42d2-812c-94bb75c10131)

### Kategoriye göre ürün sayısı

Elektronik ve Ev ve Yaşam kategorilerinde üçer, diğer üç kategoride ikişer ürün kaydı vardır.

![Kategoriye göre ürün sayıları](https://github.com/user-attachments/assets/4f23ec9a-c341-4af2-9135-15d411d68b63)

### Sipariş yaşı

Sorgu, çalıştırıldığı gün ile her sipariş tarihi arasındaki gün farkını hesaplar.

![On sipariş için geçen gün sayıları](https://github.com/user-attachments/assets/8e57cbec-5e9b-42a2-9c6f-56b6b51b1b13)

### Sipariş özeti görünümü

`vw_SiparisOzet` her sipariş satırı için müşteri adını, tarihi, ürün adını ve adedi gösterir.

![vw_SiparisOzet görünümünün VS Code sonuç tablosu](https://github.com/user-attachments/assets/27588191-76d2-4fce-a00c-e067e33ceb73)

</details>

## Çalıştırma

SQL dosyasını SQL Server’a bağlı bir sorgu editöründe aç. Yeni kurulumda bölümleri sırayla çalıştırarak şemayı, örnek verileri ve raporları oluşturabilirsin. Son bölümdeki tam yedekleme komutu, Windows üzerindeki SQL Server için `C:\Yedek\NovaStoreDB.bak` dosyasını hedefler.
