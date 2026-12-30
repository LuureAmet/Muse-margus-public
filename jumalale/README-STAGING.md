# Staging pakk: jumalale

Koopia avaldamiseks ette valmistatud 2026-12-30. Seda pakki ei ole veel avaldatud.
Sissepääs: `index.html`.
Allikas: Esileht `hosting/jumalale-mobiil-menuu-2026-12-23/logi-link-2026-12-28/index.html` (Malaki lõpp ja piibli logi link, viimane elus versioon registri järgi), versioonid `kaart-2026-12-26/` kaustast, logi `spells-prayers/piibli-logi-2026-12-28/piibli-logi.html`, kell `spells-prayers/bible-clock/publish/piibli-kell.html`.

## Väljajäetud
- `spells-prayers/piibli-logi-2026-12-28/index.html` duplikaat (sama sisu kui piibli-logi.html, 2,59 MB) ja `build.py`.
- Vanemad esilehe variandid hosting kaustas (index-live, index-uus, v2-live, v3-live jms), pakis on v1, v2 ja v3 beta kõrvalversioonidena.

## Puuduvad sõltuvused ja märkused
- KRIITILINE PUUDUJÄÄK: tõlkemoodulid `data/*.js` (33 moodulit, sh book-index.js, sources.js, Est.js, KJV.js) ei ole kohalikus puus leitud; ilma nendeta esilehe lugeja tõlkeid ei lae. Moodulid olid ainult serveris.
- Esilehe lingid DEVLOG.html, QURAN.html, HEBREW.html, MAPS.html, ORIGINAL.html, SCRIPTURES.html, TALMUD.html, TOOLS.html, SOURCES.md ja favicon.svg sihtmärgid puuduvad kohalikus puus.
- `piibli-logi.html` ja `piibli-kell.html` on iseseisvad lehed ja töötavad ilma mooduliteta.

## Saladuste skann
- Sõnaotsingu tabamusega faile (token/password/api_key/zuliprc/private key sõnana): 3.
- Saladuse omistuse mustriga faile (võti või parool koos väärtusega, privaatvõtme päis): 0.
- .env või zuliprc faile: 0.
- Skanni tõttu eemaldatud faile: 0.
- Skann ei hõlma seda README faili ennast, sest siin on otsisõnad nimetatud.
