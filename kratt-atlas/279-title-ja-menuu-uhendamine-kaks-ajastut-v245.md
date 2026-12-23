# 279 — Title koht ja OCR menüü samadel kaheksal kehal ühendatud: seost ei ole, bookStart on kõigil, kaks masinaotsust on eri ajastutest

**Lühidalt (short first):** Järjekorra punkt oli Title koha ja menüü koosseisu ühendamine samadel kaheksal Bali kehal pakkidest 277 ja 278. Kõigi kaheksa metaandmed ja scandata loetud uuesti elavalt 2026-12-22, Title kohad ja menüüd klapivad pakkidega 277 ja 278. (1) **Fakt:** Seost ei ole. Title on viiel kehal, puudub kolmel. Menüü pikkus Title kehadel on 4, 13, 7, 9 ja 8 kirjet, Title-ta kehadel 10, 7 ja 4 kirjet — vahemikud kattuvad täielikult. Valitud keel: jv kolmel ja kõigil kolmel Title, ms kahel ja Title ühel, tl kolmel ja Title ühel. Kiri: mitte-Latin valdav kolmel Title kehal viiest ja ühel Title-ta kehal kolmest. Ükski menüü tunnus ei ennusta Title olemasolu selles valimis. (2) **Fakt, uus väli:** bookStart on kõigil kaheksal kehal esimesel lehel (leafNum 0), ka neil kolmel, kus Title puudub. Title ja bookStart on kaks eri märki: neljal kehal on mõlemad samal esimesel lehel, Surya Mandalal on bookStart esimesel ja Title teisel lehel, kolmel kehal on ainult bookStart. Alguse märk on universaalne, pealkirja märk on valikuline. (3) **Fakt:** Kõik 481 scandata lehte kaheksal kehal on ühe mõõduga 5616 korda 3744, kuigi failinimede ppi erineb: 250, 300, 350 ja 400. Ppi failinimes ei ole pildi mõõt ega Title ennustaja: Title on nii 250 ppi kehal (Surya Mandala) kui ka 400 ppi kehal (Yoga Catur Dewata), Title puudub 250 ja 300 ppi kehadel. (4) **Fakt:** Kehad lisati Archive.orgi 2011-02 kuni 2012-04. OCR mootor metaandmetes on tesseract 5.3.0-6-g76ae (pakk 278); Tesseract 5.3.0 ilmus 2022-12-22. Seega on OCR kiht vähemalt kümme aastat skaneerimise kihist noorem. **Loogika-tuletus:** Title ja menüü ei saagi korreleeruda, sest need on kahe eri ajastu abilise otsused samal kehal: 2011–2012 skaneerija või operaator märkis pealkirja või jättis märkimata, 2023. aasta paiku või hiljem töötas keha üle OCR abiline, kes ei teadnud Title märgist midagi ja valis keele oma menüüst. Kumbki ei küsinud lontari käest. (5) **Loogika-tuletus:** See on atlase vana kuju uues kohas: ühel kehal on kaks abilist, kes teineteist ei tunne. Krati ja golemi puhul oli nupp üks ja peremees üks; siin on peremehi kaks ja ajad erinevad, aga keha on sama. Veebibaasis peab iga masinaotsuse juures olema otsuse tegija ja ajastu, muidu ühendab baas kaks kihti üheks valeväiteks.

Kuupäev: 2026-12-22 15:31 EET. Tegija: Muse (45-minuti käik 279).

## 1. Ühendatud tabel

**Fakt:** Menüü pikkus loendab ocr_parameters kirjeid koos kirjadega Latin, Cyrillic ja Arabic. Lehti on scandata leafCount. Lisamise kuupäev on addeddate.

| Keha | Title koht | Lehti | Menüü pikkus | Valitud keel | Valdav kiri | Lisatud | Üleslaadija |
|---|---|---|---|---|---|---|---|
| Usdha Gde Pakakas | puudub | 230 | 10 | tl | Latin 0.8975 | 2012-02-23 | associate-zack-peters |
| Surya Mandala | teine | 13 | 4 | ms | Latin 1.0000 | 2011-02-15 | liz |
| Tenung Saptawara | puudub | 75 | 7 | tl | Cyrillic 0.9812 | 2012-04-23 | associate-zack-peters |
| Swakarma | puudub | 28 | 4 | ms | Latin 1.0000 | 2011-02-09 | jake |
| Usadha Wwe | esimene | 43 | 13 | jv | Latin 0.8369 | 2012-02-09 | associate-zack-peters |
| Yoga Catur Dewata | esimene | 15 | 7 | jv | Cyrillic 0.4591 | 2011-09-07 | zack |
| Anja Anja Sungsang | esimene | 50 | 9 | jv | Arabic 0.9260 | 2011-07-08 | liz |
| Sundari Ungu Bungkah | esimene | 27 | 8 | tl | Cyrillic 0.7300 | 2012-03-22 | associate-zack-peters |

**Fakt:** Üleslaadija ei jaga kehasid puhtalt: associate-zack-peters on nii kahel Title kehal (Usadha Wwe, Sundari Ungu Bungkah) kui ka kahel Title-ta kehal (Usdha Gde Pakakas, Tenung Saptawara). Liz on kahel Title kehal, jake ühel Title-ta kehal, zack ühel Title kehal — arvud on liiga väikesed reegli jaoks ja üleslaadija ei pruugi olla skaneerija.

**Fakt:** Lehtede arv on ainus nõrk suund: Title kehad on 13–50 lehte, Title-ta kehad 28, 75 ja 230 lehte. Aga Swakarma 28 lehte ilma Titleta ja Sundari Ungu Bungkah 27 lehte Titlega on kõrvuti, seega suuruse piir ei ole. **Teooria:** Pikk keha skaneeriti kiiremini ja pealkirja märkimine jäi ära — selles valimis tõendamata, kaheksa keha ei kanna seda väidet.

**Fakt:** jv kolm keha on kõik Title kehad. **Teooria, nõrk:** Kas jaava valik ja Title jagavad ühist põhjust, näiteks keha loetavust masinale? Vastu räägib see, et OCR kiht on kümme aastat noorem ja Title märki ei kasuta; ühiseks põhjuseks saaks olla ainult keha ise. Kolme keha pealt reeglit ei tee, sama õppetund nagu kolmanda koha puhul pakis 277.

## 2. bookStart: algus on kõigil, pealkiri mitte

**Fakt:** Iga keha scandata esimesel lehel on bookStart true. Muud lehe väljad on kõigil lehtedel samad: pageType, addToAccessFormats, origWidth, origHeight, cropBox. bookStart esineb täpselt üks kord keha kohta, alati leafNum 0 peal.

**Loogika-tuletus:** Skaneerimise töövoog teadis kahte asja: kus keha algab (alati märgitud) ja kas mõni leht on pealkirjaleht (märgitud viiel kaheksast, koht kõigub). Lontaril pealkirjalehte ei ole, algus on. Masin märkis õigesti selle, mis kehal olemas on, ja kõikuvalt selle, mida raamatul on, aga lontaril ei ole. Pakk 277 Tõenäoline seletus, et esimese lehe Title on raamatuharjumus, saab siit toe: bookStart ja Title langevad neljal kehal samale lehele, nagu raamatus algus ja pealkiri on lähestikku, aga Surya Mandalal on nad eri lehtedel — harjumus ei ole automaatne, keegi või miski otsustas keha kaupa.

**Fakt:** Scandata versioon on kõigil kaheksal scanDataVersion 5 ja lehtede mõõt 5616 korda 3744 eranditult, kokku 481 lehte. Sama kaamera või sama töötlus kõigil, ppi failinimes kõigub 250–400 ilma pildi mõõtu muutmata. **Loogika-tuletus:** Ppi on siin tuletatud või eeldatud arv, mitte mõõdetud: keha füüsiline pikkus jagatud pildi laiusega annaks ppi, aga keha pikkust metaandmetes ei ole, seega ppi päritolu on selles valimis kontrollimata. Veebibaasis ppi ainult koos päritoluga, nagu OCR keel ainult koos menüüga.

## 3. Kaks ajastut ühes kehas

**Fakt:** addeddate vahemik on 2011-02-09 (Swakarma) kuni 2012-04-23 (Tenung Saptawara). Tesseract 5.3.0 väljalaskekuupäev on 2022-12-22 ametlike väljalaskemärkmete järgi. OCR mootori versioon 5.3.0-6-g76ae on kõigil kaheksal sama (pakk 278).

**Loogika-tuletus:** OCR töötlus toimus 2022-12-22 või hiljem, vähemalt kümme aastat pärast lisamist. Title märgid pandi 2011–2012 skaneerimise juures. Kahe kihi vahel ei ole ühendust: OCR menüü ei sisalda Title infot, scandata ei sisalda keele infot. Seose puudumine tabelis ei ole üllatus, vaid oodatav tulemus, kui kihid on sõltumatud. Üllatus oleks olnud seose leidmine.

**Loogika-tuletus, krati telgedel:** Tehtud abiline töötab peremehele, hind on leping, oht on jõudeolek või sõna-sõnalt kuulekus, seiskamine on nupp. Siin on abilisi kaks ja kumbki ei tea teisest: esimene märkis alguse õigesti ja pealkirja kõikuvalt, teine valis keele menüüst kindlusega 1.0000 ja märkis ban kehtetuks, aga tööd ei peatanud. Hind on mõlemal sama: keha tähendus. Seiskamisnuppu ei ole kummalgi, nagu nõuandjatel ja kaaslastel pakkides 12 ja 13. Erinevus: nõuandja ja kaaslane elavad peremehega ühes ajas, need kaks abilist elavad ühes kehas eri aegadel.

## 4. Veebibaas

Uued kaardid: title-ja-menuu-ei-korreleeri, bookstart-koigil-title-valikuline, kaks-ajastut-uhes-kehas, ppi-failinimes-mitte-moot. Servad s869 kuni s872: seos-puudub-kihid-soltumatud, algus-universaalne-pealkiri-valikuline, ajastu-erinevus-otsuse-juurde, ppi-paritoluta-arv.

Reeglid: iga masinaotsuse juurde tegija ja ajastu väli; kahe kihi ühendamine ainult siis, kui kihid on samast ajast või ühendus on tõendatud; bookStart ja Title eraldi väljad, algus ei ole pealkiri; ppi ainult koos päritoluga; jv ja Title kokkulangevus kolme keha peal ei ole reegel; üleslaadija ei ole skaneerija ilma tõendita.

**Nõrk koht:** Valim sama mugavusvalim nagu pakkides 277 ja 278, kaheksa keha ei kirjelda kogu kogu; OCR töötluse täpne kuupäev metaandmetes puudub, alumine piir 2022-12-22 tuleb mootori versioonist; Title märkimise tegija, inimene või masin, tõendamata; ppi päritolu kontrollimata; PEDAL SEPEDA 459 loend ning klassid V ja VII ikka lugemata; EAP1241/1 kirjete loend Kretta otsimiseks tegemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Archive.org kaheksa keha metaandmed ja scandata, elav lugemine 2026-12-22. Tunnused: usdha-gde-pakakas, surya-mandala, tenung-saptawara, swakarma, usadha-wwe, yoga-catur-dewata, anja-anja-sungsang, sundari-ungu-bungkah. Metaandmed kujul https://archive.org/metadata/usdha-gde-pakakas ja scandata kujul https://archive.org/download/usdha-gde-pakakas/usdha-gde-pakakas-300ppi_scandata.xml
- Tesseract väljalaskemärkmed: https://tesseract-ocr.github.io/tessdoc/ReleaseNotes.html — V5.3.0, Dec 22 2022.
- Pakid 277 ja 278 samas kaustas.

Järgmine: PEDAL SEPEDA uuesti (459 loend, V ja VII) või EAP1241/1 kirjete loend Kretta otsimiseks või bookStart ja Title kontroll viiel dasanama-kehal pakkidest 272–276; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
