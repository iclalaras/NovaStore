# NovaStore

NovaStore, ürün kataloğunu, müşterileri ve siparişleri yöneten bir SQL Server projesidir. T-SQL raporlarıyla düşük stoklu ürünler, müşteri siparişleri ve satış cirosu incelenebilir. Proje, Software Persona ve TNC Group Veri Tabanı ve SQL Eğitimi kapsamında İclal Aras tarafından hazırlanmıştır.

[SQL dosyası](IclalAras_NovaStore_Proje.sql)

## Veri tabanı şeması

`NovaStoreDB` beş tablodan oluşur. `Products` ürünleri kategorilere, `Orders` siparişleri müşterilere bağlar. `OrderDetails`, her siparişte yer alan ürünleri ve adetlerini kaydeder.

![VS Code şema tasarımcısında NovaStoreDB’nin beş tablosu ve dört yabancı anahtar ilişkisi](docs/ekran-goruntuleri/iliski-semasi.png)

## Örnek veriler

Veri setinde 5 kategori, 12 ürün, 6 müşteri, 10 sipariş ve 21 sipariş detay satırı bulunur.

<details>
<summary>Kategori, ürün, müşteri ve sipariş kayıtları</summary>

### Kategoriler

![Categories tablosundaki beş kategori](docs/ekran-goruntuleri/kategoriler.png)

### Ürünler

![Products tablosundaki on iki ürün, fiyatları, stokları ve kategorileri](docs/ekran-goruntuleri/urunler.png)

### Müşteriler

![Customers tablosundaki altı örnek müşteri](docs/ekran-goruntuleri/musteriler.png)

### Siparişler

![Orders tablosundaki farklı tarihli on sipariş](docs/ekran-goruntuleri/siparisler.png)

</details>

## Sorgu sonuçları

### Düşük stok

Stoku 20’nin altında olan altı ürün azalan sırada listelenir. El Kremi 19 adetle listenin başında yer alır.

![Düşük stok sorgusunun VS Code sonuç tablosu](docs/ekran-goruntuleri/dusuk-stok.png)

### Müşteri cirosu

Ahmet Yılmaz 2.019,50 TL ile ilk sıradadır. Siparişi olmayan Selin Koç da 0 TL ile listede yer alır.

![Toplam harcamaya göre sıralanan altı müşteri](docs/ekran-goruntuleri/musteri-cirosu.png)

<details>
<summary>Diğer dört rapor ve sipariş özeti</summary>

### Müşteri siparişleri

On sipariş, müşteri adı, şehir, sipariş tarihi ve toplam tutarla birlikte listelenir.

![Müşteri ve sipariş tablolarını birleştiren sorgunun sonuçları](docs/ekran-goruntuleri/musteri-siparisleri.png)

### Bir müşterinin aldığı ürünler

Ahmet Yılmaz’ın iki siparişindeki dört ürün, fiyatları ve kategorileriyle gösterilir.

![Ahmet Yılmaz’ın aldığı dört ürün](docs/ekran-goruntuleri/ahmet-yilmaz-urunleri.png)

### Kategoriye göre ürün sayısı

Elektronik ve Ev ve Yaşam kategorilerinde üçer, diğer üç kategoride ikişer ürün kaydı vardır.

![Kategoriye göre ürün sayıları](docs/ekran-goruntuleri/kategori-urun-sayisi.png)

### Sipariş yaşı

Sorgu, çalıştırıldığı gün ile her sipariş tarihi arasındaki gün farkını hesaplar.

![On sipariş için geçen gün sayıları](docs/ekran-goruntuleri/siparis-yasi.png)

### Sipariş özeti görünümü

`vw_SiparisOzet` her sipariş satırı için müşteri adını, tarihi, ürün adını ve adedi gösterir.

![vw_SiparisOzet görünümünün VS Code sonuç tablosu](docs/ekran-goruntuleri/siparis-ozeti.png)

</details>

## Çalıştırma

SQL dosyasını SQL Server’a bağlı bir sorgu editöründe aç. Yeni kurulumda bölümleri sırayla çalıştırarak şemayı, örnek verileri ve raporları oluşturabilirsin. Son bölümdeki tam yedekleme komutu, Windows üzerindeki SQL Server için `C:\Yedek\NovaStoreDB.bak` dosyasını hedefler.
