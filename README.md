# claude-agents

Claude Code kullanırken kredi ve Opus kullanım limitini daha az harcamak için hazırlanmış ajanlar.

## Nasıl çalışır?

Ana sohbet pahalı modelde (Opus) çalışır ve her turda o ana kadar okunan her şey yeniden gönderilir. Kodun tamamını okumak, uzun test çıktıları, git logları ve web sayfaları ana sohbeti şişirir ve krediyi hızla bitirir.

Bu repo, bu ağır ama basit işleri **ucuz modelde (Haiku)** çalışan dört yardımcı ajana devreder. Ajan işi kendi ayrı bağlamında yapar ve ana sohbete sadece birkaç satırlık özet döner. Böylece Opus sadece düşünme, karar verme ve kod yazma kısmında harcanır.

| Ajan | Ne yapar |
|---|---|
| `researcher` | Kodda arama yapar, dosya okur, "bu nasıl çalışıyor?" sorusunu cevaplar. Dosya:satır referanslarıyla kısa özet döner. |
| `command-runner` | Test, build, lint, kurulum gibi uzun çıktılı komutları çalıştırır. Sadece geçti/kaldı bilgisini ve önemli hata satırlarını döner. |
| `git-helper` | Git işlerini (status, diff, log, commit, branch, push) yapar ve kısaca özetler. |
| `web-researcher` | Web'de doküman ve hata mesajı araştırır. Sadece cevabı ve kaynak linklerini döner. |

Kurulum ayrıca `~/.claude/CLAUDE.md` dosyasına kısa bir kural bloğu ekler. Bu blok Claude'a ağır işleri bu ajanlara göndermesini söyler. Yani senin özel bir şey yazman gerekmez, Claude kendisi yönlendirir.

## Kurulum (her bilgisayarda bir kez)

**Windows (PowerShell):**

```powershell
git clone https://github.com/itsravn/claude-agents.git
cd claude-agents
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**macOS / Linux:**

```bash
git clone https://github.com/itsravn/claude-agents.git
cd claude-agents
./install.sh
```

Sonra açık Claude Code pencerelerini kapatıp yeniden aç. Kurulduğunu görmek için Claude Code içinde `/agents` yaz, dört ajan listede görünmeli.

Kurulum kullanıcı seviyesinde olduğu için **bütün projelerinde** geçerli olur. `~/.claude/CLAUDE.md` dosyanda kendi kuralların varsa silinmez, blok sona eklenir.

## Güncelleme

Repoda bir şey değiştiğinde her bilgisayarda:

```bash
cd claude-agents
git pull
./install.sh            # Windows'ta: powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Betik eski bloğu silip yenisini yazar, tekrar çalıştırmak güvenlidir.

## Ek tasarruf: context-mode eklentisi

[context-mode](https://github.com/mksglu/context-mode), komut ve araç çıktılarını bağlama hiç sokmadan işleyen bir eklentidir. Ajanlarla birlikte iyi çalışır. Her bilgisayarda Claude Code içinde bir kez şunları yaz:

```
/plugin marketplace add mksglu/context-mode
/plugin install context-mode@context-mode
```

Sonra Claude Code'u yeniden başlat ve `/context-mode:ctx-doctor` ile çalıştığını kontrol et.

## İşe yarıyor mu? Nasıl ölçerim?

- `/context`: Ana sohbetin bağlamının ne kadar dolu olduğunu gösterir. Ajanlarla bu daha yavaş dolmalı.
- `/usage`: Plan limitlerinden ne kadar harcadığını gösterir. Kurulumdan önce ve sonra benzer bir iş günü karşılaştırabilirsin.

## Ekstra ipuçları

- Konu değiştirirken `/clear` yaz. Eski sohbet her turda tekrar gönderilir ve kredi yer.
- Basit işler için `/model sonnet` ile Sonnet'e geç. Opus'u zor işlere sakla.
- Claude bir ajanı kullanmıyorsa açıkça söyleyebilirsin: "bunu researcher ajanıyla araştır".

## Dosyalar

- `agents/`: Ajan tanımları. Kurulumda `~/.claude/agents/` içine kopyalanır.
- `global/CLAUDE.md`: Yönlendirme kuralları. Kurulumda `~/.claude/CLAUDE.md` sonuna eklenir.
- `install.sh`, `install.ps1`: Kurulum betikleri.
