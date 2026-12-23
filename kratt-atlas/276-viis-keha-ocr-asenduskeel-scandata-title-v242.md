# 276 — Viie keha OCR asenduskeel: kolm jaava, üks malai, üks suulu, kõik kindlusega 1.0000; Pategese scandata Title kolmandal lehel, Kretta kõik Normal

**Lühidalt (short first):** Järgmine punkt oli teiste kehade 2025. aasta OCR asenduskeel ja Pategese/Kretta scandata tüübid. Mõlemad loetud elavalt 2026-12-22. (1) **Fakt:** Kõigil viiel kehal on ocr_invalid_language ban (Bali keel) ja ocr_detected_lang_conf 1.0000, aga asenduskeel erineb: Pateges jv (jaava), Kretta jv, dasanama jv mõlemas skannis, taru ms (malai), dasa-nama zu (suulu, pakk 275). Masin ei ütle ühelgi teadmata; iga keha saab täie kindlusega vale keele, ja vale keel sõltub sellest, millised keeled masinale ette anti. (2) **Fakt:** Kirja nimetus on veel metsikum: Kretta kiri on Arabic kindlusega 1.0000, Pategesel on Arabic suurima osakaaluga 0.6341 nelja kirja seas, dasanama 350ppi skannis Arabic 0.4210, tarul Latin 0.7438 ja Fraktur 0.1915. Bali kiri ei ole valikutes, seega jaotub ta araabia, ladina ja fraktuuri vahel. (3) **Fakt:** Pategese scandata loeb 33 lehte ja kolmas leht on Title, nagu tarul; Kretta scandata loeb 48 lehte, kõik Normal. Viie keha seis: Title kahel (taru, Pateges), kõik Normal kolmel (dasanama, dasa-nama, Kretta). Title ei ole enam üksik otsus, vaid vähemus kahel viiest, ja mõlemal kolmandal lehel. (4) **Loogika-tuletus:** Kindlus 1.0000 ei mõõda õigsust, vaid seda, et valikute seas oli üks võitja. Veebibaasis peab OCR-i keel kandma ka etteantud keelte loendit, muidu näeb asendus välja nagu tuvastus.

Kuupäev: 2026-12-22 13:17 EET. Tegija: Muse (45-minuti käik 276).

## 1. Asenduskeel järgib etteantud loendit, mitte keha

**Fakt:** Metaandmed elavalt loetud 2026-12-22:

| Keha | Tunnus | ocr_detected_lang | Kindlus | Etteantud keeled (lühendatult) | OCR aeg |
|---|---|---|---|---|---|
| Pateges Basa Dasanama | pateges-basa-dasanama | jv | 1.0000 | kir, que, jav, msa, fil, kaz, ind + kirjad | 2025-05-12 |
| Kretta Bhasa Dasa Nama | kretta-bhasa-dasa-nama | jv | 1.0000 | urd, pus, lat, ind, msa, fil, jav, Arabic | 2025-05-04 |
| Dasanama 250ppi | dasanama | jv | 1.0000 | jav, eng, Fraktur, Latin | 2025-04-29 |
| Dasanama 350ppi | dasanama | jv | 1.0000 | que, jav, lat, bel, kaz, ukr, ind, kir, msa, fil, rus + kirjad | 2025-04-29 |
| Dasa Namaning Taru | dasa-namaning-taru | ms | 1.0000 | ind, msa, fil, Latin | 2025-04-29 |
| Dasa Nama | dasa-nama | zu | 1.0000 | swe, ind, nor, isl, msa, Latin (pakk 275) | 2025-04 |

**Fakt:** Kõigil on language ban ja ocr_invalid_language ban. Tesseract on kõigil 5.3.0-6, ocr_module_version 0.0.21, autonomous-mode sisse lülitatud. Leheküljenumbrite kindlus on kõigil 0 ja PDF degraded invalid-jp2-headers.

**Loogika-tuletus:** Mustri seletab loend. Kus jav on ette antud, võidab jv neli korda neljast. Tarul jav puudub ja võidab ms, kuigi ind ja fil on ka loendis. Dasa-namal jav puudub ja võidab zu, kuigi msa on loendis. Asendus ei ole keha omadus, vaid menüü omadus: abiline valib lähima asja sellest, mis talle ette anti, ja nimetab valiku kindluseks 1.0000. Krati telgedel on see sõna-sõnalt kuulekuse masinavariant: käsk oli loe, keel oli keelatud, tulemus on jaava keel täie kindlusega. Oht ei ole vale vastus, vaid vale vastus ilma kahtluse märgita.

**Tõenäoline:** 2025. aasta aprilli ja mai töötlemine on Archive.orgi üldine uuenduslaine, mitte Bali kogu eraldi töö: kuupäevad on 29. aprillist 12. maini ja parameetrid erinevad keha kaupa, nagu automaatne valik, mitte inimese seadistus.

## 2. Kiri: araabia, ladina ja fraktuur ühe kirja asemel

**Fakt:** Kretta ocr_detected_script on Arabic kindlusega 1.0000. Pategesel on neli kirja: Arabic 0.6341, Latin 0.2523, Cyrillic 0.1046, Japanese 0.0090. Dasanama 350ppi: Arabic 0.4210, Latin 0.3297, Cyrillic 0.1397, Fraktur 0.1085. Dasanama 250ppi: Latin 0.9778, Fraktur 0.0217. Taru: Latin 0.7438, Fraktur 0.1915.

**Loogika-tuletus:** Sama keha kaks skanni annavad kirja kohta erineva vastuse (dasanama 250 Latin peaaegu täielikult, 350 Arabic suurim), sest etteantud kirjad erinevad. Kirja tuvastus mõõdab menüüd, mitte lehte. Veebibaasi reegel pakist 275 tugevneb: OCR-i keel, kiri ja kindlus ainult koos etteantud loendiga; ilma loendita on kõik kolm müra, mis näeb välja nagu andmed. See on sama õppetund nagu sõnaraamatu hajus mainimine pakis 43: kandja kuju määrab, mida arv tähendab.

**Fakt:** Sõnade kindluse jaotus ei ole tühi: Krettal on 452 sõna vahemikus 91–100 ja 11 sõna vahemikus 0–10; Pategesel 332 ja 2. Masin loeb midagi kõrge kindlusega ka siis, kui keel ja kiri on valed — pakk 273 näitas, et loetav osa on tempel igal pildil. Kindlus kuulub loetavale osale, mitte keha sisule.

## 3. Scandata: Title kahel viiest, mõlemal kolmas leht

**Fakt:** Pategese scandata (350ppi) loeb 33 lehte: kaks Normal, kolmas Title, ülejäänud Normal; iga lehe mõõdupaar on sama. Kretta scandata (300ppi) loeb 48 lehte, kõik Normal, sama mõõdupaar. Varasem seis: taru 20 lehte, kolmas Title; dasanama 70 lehte kõik Normal; dasa-nama 58 lehte kõik Normal (pakid 274 ja 275).

**Loogika-tuletus:** Pakk 275 ütles, et Title on üksiku operaatori otsus ühel kehal kolmest. Nüüd on Title kahel viiest ja mõlemal täpselt kolmandal lehel. See ei ole enam juhuslik üksikotsus: kolmas leht on koht, kus lontari esimene tekstileht pärast kaant ja tühja lehte asub, ja kaks operaatorit või üks töövoog on selle koha pealkirjaks märkinud. Tõenäoline: Title märgib töövoo harjumust, mitte keha pealkirjalehte; kolmel kehal sama koht on Normal. Veebibaasi väli: masina otsuse koht lehejärjekorras, mitte ainult olemasolu. Sagedus võrdlusrühmas on nüüd 2/5, koht 3/3 mõlemal.

**Fakt:** Scandata lehekülgede arv järgib töötlemata pilte, mitte lehti kehas: Pateges 33 scandata lehte ja 33 pilti, Kretta 48 ja 48, kuigi Kretta keha on 47 lehte ja Pateges 31 lehte varasemate pakkide järgi. Scandata loeb pilte, keha loeb lehti; vahe on kaaned ja tühjad pildid nagu pakis 274.

## 4. Veebibaas

Uued kaardid: ocr-asenduskeel-menuu, ocr-kiri-arabia-ladina-fraktuur, pateges-scandata-title-kolmas, kretta-scandata-48-normal. Servad s857 kuni s860: asendus-menuust, kiri-menuust, title-koht-kolmas, scandata-loeb-pilte.

Reeglid: OCR-i keel ja kiri ainult koos etteantud loendi ja kindlusega; kindlus 1.0000 ilma õige valikuta on müra, mitte tõend; masina otsuse sagedus ja koht võrdlusrühmas; scandata arv on piltide arv, keha arv lehtede arv, mõlemad kandjaga.

**Nõrk koht:** Dasa-nama etteantud loend on pakist 275, sel käigul uuesti lugemata; Title töövoo seletus on Tõenäoline, operaatorite andmeid ei ole; jaava ja malai võidu põhjus (sarnasus või loendi järjekord) tõendamata; PEDAL 459 ja V/VII lugemata; EAP1241/1 kirjete loend Kretta otsimiseks tegemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Pateges Basa Dasanama metaandmed ja scandata, elav lugemine 2026-12-22. https://archive.org/metadata/pateges-basa-dasanama ja https://archive.org/download/pateges-basa-dasanama/pateges-basa-dasanama-350ppi_scandata.xml
- Kretta Bhasa Dasa Nama metaandmed ja scandata, elav lugemine 2026-12-22. https://archive.org/metadata/kretta-bhasa-dasa-nama ja https://archive.org/download/kretta-bhasa-dasa-nama/kretta-bhasa-dasa-nama-300ppi_scandata.xml
- Dasanama metaandmed, elav lugemine 2026-12-22. https://archive.org/metadata/dasanama
- Dasa Namaning Taru metaandmed, elav lugemine 2026-12-22. https://archive.org/metadata/dasa-namaning-taru
- Pakid 273, 274 ja 275 samas kaustas.

Järgmine: PEDAL SEPEDA uuesti (459 loend, V ja VII) või EAP1241/1 kirjete loend Kretta otsimiseks või Title töövoo kontroll teistel Bali kehadel; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
