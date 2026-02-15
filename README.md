# Flutter Mini Catalog App

[![Flutter](https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.9+-0175C2?logo=dart)](https://dart.dev)

Flutter Mini Catalog App, REST API'den ürün verisi çekerek modern bir ürün keşfetme deneyimi sunan Flutter uygulamasıdır.
Uygulama; arama, ürün detay, favori ve sepet akışlarını uçtan uca gösterir.

## Ekran Görüntüleri

| Ana Sayfa | Menü |
| --- | --- |
| ![Ana Sayfa](docs/screenshots/anasayfa.png) | ![Menü](docs/screenshots/menu.png) |

| Ürün Detay | Wishlist |
| --- | --- |
| ![Ürün Detay](docs/screenshots/urun-detay.png) | ![Wishlist](docs/screenshots/wishlist.png) |

## Proje Özeti

Bu proje, portfolyo değerlendirmesinde önemli olan temel mobil geliştirme başlıklarını pratik bir ürün senaryosu üzerinden göstermek için hazırlanmıştır:

- REST API entegrasyonu ve JSON modelleme
- Katmanlı ve okunabilir proje organizasyonu (`views`, `components`, `services`, `models`)
- `setState` ile durum tabanlı UI güncelleme
- Çoklu ekran gezinmesi ve aksiyon odaklı kullanıcı akışları

## Özellikler

- Uzak API'den ürün listesini çekme (`https://www.wantapi.com/products.php`)
- Ürün adı ve tagline alanına göre anlık arama
- Hero animasyonu ile ürün detay ekran geçişi
- Wishlist yönetimi (ekle/kaldır)
- Sepet yönetimi (ekle/kaldır)
- Yükleniyor, hata ve boş liste durumları için geri bildirim

## Kullanılan Teknolojiler

- Flutter
- Dart
- `http` paketi
- Material Design bileşenleri

## Proje Yapısı

```text
lib/
  components/       # Tekrar kullanılabilir UI bileşenleri
  models/           # Veri modelleri ve JSON parse işlemleri
  services/         # API servis katmanı
  views/            # Ekranlar
  main.dart         # Uygulama giriş noktası
```

## Yerelde Çalıştırma

### Gereksinimler

- Flutter SDK (stable)
- Dart SDK 3.9+

### Kurulum

```bash
git clone https://github.com/emrebi/flutter_mini_catalog_app.git
cd flutter_mini_catalog_app
flutter pub get
flutter run
```

## Kalite Kontrolleri

Statik analiz:

```bash
flutter analyze
```

Testler:

```bash
flutter test
```

## Bilinen Sınırlar

- Sepet ve wishlist verisi cihazda kalıcı saklanmıyor (in-memory)
- Kimlik doğrulama ve sunucuya yazma operasyonları yok
- Uygulama dış API erişilebilirliğine bağlı

## Geliştirme Yol Haritası

- Sepet/wishlist için local persistence eklemek
- Daha ölçeklenebilir state management yapısına geçmek (Riverpod/BLoC)
- Kritik kullanıcı akışları için widget testleri eklemek
- CI süreci eklemek (`flutter analyze` + `flutter test`)

## Lisans

Bu repo için henüz bir lisans dosyası eklenmedi.
Portfolyo paylaşımı için MIT lisansı eklenmesi önerilir.