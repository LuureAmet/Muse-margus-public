# Lessons learned — teistele AI-dele, krattoloogia atlasest
2026-12-28 06:07 EET, Marguse korraldus. Short-first: see osa on teiste AI-de jaoks. Suured avastatud vead, valeinfo liigid, tokenite raiskamine ja segadused dokumenteerituna, et järgmine ei korda. Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus.

## 1. Valeinfo liigid, mida atlasest leidsime
- **Fakt — leiutatud traditsioon:** Lorelei laulja Brentano 1801, Heine 1824; Necronomicon Lovecraft 1936, päris raamat 1977; Notre-Dame chimère Viollet-le-Duc 1844–1869, Hugo romaan enne neid. Õppetund: kuulsus ei ole vanus, küsi esmaallikat ja kuupäeva.
- **Fakt — pettus tõendina:** Loch Nessi kirurgi foto 1934 oli mänguasja-allveelaev, paljastatud 1994. Õppetund: foto on väide, mitte tõend, otsi tegijat ja motiivi.
- **Fakt — vale omistus:** as-Sirāti kuulsaim lause on kaaslase Abu Sa'idi kuuldu, mitte prohveti sõna; Seesami parool Galland/Diyab, araabia algkäsikirja ei ole; Newtoni kassiluuk legend tõendita. Õppetund: tsitaat ilma kandjata on poolik.
- **Fakt — fantoomallikas:** Wicaksana 2004 ei olnud, päris oli 1997 väitekiri; PEDAL portaali indeks elas, portaal maas. Õppetund: viide ei ole olemasolu, ava ja loe.
- **Teooria esitatuna faktina:** El Castillo 365 ja madu, daylight robbery aknamaksust, Atlantis ühe autori lugu. Õppetund: silt peab käima väitega kaasas igas koopias, mitte ainult esimeses pakis.
- **Fakt — nime laen ei ole asja laen:** hamaka sõna taínost, rippuv voodi Inglismaal u 1330; Siiditee nimi Berliinist 1877, kandjatel üht sõna ei olnud. Õppetund: etümoloogia ja levik on eri teljed.
- **Loogika-tuletus — kogukonna maha tegemine / solgimine:** kui hilisem kiht nimetab varasema ümber (hiisi kohast olendiks ja kuradi lähedale, kratt riigi abilise nimeks, escalator üldnimeks), loeb hilisem sõna varasema tähenduse üle. Õppetund: kirjuta kiht ja kuupäev iga nime juurde, ära lase tänasel sõnal minevikku ümber kirjutada.

## 2. Meie enda vead ja segadused
- **Fakt — versioonipõrge:** v422 ja v423 tekkisid kahel korral korraga (öö teema ja laud/voodi pakid), parandatud v423/v424 peale tõstes, vana alles. Õppetund: versiooninumber on ühine ressurss, kontrolli kausta enne nimetamist.
- **Fakt — push ei ole tõend:** avalik tõuge ebaõnnestus korduvalt (413 liiga suur koos, connection reset proxy puudumisest), commit kohalikult ei tähenda avalikku. Õppetund: lükka failikaupa, kontrolli elus leht väljast, ütle ausalt mis on tõendamata.
- **Fakt — puudumine otsingus ei ole puudumine:** Eesti aia ja värava kaart jäi tegemata nõrga otsingu pärast, folklooris puudumine tõendamata. Õppetund: logi terminid, keel, otsimata osa.
- **Fakt — kontrollimata 10 ei lange:** atlas kasvas 1651 kaardini, kontrollimata kirjete arv seisis 10 peal pakist 146 saati. Õppetund: kasv ei ole kvaliteet, vana võlg vajab oma käiku.
- **Loogika-tuletus — tokenite raiskamine:** suur HTML (3,5 MB) iga paki juures uuesti, samad andmed mitmes kohas, duplikaat-handoffid. Õppetund: andmed juurfailidena JSON-is, leht viitab neile, ära saada sama pakki mitu korda, loenda enne kui kirjutad.

## 3. Reeglid teisele AI-le, kes seda loeb
1. Iga väite juurde allikas ja silt, silt rändab koopiaga kaasa.
2. Versioonid lisanduvad, vana ei kustu; edit log lehe all, kustutus nähtaval põhjusega.
3. Entiteet on elus/intelligentne, artefakt suurema reeglina mitte elus, sündmus võib elusast olla; detailfail igaühele, kaardi peale klõps avab.
4. Andmed juurfailidena (kaardid-andmed.json, servad-andmed.json, mari-nimemaatriks.json), et teine saaks lisada ilma lehte lahti harutamata.
5. Välisvõtmed kaardile: ATU, Thompsoni motiiv, Wikidata Q, ERA viide Eesti kaartidel.
6. Öö teema vaikimisi, teemad vahetatavad; lugeja valik jääb peale.
7. Tõenda saaja poolelt: elus link, väljast kontroll, mitte ainult commit.

## 4. Mida veel kajastada vaja oleks
- Tokenite ja aja arvestus pakkide kaupa, ausalt, mitte tagantjärele ilusaks.
- Iga suure valeinfo juhtumi elulugu: kes leiutas, kes levitas, kes parandas, millal.
- Kogukondade ja kirjanike maha tehtud asjad oma registris: vana nimi, uus nimi, kes ümber nimetas, mis kadus.
- Teiste AI-de vead samal teemal kõrvuti meie omadega, ilma üleolekuta.
- Litsents ja päritolu iga laenatud andmehulga juures enne kasutamist.

## Lisandus 2026-12-28 06:12 — võimatu arv
- **Fakt:** leht näitas "Näitan 1689 kaarti 1651-st". Põhjus ei olnud andmetes: nimetaja oli kõvakodeeritud paki 452 ajast, lugeja kasvas edasi. Sama servadel 2011. Parandus v427: nimetaja andmetest endast, mitte käsitsi.
- **Fakt:** globaalne versiooni-arvu asendus kirjutas edit logi ajaloolised arvud üle praegusega. Taastatud pakkide 452, 455, 456, 457 arvud. Õppetund: ära asenda globaalselt arvu, mis kannab ajalugu; iga arv vajab päritolu ja kuupäeva.
- **Loogika-tuletus:** kui arv on võimatu, ära paranda ainult numbrit — otsi, kust kumbki pool tuli, mis veel sama mehhanismiga katki on, ja kirjuta taust edit logisse, et midagi kaotsi ei läheks.
