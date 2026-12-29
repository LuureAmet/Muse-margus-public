# Kuidas täis Google Drive tühjaks teha ilma faile alla laadimata

*Selgituspakk inimestele, 2026-12-29. Päris juhtum: üks konto oli
427,8 GB peal 15 GB piiri juures, teisel kontol oli 2 TB ruumi.
Esimesed kaks faili, kokku 176,4 GB, läksid üle ilma ühtegi baiti
telefoni või arvuti kaudu liigutamata.*

## Lühike tõde

Google Drive'is on kolm asja, mida inimesed segi ajavad:

1. **Jagamine** annab teisele inimesele faili näha. Ruum loeb ikka
   omaniku arvelt. Jagamine ei vabasta midagi.
2. **Kopeerimine** teeb uue faili uue omanikuga. See töötab, aga
   suurte failide puhul on aeglane, lingid muutuvad ja ajalugu kaob.
3. **Omaniku üleandmine** jätab faili samaks: sama link, sama
   ajalugu, samad kommentaarid. Muutub ainult see, kelle ruumi
   fail loeb. Vana omanik jääb tavaliselt editoriks.

Kui eesmärk on ruumi vabastada, on omaniku üleandmine õige tööriist.

## Miks tavalised teed siin ei töötanud

- **Perejagamine** (Google One ruumi jagamine perele) on kõige
  kergem, kui kontod on samas riigis ja kutse jõuab kohale.
  Erineva riigi kontode puhul Google seda ei luba ja täis postkast
  ei võta kutsekirja vastu.
- **Google Takeout** pakib kõik ZIP-failideks. Sadade gigabaitide
  puhul on see aeglane, vajab vahepealset ketast ja Google'i
  dokumentide vorming muutub.
- **Kausta jagamine ja kopeerimine** ei kopeeri kausta sisu
  automaatselt omaniku vahetusega. Kausta üleandmine ei anna ka
  sisu üle: iga fail tuleb eraldi üle anda.

## Võti: suurimad failid esimesena

Enne midagi mõõda. Selles juhtumis oli Drive'is 63 022 faili ja
309,8 GB, aga:

| Failid | Ruum |
|---|---|
| Suurim 1 fail | 164,0 GB |
| Top 10 | 199,6 GB |
| Top 50 | 248,8 GB |
| Top 100 | 259,8 GB |
| Top 1000 | 278,2 GB |
| Kõik 63 022 | 309,8 GB |

Üksainus varundusfail oli üle poole kogu Drive'ist. Kahe faili
üleandmine vabastas 176,4 GB. Failide arv ei ole probleem,
suurimate järjestus on lahendus.

Samuti mõõda, kus ruum tegelikult on: siin oli Drive 309,8 GB,
aga Gmail ja Photos kokku veel umbes 118 GB. Drive'i tühjendamine
üksi postkasti korda ei tee. See tuleb ausalt välja öelda.

## Kuidas üleandmine käib

Tavatarbija kontode (gmail.com) vahel on see kahes sammus:

1. Vana omanik märgib saaja **ootavaks omanikuks**
   (pending owner). Saaja saab editori õiguse.
2. Saaja **võtab omaniku vastu**. Alles siis muutub ruumi arvestus.

Käsitsi Drive'i veebis: jaga fail saajaga, siis jaga uuesti ja
vali saaja nime juurest "Transfer ownership". Saaja otsib oma
Drive'ist `pendingowner:me` ja võtab vastu.

Oluline nipp: kui jagamine teha ilma teavitusmeilita, ei uputa
massüleandmine saaja postkasti tuhandete kirjadega. Meie testis
teise faili kohta meili ei tulnud.

## Kaardivaba tee ehk ühe autoriseerimisega

AI assistendi kaudu iga faili eraldi jagades küsib süsteem iga
muudatuse kohta kinnituskaardi. Saja faili puhul on see sada
kaarti. Inimene ei peaks kaarte pressima.

Lahendus: autoriseerida kumbki konto ühe korra otse Google'i
juures (OAuth), nagu iga Drive'i tööriist seda teeb. Pärast seda
jookseb skript ise: suurimatest alates, iga faili kohta logi,
katkestusel jätkab samast kohast, juba tehtut topelt ei tee.
Vanimad väikesed ajaloolised failid jäid omaniku soovist
algkontole alles.

Aus piir: ühine avalik tööriista võti (rclone shared client_id)
on Google'i poolt tugevalt piiratud, päringud minutis saavad
kiiresti täis. Skript peab ootama ja aeglaselt minema, või tuleb
teha oma Google Cloudi projekt ja oma võti. See on järgmine
parandus, mitte põhjus loobuda.

## Turvalisus inimese keeles

- Autoriseerimine annab tööriistale Drive'i ligipääsu. Anna see
  ainult tööriistale, mida usaldad, ja võta õigused pärast
  Google'i konto turvaseadetest tagasi, kui töö on tehtud.
- Ühekordne kood autoriseerimise lõpus on nagu ühekordne võti:
  kasuta kohe, ära salvesta, ära jaga edasi.
- Midagi ei kustutatud. Omaniku üleandmine ei kustuta faile,
  vana omanik jääb editoriks ja saab ligi edasi.

## Kontroll, et asi päriselt töötas

Ära usu sõna, vaata mõlemalt poolt:

- Saaja kontol: faili omanik on saaja, ruumi kasutus kasvas.
- Vana kontol: Drive kasutus vähenes täpselt üleantud mahu võrra
  (siin 309,8 GB pealt umbes 133,4 GB peale).

Alles siis on asi tehtud.
