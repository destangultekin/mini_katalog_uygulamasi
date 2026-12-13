import 'dart:convert';
import '../models/product.dart';

class MockCatalogData {
  static const String rawProductsJson = '''
  [
    {
      "id": "1",
      "name": "AirPods Pro (2nd Gen)",
      "subtitle": "Adaptive Audio",
      "description": "Uyarlanabilir Ses teknolojisi, Aktif Gürültü Engelleme ve Şeffaf Mod ile günlük kullanımda dengeli ses deneyimi sunar.",
      "price": 249.0,
      "category": "Ses",
      "imagePath": "assets/images/airpods_pro.png",
      "sizeSpec": "Kompakt",
      "audioSpec": "Uzamsal Ses",
      "colorsSpec": "Beyaz"
    },
    {
      "id": "2",
      "name": "AirPods Max",
      "subtitle": "Sound focused.",
      "description": "Özel akustik tasarım, yumuşak kulak yastıkları ve yüksek çözünürlüklü ses performansıyla stüdyo hissi verir.",
      "price": 549.0,
      "category": "Ses",
      "imagePath": "assets/images/airpods_max.png",
      "sizeSpec": "Kulak Üstü",
      "audioSpec": "Hi-Fi ANC",
      "colorsSpec": "5 Renk"
    },
    {
      "id": "3",
      "name": "HomePod",
      "subtitle": "Profound sound.",
      "description": "Odanın akustiğine uyum sağlayan güçlü hoparlör yapısı ile derin baslar ve net vokaller üretir.",
      "price": 299.0,
      "category": "Akıllı Ev",
      "imagePath": "assets/images/homepod.png",
      "sizeSpec": "16.8 cm",
      "audioSpec": "360° Ses",
      "colorsSpec": "2 Renk"
    },
    {
      "id": "4",
      "name": "HomePod Mini",
      "subtitle": "Color pop.",
      "description": "Kompakt boyutuna rağmen zengin 360 derece ses sunan, akıllı ev otomasyonunu kolaylaştıran masaüstü hoparlör.",
      "price": 99.0,
      "category": "Akıllı Ev",
      "imagePath": "assets/images/homepod_mini.png",
      "sizeSpec": "8.4 cm",
      "audioSpec": "360° Ses",
      "colorsSpec": "5 Renk"
    },
    {
      "id": "5",
      "name": "MacBook Pro 14\\"",
      "subtitle": "Pro to the max.",
      "description": "Yüksek performanslı işlemci mimarisi, Liquid Retina XDR ekranı ve uzun pil ömrüyle geliştirme ve üretim işleri için idealdir.",
      "price": 1599.0,
      "category": "Bilgisayar",
      "imagePath": "assets/images/macbook_pro.png",
      "sizeSpec": "14 inç",
      "audioSpec": "6 Hoparlör",
      "colorsSpec": "2 Renk"
    },
    {
      "id": "6",
      "name": "iPad Air",
      "subtitle": "Light. Bright. Full of might.",
      "description": "İnce ve hafif tasarımıyla çizim, not alma, medya tüketimi ve taşınabilir üretkenlik için güçlü bir tablettir.",
      "price": 599.0,
      "category": "Tablet",
      "imagePath": "assets/images/ipad_air.png",
      "sizeSpec": "11 inç",
      "audioSpec": "Yatay Stereo",
      "colorsSpec": "4 Renk"
    }
  ]
  ''';

  static List<Product> loadProducts() {
    final List<dynamic> decodedList = jsonDecode(rawProductsJson) as List<dynamic>;
    return decodedList
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}