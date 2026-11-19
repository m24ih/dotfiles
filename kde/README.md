# 🪟 KDE Plasma (KWin Pencere Kuralları)

KDE Plasma (KWin 6) için kalıcı pencere kurallarını (`kwinrulesrc`) yöneten modüler dotfiles paketidir.

---

## 📁 Dosya Yapısı

```text
kde/
├── .config/
│   └── kwinrulesrc   # KWin pencere kuralları yapılandırması
└── README.md
```

---

## ⚙️ Tanımlı Kurallar

| Pencere / Uygulama | Eşleşme (`wmclass` / `title`) | Uygulanan Kural |
| :--- | :--- | :--- |
| **Vivaldi Picture-in-Picture** | `vivaldi-bin` + başlık `Picture in picture` | Her zaman diğer pencerelerin üstünde tut (`above=true`, `aboverule=3`) |
| **KeePassXC** | `keepassxc org.keepassxc.KeePassXC` | Ekran görüntüsü ve ekran kaydından gizle (`excludefromcapture=true`) |
| **Proton Pass** | `electron proton-pass` | Ekran görüntüsü ve ekran kaydından gizle (`excludefromcapture=true`) |
| **Bitwarden** | `Bitwarden` / `\sBitwarden` + başlık `Bitwarden` | Ekran görüntüsü ve ekran kaydından gizle (`excludefromcapture=true`) |
| **Fladder** | `Fladder` | Yatay ve dikey tam ekran başlat (`maximizehoriz=true`, `maximizevert=true`) |
| **Obsidian** | `md.obsidian.Obsidian` | Uygulama pencere eşleşme kaydı |

---

## 🔄 Kuralları Canlı Yeniden Yükleme

`kwinrulesrc` düzenlendikten sonra oturumu kapatmadan KWin'e kuralları yeniden okutmak için:

```bash
qdbus6 org.kde.KWin /KWin reconfigure
```

> [!NOTE]
> KDE Sistem Ayarları (*Window Rules*) üzerinden yeni kural kaydedildiğinde KConfig dosyayı atomik olarak yeniden oluşturup sembolik bağı (symlink) normal dosyaya çevirebilir. Böyle bir durumda güncel dosyayı repoya alıp bağlantıyı yenilemek için:
> ```bash
> mv ~/.config/kwinrulesrc ~/Projects/dotfiles/kde/.config/kwinrulesrc
> ~/Projects/dotfiles/stow_all.sh kde
> ```
