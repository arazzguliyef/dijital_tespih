# 📿 Zikirmatik Plus

Modern, şık ve ruhunuza hitap eden yeni nesil bir dijital tespih uygulaması. İbadetlerinizi takip etmeyi hem kolaylaştırmak hem de görsel yapısıyla keyifli hale getirmek için tasarlandı.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)

## ✨ Özellikler

### 📱 3 Farklı Mod
1.  **Klasik Tespih (33'lü) 📿**
    *   *Sübhanallah*, *Elhamdülillah* ve *Allahu Ekber* döngüsü.
    *   Namaz sonrası tesbihatı için ideal, basit ve akıcı.

2.  **Gelişmiş Tespih (100'lü) 💎**
    *   *Lâ ilâhe illallah*, *Estağfirullah*, *Salavat* ve daha fazlası.
    *   **Akıllı Hafıza:** Uygulamayı kapatsanız bile kaldığınız yerden devam eder.
    *   Her 100'lü döngüde otomatik olarak bir sonraki zikre geçer.

3.  **Kısa Sureler & Dualar 📖**
    *   Yasin, Kıyamet, Fil, Kevser gibi sureler.
    *   Namaz sureleri ve Kunut duaları.
    *   Her surenin **Türkçe Okunuşu** ve **Meali** şık bir akordeon menüde.

### 🎨 Premium Tasarım & Deneyim
*   **Koyu Mod (Dark Mode):** Göz yormayan, OLED ekran dostu derin siyah/gri tonlar.
*   **Haptic Feedback (Dokunsal Geri Bildirim):** Ekrana bakmadan tespih çekebilmeniz için özel titreşim desenleri:
    *   *Tıklama:* Hafif, tatmin edici dokunuş.
    *   *Tur Sonu:* Belirgin uyarı.
    *   *Zikir Değişimi:* Güçlü titreşim.
*   **Canlı Animasyonlar:** Nefes alan sayaç efektleri ve yumuşak geçişler.

## 🛠️ Kullanılan Teknolojiler ve Mimari

Bu proje, **Clean Code** prensiplerine uygun olarak modüler bir yapıda geliştirilmiştir.

*   **SDK:** Flutter & Dart
*   **Depolama:** `shared_preferences` (Kalıcı veri yönetimi için)
*   **Donanım:** `vibration` (Gelişmiş titreşim kontrolü için)
*   **Assets:** `flutter_native_splash` & `flutter_launcher_icons` (Markalama için)

### 📂 Proje Yapısı

Kod tabanı, geliştirilebilirliği ve bakım kolaylığını artırmak için parçalara ayrılmıştır:

```text
lib/
├── core/          # 🎨 Renkler (AppColors) ve Metinler (AppStrings)
├── data/          # 📚 Zikir listeleri ve Sure içerikleri
├── services/      # 💾 Veri saklama servisleri (PreferencesService)
├── screens/       # 📱 Ana ekranlar (ZikirmatikScreen, SurelerPage)
│   └── widgets/   # 🧩 Yeniden kullanılabilir bileşenler (Drawer, Counter, List)
└── main.dart      # 🚀 Uygulama giriş noktası
```

## 🚀 Kurulum ve Çalıştırma

Projeyi yerel ortamınızda çalıştırmak için:

1.  Repoyu klonlayın:
    ```bash
    git clone https://github.com/kullaniciadi/dijital_tespih.git
    ```
2.  Klasöre gidin:
    ```bash
    cd dijital_tespih
    ```
3.  Paketleri yükleyin:
    ```bash
    flutter pub get
    ```
4.  Uygulamayı başlatın:
    ```bash
    flutter run
    ```

## 🤝 Katkıda Bulunma

Her türlü katkıya açığız! Bir hata bulursanız veya yeni bir sure/zikir eklemek isterseniz lütfen *Pull Request* gönderin.

---
*Allah kabul etsin! 🤲*
