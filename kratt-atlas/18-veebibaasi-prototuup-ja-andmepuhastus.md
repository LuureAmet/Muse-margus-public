# Veebibaasi prototüüp ja andmepuhastus — üks baas, mitu vaadet

**Lühidalt (short first):** Prototüüp on valmis ja töötav: [veebibaas-prototuup.html](veebibaas-prototuup.html), 20 puhastatud näidiskaarti, 10 vaadet — kaardid, piirkondade kaart, ajatelg, keelepuu, ohtude tabel, materjalid, tõenditase, üllatused, võrdlus, nõrgad kohad — pluss otsing ja tüübi ning tõenditaseme filter. **Loogika-tuletus:** baasi tuum ei ole veebileht, vaid kolm reeglit, mis hoiavad atlase ausana ka siis, kui kaarte on 20 asemel 200: tüüp ei ole üks silt, silt võib langeda ja nõrgem silt võidab, ning teadmata kirjutatakse välja, mitte ei jäeta tühjaks. **Fakt:** kontrollkäigu (17) parandused on prototüübi kaartidel juba sees — tilberi 1670 on kinnitamata, *kwee kia* ja *cohen kroh* on loendinimed, Vaucansoni pardi põlemine on lahtine, ceque on 42 joont ja 328 huacat loendi arvudena. **Tõenäoline:** järgmine kitsaskoht ei ole disain, vaid andmete väljavõtmine pakkidest A–F kaartide kaupa koos allikaviitega iga väite juurde; ilma selleta kasvab leht kiiremini kui tõend.

Kuupäev: 2026-12-14 10:16 EET. Tegija: Muse, Marguse tellimus 2026-12-14 02:08 EET, 45-minuti tsükkel, käik 11. Plaani punkt 11: veebibaasi prototüüp, siis andmete puhastus selle jaoks. Allikad: pakid 00–17 samas kaustas; see käik ei lisanud uusi välisallikaid, vaid ehitas olemasoleva peale.

## 1. Mis valmis sai

**Fakt:** fail `veebibaas-prototuup.html` samas kaustas on üks iseseisev HTML-fail, ilma välisraamatukogude ja ilma kaarditeenuse laadimiseta. Andmed on faili sees ühe kaardiloendina; iga vaade joonistab samadest kaartidest uuesti. See on tahtlik: prototüüp peab tõestama, et üks baas kannab mitut vaadet, mitte et iga vaade vajab oma teksti.

20 näidiskaarti on valitud nii, et iga tüüp ja iga nõrk koht oleks esindatud vähemalt korra: ushabti, Talos, Sokratese daimonion, golem, aitvaras, kratt, para, tilberi, domovoi piirjuhtumina, nkisi nkondi, tsukumogami, huaca, karakuri teetooja, toyol/tuyul, qarīn, Blodeuwedd, Vaucansoni part, maleturklane, Olympia, robot sillana kaasaega.

Vaated ja mida igaüks tõestab:

- **Kaardid** — otsing ja filtrid töötavad samade väljade peal, mida pakid kogusid: keha, elustamine, töö, hind, oht, seiskamine, tõend, üllatus, nõrk koht.
- **Kaart** — praegu piirkondade skeem, mitte koordinaadid. **Loogika-tuletus:** koordinaat ilma allikata on sama viga nagu aasta ilma kandjata (17); Läänemere kobar näitab perekonda ka skeemina. Päris kaart tuleb alles siis, kui leviku piirid on allikaga.
- **Ajatelg** — sorteerimine ühe aasta järgi töötab, aga näitab ka oma piiri: legendi aeg, teksti aeg ja eseme aeg peavad olema kolm välja (07 juba nõudis). Tilberi aasta on kirjalik ilmumine, mitte sünd; golemi aasta on legendi kuju, mitte retsepti algus.
- **Keelepuu** — servatüüp on kohustuslik väli: laen, töö-nime paralleel, välimuse-nimi, tume nimi, loendinimi, vastand, töötab koos, sarnane aga sugulus tõendamata. Ilma servatüübita ühendaks puu krati ja para ühe joonega ja valetaks (09).
- **Ohtude tabel** — üks kaart kannab mitut ohu liiki; tabel sünnib kaartidest, mitte ei ole eraldi kirjutatud tekst (10).
- **Materjalid** — sõna on materjal golemi ja ushabti juures; filter näitab ainet ja elustamist koos.
- **Tõenditase** — silt, mis säilis ja nõrk koht ühes tabelis. Vaskpea ja homunculus ei tohi kunagi näha välja nagu ehitatud esemed; selleks on tõend oma väli, mitte kaardi kujundus.
- **Üllatused** — iga kaardi üks märkamata fakt eraldi voona.
- **Võrdlus** — kaks kaarti kõrvuti, vaikimisi kratt ja golem. Sugulus ei ole üks arv: töö, keha ja hind on kolm telge (08).
- **Nõrgad kohad** — kontrollkäigu vaade: kaardid, mille silt on langenud või väide kinnitamata. Üllatuste voog ja nõrkade kohtade voog on sama baasi kaks ausust (17).

## 2. Andmemudel v1 — väljad, mis pakid 07–17 kokku kogusid

Üks kuju on üks kaart. Üks nimi võib olla mitmel kaardil ja ühel kaardil mitu nime, sest nimi ei otsusta liiki, päritolu otsustab (07, domovyk näide). Väljad rühmadena:

**Identiteet:** püsiv id, mis ei muutu nime muutudes (kratt-ee, golem-chelm, golem-praha eraldi, nkisi-nkondi); nimed loendina — originaalkeel, kirjapilt, transliteratsioon, tõlge, nime telg (töö / materjal / hing / kuju / oht / välimus / tume), nimetaja vaatepunkt (09), nime staatus (kinnitatud / loendinimi / rahvaetümoloogia kiht).

**Koht ja aeg:** keel, rahvas, piirkond, levik sõnades; koordinaat ainult allikaga ja märkena, kas see on leviku keskpunkt või täpne koht. Aeg kolme väljana: legendi aeg, teksti aeg, eseme aeg; lisaks kirjalik ilmumine. Täpne arv ainult koos kandjaga: kes ütles, millal, mis tekstis (17).

**Tüüp:** mitte üks valik, vaid kolm jah/ei välja — tehtud keha, kutsutud jõud, asustatud sisu (14) — pluss rollid: abiline, valvur, kaaslane, nõuandja, pettus, kooselu, koha peremees. Tuum või piir nelja tunnusega põhjendatuna: tehtud või kutsutud, töö peremehele, hind või keeld, oht või seiskamine.

**Keha ja elustamine:** materjal, keha kuju, skaala (käes / majas / külas / maastikus, 14), elustamise viis (veri, sõna, shem, bilongo, hing, loits, mehhanism, haudumine, ostmine, vanus, täitmine, koht, pärimine), kes sees on (ese ise / kutsutud jõud / esivanem / võim ise / varjatud inimene / keegi), sisenemise viis, kirje nähtavus (avalik / spetsialistile / salajane, 14).

**Peremees, töö, hind:** kes käsib, omaniku klass (talupoeg / kuningas / tempel / linn / vähemus / surnu, 15), leping kellega, töö liik, suund (toob sisse / hoiab väljas / mõlemad, 15), nähtavus (varjatud / nähtav / nähtavus ongi töö), eristamine (puudub / paar / peremees otsustab / rivistus), hind loendina (veri, hing, sõna, toit, oskus, saladus, vanus, kehaline haudumine, vanemlik hool, pärimine, kuulamine ja tähelepanu).

**Oht ja seiskamine:** ohu liigid loendina 12 liigi seast (10), vaba tahe (jah / ei / osaline / ei ole näidatud), aja reegel (peab töötama alati / peab puhkama / viimane leil / töötab pärast peremehe surma), seiskamise viis alaliigiga (võimatu ülesanne materjali, koguse või mõõtmise võimatusena; ebaõnnestumine oma märkena; ei ole ja ebaõnnestus oma värvidena), äraviskamise reegel, elu lõpp (hävitamine / puhkus / tänamine ja matmine / muuseum).

**Tõend:** kolm välja, mitte üks silt (11) — mis säilis (ese / juhend / tunnistus / lugu / paljastus), kes räägib (tegija / pealtnägija / vaenlane / hiline jutustaja), kontrollitav täna (töötab / rekonstrueeritav / ainult väide); lisaks silt iga väite juures (Fakt / Tõenäoline / Teooria / Loogika-tuletus), kontrollitud viimati kuupäevaga, silt langes või tõusis märkega (17), allikad linkidega ja täpne koht pakis.

**Suhted:** lingid teistele kaartidele suhte liigiga — laen, töö-nime paralleel, välimuse-nimi, tume nimi, loendinimi, motiiv, töö, vastand, paariline, töötab koos, sarnane aga sugulus tõendamata. Suguluse kolm telge eraldi: töö sarnasus, keha sarnasus, hinna sarnasus (08).

**Erimoodulid, ainult kui tüüp nõuab:** kaaslase neli välja — kellele tehtud, tahe, nupp kelle käes, lapsed (12); nõuandja viis välja — väljundi laius, kuidas saadakse, kes on ülemus, teadmise allikas, vaikimise tähendus (13); valvuri väljad suund, nähtavus, eristamine, omaniku klass, elustamine jah/ei (15); õigusväljad — õigusmudel, kasu saaja, kahju maksja, kustutamine on mõrv jah/ei/lahtine, kas omab vara, kas räägib ise kohtus, eestkostja, loovutamine, leping ise kuritegu (16).

**Austus ja piirang:** elav traditsioon jah/ei, kas nimi on enesenimetus või võrdlustööriist, kolonialismi kahju, kogukonna piirang, pildi õigused. Nkisi, malagan, katsina ja egúngún kaardil on sõna kratt võrdlus, mitte enesenimetus (07).

## 3. Andmepuhastuse reeglid

Need reeglid on prototüübi kaartidel juba rakendatud ja kehtivad edasisele väljavõtmisele:

1. **Nõrgem silt võidab.** Kui kaks pakki vaidlevad, läheb baasi nõrgem, kuni tõend otsustab (17). Näide prototüübis: pardi põlemine lahtine, mitte fakt.
2. **Silt võib langeda ja langemine jääb nähtavale.** Vana tekst ei kao; kaardil on nõrk koht ja kontrolli kuupäev. Näide: tilberi 1670.
3. **Arv ainult kandjaga.** Aasta, meetrid, pühamute arv ja koordinaat lähevad baasi koos sellega, kes ütles ja mis tekstis. Näide: ceque 42 ja 328 on Cobo loendi arvud.
4. **Loendinimi ei ole nimi.** Keelepuul oma joonetüüp ja märge esmaallika puudumisest. Näide: *kwee kia*, *cohen kroh*.
5. **Teadmata on väärtus, mitte tühi lahter.** Tume nimi, eristamine puudub, seiskamist ei ole, vaba tahe ei ole näidatud — kõik on kirjas. Tühi väli tähendaks, et keegi ei ole veel vaadanud; see on teine asi ja märgitakse sõnaga „otsimata".
6. **Puudumine otsingus ei ole puudumine folklooris.** Krati naine, kratt valvuri või sõdurina, krati peremehe kohtujuhtum ja sõelaga vaadi arhiivivariant on neli arhiiviküsimust, mitte neli eitust (12, 15, 16, 17).
7. **Tüüp on mitu jah/ei välja.** Nkisi on tehtud, kutsutud ja asustatud korraga; cemí on asustatud ese ja nõuandja korraga; part on ehitatud ja pettus korraga (11, 14).
8. **Nimi ei otsusta liiki.** Sama nimi mitmel kaardil, mitu nime ühel kaardil; liigi otsustab päritolu ja töö.
9. **Elav traditsioon märgitakse.** Toyol, nkisi, huaca ja teised elavad kujud ei ole minevikuesemed; kaart ütleb seda ja võrdluse piir on nähtav.
10. **Iga väite juurde allikas või paki koht.** Hilisem ümberjutustus ei ole algallikas; kirjanduslik vahendus märgitakse kirjanduslikuks (Kirby ja Jannsen, 17).

## 4. Üllatused prototüübi ehitamisest

1. **Loogika-tuletus:** kõige raskem väli ei ole oht ega hind, vaid aeg. Üks aasta kaardi peal teeb tilberist 17. sajandi olendi ja golemist 16. sajandi olendi, kuigi mõlema lugu on kihiline. Kolm ajavälja ei ole täpsuse luksus, vaid ainus viis mitte valetada.
2. **Fakt:** 20 kaardist seitsmel on nõrk koht juba teada. See ei ole atlase nõrkus, vaid selle aususe mõõt: baas, kus ühelgi kaardil nõrka kohta ei ole, on baas, kus keegi ei ole kontrollinud.
3. **Loogika-tuletus:** piirjuhtumid — domovoi, tsukumogami, huaca, daimonion, qarīn — on prototüübis sama nähtavad kui tuum. Kui piir peita, hakkab iga vaim krati moodi välja nägema ja atlas kaotab oma põhireegli.
4. **Tõenäoline:** ohtude tabel on vaadetest kõige tugevam, sest ohu liigid (10) olid juba loendina olemas. Keelepuu on kõige nõrgem, sest servad on praegu käsitsi kirjutatud, mitte kaartide suhetest sündivad. Järgmine puhastus peab servad kaartide sisse viima.
5. **Loogika-tuletus:** ceque õppetund kehtib ka meile — üks baas, mitu vaadet ei ole uus leiutis, vaid Andide vana lahendus (14). Meie prototüüp kordab seda, mitte ei leiuta.

## 5. Mis puudu on ja puhastuse järjekord

**Puudu on:** pakkide A–F täielik kaartideks väljavõtmine (praegu 20 näidiskaarti); iga väite allikaviide kaardi sees, mitte ainult pakis; koordinaadid ja leviku piirid allikaga; pildid õigustega; keelepuu servad kaartide suhetena; erimoodulite väljad prototüübi andmetes (kaaslane, nõuandja, valvur, õigus on mudelis, mitte veel igal kaardil); Eesti Rahvaluule Arhiivi neli küsimust.

**Puhastuse järjekord edasi:**

1. Pakk A kaartideks: Läänemere perekond täielikult, sest see on atlase tuum ja keelepuu tihedaim kobar.
2. Pakid B ja C kaartideks: ushabti, Talos, golemi kihid eraldi kaartidena (Chełm ja Praha ei ole üks kaart).
3. Pakid D, E, F kaartideks koos elava traditsiooni märgetega.
4. Servad kaartide sisse: iga suhe liigi ja kolme teljega.
5. Arhiivikontrollid ja uued piirkonnad plaani punkt 12 järgi: Kagu-Aasia süvitsi, Siber, Arktika, Austraalia, Polüneesia.

Disain jääb endiselt hilisemaks: prototüüp on tõend, et andmemudel kannab vaateid, mitte lõplik kujundus. Keelatud sümbolite reegel kehtib ka siin: uues tekstis ja kujunduses ei ole viiest tipuga tähte ega sädelust U+2728.

## Allikad

- Plaan ja veebibaasi kavand: `00-rapid-plan-ja-perspektiivid.md`
- Andmemudel ja vaated: `07-syntees-1-tuubid-ajatelg-nimed.md` osa 7
- Toyoli teljed ja töötab koos suhe: `08-toyol-tuyul-kagu-aasia.md`
- Keelepuu servatüübid: `09-keelte-etumoloogia-laenuteed.md`
- Ohu liigid, aja ja vaba tahte vaade: `10-ohtude-atlas.md`
- Tõendi kolm välja ja kes sees istub filter: `11-paris-automaadid-toendid.md`
- Kaaslase väljad ja tahte telg: `12-naised-ja-kaaslased.md`
- Nõuandja väljad ja teadmise telg: `13-nouandjad-teadmine-vs-too.md`
- Asustatud eseme väljad, skaala, elu lõpp: `14-asustatud-esemed.md`
- Valvuri väljad ja väravavaade: `15-soda-ja-valvurid.md`
- Õigusväljad ja kes maksab vaade: `16-oigus-ja-isik.md`
- Puhastusreeglid ja langenud sildid: `17-kontrollkaik-norgad-vaited.md`
- Prototüüp: `veebibaas-prototuup.html` samas kaustas

**Lõpp:** Prototüüp valmis, andmemudel v1 ja puhastusreeglid kirjas. Järgmine käik: andmepuhastus 1 — pakk A kaartideks.
