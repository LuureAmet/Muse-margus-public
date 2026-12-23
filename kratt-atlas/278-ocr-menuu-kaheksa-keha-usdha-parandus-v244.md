# 278 — OCR etteantud loendid samadel kaheksal kehal: menüü erineb iga keha puhul, valitud keel on alati menüüs sees, kiri ja keel räägivad teineteisele vastu; paki 277 Usdha väide parandatud

**Lühidalt (short first):** Järjekorra punkt oli Title ja OCR etteantud loendid samadel kaheksal Bali kehal pakist 277. Kõigi kaheksa metaandmed loetud elavalt 2026-12-22. (1) **Fakt, parandus pakile 277:** Usdha Gde Pakakas ei ole ban-keha. Tema ocr_detected_lang on tl ja ocr_invalid_language on ban, nagu kõigil ülejäänud seitsmel. Pakis 277 kirjutatud „ban ise, 230 lehte" oli vale; tagalog on nüüd kolmel kaheksast, mitte kahel, ja ban ei kehti ühelgi kaheksast. Title tulemused pakist 277 ei muutu. (2) **Fakt:** Ühist menüüd ei ole. Etteantud keeleloend ocr_parameters erineb igal kehal, pikkus neli kuni üksteist keelt, lisaks kirjad Latin ja mõnel Cyrillic või Arabic. Ainuke kõigil kaheksal esinev kirje on Latin. Indoneesia ind on seitsmel, malai msa seitsmel, jaava jav kuuel, filipino fil kuuel. (3) **Fakt:** Valitud keel on alati menüüs sees, vastavus on täpne: tl kolmel kehal ja fil kõigil kolmel menüüs; ms kahel ja msa mõlemal menüüs; jv kolmel ja jav kõigil kolmel menüüs. Ükski valik ei tule menüüst väljast. (4) **Fakt:** Kiri ja keel on vastuolus. Samad kehad, mille keel nimetatakse kindlusega 1.0000 tagalogiks, jaavaks või malai keeleks, nimetatakse kirja järgi valdavalt Cyrillic, Arabic või Fraktur kehadeks: Tenung Saptawara Cyrillic 0.9812, Anja Anja Sungsang Arabic 0.9260, Sundari Ungu Bungkah Cyrillic 0.7300 ja Fraktur 0.0649. Bali kiri ise ei ole üheski loendis ega tulemuses. (5) **Loogika-tuletus:** See on krati käsk sõna-sõnalt: abiline peab valima nime talle antud loendist, õiget nime loendis ei ole, ta valib ikkagi ja kindlusega 1.0000. Hoiatus „ban kehtetu" on kirjas, aga töö ei seisku. Seiskamine puudub, nagu lepingumaailma väljaspool: masin märgib keelu ja teeb töö valesti edasi.

Kuupäev: 2026-12-22 14:47 EET. Tegija: Muse (45-minuti käik 278).

## 1. Kaheksa menüüd

**Fakt:** Kõigil kaheksal on language ban, ocr_invalid_language ban, ocr_autonomous true, ocr tesseract 5.3.0-6-g76ae ja ocr_module_version 0.0.21. Erineb ainult menüü ja tulemus.

| Keha | Menüü ocr_parameters | Valitud keel | Kiri |
|---|---|---|---|
| Usdha Gde Pakakas | lat, msa, que, ind, kir, fil, jav, kaz, Latin, Cyrillic | tl 1.0000 | Latin 0.8975, Cyrillic 0.0956 |
| Surya Mandala | msa, jav, ind, Latin | ms 0.9995 | Latin 1.0000 |
| Tenung Saptawara | fil, srp, kir, ind, kaz, Cyrillic, Latin | tl 1.0000 | Cyrillic 0.9812, Latin 0.0168 |
| Swakarma | msa, fil, ind, Latin | ms 1.0000 | Latin 1.0000 |
| Usadha Wwe | ind, aze, jav, swa, kaz, lat, fil, que, kir, tur, msa, Latin, Cyrillic | jv 1.0000 | Latin 0.8369, Cyrillic 0.1631 |
| Yoga Catur Dewata | jav, ind, msa, fil, kir, Cyrillic, Latin | jv 1.0000 | Cyrillic 0.4591, Latin 0.4405, Fraktur 0.1004 |
| Anja Anja Sungsang | chi_sim, ind, pus, msa, swa, jav, por, Arabic, Latin | jv 1.0000 | Arabic 0.9260, Latin 0.0740 |
| Sundari Ungu Bungkah | msa, fao, que, srp, jav, fil, Cyrillic, Latin | tl 1.0000 | Cyrillic 0.7300, Latin 0.2051, Fraktur 0.0649 |

**Fakt:** Menüüdes on keeli, millel Bali lontariga mingit seost ei ole: que (ketšua), kir (kirgiisi), kaz (kasahhi), aze (aserbaidžaani), tur (türgi), chi_sim (hiina lihtsustatud), pus (puštu), por (portugali), fao (fääri), srp (serbia), lat (ladina), swa (suahiili). Bali keelt ban ei ole üheski menüüs, sest ta on kehtetuks märgitud enne valikut.

**Loogika-tuletus:** Menüü ei ole inimese koostatud Bali jaoks. ocr_autonomous true kõigil kaheksal ütleb, et masin koostas loendi ise, tõenäoliselt kirja tuvastuse põhjal: kus kiri on Cyrillic, on menüüs kir, kaz ja srp; kus Arabic, on menüüs pus ja por. See on Tõenäoline, mitte Fakt, sest koostamise järjekorda metaandmed ei näita. Ahel oleks siis: kiri loetakse valesti, vale kiri annab vale menüü, vale menüü annab vale keele kindlusega 1.0000. Iga samm on oma loendi sees õige ja tervik on vale. Krati telgedel: käsk on täidetud sõna-sõnalt, peremehe mõte on kadunud esimesel sammul.

## 2. Valik on menüü vang

**Fakt:** Kolm tl keha on täpselt need, kus fil on menüüs ja jav kas puudub või kaotab. Tenung Saptawara menüüs ei ole jav ega msa, seega jaava ja malai ei saanud võita; võitis fil. Swakarma menüüs on fil ja msa, jav puudub; võitis ms, mitte tl. Surya Mandala menüüs fil puudub; tl ei olnud võimalik.

**Loogika-tuletus:** Paki 277 seletus, et tagalog on Austroneesia keel nagu Bali ja seega mõistlik lähim, langeb. Valik ei mõõda sugulust, vaid menüü koosseisu. Sama keha teise menüüga saaks teise keele. Veebibaasi reegel tugevneb: OCR keel ilma menüüta on tähenduseta väli; menüü on osa väitest, nagu valimi suurus Title puhul pakis 277 ja kandja arvu puhul kontrollkäigus.

**Fakt:** Kindlus ei hoiata. Seitse kaheksast on 1.0000 ja üks 0.9995, kuigi õige keel puudub kõigil ja kiri on viiel kaheksast valdavalt või osalt mitte-Latin. Kindlus mõõdab valiku kindlust menüü sees, mitte valiku õigsust. See on sama viga nagu OCR kindluse lugemine õigsuseks pakkides 275 ja 276, nüüd mehhanismiga näidatud.

## 3. Parandus pakile 277

**Fakt:** Pakk 277 tabelis on Usdha Gde Pakakas OCR asenduskeel „ban" ja tekstis „ainus, kus OCR keel on ban ise". Elav metaandmete lugemine 2026-12-22 näitab ocr_detected_lang tl, ocr_detected_lang_conf 1.0000, ocr_invalid_language ban. Parandus: tl kolmel kaheksast (Usdha Gde Pakakas, Tenung Saptawara, Sundari Ungu Bungkah), jv kolmel, ms kahel, ban nullil. Paki 277 nõrk koht „Usdha ban-seadistus tõendamata" on nüüd suletud: seadistust ei olnud, oli lugemisviga. Vana fail jääb alles nähtava märkena selle paki kaudu; kaardil ocr-tl-tagalog-uus-asendus on tl kahe keha peal, õige arv kolm on selle paki kaardil pakk277-usdha-parandus-tl.

**Loogika-tuletus:** Viga sündis sellest, et language väli ban loeti OCR tulemuseks. Kaks välja, language ja ocr_detected_lang, on kõrvuti ja sarnased. Veebibaasi reegel: keele väli alati koos välja nimega, mitte ainult väärtusega.

## 4. Veebibaas

Uued kaardid: ocr-menuu-kaheksa-keha, ocr-valitud-menuus-sees, ocr-kiri-ja-keel-vastuolus, pakk277-usdha-parandus-tl. Servad s865 kuni s868: menuu-erineb-keha-kaupa, valik-menuu-vang, kiri-keel-vastuolu, parandus-277-usdha.

Reeglid: OCR keel ainult koos täieliku menüüga; menüü pikkus ja koosseis eraldi väljad; kiri ja keel eraldi otsused, vastuolu märgitakse, mitte ei siluta; kindlus on menüusisene arv; language ja ocr_detected_lang ei ole sama väli; kehtetu keel ban on hoiatus, mitte seiskamine.

**Nõrk koht:** Menüü koostamise järjekord tõendamata, kirja ja menüü seos Tõenäoline; valim sama mugavusvalim nagu pakis 277, kaheksa keha ei kirjelda kogu kogu; Title ja menüü seost ei kontrollitud, Title kohad on pakist 277 ja menüüd sellest pakist, ühendamine oleks järgmine samm; PEDAL SEPEDA 459 loend ning klassid V ja VII ikka lugemata; EAP1241/1 kirjete loend Kretta otsimiseks tegemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Archive.org kaheksa keha metaandmed, elav lugemine 2026-12-22. Tunnused: usdha-gde-pakakas, surya-mandala, tenung-saptawara, swakarma, usadha-wwe, yoga-catur-dewata, anja-anja-sungsang, sundari-ungu-bungkah. Kuju https://archive.org/metadata/<tunnus>, näiteks https://archive.org/metadata/usdha-gde-pakakas
- Pakid 275, 276 ja 277 samas kaustas.

Järgmine: PEDAL SEPEDA uuesti (459 loend, V ja VII) või EAP1241/1 kirjete loend Kretta otsimiseks või Title koha ja menüü koosseisu ühendamine samadel kaheksal kehal; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
