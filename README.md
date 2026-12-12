# 🛍️ Mini Katalog Uygulaması

Flutter ile geliştirilmiş basit fakat profesyonel bir ürün katalog uygulaması.
Ana sayfada banner, arama ve kategori filtresiyle ürünler GridView içinde listelenir; ürüne
dokununca detay sayfası açılır, ürünler sepete eklenip sepet ekranında yönetilebilir.

> **Eğitim:** Mobil Uygulama Geliştirme; Android / iOS (Flutter)
> **Hazırlayan:** Hüseyin Kaan Öztürk

## Kullanılan Flutter Sürümü

- **Flutter 3.50.3 (stable), Dart 3.14.3** ile geliştirilip test edilmiştir. En az Flutter 3.27 / Dart 3.6 gerekir.
- Yalnızca `material.dart` kullanılmıştır; **ekstra paket yoktur**.

## Özellikler

| Ekran | İçerik |
|---|---|
| **Ana Sayfa** | `Image.asset` ile banner, ürün arama, kategori çipleri (filtreleme), `GridView` ile ürün kartları, sepete hızlı ekleme |
| **Ürün Detayı** | `Navigator.pushNamed` + **Route Arguments** ile gelen ürün; görsel (Hero animasyonu), fiyat, puan, stok, açıklama, "Sepete Ekle" |
| **Sepet** | Adet artırma/azaltma, toplam tutar, sipariş tamamlama (simülasyon) |

- **Veri modeli:** `Product` sınıfı, `fromJson` / `toJson`
- **JSON simülasyonu:** Ürünler `assets/data/products.json` dosyasından `rootBundle` ile okunur (API çağrısı gibi kısa gecikmeyle).
- **State güncelleme:** `Cart` (`ChangeNotifier`) + `ListenableBuilder`; AppBar'daki sepet rozeti anında güncellenir.
- **Tema:** `ColorScheme.fromSeed` ile Material 3 teması.

## Klasör Yapısı

```
lib/
├── main.dart                     # MaterialApp, tema, named routes
├── models/product.dart           # Ürün modeli (fromJson/toJson)
├── data/product_repository.dart  # JSON'dan veri okuma
├── state/cart.dart               # Sepet state'i
├── screens/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
└── widgets/
    ├── product_card.dart
    ├── product_image.dart
    └── cart_button.dart
assets/
├── images/banner.png
└── data/products.json
test/widget_test.dart             # Model ve sepet testleri
```

## Çalıştırma Adımları

```bash
# 1. Projeyi indirin
git clone <repo-adresi>
cd Mobil-Uygulama-Gelistirme

# 2. Bağımlılıkları alın
flutter pub get

# 3. Emülatörü veya cihazı bağlayıp çalıştırın
flutter run
```

Testler: `flutter test`

> **Windows notu:** Android derlemesi; yolunda Türkçe karakter (ör. `Masaüstü`) olan veya OneDrive ile
> senkronize edilen klasörlerde hata verebilir. Projeyi `C:\dev\mini_katalog` gibi bir klasörde derleyin.
> (`android/gradle.properties` içindeki `android.overridePathCheck=true` satırı yol kontrolünü kapatır.)

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet |
|---|---|---|
| ![Ana sayfa](docs/screenshots/ana-sayfa.png) | ![Detay](docs/screenshots/urun-detay.png) | ![Sepet](docs/screenshots/sepet.png) |

## Veri Kaynakları Hakkında

Ürün verileri eğitim amaçlı örnek verilerdir ve gerçek bir e-ticaret altyapısını temsil etmez.
Gerçek bir API'ye geçmek için `ProductRepository.fetchProducts()` metodu
`https://wantapi.com/products.php` veya `https://dummyjson.com/products` gibi bir kaynaktan
okuyacak şekilde değiştirilebilir.
