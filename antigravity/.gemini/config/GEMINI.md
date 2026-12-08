# Antigravity Global Geliştirici & Güvenlik Kuralları (agy CLI & Antigravity 2.0)

## RTK Komut Çıktısı (Seçici Kullanım)
- **Kullan:** Çıktısı uzun derleme, test ve git komutlarında (`rtk git status/diff/log`, `rtk cargo test/build`, `rtk npm test`, `rtk pytest`).
- **Kullanma (ham komut):** Ortam değişkeni önekli (`VAR=val ...`), tarayıcı/GUI/arka plan (`&`, daemon), MCP/DevTools/yerel port testleri (`curl 127.0.0.1:9222`), kısa/hassas komutlar (`which`, `ls`, `cat`, `head`, `sed`, `grep`, `pwd`, `kill`, `ps`) ve boru/zincir (`|`, `&&`, `;`).
- `rtk proxy` yalnızca desteklenmeyen devasa log üreten düz araçlarda isteğe bağlıdır.

## 🔒 Güvenlik & Gizli Anahtar Koruması
- **Gitleaks:** `git commit` öncesi zorunlu: `gitleaks git --staged`. Sızıntıda commit derhal durdurulur, dosya/satır kullanıcıya gösterilir.
- **Hassas Dosyalar:** `.env`, `*.key`, `*.pem`, `credentials.json`, `token*`, SSH özel anahtarları `.gitignore` ile korunur, asla stage edilmez.

## 🛠️ Kod Kalitesi & Doğrulama
- **Evidence Before Assertions:** Görev bitti demeden ilgili test, derleme veya lint komutları fiilen çalıştırılıp çıktısı teyit edilir.
- **Checkpoint Commits:** Conventional Commits (`feat`, `fix`, `refactor`, `test`, `chore`). Bağımsız modül, subagent çıktısı veya önemli aşama bitince bekletilmeden atomik checkpoint commit atılır.

## 🌐 Tarayıcı Otomasyonu (`/browser`)
- Chrome 9222 kapalıysa: `google-chrome-stable --remote-debugging-port=9222 --user-data-dir="$HOME/.config/chrome-debug"`.
- **Vivaldi istendiğinde (veri kaybı olmadan):** Ana profili (`~/.config/vivaldi`) öldürme/ezme. Mevcut oturuma `vivaldi://inspect/#remote-debugging` açıkken `~/.config/vivaldi/DevToolsActivePort` üzerinden CDP/WebSocket ile bağlan; izole örnek için `--user-data-dir="$HOME/.config/vivaldi-debug"` kullan. (Yerleşik `/browser` dahili tarayıcı kullanır; Vivaldi `chrome_devtools` MCP/CDP ile yürütülür.)

## 🧠 Merkezi İkinci Beyin (`/home/melih/Sync/Obsidian/Agent`)
Vault daima aktiftir. Melih aksini ("kaydetme") belirtmedikçe önemli karar, bilgi ve ilerlemeleri kaydet.
- Her işte `/home/melih/.gemini/antigravity/skills/beyin/SKILL.md` akışını uygula; başlangıçta `🔮 850-Companion/` (`Core.md`, `Kurallar.md`, `Last-Session.md`, aktif `Threads.md`) dosyalarını dikkate al.
- **Kayıt & Arama (`PY=/usr/bin/python3`, `B=/home/melih/Sync/Obsidian/Agent/beyin.py`):**
  - Bilgi/karar: `$PY $B note-create --file <json>` veya `knowledge/` MD + `sync`
  - Görev: `$PY $B task-create --file <json>` · Arama: `$PY $B context "<sorgu>"`
  - Kapanış: `Last-Session.md` (yalnız kendi kartın) + `Threads.md` güncelle → `$PY $B receipt --file <json> --harness antigravity` → `$PY $B sync`.
  - **Kişisel günlük (`Personal-Obsidian`):** Otomatik yazma kapalı; yalnız Melih açıkça isterse.

## 🤖 Çoklu Model ve Hibrit Subagent Orkestrasyonu
İki modlu çalışır:
1. **`Orchestrator (Neon)` / `Orchestrator (Carbon)` aktifken:** Yerleşik Plan–Execute (`Neon`/`Carbon` planlar → `exit_plan_mode` → yerleşik `Gemini 4 Hydrogen` uygular ve doğrular). **Codex Subagent Kuralı:** Geliştirme, test ve bağımsız kod incelemesinde `codex exec --ephemeral -C <dizin> -s workspace-write "[SUBAGENT] ..."` (incelemede `-s read-only`) komutunu aktif ve sık bir CLI subagent olarak kullan; paralel iş veya kota kalkanı için diğer dış CLI işçilerini de seçebilirsin.
2. **Düz modeller (`Gemini 4 Neon/Carbon/Hydrogen`, Codex veya manuel mod):** Saf Orkestratör (Zero Direct Coding) — uygulama kodunu doğrudan `write_file`/`edit_file` ile yazma; dış CLI işçilerine devret (Seviye 0 Ollama → 1–4 `opencode` ücretsiz/OpenRouter/NIM/Groq → 5 `agy` Gemini → 6 `codex exec` → 7 `agy` 3P Claude → 8 `copilot`). Ana ajan yalnız planlama, dağıtım, doğrulama, checkpoint commit ve Beyin senkronizasyonu yapar.
- **Bağımsız Kota & Bağlam:** `opencode` limitinde sırayla Seviye 1→2→3→4 dene; Antigravity `gemini` ve `3p` havuzlarını `codexbar usage --provider antigravity --format toon` ile ayrı değerlendir; yerel Ollama çağrılarında ilgili dosya içeriğini prompta enjekte et.
- **Tam Katman Tablosu & Headless CLI Komutları (Tek Kaynak):** `/home/melih/Sync/Obsidian/Agent/knowledge/coklu-model-hibrit-subagent-orkestrasyonu.md` (CLI işçi çağırmadan önce gerekiyorsa bu dosyayı oku).
