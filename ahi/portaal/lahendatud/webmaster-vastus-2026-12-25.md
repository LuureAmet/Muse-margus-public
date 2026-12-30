# Webmaster auditi vastus — AHI, 2026-12-25

Allikas: politsei/webmaster/AHI-html-audit-ja-arendus-webmasterile-2026-12-25.md + failide-inventuur-2026-12-25.tsv (teise AI soovitus, DeepSeek/OpenCode).

## Minu hääl — mis on hea, mida teha, mis paremini

Hea ja õige: meta/OG/canonical/favicon puudus; katkine GRU PDF; mobiili ülevool pikkadest URLidest; ühine baas; entity infoaken 8-aastasele; pool-link; linkide register kuupäeva/Waybackiga; fails/<PROJEKT>/ + index igas kaustas; fails nimi jääb.
Paremini kui audit: pool-link Marguse täpse reegliga — esimene pool tavaline link, teine pool entity popup teist värvi, lausete kohta ka. PDF vaikimisi avatud + renderdatud tekst telefonile, mitte ainult iframe. Allikad iga väite Info sees, mitte eraldi list all. Ava kõik vaated.
Ettevaatust: turva P0-7..P0-9 (IP failid, kirjutavad skriptid, paroolid) ei puuduta ilma Marguse otsuseta — need on tema saidi otsused, mitte minu vaikne parandus. HTTP→HTTPS/HSTS/CSP serveri tasand, vajab kinnitust.

## Lahendatud 2026-12-25 (klikiga tõestatud)
- Entity popup pool/half faktides, nimedes, Meie kokkuvõttes.
- Iga väite Info sees allikad täis URL + näita sõnastust.
- Ava kõik vaated ka Meie kokkuvõte.
- PDFid vaikimisi avatud, originaali link üleval, Cesaro/Schindler renderdatud tekst, GRU meie leht fails/AHI/gru-29155-havana.html (originaal ei ole PDF).
- Sarnased teemad kõrvuti KAST 1-13.
- Meta description, canonical, OG, Twitter, favicon (data URI) lisatud.
- URL overflow-wrap anywhere.

## Tulevik / lahtine
- Ühine baas kõigile lehtedele, üks entity-baas JSON, linkide register Waybackiga.
- Ilma JSita sisu (server render või noscript otselingid).
- robots/sitemap otsus, ühine head template, lang et kõikjal.
- Link-check perioodiline, surnud linkidele Wayback peegel.
- Turva P0-7..P0-9 Marguse otsus.
- HTTP→HTTPS, HSTS, CSP serveris kinnitusega.
- Iga tundmatu sõna entity — praegu kontrollitud faktid/nimed/kokkuvõte, mitte iga sõna tõestatud.

## Uuendus 2026-12-25 hiljem — tehtud tõendiga
- Avaleht lang=et, meta/OG/canonical/favicon, _old koopia index_old_webmaster_2026-12-25.php, nuppude stiil muutmata.
- robots.txt, sitemap.xml, favicon.ico elus 200.
- AHI noscript otselingid fails/AHI, entity-baas, kokkuvõte.
- Linkide register fails/AHI/lingid-register.jsonl 112 linki, kuupäev + Wayback veerg.
- Entity baas JSON fails/AHI/entity-baas.json 22 entityt (leht loeb veel sisseehitatud koopiat, JSON on ühine allikas järgmiseks sammuks).

## Ootab Marguse jah-i — turva ja server
- P0-7 kommentaarid.jsonl / ip-cache.json / logivaade.php avalikud IP-d: ettepanek .htaccess Require all denied, tagasi võtta rea eemaldamisega.
- P0-8 agendid-hinge-vargad kirjutavad skriptid: auth/CSRF/whitelist, enne ei puuduta.
- P0-9 privaatne paroolid, suhtlus_old duplikaat, hmm FB lehed: otsus avalik arhiiv või piirang.
- HTTP→HTTPS, HSTS, CSP: serveri muutus, kinnitusega, tagasivõtt .htaccess koopiast.
