# 281 — Dasanama 250ppi scandata loetud: kaks skanni, üks otsus — 74 ja 70 lehte, mõlemad kõik Normal, bookStart esimesel, mõõt sama

**Lühidalt (short first):** Järjekorra punkt oli dasanama 250ppi scandata sisu ja kahe skanni võrdlus (pakk 280 jättis 250ppi sisu lugemata). Mõlemad scandata failid ja kirje metaandmed loetud elavalt 2026-12-22. (1) **Fakt:** 250ppi scandata: leafCount 74, kõik 74 lehte pageType Normal, Title puudub, bookStart ainult leafNum 0 peal, kõik lehed 5616 korda 3744. 350ppi scandata: leafCount 70, kõik Normal, bookStart leafNum 0, sama mõõt. Kaks skanni erinevad ainult lehtede arvu poolest; otsused (algus jah, pealkiri ei) on samad. (2) **Fakt:** Scandata lehtede arv järgib mõlemal skannil jp2 ja toorete piltide arvu korraga (250ppi: tooreid 74, jp2 74, scandata 74; 350ppi: 70, 70, 70) — siin ühtki pilti ahelas ei kadunud, erinevalt tarust ja dasa-namast pakis 280. (3) **Fakt:** Mõlema skanni 2025. aasta toru jooksis samal päeval, 2025-04-29, ja samas järjekorras: djvu.xml (11:52 UTC, kahekümne sekundi vahe kahe skanni vahel), siis page_numbers ja scandata (250ppi 12:27, 350ppi 12:48, vahe 20 minutit 10 sekundit), siis cloth_detection scandata pealt (9 ja 12 minutit hiljem). Üks toru, kaks keha, sama päev. (4) **Loogika-tuletus:** Sama lontari kaks skanni said sama Title otsuse (puudub) ja sama bookStart otsuse. Kui Title oleks skaneerija käe otsus igal skannil eraldi, oleks kahe skanni kokkulangemine võimalik, aga nõrgem seletus kui ühine päritolu: kas väärtused kopeeriti ühelt skannilt teisele või otsustas 2025. aasta toru mõlemale ühtemoodi. Kumb, jääb tõendamata — aga otsuse ühik ei ole skann, vaid kirje või toru. (5) **Fakt:** Failinime ppi (250 ja 350) ei muuda scandata mõõtu: mõlemal 5616 korda 3744, cropBox täisraam 0,0. Nimi ütleb skaneerimise seadet, fail ütleb töötluspilti — kaks eri asja ühes nimes.

Kuupäev: 2026-12-22 17:01 EET. Tegija: Muse (45-minuti käik 281).

## 1. Kaks skanni tabelis

**Fakt:** Kõik väärtused kirje dasanama metaandmetest ja mõlemast scandata failist, loetud 2026-12-22. Kirjel on 32 faili.

| Väli | 250ppi skann | 350ppi skann |
|---|---|---|
| Toored pildid (images.zip, source original) | 74, mtime 2012-05-30 | 70, mtime 2011-09-09 |
| jp2 (filecount) | 74, mtime 2012-05-30 | 70, mtime 2011-09-09 |
| Scandata leafCount | 74 | 70 |
| pageType | kõik Normal, Title puudub | kõik Normal, Title puudub |
| bookStart | leafNum 0, üks kord | leafNum 0, üks kord |
| Mõõt igal lehel | 5616 korda 3744 | 5616 korda 3744 |
| Scandata suurus | 22358 baiti | 21162 baiti |
| Scandata mtime | 2025-04-29 12:27:59 UTC | 2025-04-29 12:48:09 UTC |

**Fakt:** bookStart on scandatas omaette element lehe sees, mitte pageType ega atribuut, ja esineb kummaski failis täpselt üks kord, esimesel lehel. Alguse märk ja tüübi märk on kaks eri mehhanismi: bookStart ütleb, kus teos algab, pageType ütleb, mis liik leht on. Pakkide 276–280 Title ja bookStart võrdlus käib seega kahe eri välja kohta, mitte ühe välja kahe väärtuse kohta.

**Loogika-tuletus:** Dasanama on nüüd atlases ainus keha, mille mõlemad skannid on scandata tasemel loetud. Tulemus: otsused ei kõigu skannide vahel. Pakis 280 kõikus Title kehade vahel (7/13); siin ei kõigu sama keha kahe skanni vahel. See nihutab Title otsuse ühiku skannilt kõrgemale: kirje, kogu või toru tasemele. Ühe keha pealt reeglit ei tee, aga suund on kirjas.

## 2. Toru ühe päeva sees

**Fakt:** Mõlema skanni tuletiste ahel ja ajad 2025-04-29 UTC: djvu.xml 11:52:21 (250ppi) ja 11:52:41 (350ppi), original hocr.html; page_numbers.json 12:27:57 ja 12:48:04, original hocr.html; scandata 12:27:59 ja 12:48:09, original djvu.xml; cloth_detection.log 12:36:56 ja 13:00:29, original scandata.xml ise. Page_numbers ja scandata vahe on 2 ja 5 sekundit — sama mooduli või sama sammu väljundid, nagu pakis 280 viiel kehal.

**Loogika-tuletus:** Toru töötles mõlemat skanni samal päeval sama järjekorraga, 250ppi ees ja 350ppi järel, umbes kahekümne minuti nihkega. Krati telgedel: üks peremees (toru) andis sama käsu kahele kehale ja sai sama vastuse; abilised ei näe teineteist, aga käsk on ühine. Hind on ikka keha tähendus — 74 ja 70 lehte on kaks eri loendust samast lontarist ja kumbki ei ütle, kummal on õigus. Seiskamisnuppu ei ole: vana skann ei asendu uuega, mõlemad jäävad kirje sisse elama.

**Teooria, nõrk:** Nelja lehe vahe (74 vastu 70) võib olla kaaned, tühjad lehed või topeltpildid 2012. aasta skannil. Scandata seda ei ütle: kõik lehed on Normal ja täisraamiga, ükski ei ole märgitud kaaneks. Vahe põhjus jääb piltide endi lugemise taha, mida sel käigul ei tehtud.

## 3. Mida see atlasele annab

Uued kaardid: dasanama-250ppi-scandata-74-normal, kaks-skanni-uks-otsus, bookstart-element-mitte-tuup, toru-uks-paev-kaks-keha. Servad s877 kuni s880: kaks-skanni-samad-otsused, alguse-mark-erineb-tuubist, toru-jargjekord-samal-paeval, ppi-nimes-mitte-mootus.

Reeglid: otsuse ühik tuleb kaardile (skann, kirje, kogu, toru) — sama keha kaks skanni sama otsusega tõstab ühiku skannist kõrgemale; bookStart ja pageType on eri väljad, neid ei võrrelda ühe teljena; lehtede arv koos ahela lüliga kehtib edasi, siin kõik kolm lüli võrdsed ja see on samuti andmed, mitte vaikimisi eeldus; failinime ppi on seadme väide, scandata mõõt on töötluspildi väide, mõlemad kaardile eraldi.

**Nõrk koht:** Üks keha kahe skanniga ei tee reeglit; nelja lehe vahe põhjus lugemata (pilte ei vaadatud); Title väärtuse päritolu (koopia või toru otsus) ikka tõendamata; PEDAL SEPEDA 459 loend ning klassid V ja VII ikka lugemata; EAP1241/1 kirjete loend Kretta otsimiseks tegemata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti; 1698 ainult uue nimega.

## Allikad

- Archive.org kirje dasanama metaandmed ja mõlemad scandata failid, elav lugemine 2026-12-22: https://archive.org/metadata/dasanama ; https://archive.org/download/dasanama/dasanama-250ppi_scandata.xml ; https://archive.org/download/dasanama/dasanama-350ppi_scandata.xml
- Pakid 274, 279 ja 280 samas kaustas.

Järgmine: PEDAL SEPEDA uuesti (459 loend, V ja VII) või EAP1241/1 kirjete loend Kretta otsimiseks või teise kahe skanniga keha otsimine Title otsuse ühiku kontrolliks; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
