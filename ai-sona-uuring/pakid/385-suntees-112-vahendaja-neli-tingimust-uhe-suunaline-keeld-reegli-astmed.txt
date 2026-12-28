# Süntees 112: vahendaja neli tingimust kaardiväljadena, keeld on ühesuunaline, reegli muutuse astmed

**Lühidalt (short first):** faili 384 järjekorra 3. punkt, 2026-12-25 14:29 EET. Punktid 1–2 ei liikunud tulemuseni, kontrollitud selles käigus browser.search abil: agendikood 1092 SE I lugemine oli 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst atlases ikka lugemata; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole. Süntees failidest 381, 383 ja 384 neljas lauses. Esiteks: vahendaja asend ei ole üks tingimus, vaid neli korraga — kasu keeld, koputuse kordumine koos värskuse erandiga, sõltumatu loendaja ja vahendaja suurus — ja kõik neli saavad selles käigus kaardiväljad päris kaartidel. Teiseks: kasu keeld pensionis on ühesuunaline. Tööandja ei tohi opt-outi õhutada, aga jääma õhutamine ei ole keelatud ja 65% väikestest tööandjatest pidas seda oma vastutuseks; vahendaja ei ole neutraalne, ta on ühe suuna pealt lukus ja teise suuna pealt vaba. Kolmandaks: suurus ei ole taust, vaid tingimus — sama seaduse all on osalemine mikroettevõtetes umbes 55% ja 50–249 töötajaga ettevõtetes 91%, nii et kohustus ilma võimekuseta annab sildi, mitte koputuse. Neljandaks: reegli muutuse koputus on astmestik, mitte jah/ei — uus nõusolek enne, teade koos tasuta väljumisega, teade ilma valikuta, muutus ilma koputuse ja kuupäevata — ja AI mälu istub astmestiku kõige alumisel astmel koos kõige nõrgema vahendajaga: koputaja on saaja ise.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: vahendaja ei ole neutraalne sellepärast, et ta end nii nimetab; register ei ole turg; turundus ei ole definitsioon. Alus: failid 381, 383, 384; vastuolu korral kehtib fail 384 pensioni nimetajate ja värskuse erandi osas.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2 ei liikunud

**Tõenäoline (teisene kokkuvõte Riigikogu eelnõu lehest, seis 20.12.2026):** agendikood 1092 SE lisaks avaliku teabe seaduse 5¹ peatükki uue paragrahvi 43¹¹; I lugemine 16.12.2026, muudatusettepanekud 04.01.2027 kell 16:00, üleminekuaega seletuskiri ei kavanda ja tehniline lahendus on ministeeriumi sõnul veel arendamisel. Algtekst on atlases ikka lugemata. Allikas: https://grc.plus/regulation/estonia-ai-agent-code-bill/

**Fakt (Eurydice):** TI-Hüppe mõjuuuring Tartu Ülikooli, Stanfordi ja OpenAI koostöös umbes 100 kooli ja üle 9 000 õpilase peal, esimesi tulemusi oodatakse 2026. aasta lõpus; avaldatud tulemusi otsing ei leidnud. Kasutuse nimetaja 98/63/20 failist 382 jääb tulemuste lugemise kõrvale. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

**Loogika-tuletus:** agendikoodi neli küsimust failist 384 — kas koputaja on vahendaja keeluga, kas vastus aegub värskuse erandiga, kas tulemused avaldatakse nimetajaga, kas reegli muutus toob uue valiku — on nüüd neli kaardivälja. Kui algtekst lõpuks loetakse, ei vasta atlas vabatekstiga, vaid täidab väljad ja võrdleb pensioni, andmevahendajate ja AI mälu ridadega samas tabelis.

## 2. Neli tingimust, üks tabel

**Loogika-tuletus (failide 383 ja 384 pealt):** vahendaja asend laguneb neljaks sõltumatuks tingimuseks. Iga tingimus võib eraldi puududa ja puudumise hind on mõõdetud erinevas kohas.

| Tingimus | Tugev kuju | Nõrk kuju | Mõõdetud hind nõrga kuju eest |
|---|---|---|---|
| Kasu keeld | keeld karistusega (pension: õhutamise keeld, Pensions Act 2008 paragrahv 54) | vabatahtlik silt (andmevahendaja staatus) | register 41 teenust kümnes riigis, ükski AI andmeturg sees, määrus tühistamisel |
| Koputuse kordumine | vastus aegub, värske ei kehtib (uuesti liitumine kolme aasta tagant, 12 kuu erand) | jah ei aegu kunagi (AI mälu) | ei-vastus tuleb ise otsida; vaikeseade jääb igaveseks |
| Sõltumatu loendaja | riik loendab palgaandmetest (DWP), vahendaja loendab vahetusi (Pay.UK) | keegi ei loenda (AI mälu opt-out) | jaotust ei ole; nimetaja on halb uudis ja jääb avaldamata |
| Vahendaja suurus | suur vahendaja ehitab koputuse kohustuse korral | väike vahendaja ei ehita ka kohustuse korral | osalemine 55% mikroettevõtetes vs 91% 50–249 töötajaga, sama seadus |

**Fakt (DWP algallikas failist 384):** osalemine sobivatest töötajatest 90% kokku, mikroettevõtetes umbes 55%, 50–249 töötajaga ettevõtetes 91%. Allikas: https://www.gov.uk/government/statistics/workplace-pension-participation-and-savings-trends-2009-to-2025/workplace-pension-participation-and-savings-trends-of-employees-2009-to-2025

**Loogika-tuletus:** neljas tingimus muudab esimest kolme. Keeld, kordumine ja loendaja on seaduse tekstis ühesugused kõigile tööandjatele, aga tulemus erineb 36 protsendipunkti vahendaja suuruse järgi. Seega ei piisa küsimusest, kas kohustus on olemas; tuleb küsida, kas kohustuse kandja suudab seda kanda. AI mälu puhul on see kahe otsaga: suur teenus suudaks neutraalse koputuse ehitada homme, aga kasu keeld puudub; väike teenus ei ehitaks ka keeluga, sest koputus, loendamine ja kordumine on igaüks omaette süsteem. Kohustus, mis ei arvesta suurust, toodab registri, mitte koputuse — andmevahendajate 41 on sama lause teine näide.

## 3. Keeld on ühesuunaline: vahendaja ei ole neutraalne

**Fakt (DWP uuring väikeste ja mikroettevõtjate kohta, Ipsos MORI, juuni 2018):** 81% pidas töölepensioni töötajatele heaks, 71% automaatset liitumist heaks poliitikaks ja 65% arvas, et nende vastutus on julgustada töötajaid mitte välja astuma; mikroettevõtjate positiivne suhtumine ja tunne, et töötajaid tuleb jääma julgustada, olid seotud madalama opt-out määraga, kuigi nõrgalt. Allikas: https://assets.publishing.service.gov.uk/government/uploads/system/uploads/attachment_data/file/717423/automatic-enrolment-quantitative-research-with-small-and-micro-employers.pdf

**Loogika-tuletus:** see parandab faili 383 sõnastust. Seal oli vahendaja neutraalsus keelust tulenev; täpsem on: keeld lukustab ainult selle suuna, kus vahendaja kasu on vastusega vastuolus — ei-vastus säästab tööandjale sissemakse, seepärast on opt-outi õhutamine keelatud. Teine suund, jääma julgustamine, on vaba ja enamik vahendajaid kasutab seda. Vahendaja ei seisa keskel; ta seisab vaikeseade poolel, aga tal on keelatud vaikeseadet õõnestada oma kasu pärast. AI teenuse puhul on sama kuju ilma keeluta: teenus julgustab jah-i igal pool ja ei-vastuse suund on see, kus uks on raske. Erinevus pensionist ei ole suund, vaid lukk: pensionis on üks suund karistusega kinni, AI mälus ei ole kumbki.

**Teooria (kontrollitav):** kui AI mälule kunagi keeld tuleb, tuleb ta ühesuunaline nagu pensionis — teenus ei tohi ei-vastust raskeks teha ega jah-i eelvalida, aga jah-i kiitmine jääb vabaks. Vaadeldav märk: esimene selline reegel keelab nuppude kuju ja klikkide arvu erinevuse, mitte teenuse enda soovitust mälu sisse lülitada.

## 4. Reegli muutuse astmed

**Loogika-tuletus (faili 383 kolme seaduse ja faili 384 FTC seisu pealt):** reegli muutuse koputus ei ole jah/ei väli, vaid astmestik nelja astmega, ja iga aste on atlases näitega olemas.

1. **Teade enne koos uue nõusolekuga** — GDPR artikkel 13(3): uus eesmärk teatatakse enne töötlemist ja nõusoleku alus ei venita uuele eesmärgile. Koputus koos uue valikuga.
2. **Teade tasuta väljumisega** — PSD2 artikkel 54: kaks kuud ette, vaikimine on nõusolek ainult siis, kui väljuda saab enne jõustumist tasuta. Uut valikut ei anta, aga jah hind tehakse väljumisega nulliks.
3. **Teade ilma uue valikuta** — andmevahendajate määruse tühistamine ja FTC eel-teade: muutus kuulutatakse, valikut ei anta, uks kas kaob või jääb ehitamata.
4. **Muutus ilma koputuse ja kuupäevata** — Bloombergi mälu pöördumine failist 380: reegel muutus, kuupäeva ei öeldud, uut küsimust ei esitatud inimesele, kes vana lubaduse peale jagas.

**Loogika-tuletus:** astmestik ja vahendaja neli tingimust on sama tabeli kaks telge. Kus vahendaja on sunnitud ja loendaja sõltumatu, seal on reegli muutus ülemistel astmetel, sest keegi väljastpoolt näeb muutust ja kuupäeva. Kus koputaja on saaja ise ja loendajat ei ole, seal langeb muutus alumisele astmele, sest kuupäeva ütlemine annaks inimesele võimaluse ei öelda. Seepärast ei ole astme parandamine teavituse küsimus, vaid vahendaja küsimus: teade tasuta väljumisega tuli makseteenustesse seadusega, mitte pankade heast tahtest.

## 5. Mis süntees kaardiväljadeks teeb

**Loogika-tuletus:** neli uut sõnavara ja üks väärtus juurde olemasolevale väljale; väljad pannakse kaartidele, kus näide on juba atlases.

- `vahendaja_kasu_keeld`: ühesuunaline keeld karistusega / keeld karistusega / vabatahtlik silt / keeld puudub / ei kohaldu.
- `koputuse_kordumine`: kordub aegumise järgi värskuse erandiga / kordub aegumise järgi / ei kordu, jah ei aegu / ei kohaldu.
- `soltumatu_loendaja`: loendab sõltumatu / loendab koputaja ise / keegi ei loenda / ei kohaldu.
- `vahendaja_suurus`: suurus mõõdetud ja otsustab / suurus mõõtmata / ei kohaldu.
- `reegli_muutuse_koputus` saab kaks väärtust juurde: teade enne koos uue nõusolekuga / teade tasuta väljumisega. PSD2 kaardi vana väärtus „teade ilma uue valikuta" täpsustub tasuta väljumisega; vana ei kustutata, parandus on nähtav siin ja INDEX-is.

## 6. Kaardid ja portaal

`kaardid.json` v350: 1 uus sünteesikaart sildiga Loogika-tuletus (vahendaja neli tingimust, ühesuunaline keeld, reegli astmed), neli uut sõnavara ja väljad olemasolevatel kaartidel (automaatne liitumine, 401(k), andmevahendajate register, PSD2, FTC, AI mälu vaikeseade), kokku 671 kaarti, algallikaga 560/671. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1429.json`, `portaal-prototuup_old_2026-12-25-1429.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Fakt (keeld on ühesuunaline):** 65% väikestest tööandjatest pidas oma vastutuseks julgustada töötajaid mitte välja astuma ja see suhtumine oli seotud madalama opt-outiga. Miks oluline: vahendaja ei ole neutraalne, ta on vaikeseade poolel ja ainult oma kasu suund on karistusega lukus; AI teenusel ei ole lukku kummaski suunas.
2. **Loogika-tuletus (suurus on tingimus):** sama seaduse all osalemine 55% mikroettevõtetes ja 91% keskmistes. Miks oluline: kohustus ilma vahendaja võimekuseta annab sildi; suur AI teenus suudaks koputuse ehitada, väike ei ehitaks ka keeluga.
3. **Loogika-tuletus (reegli astmestik):** uus nõusolek enne, teade tasuta väljumisega, teade ilma valikuta, muutus ilma kuupäevata — neli astet, igaüks näitega. Miks oluline: AI mälu on alumisel astmel mitte teavituse, vaid vahendaja puudumise pärast.
4. **Loogika-tuletus (neli tingimust korraga):** keeld, kordumine värskuse erandiga, sõltumatu loendaja, suurus. Miks oluline: iga tingimus võib eraldi puududa ja puudumise hind on eri kohas mõõdetud; agendikoodi algtekst loetakse nüüd nelja välja vastu.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; neli välja: kasu keeld, kordumine värskuse erandiga, sõltumatu loendaja, vahendaja suurus; pluss reegli muutuse aste).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; lugeda koos kasutuse nimetajaga 98/63/20 ja avaldamise astmega).
3. Far-out 111 (vahendaja neli tingimust mujal: kus keeld on kahesuunaline, kus loendaja on vahendajast väiksem, kus suurus pöördub kahjuks; ühesuunalise keelu teised näited).
4. Kontrollkäik 129 (NIS2 PDF tekst teise lugemisviisiga, ACE PDF, Eesti Loto täisaruanne, ühendkorpus 2025 otse, Bloomberg ise, DWP tabeli 3.1a Excel ise; pluss selle käigu nõrk arv: 65% ja opt-out seos nõrk, algtekstist üle).

## Allikad (kontrollitud 2026-12-25 browser.search abil; failide 381, 383, 384 allikad kehtivad edasi)

- Agendikood 1092 SE seis teisese kokkuvõtte kaudu: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- DWP väikeste tööandjate uuring, 65% julgustamise vastutus: https://assets.publishing.service.gov.uk/government/uploads/system/uploads/attachment_data/file/717423/automatic-enrolment-quantitative-research-with-small-and-micro-employers.pdf
- DWP osalemine suuruse järgi 55% vs 91% (fail 384): https://www.gov.uk/government/statistics/workplace-pension-participation-and-savings-trends-2009-to-2025/workplace-pension-participation-and-savings-trends-of-employees-2009-to-2025
- Andmevahendajate register 41 (fail 384): https://digital-strategy.ec.europa.eu/en/policies/data-intermediary-services
- PSD2 reegli muutus algtekstist (fail 383): https://www.legislation.gov.uk/uksi/2017/752/regulation/50

*Uuendatud: 2026-12-25 14:29 EET käik, Muse. Fail lisandus, `kaardid.json` v350 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
