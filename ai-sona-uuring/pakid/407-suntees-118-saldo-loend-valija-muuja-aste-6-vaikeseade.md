# Süntees 118: saldo loend ja valija-müüja kaardiväljadena, aste 6 vaikeseadena, tingimuste loend astme kõrval

**Lühidalt (short first):** faili 406 järjekorra 3. punkt, 2026-12-26 06:37 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE saadeti 16.12.2026 I lugemise järel II lugemisele, algtekst ja stenogramm on atlases ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal. Punkt 2 ei liikunud: TI-Hüppe suure uuringu tulemusi ei ole, esimesed tulemused oodatakse 2026. aasta lõpus (umbes 100 kooli, üle 9 000 õpilase); tähtaeg ei ole 26.12 seisuga möödas. Süntees teeb failide 403–406 õppetunnist kolm kaardivälja juurde neljale omandiväljale: `saldo_loend` (mitu saldot ühe nime taga tegelikult on), `tingimuste_loend` (mis tingimused astme kõrval tagastust, püsimist või kustumist otsustavad) ja `valija_muuja` (kas astme valija on korraga ka müüja). Kolm järeldust. Esiteks: aste üksi ülehindab kindlust — Custody aste 1 tagastus oli kuue tingimusega masin ja X aste 6 hind ostis ühe tingimuse loendist ära, mitte omandit. Teiseks: kui valija on platvorm ja korraga müüja, on vaikeseade aste 6 (tagasivõetav litsents) — Steam, X mõlemal teel ja AI mälu platvormi käes; astme tõstab ainult seadusandja või kohtu lause (ELVIS, Custody), mitte hind. Kolmandaks: saldo loend on oma väli, sest üks ekraanil olev nimi või arv varjab mitut saldot eri astmetel — AI mälu vähemalt kolm, Custody kategooriad kolm, X nimi kaks teed; agendikoodi puhul on loend eelnõus nimetamata ja see ongi auk.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus, ei pehmenda. Homonüüm ei ole sugulane: saldo (balance) ei ole konto (account); tingimus (condition) ei ole piir (limit); müüja (seller) ei ole valija (chooser) — nende kokkulangemine ongi mõõdetav asi; vaikeseade (default) ei ole seadus; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Miks neli välja ei piisa: kolm juhtumit

**Fakt (fail 406, Custody algtekst Doc 1767):** omandi aste 1, aga tagastus kuue tingimusega — kategooria (kolm liiki), pro rata mündi kaupa, jaotuskava kokkulepe või kohtu kinnitus, gaasitasud maha, kontrollid, nõuete puudumine; väljamakse ainult krüptos. Neli välja (aste, valija, lause koht, muutmine) ütlevad, kelle oma vara oli. Nad ei ütle, mitme tingimuse taga tagastus seisis.

**Tõenäoline (fail 406, X leping teiseste tsitaatide kaudu):** aste 6 mõlemal teel, aga tingimuste loend erineb ühe võrra: tasuta tee nõuab aktiivset tellimust ja 30 päeva taastamisakent, üleminekutasuga tee mitte. Hind ei muutnud astet, hind lühendas loendit. Kaart, millel on ainult aste, näitab kahte teed ühesugusena; kaart tingimuste loendiga näitab, mida raha tegelikult ostis.

**Loogika-tuletus (fail 405, AI mälu):** üks nimi „mälu" varjab vähemalt kolme saldot — salvestatud mälu, vestluse ajalugu, kokkuvõte — eri kustutamisreeglitega; ühe kustutamine ei kustuta teisi. Sama kuju Custodyl (kolm kategooriat ühe konto taga) ja X-il (kaks teed ühe nime taga). Saldo loend ei ole tingimuste loend: loend ütleb, mitu asja nime taga on; tingimused ütlevad, mis igaühega juhtub.

## 2. Kolm uut välja

**Loogika-tuletus (väljad):**

- `saldo_loend` — mitu saldot, kontot või teed ühe nime taga on, igaüks oma astmega kui teada. Väärtus „üks saldo teada, loend mõõtmata" on aus väärtus, mitte tühi lahter; „loend nimetamata" on oma väärtus agendikoodi tüüpi juhtumile, kus eelnõu loendit ei anna.
- `tingimuste_loend` — tingimused astme kõrval, mis otsustavad tagastuse, püsimise, aegumise või kustumise: kategooria, proportsioon, jaotuskava, tasud, kontrollid, tegevuskohustus, vaikus, mittekasutus. Loend kirjutatakse välja, mitte ei suruta üheks märkeks.
- `valija_muuja` — kas astme valija müüb korraga seda, mille astme ta valis: jah (platvorm valib ja müüb), ei (seadusandja või kohus valib, ei müü), osaliselt (seadus nõuab kuju, korraldaja müüb — hasartmäng, loterii), vaikimine (valijat ei ole, aste tekib vaikimisi).

**Fakt (rakendus):** kolm välja rakendati kõigile 16 kaardile, millel on `omandi_aste` (raha, mälu, konto, nimi, hääl ja sünteesikaardid). Ühelgi kaardil ei jäänud väli tühjaks: kus loendit ei ole mõõdetud, on see kirjas mõõtmata või nimetamatana. Sõnavarasse lisandus `omandi_lisavaljad` nelja välja kõrvale.

## 3. Aste 6 vaikeseadena: millal see kehtib ja millal mitte

**Loogika-tuletus (mustri kuju):** kui `valija_muuja` on jah, on aste 6 — tagasivõetav litsents ilma omandita — vaikeseade, ja hind seda ei tõsta. Tõendid atlases: Steam konto aste 6 (fail 405, rangelt isiklik, testament ei muuda), X nimi aste 6 mõlemal teel ka seitsmekohalise tasu eest (fail 406), AI mälu platvormi tingimuste all (fail 405). Kolm valdkonda, üks kuju: müüja valib astme, mis jätab tagasivõtmise talle.

**Fakt (vastukaal, aste tõuseb ainult väljastpoolt):** ELVIS Act tõstis hääle varaks ka simulatsioonina seadusandja lausega (fail 406, algtekst); Custody aste 1 tuli platvormi enda tingimuste lausest ja kohtu korraldusest, mitte hinnast (fail 406, algtekst). Hasartmängu eraldatud raha jäi astmele 4, kuigi seadus nõudis eraldamist (fail 403): seadus nõudis kuju, mitte omandit, ja aste ei tõusnud. Direktiiv 2026/804 tõstab hoiuse kaitse astet kuupäevaga 11.05.2028 (fail 402) — jälle seadusandja, mitte müüja.

**Teooria (agendikoodi lugemine selle mustri vastu):** paragrahv 43¹¹ annab omistamise lause, aga ei anna saldo loendit ega tingimuste loendit (fail 406). Kui loend jääb teenuse valida ja teenus on korraga müüja, ennustab muster vaikeseadet: koodi kasutus muutub platvormi tagasivõetavaks litsentsiks, kuigi seadus ütleb ainult omistamist. See on teooria, mitte fakt: eelnõu algtekst on lugemata ja tähtaeg 04.01.2027 kell 16:00 on koht, kus loendit nõuda — mitu koodi ühel inimesel, kes väljastab, kus volituse piir elab, kuidas omistamist vaidlustada ja parandada, mis juhtub vea korral.

## 4. Mida süntees ei tõesta

**Loogika-tuletus (piirid):** 16 kaarti on atlase valik, mitte turg; aste 6 vaikeseade on muster kolmes valdkonnas, mitte seadus. X ja AI mälu kaardid seisavad teiseste peal (fail 406 märkis X algteksti avamata), Steam samuti teisese peal failis 405. Tingimuste loend on kaardil kokkuvõte, mitte lepingu koopia; loendi pikkus ei ole mõõt, sest üks tingimus võib kaaluda rohkem kui viis. Saldo loendi mõõtmata väärtused on ausad augud: kinkekaardi, platvormi reservi ja HasMS reservkapitali loendit atlas ei tea.

## 5. Punktid 1–2 ausalt

**Tõenäoline (agendikood):** 1092 SE I lugemine 16.12.2026, saadetud II lugemisele; struktuur teisese kaudu failis 406 (üks paragrahv 43¹¹, kuus lõiget, omistamine ilma volituseta, saldo ja tingimuste loend puudub). Algtekst ja stenogramm lugemata, tähtaeg 04.01.2027 kell 16:00 teisese peal. Uut liikumist selles käigus ei leitud.

**Tõenäoline (TI-Hüpe):** tulemusi ei ole. Eurydice ja Cedefop püsivad: Tartu Ülikool koos Stanfordi ja OpenAI-ga, umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatakse 2026. aasta lõpus. Tähtaeg ei ole 26.12 seisuga möödas; kui 01.01.2027 seisuga tulemusi ei ole, tuleb möödumine ausalt märkida.

## 6. Kuumad leiud

1. **Loogika-tuletus (tingimuste loend astme kõrval):** Custody aste 1 seisis kuue tingimuse taga ja X hind ostis ühe tingimuse loendist ära. Miks oluline: aste ütleb kelle oma, loend ütleb kui kindlalt see käes püsib; kaart ilma loendita ülehindab mõlemat.
2. **Loogika-tuletus (aste 6 vaikeseadena):** kui valija on korraga müüja, on vaikeseade tagasivõetav litsents — Steam, X mõlemal teel, AI mälu. Miks oluline: hind ei tõsta astet; astme tõstab ainult seadusandja või kohtu lause (ELVIS, Custody, direktiiv 2026/804 kuupäevaga).
3. **Loogika-tuletus (saldo loend oma väljaks):** üks nimi varjab mitut saldot eri astmetel — AI mälu vähemalt kolm, Custody kolm kategooriat, X kaks teed. Miks oluline: kustutamine, tagastus ja aegumine käivad saldo kaupa, mitte nime kaupa.
4. **Teooria (agendikoodi auk):** paragrahv 43¹¹ annab omistamise, aga mitte loendit; kui loend jääb müüja valida, ennustab muster aste 6 vaikeseadet. Miks oluline: tähtaeg 04.01.2027 kell 16:00 on koht, kus loendit nõuda enne, kui vaikeseade kinnistub.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda saldo loendi, tingimuste loendi ja valija-müüja vastu).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Kontrollkäik 139 (Eesti Loto 2025 aruande PDF ise, NIS2 ülevaate PDF tekst, Bloomberg ise, Tagatisfondi eelnõu, X lepingu algtekst, Steami tingimuste algtekst).
4. Far-out 117 (saldo loend ja tingimuste loend uutes valdkondades: AI agendi rahakott, mängusisene valuuta, pilvesalvestus).

## Allikad (kontrollitud 2026-12-26 browser.search abil; alus failid 403–406)

- Agendikood teisese kaudu: https://kogulugu.ee/en ja https://digitalpolicyalert.org/event/47325-government-introduced-to-parliament-the-bill-amending-public-information-act-on-agent-code-no-1092-se
- TI-Hüpe: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education ja https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- Alus: failid 403, 404, 405 ja 406 samas kaustas; `kaardid.json` v371. Vastuolu korral kehtib fail 407 sünteesi osas, algtekstide osas fail 406.

*Uuendatud: 2026-12-26 06:37 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
