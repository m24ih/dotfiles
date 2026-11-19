# 🪟 KDE Plasma (KWin, Kısayollar, Giriş, Güç ve Masaüstü Ayarları)

KDE Plasma 6 için pencere kuralları, kısayollar, fare/klavye, güç yönetimi, bildirim, yerel ayar ve Dolphin yapılandırmalarını yöneten modüler dotfiles paketidir.

---

## 📁 Dosya Yapısı

```text
kde/
├── .config/
│   ├── dolphinrc             # Dolphin dosya yöneticisi ayarları
│   ├── kcminputrc            # NumLock, Touchpad ve Glorious Model O Wireless fare ayarları
│   ├── kglobalshortcutsrc    # Özel global klavye kısayolları
│   ├── kwinrulesrc           # KWin pencere kuralları
│   ├── kxkbrc                # Klavye düzenleri (us, tr)
│   ├── plasma-localerc       # Hibrit TR/EN yerel ayarlar
│   ├── plasmanotifyrc        # Bildirim konumu ve geçmiş filtreleri
│   └── powerdevilrc          # AC/Batarya güç yönetimi ve Sunshine servis kancaları
├── screenshots/              # Masaüstü & panel düzeni referans ekran görüntüleri
├── .stow-local-ignore
└── README.md
```

---

## ⚙️ Yönetilen Ayarlar

### 1. Pencere Kuralları (`kwinrulesrc`)
- **Vivaldi Picture-in-Picture:** `vivaldi-bin` + başlık `Picture in picture` → Her zaman üstte (`above=true`, `aboverule=3`).
- **Parola Yöneticileri (KeePassXC, Proton Pass, Bitwarden):** Ekran görüntüsü ve kaydından gizli (`excludefromcapture=true`).
- **Fladder:** Yatay ve dikey tam ekran (`maximizehoriz=true`, `maximizevert=true`).
- **Obsidian:** Uygulama pencere eşleşme kaydı.

Canlı yenileme:
```bash
qdbus6 org.kde.KWin /KWin reconfigure
```

### 2. Global Klavye Kısayolları (`kglobalshortcutsrc`)
- Pencere kapatma: `Alt+F4` ve `Meta+Q`
- Alternatif pencere geçişi: `Meta+Tab` / `Meta+Shift+Tab` (normal `Alt+Tab` korunur)
- Klavye düzeni değiştirme: `Alt+Shift`
- Activity geçişi: `Meta+A` (sonraki) / `Meta+Shift+A` (önceki)
- Sistemi kapatma: `Meta+Shift+P`
- Claude masaüstü `Ctrl+Alt+Space` kısayolu devre dışı

### 3. Giriş Cihazları (`kcminputrc`, `kxkbrc`)
- Açılışta NumLock açık (`NumLock=0`)
- Touchpad doğal kaydırma (`NaturalScroll=true`, `ScrollFactor=0.3`)
- Glorious Model O Wireless fare ivmesi (`-0.600`, `ScrollButtonLock=true`)
- Klavye düzenleri: `us,tr`

### 4. Güç Yönetimi, Bildirimler ve Yerel Ayarlar
- **`powerdevilrc`:** Prizde (`[AC]`) otomatik uyku kapalı (`AutoSuspendAction=0`) ve `systemctl --user start sunshine.service`; bataryada (`[Battery]`) `systemctl --user stop sunshine.service`.
- **`plasmanotifyrc`:** Bildirimler sağ altta (`BottomRight`); `antigravity`, `antigravity-ide` ve `com.mitchellh.ghostty` bildirimleri geçmişten gizli (`ShowInHistory=false`).
- **`plasma-localerc`:** Arayüz `en_US.UTF-8`, tarih/sayı/para/ölçü birimleri `tr_TR.UTF-8`.

### 5. Dolphin (`dolphinrc`)
- Menü çubuğu kapalı (`MenuBar=Disabled`)
- Harici çağrılan klasörleri yeni sekmede aç (`OpenExternallyCalledFolderInNewTab=true`)
- Places ikon boyutu `22` ve zengin thumbnail önizleme eklentileri

---

## 🖼️ Masaüstü Panel & Widget Düzeni (Referans)

`plasmashellrc` ve `plasma-org.kde.plasma.desktop-appletsrc` dosyaları Plasma tarafından canlı state/ID ile güncellendiği için Stow edilmez; düzen ekran görüntüleri `screenshots/` klasöründe referans olarak tutulur:

- **Alt Panel (`Panel 125`):** Yüzer (`floating=1`), `thickness=32`, otomatik gizlen/akıllı gizlen (`panelVisibility=2`); uygulama başlatıcı (`org.cachyos.hello`) ve sabitli uygulamalar (`Tarayıcı`, `Dosya Yöneticisi`, `kitty`, `antigravity`, `chatgpt`, `KeePassXC`, `Obsidian`).
- **Üst Panel (`Panel 74`):** Yüzer (`floating=1`), `thickness=30`, `panelVisibility=2`; `com.github.psimaker.codexbar` (Codex + Antigravity kota & maliyet), Sistem Tepsisi (pil sürekli görünür), Masaüstünü Göster ve Dijital Saat (24 saat, saniyeler açık, hafta numaraları açık, tatil ve PIM takvimleri).
- **Duvar Kağıdı & Kilit Ekranı:** `~/Pictures/Wallpapers/wallpapers/Under_Starlit_Sky.png`.

---

> [!NOTE]
> KDE Sistem Ayarları üzerinden bu dosyalardan biri yeniden yazıldığında KConfig atomik dosya değişimi nedeniyle sembolik bağı (symlink) normal dosyaya çevirebilir. Güncel dosyayı repoya alıp bağlantıyı yenilemek için:
> ```bash
> mv ~/.config/<dosya> ~/Projects/dotfiles/kde/.config/<dosya>
> ~/Projects/dotfiles/stow_all.sh kde
> ```
