# Randevu Mini Katalog

Berber, kuaför, güzellik salonu, restoran, internet cafe ve spa gibi işletmelerin
hizmetlerini listeleyen, detayını gösteren ve seçilen hizmetleri bir **randevu sepetinde**
toplayan Flutter mini katalog uygulaması.

Ürünler (hizmetler) yerel bir JSON dosyasından okunur, görseller `assets` klasöründen yüklenir.
Ek paket kullanılmamıştır; yalnızca Flutter SDK ve Material bileşenleri kullanılmıştır.

## Flutter Sürümü

| Araç    | Sürüm   |
| ------- | ------- |
| Flutter | 3.47.7 (stable) |
| Dart    | 3.13.5  |

## Özellikler

- **Ana sayfa:** banner (`Image.asset`), arama kutusu, yatay kategori listesi (`ListView`), popüler hizmetler (`GridView`)
- **Ürün listesi:** `GridView` ile hizmet kartları, metin araması ve kategori filtresi (`ChoiceChip`)
- **Ürün detayı:** görsel (Hero animasyonu), puan, konum, ücret, süre, açıklama ve özellikler
- **Sepet simülasyonu:** hizmet ekleme/çıkarma, toplam ücret ve süre, randevu onay diyaloğu
- **Navigasyon:** `Navigator.pushNamed` / `pop` / `popUntil`, named routes ve `onGenerateRoute`
- **Route arguments:** detay sayfasına `Service` nesnesi, listeye başlangıç kategorisi gönderilir
- **Model:** `Service.fromJson` / `toJson`
- **State:** `ChangeNotifier` + `InheritedNotifier` ile sepet durumu (paketsiz)

## Ekran Görüntüleri

| Ana Sayfa | Ürün Listesi | Ürün Detayı | Sepet |
| --- | --- | --- | --- |
| ![Ana sayfa](docs/screenshots/1_ana_sayfa.png) | ![Ürün listesi](docs/screenshots/2_urun_listesi.png) | ![Ürün detayı](docs/screenshots/3_urun_detayi.png) | ![Sepet](docs/screenshots/4_sepet.png) |

## Çalıştırma Adımları

1. Flutter SDK'yı kurun ve kontrol edin:
   ```bash
   flutter --version
   flutter doctor
   ```
2. Depoyu klonlayın:
   ```bash
   git clone https://github.com/CNrg32/randevu-mini-katalog.git
   cd randevu-mini-katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Bir emülatör/simülatör açın veya cihaz bağlayın, sonra çalıştırın:
   ```bash
   flutter devices
   flutter run
   ```
5. (İsteğe bağlı) Statik analiz:
   ```bash
   flutter analyze
   ```

## Klasör Yapısı

```
lib/
├── main.dart                     # MaterialApp, CartScope, onGenerateRoute
├── routes.dart                   # Named route sabitleri
├── theme.dart                    # Tema, fiyat/süre biçimlendirme
├── models/
│   ├── service.dart              # Service modeli (fromJson / toJson)
│   └── category.dart             # Kategori listesi
├── data/
│   └── service_repository.dart   # assets/data/services.json okuma (rootBundle)
├── state/
│   └── cart.dart                 # Sepet (ChangeNotifier + InheritedNotifier)
├── widgets/
│   ├── service_card.dart         # Grid kartı
│   └── cart_button.dart          # Rozetli sepet butonu
└── screens/
    ├── home_screen.dart          # Ana sayfa
    ├── service_list_screen.dart  # Ürün listesi (GridView + arama/filtre)
    ├── service_detail_screen.dart# Ürün detayı
    └── cart_screen.dart          # Sepet simülasyonu
assets/
├── data/services.json            # 12 hizmet
└── images/                       # Banner ve hizmet görselleri
```

## Veri Örneği (`assets/data/services.json`)

```json
{
  "id": 1,
  "name": "Klasik Saç Kesimi",
  "business": "Makas Berber",
  "category": "berber",
  "location": "Kadıköy, İstanbul",
  "price": 350,
  "durationMin": 30,
  "rating": 4.7,
  "reviewCount": 312,
  "image": "assets/images/berber.png",
  "description": "Makas ve makine ile klasik erkek saç kesimi...",
  "features": ["Yıkama dahil", "Şekillendirme", "Sıcak havlu"]
}
```
