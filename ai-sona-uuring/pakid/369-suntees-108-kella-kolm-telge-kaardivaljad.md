# Süntees 108: vaikimise kellal on kolm telge ja need on nüüd kaardiväljad

**Lühidalt (short first):** Süntees 108 (faili 368 järjekorra 3. punkt, 2026-12-25 02:45 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE on I lugemise järel, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; TI-Hüppe mõjuuuringu tulemusi ikka ei ole, esimesi oodatakse 2026. aasta lõpus. Sünteesi töö: failis 367 leitud ja failis 368 täpsustatud vaikimise kella kolm telge said kaardiväljadeks — `kell_koputus_aeg` (kas ja millal süsteem koputab), `kell_peatav_tegu` (mis tegu kella peatab, kas sümboltegu loeb) ja `kell_vaikija` (kelle vaikimist kell loeb, koos ülekirjutajaga). Väljad on kuuel kaardil: maa, kaubamärgi mittekasutamine, Google'i konto, eeldatav nõusolek, vaikiv tunnustamine ja agendikood. Agendikoodi kaart kannab ausat väärtust „teadmata, algtekst lugemata" — tühi väli ei tähenda enam hindamata. `kaardid.json` v334: 639 kaarti, algallikaga 532/639, portaal uuesti ehitatud ja kella teljed portaalis nähtavad.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 02:45 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikoodi eelnõu 1092 SE läbis I lugemise 16.12.2026 ja läks II lugemisele; muudatusettepanekute tähtaeg on 04.01.2027 kell 16:00. Uut teksti ega stenogrammi selle käigu otsing ei andnud; algteksti küsimused (kas kood aegub vaikimisega, kas omanikku teavitatakse, kas sümboltoiming loeb) on ikka vastamata. Allikad: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://www.valitsus.ee/uudised/valitsuse-pressikonverents-17-detsember-2026

**Fakt:** TI-Hüppe mõjuuuringu (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus ja need ei ole avaldatud. Allikad: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education ja https://tihupe.ee/en/tulemuslikkuse-mootmine/

**Loogika-tuletus:** mõlemad punktid on sündmuse, mitte otsingu taga. Agendikoodi järgmine sündmus on 04.01.2027 kell 16:00, TI-Hüppe oma 2026. aasta lõpp. Kuni sündmuseni on aus seis „teadmata", mitte „puudub".

## 2. Kolm telge kuuel kaardil

**Loogika-tuletus (failide 366–368 pealt):** vaikimise kell ei ole üks kell. Kolm telge eristavad kuus kaarti nii, et ükski kaks ei lange kokku:

| Kaart | Koputuse aeg | Peatav tegu | Vaikija |
|---|---|---|---|
| Maa hõivamine | koputus kella sees, 65 tööpäeva vastamisaega | vastuteade (counter notice, inglise: vastuteade) peatab; teine vaikimine 2 aastat | omanik, teise kasuks |
| Kaubamärgi mittekasutamine | koputust ei ole | tegelik kasutus peatab, sümbolkasutus (token use, inglise: sümbolkasutus) ei peata | omanik ise |
| Google'i konto | koputus lugemata postkasti, vähemalt 8 kuud ette | üks sisselogimine peatab | kasutaja ise |
| Eeldatav nõusolek elunditele | koputust ei ole, kella ei ole | peatav tegu puudub, otsustab teine | surnu, perekond võib üle kirjutada |
| Vaikiv tunnustamine (acquiescence, inglise: vaikiv tunnustamine) | koputust ei ole | hoiatuskiri üksi ei peata | õiguse omanik teadmisest |
| Agendikood | teadmata, algtekst lugemata | teadmata, algtekst lugemata | teadmata, algtekst lugemata |

**Fakt:** maa rea alus on HM Land Registry Practice Guide 4 (inglise: praktiline juhend 4) — 10 aastat valdust, teavitus, 65 tööpäeva, kolm tingimust (fail 368). Kaubamärgi ja tunnustamise read on määruse (EL) 2017/1001 artiklid 58 ja 61, hoiatuskirja kohta HEITEC C-466/20 (failid 366–367). Google'i rida on Inactive Google Account Policy (inglise: mitteaktiivse konto poliitika) ja tegija teadaanne 8 kuu kohta (fail 368). Elundite rida on NHS Blood and Transplant tegevusaruanne 2024/2025: perekonna ülekirjutusi 173 (fail 368).

## 3. Mida teljed näitavad, mida üks kell ei näidanud

**Loogika-tuletus:** koputus ja peatav tegu on eri asjad ja üks ei asenda teist. Maa koputab ja annab peatava teo nime; vaikiv tunnustamine ei koputa ja hoiatuskiri — koputuse kuju — ei peata midagi. Kes loeb ainult „kas hoiatati", loeb maa ja tunnustamise samaks, kuigi ühes hoiatus avab vastamisaega ja teises ei loe üldse.

**Loogika-tuletus:** peatava teo hind on telje sees, mitte kellas. Google'i peatav tegu on odavaim võimalik (üks sisselogimine), kaubamärgi oma kallim (tegelik kasutus turul, sümbol ei loe), elundite puhul peatavat tegu vaikijal endal ei ole — otsustab perekond, kes võib üle kirjutada ka sõnaselge jah-i. Agendi mälu puhul on küsimus seega kolm küsimust, mitte üks: kas keegi koputab enne kustutamist, mis on odavaim tegu, mis mälu päästab, ja kelle vaikimine loeb — kasutaja, omaniku või kolmanda oma.

**Tõenäoline:** agendikoodi kell, kui see algtekstis olemas on, langeb tõenäoliselt ühte neist kuuest kujust, mitte seitsmendasse. See on ennustus, mitte fakt: algtekst otsustab ja tähtaeg 04.01.2027 kell 16:00 on esimene sündmus, mis võib ennustuse ümber lükata.

**Teooria:** krati-raami keeles (sild mütoloogia atlasele): kratt, kes vaikib, ei ole üks seisund. Maa kratt koputab peremehele, kaubamärgi kratt ei koputa ja sümboltegu teda ei toida, Google'i kratt koputab tühja tuppa ja üks käik ukseni päästab ta. Nimi „vaikimine" katab kolm eri lepingut.

## 4. Kaardid ja portaal

`kaardid.json` v334: kolm uut sõnavara (`kell_koputus_aeg`, `kell_peatav_tegu`, `kell_vaikija`), väljad kuuel kaardil koos põhjendusega, üks uus sünteesikaart sildiga Loogika-tuletus, 639 kaarti, algallikaga 532/639. Portaal uuesti ehitatud, kella teljed kaardi sildina nähtavad. Vanad koopiad alles: `kaardid_old_2026-12-25-0245.json`, `portaal-prototuup_old_2026-12-25-0245.html`, `ehita-portaal_old_2026-12-25-0245.py`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

**Loogika-tuletus:** väljad on praegu ainult kuuel kaardil 639-st. Ülejäänud vaikimise kellaga kaartidel (näiteks domeeni, panga dormantsuse ja patendi kaardid) on teljed hindamata ja tühi väli tähendab seal hindamata, mitte „ei kohaldu". Laiendamine on järjekorra töö, mitte selle käigu väide.

## 5. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; kas kood aegub vaikimisega, kas omanikku teavitatakse, kas sümboltoiming loeb, kes on hinnangu otsustaja).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kasutamise rida on olemas, mõju rida puudub).
3. Kontrollkäik 121 (NIS2 PDF elus brauseris, ACE jaotus PDF-ist, Eesti Loto Lisa registrist, ühendkorpus 2025 ilmumine).
4. Far-out 107 (kella teljed uutele kaartidele või uus nurk: kelle vaikimine loeb agendi mälu puhul).

Vastuolu korral varasemate failidega kehtib see fail kella telgede sõnavara osas.
