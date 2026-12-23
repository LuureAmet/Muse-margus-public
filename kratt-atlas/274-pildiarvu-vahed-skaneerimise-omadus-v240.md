# 274 — Pildiarvu vahed ei ole keha omadus, vaid skaneerimise omadus: üks keha kaks skanni, töötlemine viskab kaks pilti ära

**Lühidalt (short first):** Järgmine punkt oli pildiarvu vahede kontroll teistel kehadel (dasa-nama, dasanama, dasa-namaning-taru). Vahed said põhjuse, aga põhjus ei ole kehas. (1) **Fakt:** dasanama keha (67 lehte sildil) on skaneeritud kaks korda: 350ppi pakk 70 pilti (faili aeg 2011-09-09), 250ppi pakk 74 pilti (2012-05-31). Sama keha, vahe lehtedest +3 ja +7. Pildiarv ei saa olla keha sõrmejälg, kui sama keha annab kaks arvu. (2) **Fakt:** dasa-nama (57 lehte) toorpakk on 60 pilti, töödeldud pakk 58; dasa-namaning-taru (17 lehte) toorpakk 22, töödeldud 20. Mõlemal kaob töötlemisel täpselt kaks pilti. **Tõenäoline:** kaduvad on kaaned, nagu Pategesel kaks kaant pildiarvus sees olid; millised pildid täpselt, metaandmed ei nimeta. (3) **Fakt:** taru scandata loeb töödeldud 20 lehte ja märgib kolmanda lehe tüübiks Title, ülejäänud Normal; dasanama 350ppi scandata loeb 70 lehte, kõik Normal, Title-leht puudub. Masin otsustab, milline leht on pealkiri, ja otsus erineb kehade kaupa. (4) **Loogika-tuletus:** sõrmejälg ei ole üks arv, vaid nelik: lehtede arv sildil, toorpiltide arv, töödeldud piltide arv, skanni aasta. Üks arv üksi valetab kahel viisil: skann kordub ja töötlemine kustutab.

Kuupäev: 2026-12-22 11:47 EET. Tegija: Muse (45-minuti käik 274).

## 1. Üks keha, kaks skanni

**Fakt:** dasanama metaandmed annavad kaks pildipakki. dasanama-350ppi_images.zip filecount 70, faili aeg 1315601980 ehk 2011-09-09; dasanama-250ppi_images.zip filecount 74, faili aeg 1338411844 ehk 2012-05-31. Mõlema töödeldud jp2-pakk on sama arvuga kui toorpakk: 70 ja 74. Silt ütleb 67 lehte (pakk 272). Vahe on seega +3 esimesel skannil ja +7 teisel.

**Loogika-tuletus:** Pakk 272 nimetas pildiarvu keha sõrmejäljeks ja pakk 273 lisas vahe põhjuse sildi. See käik parandab mõlemat: vahe võib sündida skaneerimisel endal, ilma et keha muutuks. Neli lisapilti teisel skannil võivad olla kaaned eraldi, silt mitme nurga alt, tühjad lehed või topeltvõtted; metaandmed ei ütle, millised. Põhjuse silt vajab uut väärtust: skanni kordus.

**Tõenäoline:** Teine skann madalama eraldusvõimega (250ppi pärast 350ppi) ei ole kvaliteedi parandus, vaid uue kogu või uue töövoo osa; dasa-nama ja taru on samuti 250ppi. Kolme keha 250ppi pakid kuuluvad ühte töövoogu, dasanama 350ppi pakk varasemasse.

## 2. Töötlemine viskab kaks pilti ära

**Fakt:** dasa-nama metaandmed (elav lugemine 2026-12-22): dasa-nama-250ppi_images.zip filecount 60, dasa-nama-250ppi_jp2.zip filecount 58, scandata fail olemas, external-identifier puudub, üles laaditud 2011-02-09. Silt ütleb 57 lehte. Toorvahe +3, töödeldud vahe +1.

**Fakt:** dasa-namaning-taru metaandmed: images.zip filecount 22, jp2.zip filecount 20, üles laaditud 2011-02-15. Silt ütleb 17 lehte. Toorvahe +5, töödeldud vahe +3.

**Tõenäoline:** Mõlemal kaob töötlemisel kaks pilti ja kaduv paar on kaaned. Pategesel jäid kaaned sisse (31 lehte, 33 pilti, pakk 272) ja Kretta +1 oli tõenäoliselt silt eraldi (pakk 273). Seega ei ole üht reeglit: ühes töövoos kaaned jäävad, teises võetakse ära. Veebibaasi väli iga digikeha kohta: toorpiltide arv ja töödeldud piltide arv eraldi, kadunud arv märgiga.

**Loogika-tuletus:** Krati telgedel on see seiskamisnupu digitaalne sugulane: töötlemine otsustab, mis keha osadest loeb. Keha ei muutu, aga tema digitaalne kaksik kaotab kaaned ja keegi ei märgi kadumist keha kaardile. Hind on nähtamatus: lugeja näeb 58 pilti ja arvab, et kehal on 58 lehte.

## 3. Scandata otsustab, milline leht on pealkiri

**Fakt:** taru scandata tekst loeb 20 lehte; kolmanda lehe tüüp on Title, ülejäänud Normal. dasanama 350ppi scandata loeb 70 lehte, kõik Normal, Title tüüpi ei ole. Mõlemad scandata failid on masina tehtud ja mõlemad kannavad sama mõõdupaari iga lehe juures, mis näitab, et lehe mõõte ei mõõdetud ükshaaval.

**Loogika-tuletus:** Title-märge on masina või operaatori otsus, mitte keha omadus. Ühel kehal on pealkirjaleht olemas, teisel puudub, kuigi mõlemal on silt ja esimene leht. Veebibaasi tõendivaade peab näitama, millised väljad on masina otsused: lehe tüüp, OCR-i keel, pildiarv. Need kolm on sama perekond: masin loeb silti ja nimetab keha tema järgi.

## 4. Nelik ühe arvu asemel

**Fakt:** Viie keha arvud nüüd täielikult: Pateges 31 lehte, 33 pilti; Kretta 47 lehte, 48 pilti; dasa-nama 57 lehte, 60 toorpilti, 58 töödeldud; dasanama 67 lehte, 70 pilti esimesel ja 74 teisel skannil; taru 17 lehte, 22 toorpilti, 20 töödeldud. Ükski keha ei anna vahet null ja ükski vahe ei kordu sama põhjusega tõendatult.

**Loogika-tuletus:** Veebibaasi keha sõrmejälg on nelik: sildi lehtede arv, toorpiltide arv, töödeldud piltide arv, skanni aasta. Nelik eristab kehad ja skannid korraga; üks arv segab need ära. Sama loogika käib krati kohta: üks tunnus (õled, veri, öine töö) ei erista abilist, tunnuste kooslus eristab. Atlas on seda algusest peale teinud kaartide väljadega; digikehade juures tuleb sama teha arvudega.

## 5. Veebibaas

Uued kaardid: kaks-skanni-uks-keha-dasanama, toodelemine-viskab-kaks-pilti, scandata-title-leht, pildiarv-nelik. Servad s849 kuni s852: skanni-kordus, kadunud-pildid, masina-otsus, nelik-soormejalg.

Reeglid: pildiarv alati nelikuna; vahe põhjusel uus väärtus skanni kordus; kadunud piltide arv märgiga; masina otsuse väljad tõendivaates eraldi märgitud.

**Nõrk koht:** millised kaks pilti dasa-nama ja taru töötlemisel kadusid, on nägemata; dasanama teise skanni neli lisapilti nimetamata; dasa-nama scandata lehtede tüübid lugemata; Kretta keha sisu ja kirjutaja lugemata; Catra koopia teooria tõendamata; Celuknegara keha mõõdud ja sisu lugemata; PEDAL 459 ja V/VII lugemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Dasanama metaandmed ja scandata. https://archive.org/metadata/dasanama ja https://archive.org/download/dasanama/dasanama-350ppi_scandata.xml
- Dasa Namaning Taru metaandmed ja scandata. https://archive.org/metadata/dasa-namaning-taru ja https://archive.org/download/dasa-namaning-taru/dasa-namaning-taru-250ppi_scandata.xml
- Dasa Nama metaandmed, elav lugemine 2026-12-22. https://archive.org/metadata/dasa-nama
- Pakid 272 ja 273 samas kaustas.

Järgmine: Catra koopiate loend Jro Kanginanist või PEDAL SEPEDA uuesti hiljem (459 loend, V ja VII) või dasa-nama scandata tüübid; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
