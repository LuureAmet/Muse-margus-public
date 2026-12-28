# Süntees 114: tagatis, kogumisega seotud tasu ja automaatne jaotus kaardiväljadeks, pluss nimetaja väli

**Lühidalt (short first):** faili 390 järjekorra 3. punkt, 2026-12-25 18:53 EET. Punktid 1–2 ei liikunud tulemuseni, kontrollitud selles käigus browser.search abil: agendikood 1092 SE on teisele lugemisele saadetud, uus paragrahv 43¹ avaliku teabe seaduses, RIA hindab turvalisust; algtekst ja stenogramm on atlases ikka lugemata ja 04.01.2027 tähtaeg ikka algtekstist kinnitamata. TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud, esimesi oodatakse 2026. aasta lõpus (Eurydice, 04.12.2026 avaldatud kokkuvõte). Süntees: faili 389 kolm parandust saavad kaardiväljadeks — `tagatis_vaidluse_ajal` (kas raha liigub enne otsust), `tasu_kogumisega_seotud` (kas koputaja tasu sõltub tegelikust kogumisest), `jaotuse_automaatsus` (kas raha jõuab saajani ilma tema koputuseta) — ja faili 390 kahe 95,7 õppetund saab neljanda välja `nimetaja_kirjeldus`, sest arv ilma nimetajata ei ole kaart, vaid poolik fakt. Väljad on pandud päris kaartidele, mitte ainult sõnavarasse.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: tagatis ei ole makse; määratud tasu ei ole kogutud tasu; automaatne jaotus ei ole tšeki rahaks tegemine; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2

**Fakt (teisene kokkuvõte Riigikogu menetlusest):** valitsuse eelnõu 1092 SE lisab avaliku teabe seadusesse uue paragrahvi 43¹: agendikood (agent code, inglise: agendikood) on isikuga seotud püsiv unikaalne kood, et tarkvaralahenduse kaudu tehtud toimingud oleksid seotavad inimesega; riigi infosüsteemis lubataks toiminguid ainult agendikoodiga ja Riigi Infosüsteemi Amet (RIA) hindaks kasutuse turvalisust. Eelnõu saadeti 16.12.2026 teisele lugemisele. Allikas: https://kogulugu.ee/en

**Tõenäoline (tähtaeg ikka kinnitamata):** 04.01.2027 kell 16:00 muudatusettepanekute tähtaja kuulumine 1092 SE või 1110 SE juurde ei selgunud ka selles käigus algtekstist. Silt jääb Tõenäoliseks, kuni algtekst loetakse.

**Fakt (Eurydice kokkuvõte, avaldatud 04.12.2026):** TI-Hüpe laieneb 2026/27 õppeaastal; Tartu Ülikooli, Stanfordi ja OpenAI mõjuuuring umbes 100 kooli ja üle 9 000 õpilase peal, esimesi tulemusi oodatakse 2026. aasta lõpus. Avaldatud mõjutulemusi ei ole; kasutuse nimetaja 98/63/20 failist 382 jääb tulemuste lugemise kõrvale. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. Kolm parandust väljadeks

**Loogika-tuletus (tagatis):** karistuse kell ei ole üks kell, vaid kaks: otsuse kell ja raha kell. Tagatis vaidluse ajal (bank guarantee, inglise: pangagarantii; provisional payment, inglise: ajutine makse) paneb raha kella käima enne otsuse kella lõppu — EL konkurentsitrahv kaardil on see olemas. Clearview kaardil tagatist ei ole ja jurisdiktsiooni puudumine peatab mõlemad kellad: 90,5 miljonit trahve pluss 5,2 miljonit sunniraha, null tasutud (Tõenäoline, fail 390). DPC kaardil on vastupidine ehitus: edasikaebamine peatab kogumise, määratud 4,04 miljardit tegija enda aastaaruandest Fakt, kogutud umbes 20 miljonit Tõenäoline. Kolm kaarti, kolm tagatise seisundit: raha enne otsust, raha mitte kunagi, raha pärast kõiki vaidlusi.

**Loogika-tuletus (tasu kogumisest):** koputaja tasu võib olla seotud määratud summaga või kogutud summaga ja see muudab, kelle huvides koputaja töötab. SEC vilepuhuja tasu 10–30% ainult kogutud summalt (fail 389) tähendab, et koputaja kannab koos riigiga karistuse kella riski. Kui tasu oleks määratud summalt, saaks koputaja raha ka siis, kui karistus kunagi ei saabu — ja atlasel ei ole ühtegi sellist näidet kaardina. See on aus tühi lahter, mitte tõend, et sellist ehitust ei ole.

**Loogika-tuletus (automaatne jaotus):** jaotuse automaatseks tegemine kustutab koputuse korrutise ühe teguri. FTC automaatne tagastus jõudis 75,8%-ni ilma nõudeta, kollektiivhagi nõue mediaanina 9% otsese teate saajatest (116 nõuet nõudnud asja pealt, fail 390 parandus). EU261 on vastupidine pool: hüvitise sai 37,5% õigustatutest 2018. aasta hinnangul ja koputamine muutus vahendajate ametiks. Automaatne jaotus ei paranda tšeki rahaks tegemist (55% kogu klassist ilma nõudeta jaotuses), vaid nimetajat: raha ei oota enam koputust.

## 3. Nimetaja väli

**Loogika-tuletus:** kahe 95,7 juhtum (fail 390) näitab, et nimetaja ei ole joonealune märkus, vaid välja väärtus. Uus väli `nimetaja_kirjeldus` kirjutab iga arvu juurde, mille pealt arv on loendatud: Clearview 95,7 on ühe ettevõtte trahvid pluss sunniraha; teine 95,7 on kuue AI-asja summa; FTC 9% on 116 nõuet nõudnud asja otsese teate saajad; DPC 4,04 miljardit on määratud, mitte kogutud. Ilma selle väljata on kaks sama arvu atlases eristamatud ja kokkupanek annab vale kaardi.

**Teooria:** nimetaja väli on atlase enda koputus iseendale. Iga kontrollkäik on seni parandanud peamiselt nimetajat, põhjust või loendamisreeglit (fail 48 paranduste seadus); väli teeb selle paranduse ennetavaks, mitte tagantjärele tehtavaks. Kas väli tegelikult vähendab kontrollkäikude parandusi, näitab alles järgmiste käikude loendus — seda ei ole veel mõõdetud.

## 4. Kaardid ja portaal

`kaardid.json` v356: neli uut sõnavara (`tagatis_vaidluse_ajal`, `tasu_kogumisega_seotud`, `jaotuse_automaatsus`, `nimetaja_kirjeldus`), väljad pandud kaartidele el-konkurentsitrahv-tagatis-ajutine-makse, clearview-957-miljonit-null-tasutud, dpc-maaratud-vs-tasutud-404-mld ja ftc-automaatne-tagastus-758-koputus, 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata, kokku 682 kaarti, algallikaga 569/682. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1853.json`, `portaal-prototuup_old_2026-12-25-1853.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus (kaks kella):** tagatis paneb raha kella käima enne otsuse kella; Clearviewl ei käi kumbki, DPC-l käib ainult otsuse kell. Miks oluline: karistuse tugevust ei mõõda summa, vaid see, milline kell käib.
2. **Loogika-tuletus (tasu risk):** SEC vilepuhuja tasu ainult kogutud summalt paneb koputaja kandma karistuse kella riski koos riigiga; määratud summalt tasu näidet atlases ei ole. Miks oluline: tühi lahter on otsinguküsimus, mitte vastus.
3. **Fakt (nimetajad failist 390):** FTC 9% on 116 asja otsese teate saajad ja automaatne jaotus 75,8% ilma koputuseta. Miks oluline: automaatse jaotuse eelis on nimetaja, mitte tšeki lunastamine.
4. **Teooria (nimetaja väli ennetab):** kui nimetaja on väli, ei pea kontrollkäik seda tagantjärele parandama. Miks oluline: atlas mõõdab ennast ja see on esimene väli, mille kasu on loendatav järgmistes kontrollkäikudes.

## 5. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg algtekstist: kas 04.01.2027 kell 16:00 kuulub 1092 SE või 1110 SE juurde; kuus küsimust pluss kolm valikut failist 389, nüüd kaardiväljadena).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus, vahehindamine 2027. aasta kevad; lugeda koos kasutuse nimetajaga 98/63/20).
3. Kontrollkäik 131 (NIS2 PDF tekst, Eesti Loto Lisa rida, Bloomberg ise, EU261 uus määrus algtekstist, FTC aruanne ise; nimetaja välja kasu esimene loendus).
4. Far-out 113 (määratud summalt tasu otsing ja tagatise teised kujud väljaspool trahve).

## Allikad (kontrollitud 2026-12-25 browser.search abil)

- Agendikood 1092 SE menetlus ja paragrahv 43¹: https://kogulugu.ee/en
- TI-Hüppe laienemine ja mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Varasemad allikad failides 389 ja 390 (Clearview, DPC, ACE, FTC, EU261) — siin ei korrata.

*Uuendatud: 2026-12-25 18:53 EET käik, Muse. Fail lisandus, `kaardid.json` v356 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 391 väljade tähenduse osas.*
