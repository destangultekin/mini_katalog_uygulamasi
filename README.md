# Mini Katalog Uygulaması

Flutter ve Dart kullanılarak geliştirilmiş; ürün listeleme, arama ve kategori filtreleme, sayfa geçişleri (Route Arguments), ürün detayı görüntüleme ve temel sepet yönetimi içeren mobil katalog uygulamasıdır.

## Özellikler

- **Ana Sayfa ve Ürün Listesi (`Discover`):** `GridView` yapısıyla ürünlerin kartlar halinde listelenmesi, arama çubuğu ve kategori bazlı filtreleme.
- **Ürün Detay Ekranı:** Seçilen ürünün açıklaması, teknik özellikleri (`Specifications`) ve sepete ekleme işlevi.
- **Sepet Ekranı:** Sepete eklenen ürünlerin listelenmesi, adet artırma/azaltma ve toplam tutar hesaplaması.

## Kullanılan Teknolojiler ve Sürüm Bilgisi

- **Flutter SDK:** `Flutter 3.x.x` *(Terminalde `flutter --version` çıktısındaki kendi sürümünü buraya yazabilirsin)*
- **Programlama Dili:** Dart
- **UI Kütüphanesi:** Flutter Material (`package:flutter/material.dart`)

## Proje Yapısı

```text
lib/
├── data/
│   └── mock_catalog_data.dart
├── models/
│   └── product.dart
├── screens/
│   ├── cart_screen.dart
│   ├── catalog_home_screen.dart
│   └── product_detail_screen.dart
└── main.dart
