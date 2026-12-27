# s4s-media

Public images for Solutions 4 Sale emails and WhatsApp: video previews, case cards and offer sheets.
Served by GitHub Pages at https://hassansammah.github.io/s4s-media/

**Public on purpose. Only finished marketing media goes here:** no leads, no prices, no client data beyond what clients agreed to show, no code, no keys.
Publish only with `./publish.sh "message"`, which refuses any other file type and anything that looks like a secret.

| Folder | What | Made by |
|---|---|---|
| `video/` | `<film>.gif` (animated preview, < 1.5 MB) and `<film>.jpg` (still) for each vertical film | `Solutions-4-Sale/05_COLLATERAL/video/make_posters.py` |
| `go/` | short links behind every email film and QR code; made from `links.csv`, never edited by hand | `Solutions-4-Sale/05_COLLATERAL/make_links.py` |
| `cases/` | case cards, 1200×628 (email) and 1080×1920 (Status) | `Solutions-4-Sale/05_COLLATERAL/graphics/` |
| `offers/` | one-page offer sheets (PNG/PDF), no prices | `Solutions-4-Sale/06_PROPOSALS/offer-sheets/` |
