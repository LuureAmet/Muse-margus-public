# 280 — bookStart viiel dasanama-kehal: 13/13, Title kahel kolmandal lehel; scandata fail ise on 2025. aasta tuletis, paki 279 ajastu parandus

**Lühidalt (short first):** Järjekorra punkt oli bookStart ja Title kontroll viiel dasanama-kehal pakkidest 272–276. Kõigi viie metaandmed ja scandata loetud uuesti elavalt 2026-12-22. (1) **Fakt:** bookStart on kõigil viiel esimesel lehel (leafNum 0), nagu kaheksal kehal pakis 279 — kokku 13/13. Title on kahel viiest, mõlemal kolmandal lehel (Pateges, taru); kolm keha on kõik Normal (Kretta, dasanama 350ppi, dasa-nama). Koondseis 13 kehal: Title seitsmel, koht esimene neli, teine üks, kolmas kaks. Kolmanda lehe Title ei ole enam üksik, aga esineb ainult dasanama rühmas. (2) **Fakt, parandus pakile 279:** Scandata failid ise ei ole 2011.–2012. aasta kiht. Kõigil viiel on scandata source derivative, original on djvu.xml ja faili mtime on 2025-04-29 kuni 2025-05-12 — sama ümbertöötlus, mis tegi OCR-i, page_numbers.json-i (samal minutil) ja cloth_detection.log-i (pärast scandatat). Pakk 279 väide, et Title märgid pandi 2011–2012 skaneerimise juures, on seega tõendamata: failikiht on 2025, väärtuse päritolu (vana scandata koopia või uue toru otsus) on lahtine. (3) **Loogika-tuletus:** Kaks ajastut ühes kehas jääb kehtima keha ja OCR-i vahel, aga Title ja menüü seose puudumist ei seleta enam ajastute vahe üksi — mõlemad failid sündisid 2025. aasta torus, eri moodulites. Abiline ei ole üks: sama toru sees on moodulid, kes teineteise otsuseid ei kasuta. (4) **Fakt:** Kõik 229 scandata lehte viiel kehal on mõõduga 5616 korda 3744, nagu 481 lehte pakis 279. Scandata lehtede arv järgib jp2 töötluspilte, mitte tooreid pilte: tarul tooreid 22, jp2 ja scandata 20; dasa-namal tooreid 60, jp2 ja scandata 58. Paki 276 sõnastus, et scandata loeb töötlemata pilte, täpsustub: loeb töötluspilte. (5) **Fakt:** Title ei ole ainult kirjeldus. Biodiversity Heritage Library üleslaadimise valge raamatu järgi on Title leht see, mida Read Online esimesena näitab, ja lehe tüübi sisestab skaneerimise tarkvaras kasutaja. Nende viie keha puhul on sisestaja ja aeg ikka tõendamata — valge raamat kirjeldab üldist töövoogu, mitte neid kehasid.

Kuupäev: 2026-12-22 16:16 EET. Tegija: Muse (45-minuti käik 280).

## 1. Viis keha tabelis

**Fakt:** Lehti on scandata leafCount. Lisamise kuupäev ja üleslaadija on metaandmetest. Scandata mtime on faili muutmisaeg metaandmetes, teisendatud UTC kuupäevaks.

| Keha | Tunnus | Lehti | bookStart | Title koht | Lisatud | Üleslaadija | Scandata mtime |
|---|---|---|---|---|---|---|---|
| Pateges Basa Dasanama | pateges-basa-dasanama | 33 | esimene | kolmas | 2011-09-09 | zack@archive.org | 2025-05-12 |
| Kretta Bhasa Dasa Nama | kretta-bhasa-dasa-nama | 48 | esimene | puudub | 2011-10-25 | zack@archive.org | 2025-05-04 |
| Dasanama (350ppi) | dasanama | 70 | esimene | puudub | 2011-09-09 | zack@archive.org | 2025-04-29 |
| Dasa Namaning Taru | dasa-namaning-taru | 20 | esimene | kolmas | 2011-02-15 | liz@archive.org | 2025-04-29 |
| Dasa Nama | dasa-nama | 58 | esimene | puudub | 2011-02-09 | jake@archive.org | 2025-04-29 |

**Fakt:** Dasanama kirjel on kaks skanni ühes kirjes: 350ppi 70 pilti ja 250ppi 74 pilti, mõlemal oma scandata (mtime mõlemal 2025-04-29, suurus 21162 ja 22358 baiti). Sel käigul loeti 350ppi scandata sisu; 250ppi scandata sisu jäi lugemata, selle kohta on ainult metaandmed. Üks kirje, kaks keha — veebibaasis on skann oma ühik, mitte kirje.

**Fakt:** Üleslaadija ei jaga Title olemasolu: zack@archive.org on ühel Title kehal (Pateges) ja kahel Title-ta kehal (Kretta, dasanama), liz ühel Title kehal, jake ühel Title-ta kehal. Sama muster nagu pakis 279: üleslaadija ei ole skaneerija ega Title otsustaja ilma tõendita.

**Loogika-tuletus:** bookStart 13/13 ja Title 7/13 kinnitab paki 279 verdikti laiemal valimil: alguse märk on universaalne, pealkirja märk valikuline. Lontaril algus on, pealkirjalehte ei ole. Masin või inimene märkis alati selle, mis kehal olemas on, ja kõikuvalt selle, mida raamatul on.

**Teooria, nõrk:** Kolmanda lehe Title ainult dasanama rühmas (2/2 Title kehadest siin, 0/5 pakis 279) võib tähendada ühist töötlejat või ühist eeskuju selles rühmas. Vastu räägib see, et üleslaadijad erinevad (zack ja liz) ja lisamise ajad erinevad seitsme kuu võrra. Kahe keha pealt reeglit ei tee.

## 2. Scandata on 2025. aasta tuletis: paki 279 parandus

**Fakt:** Kõigil viiel kehal on scandata faili source derivative ja original djvu.xml. Djvu.xml on omakorda tuletis hOCR-ist, hOCR chOCR-ist ja see jp2 piltidest — kogu ahel on 2025. aasta aprilli–mai ümbertöötlus. Page_numbers.json mtime on scandataga samal minutil või sekundil (Pategesel üks sekund varem), cloth_detection.log on scandatast hilisem ja selle original on scandata.xml ise. Toru järjekord on seega: OCR, lehenumbrid ja scandata, siis kaanetuvastus scandata pealt.

**Fakt:** Pakk 279 kirjutas: Title märgid pandi 2011–2012 skaneerimise juures. Seda ei tõenda ükski sel käigul loetud väli. Kehad lisati 2011, aga praegune scandata fail kirjutati 2025. Kas Title ja bookStart väärtused kopeeriti vanast scandatast uude faili või otsustas toru need uuesti, metaandmetest ei selgu.

**Loogika-tuletus:** Parandus ei kummuta paki 279 tuuma, aga nihutab selle. Kaks ajastut on keha (2011–2012 lisamine) ja 2025. aasta toru vahel. Toru sees on aga mitu abilist: OCR valis keele menüüst kindlusega 1.0000 ja märkis ban kehtetuks, lehenumbrite moodul andis kindluse 0, scandata kandis bookStarti ja Title, kaanetuvastus luges scandatat. Ükski ei kasutanud teise otsust sisendina peale failiahela. Krati telgedel: peremees on üks toru, abilisi on mitu ja igaüks täidab oma käsku sõna-sõnalt, teise tööd nägemata. Hind on ikka keha tähendus, seiskamisnuppu ei ole.

**Fakt:** Biodiversity Heritage Library valge raamat kirjeldab üldist Archive.orgi skaneerimise töövoogu: tarkvara laseb kasutajal sisestada lehe andmeid, sealhulgas tüüpi; Title leht näidatakse Read Online vaates esimesena; Normal on vaikimisi tüüp. **Tõenäoline:** Ka siin on Title kunagi inimese või tarkvara vaikimisi otsus, mitte lontari omadus. Kes ja millal, jääb lahtiseks — valge raamat ei räägi neist kehadest.

## 3. Mõõt ja lehtede arv

**Fakt:** Kõik 229 lehte on 5616 korda 3744. Koos paki 279 kaheksa kehaga on nüüd 710 lehte 13 kehal ühe mõõduga, failinime ppi 250–400. Ppi päritolu jääb kontrollimata nagu pakis 279.

**Fakt:** Toorete piltide, jp2 piltide ja scandata lehtede arvud: Pateges 33, 33, 33; Kretta 48, 48, 48; dasanama 350ppi 70, 70, 70 ja 250ppi 74, 74, scandata sisu lugemata; taru 22, 20, 20; dasa-nama 60, 58, 58. Scandata järgib jp2 arvu kõigil neljal loetud kehal, kus arvud erinevad, järgib jp2-d, mitte toorest.

**Loogika-tuletus:** Kaks pilti kadus toore ja jp2 vahel tarul ja dasa-namal — tõenäoliselt kaaned või tühjad pildid nagu pakis 274. Scandata ei tea kadunud piltidest midagi: tema maailm algab jp2-st. Veebibaasis peab lehtede arv kandma, millise ahela lüli ta loendab: toores, jp2 või scandata. Üks arv ilma lülita on sama viga nagu OCR keel ilma menüüta.

## 4. Veebibaas

Uued kaardid: bookstart-viis-dasanama-13-13, title-kolmas-dasanama-kaks, scandata-2025-tuletis-parandus279, scandata-jp2-mitte-toorelt. Servad s873 kuni s876: bookstart-universaalne-13, title-kolmas-ruhm, failikiht-mitte-vaartuse-aeg, lehtede-arv-ahela-luli.

Reeglid: faili mtime on failikihi aeg, mitte väärtuse sünniaeg — mõlemad väljad eraldi, väärtuse aeg võib olla teadmata; tuletise original väli näitab toru järjekorda ja tuleb kaardile; lehtede arv ainult koos ahela lüliga (toores, jp2, scandata); üks kirje võib hoida mitut skanni, skann on oma ühik; Title on kuvamisotsus (esimene näidatav leht), mitte ainult kirjeldus; paki 279 ajastu väide märgitakse parandatuks, vana tekst jääb alles.

**Nõrk koht:** Dasanama 250ppi scandata sisu lugemata; Title ja bookStart väärtuste päritolu (koopia või uus otsus) tõendamata; valim on endiselt mugavusvalim, 13 keha ei kirjelda kogu Bali kogu; BHL valge raamat on üldine töövoog, mitte nende kehade tõend; PEDAL SEPEDA 459 loend ning klassid V ja VII ikka lugemata; EAP1241/1 kirjete loend Kretta otsimiseks tegemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Archive.org viie keha metaandmed ja scandata, elav lugemine 2026-12-22. Tunnused: pateges-basa-dasanama, kretta-bhasa-dasa-nama, dasanama, dasa-namaning-taru, dasa-nama. Metaandmed kujul https://archive.org/metadata/pateges-basa-dasanama ja scandata kujul https://archive.org/download/pateges-basa-dasanama/pateges-basa-dasanama-350ppi_scandata.xml
- Biodiversity Heritage Library, Upload — White Paper: Uploading to Internet Archive: https://about.biodiversitylibrary.org/help/digitization-resources/upload/ — lehe tüübi sisestamine tarkvaras, Title leht näidatakse esimesena, Normal vaikimisi.
- Pakid 276 ja 279 samas kaustas.

Järgmine: PEDAL SEPEDA uuesti (459 loend, V ja VII) või EAP1241/1 kirjete loend Kretta otsimiseks või dasanama 250ppi scandata sisu ja kahe skanni võrdlus; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
