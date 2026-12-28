# Süntees 113: neli tingimust suunaga, tõendi liikumine ja karistuse kell kaardiväljadena

**Lühidalt (short first):** faili 387 järjekorra 3. punkt, 2026-12-25 16:41 EET. Punktid 1–2 ei liikunud tulemuseni, kontrollitud selles käigus browser.search abil: agendikood 1092 SE I lugemine oli 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst atlases ikka lugemata; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole. Süntees failidest 385–387 neljas lauses. Esiteks: keelu suund ei ole viies tingimus, vaid esimese tingimuse väärtus — ühesuunaline keeld kaitseb vaikeseadet (pension, Wales, valijaregistreerimine), kahesuunaline keeld kaitseb otsust ennast (RDR, kahepoolne esindus) ja kumbki ei ole neutraalsus. Teiseks: sõltumatu loendaja tingimus lõhenes kaheks — loendaja võib olla sõltumatu, aga tõend tuleb loendatava enda käest ja võib andmata jääda (ACE: Google andis üle 850 küsitud sisuühikust kaks), nii et tõendi liikumine saab oma kaardivälja. Kolmandaks: keelu karistus ei ole üks seisund, vaid kell — määratud trahv, mille tasumine venib vaidluses aastaid (DPC: määratud 4,04 miljardit, tasutud teisese väitel umbes 20 miljonit), on vahendajale peaaegu sama odav kui karistuse puudumine, nii et karistuse kell saab oma kaardivälja. Neljandaks: loendamisreegli kirjutaja on kuues küsimus iga arvu juures — kaheksa osariiki, 74%, 37% ja 90% on kõik tõesed ainult koos reegliga, kes loendas ja mida; AI mälu jah loendatakse täna teenuse enda reegliga ja teenus on korraga koputaja, loendaja, tõendi hoidja ja karistuseta pool.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: vahendaja ei ole neutraalne sellepärast, et ta end nii nimetab; register ei ole turg; turundus ei ole definitsioon; määratud trahv ei ole tasutud trahv; sõltumatu loendaja ei ole sõltumatu tõend. Alus: failid 385, 386, 387; vastuolu korral kehtib fail 387 kahepoolse esinduse koosseisu, DPC arvude ja ACE nimetaja osas.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2 ei liikunud

**Fakt (Majandus- ja Kommunikatsiooniministeeriumi nädalainfo):** minister osales 16.12.2026 Riigikogu istungil, kus avaliku teabe seaduse täiendused (agendikood) olid I lugemisel. Muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 on atlases failidest 382–387; algtekst ja stenogramm on atlases ikka lugemata. Allikas: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

**Fakt (Eurydice):** TI-Hüppe mõjuuuring Tartu Ülikooli, Stanfordi ja OpenAI koostöös umbes 100 kooli ja üle 9 000 õpilase peal, esimesi tulemusi oodatakse 2026. aasta lõpus; avaldatud tulemusi otsing ei leidnud. Kasutuse nimetaja 98/63/20 failist 382 jääb tulemuste lugemise kõrvale. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

**Loogika-tuletus:** agendikoodi kuus küsimust failist 387 — keelu suund, loendamisreegli kirjutaja, vastuse aegumine, loendaja ja tema tasu, tõendi liikumine, vaikimine vs öeldud jah — on nüüd kõik kaardiväljad või väljade väärtused. Kui algtekst lõpuks loetakse, ei vasta atlas vabatekstiga, vaid täidab väljad ja võrdleb pensioni, RDR-i, ACE, DPC ja AI mälu ridadega samas tabelis.

## 2. Keelu suund on väärtus, mitte tingimus

**Loogika-tuletus (failide 385 ja 386 pealt):** neli tingimust jäävad neljaks. Suund elab esimese tingimuse sees ja tema väärtus ütleb, mida keeld kaitseb.

| Keelu väärtus | Mida kaitseb | Näited atlases | Hind |
|---|---|---|---|
| Ühesuunaline keeld karistusega | vaikeseadet: ei-vastust ei tohi õhutada ega raskeks teha | pensioni automaatliitumine, Walesi eeldatud nõusolek, automaatne valijaregistreerimine | jah-i kiitmine jääb vabaks; vaikimine loetakse täisjah-iks, kuigi teine värav lükkab selle ümber 26% vs 10% |
| Kahesuunaline keeld karistusega | otsust ennast: soovitus või lojaalsus ei saa olla mõlemalt poolt makstud | RDR komisjonikeeld 2012, kahepoolse esinduse keeld kaheksas osariigis | tasu kolib varjatud komisjonist nähtavaks arveks; keskmine nõustatud klient üle 150 000 naela varaga |
| Keeld karistusega, suund nimetamata | reeglit ennast | PSD2 tasuta väljumisega teade | väljumisuks antakse, uut valikut ei anta |
| Vabatahtlik silt | kedagi; silt ootab tulijaid | andmevahendajate register, 41 teenust kümnes riigis | register jääb tühjaks ja määrus läheb tühistamisele |
| Keeld puudub | koputaja kasu | AI mälu vaikeseade, rakenduste pood, FTC click-to-cancel pärast tühistamist | ukse hind kuni 30% kaardi 3–5% vastu; mälu jah eelvalitud nupuga |

**Loogika-tuletus:** suundade vahe ei ole tugevus, vaid kaitstav asi. Ühesuunaline keeld eeldab, et vaikeseade on hea ja teda tuleb kaitsta vahendaja kasu eest. Kahesuunaline keeld eeldab, et otsus on hea ainult siis, kui keegi ei maksa selle eest mõlemalt poolt. AI mälu puhul on vahe otsustav: ühesuunaline keeld keelaks ei-vastuse raskendamise ja eelvalitud jah-i, aga jätaks teenuse jah-kiitmise vabaks; kahesuunaline keeld keelaks ka mälu pealt teenimise ja mälu väljalülitaja halvema teenuse. Kumbki ei ole atlases AI mälule olemas; mõlemad on olemas mujal ja mõlema hind on mõõdetud.

**Teooria (kontrollitav, faili 385 teooria täpsustus):** kui AI mälule keeld tuleb, tuleb ta ühesuunaline, sest seadusandja kaitseb vaikeseadet harvem kui otsust ja ühesuunaline keeld on odavam kirjutada. Vaadeldav märk: esimene reegel keelab nuppude kuju ja klikkide arvu erinevuse, mitte teenuse kasu mälu jah-ist.

## 3. Tõendi liikumine: loendaja sõltumatus ei kata tõendi päritolu

**Fakt (Appeals Centre Europe, inglise: Euroopa apellatsioonikeskus, ACE, enda teade 17.11.2026, fail 387):** kolmas läbipaistvusaruanne oktoober 2025 – september 2026: umbes 43 000 vaidlust aastas; juhtudel, kus sisu sai üle vaadata, tühistati platvormi otsus 74% juhtudest; Google'ilt küsiti üle 850 sisuühiku, mis ei olnud enam avalikult nähtavad, ja saadi kaks. Allikas: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/

**Loogika-tuletus:** faili 385 kolmas tingimus „sõltumatu loendaja" varjas kahte eri asja: kes loendab ja kelle käest tuleb loendatav materjal. ACE loendab sõltumatult, aga materjal tuleb platvormi käest ja platvorm võib selle andmata jätta; siis loendab loendaja tühja kohta. Pensionis tuleb tõend palgaandmetest ja riik loendab ise; RDR-is tuleb tõend FCA enda järelevalvest; AI mälus tuleb tõend teenuse enda kirjetest ja loendajat ei ole üldse. Seega saab tõendi liikumine oma välja nelja väärtusega: tõend liigub sõltumatult / tõend tuleb loendatava käest kohustusega / tõend tuleb loendatava käest ja andmata jätmine on võimalik / tõendit ei liigu, loendajat ei ole. Vaidlustamise korrutis failist 63 saab sellega neljanda osa: koputus anti, tõend liikus, koputus vaadati sisuliselt, otsus tühistati. ACE näitab, et teine osa võib olla kõige nõrgem: 850 küsitust kaks on korrutis, mille ülejäänud osad ei päästa.

## 4. Karistuse kell: määratud ei ole tasutud

**Tõenäoline (teisesed DPC 2025 aastaaruande pealt, fail 387):** Iirimaa Data Protection Commission (inglise: andmekaitsekomisjon, DPC) sai 2025. aastal 16 160 uut juhtumit, tegi neli suurt uurimist ja määras trahve 530,77 miljonit eurot; alates 2018. aastast määratud kokku 4,04 miljardit, tasutud ühe teisese väitel umbes 20 miljonit, umbes 87% otsustest vaidlustatakse. Allikas: https://www.recordinglaw.com/world-laws/world-data-privacy-laws/ireland-data-privacy-laws/

**Loogika-tuletus:** keelu väärtus „karistusega" varjas kella. Karistus võib saabuda mõõdetavalt, võib olla määratud ja vaidluses venida, võib olla olemas ilma mõõdetud kellata või puududa. Vahendaja jaoks on need neli eri hinda: saabuv karistus muudab käitumist enne rikkumist, veniv karistus muudab käitumist ainult raamatupidamises, mõõtmata kellaga karistus on lubadus ja puuduv karistus on silt. Seega saab karistuse kell oma välja. Pensioni õhutamiskeeld ja RDR komisjonikeeld on atlases karistusega, aga nende kella — kui kiiresti ja kui kindlalt hind saabub — atlas mõõtnud ei ole; see aus tühi koht kirjutatakse väärtusena „karistus olemas, kell mõõtmata", mitte ei arvata täis. AI mälu ja rakenduste poe kaartidel on karistus puudub ja see on mõõdetud seisund, mitte tühi väli.

## 5. Loendamisreegli kirjutaja on iga arvu kuues küsimus

**Loogika-tuletus (faili 387 pealt):** kontrollkäik 129 parandas neli arvu ja ükski parandus ei muutnud arvu ennast: kaheksa osariiki jäi kaheksaks, aga koosseis sõltub loendamisreeglist; 4,04 miljardit jäi, aga määratud ei ole tasutud; 74% jäi, aga nimetaja on sisuliselt vaadatud juhud; 65% jäi ja sai nimetaja 2 698. Iga arvu juures on seega kuus küsimust: keelu suund, loendamisreegli kirjutaja, vastuse aegumine, loendaja ja tema tasu, tõendi liikumine, vaikimine vs öeldud jah. Arv ilma reegli kirjutajata on turundus ka siis, kui arv on õige. AI mälu jah-i päritolu — öeldud, vaikitud, eelvalitud — ei avalda keegi, sest reegli kirjutaja on teenus ise ja jaotus oleks halb uudis; Catacrawl failist 379 näitas, et ei-vastuste loendamine on odav valik, mitte tehniline piir.

## 6. Mis süntees kaardiväljadeks teeb

**Loogika-tuletus:** kaks uut sõnavara, üks nähtav parandus olemasolevale väärtusele; väljad pannakse kaartidele, kus näide on juba atlases.

- `toendi_liikumine`: tõend liigub sõltumatult / tõend tuleb loendatava käest kohustusega / tõend tuleb loendatava käest, andmata jätmine võimalik / tõendit ei liigu, loendajat ei ole / ei kohaldu.
- `karistuse_kell`: karistus saabub mõõdetavalt / karistus määratud, tasumine venib vaidluses / karistus olemas, kell mõõtmata / karistus puudub / ei kohaldu.
- Parandus nähtavalt: DPC kaardi `soltumatu_loendaja` väärtus „sõltumatu loendaja olemas" ei olnud sõnavaras; õige väärtus on „loendab sõltumatu". Vana ei kustutata, parandus on siin ja INDEX-is.

## 7. Kaardid ja portaal

`kaardid.json` v353: 1 uus sünteesikaart sildiga Loogika-tuletus (neli tingimust suunaga, tõendi liikumine, karistuse kell), kaks uut sõnavara ja väljad olemasolevatel kaartidel (ACE, DPC, pension, RDR, kahepoolne esindus, rakenduste pood, AI mälu vaikeseade), kokku 678 kaarti, algallikaga 566/678. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1641.json`, `portaal-prototuup_old_2026-12-25-1641.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus (suund on väärtus):** ühesuunaline keeld kaitseb vaikeseadet, kahesuunaline kaitseb otsust; AI mälule ei ole kumbagi. Miks oluline: esimene tulevane reegel näitab oma suunaga, mida seadusandja kaitseb — vaikeseadet või otsust.
2. **Fakt (tõend ei liigu):** ACE sai 43 000 vaidlust ja tühistas 74% sisuliselt vaadatud otsustest, aga Google andis üle 850 küsitud sisuühikust kaks. Miks oluline: sõltumatu loendaja ilma tõendi liikumiseta loendab tühja kohta; korrutisel on nüüd neli osa.
3. **Tõenäoline (karistuse kell):** DPC määras alates 2018 trahve 4,04 miljardit, tasutud teisese väitel umbes 20 miljonit. Miks oluline: veniv karistus on vahendajale peaaegu sama odav kui puuduv karistus; kella tuleb mõõta, mitte eeldada.
4. **Loogika-tuletus (reegli kirjutaja):** kaheksa, 74%, 37% ja 90% on tõesed ainult koos loendamisreegliga. Miks oluline: AI mälu jah loendatakse teenuse enda reegliga ja jaotust ei avaldata, kuigi loendamine on odav.

## 8. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kuus küsimust kaardiväljadena: keelu suund, loendamisreegli kirjutaja, vastuse aegumine, loendaja ja tema tasu, tõendi liikumine, vaikimine vs öeldud jah).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; lugeda koos kasutuse nimetajaga 98/63/20 ja avaldamise astmega).
3. Far-out 112 (tõendi liikumine ja karistuse kell mujal: kus tõend liigub kohustusega ja karistus saabub mõõdetavalt; kus mõlemad puuduvad korraga).
4. Kontrollkäik 130 (NIS2 PDF tekst, Eesti Loto Lisa rida täisaruandest, Bloomberg ise, DPC aastaaruanne ise, ACE aruanne ise PDF-ina; pluss selle käigu nõrgad kohad: pensioni ja RDR karistuse kell mõõtmata).

## Allikad (kontrollitud 2026-12-25 browser.search abil; failide 385–387 allikad kehtivad edasi)

- Agendikoodi I lugemine 16.12.2026 ministeeriumi nädalainfos: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- ACE kolmas läbipaistvusaruanne, tegija teade: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/
- DPC arvud teiseste kaudu: https://www.recordinglaw.com/world-laws/world-data-privacy-laws/ireland-data-privacy-laws/
- Pensioni osalemine ja DWP algallikas: https://www.gov.uk/government/statistics/workplace-pension-participation-and-savings-trends-2009-to-2025/workplace-pension-participation-and-savings-trends-of-employees-2009-to-2025
- RDR järelhindamine: https://www.fca.org.uk/sites/default/files/publications/research/post-implementation-review-rdr-phase-1.pdf

*Uuendatud: 2026-12-25 16:41 EET käik, Muse. Fail lisandus, `kaardid.json` v353 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 388.*
