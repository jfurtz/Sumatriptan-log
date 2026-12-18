# Sumatriptan-log

Lille log over indtag af sumatriptan med PDF-eksport. Ingen login – kun til brug på hjemmenetværket.

## Opsætning via ZimaOS' UI

1. Læg projektet i et nyt GitHub-repo `sumatriptan-log` (branch `main`). GitHub Actions bygger imaget til `ghcr.io/<bruger>/sumatriptan-log:latest`.
2. På GitHub: Packages → sumatriptan-log → Package settings → Change visibility → Public.
3. ZimaOS: App Store → "+" (Custom Install) → Docker Compose → indsæt indholdet af `docker-compose.yml` → Submit.
4. Appen dukker op på ZimaOS' forside. Åbn den, eller gå til `http://<server-ip>:8095`.

Data ligger i `/DATA/AppData/sumatriptan-log/data/entries.json` – tag backup af den fil.
Er brugernavnet ikke `jfurtz`, så ret `image:` i compose-filen.
