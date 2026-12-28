# Süntees 50: koristaja liik ja rakendamise jälgimine on kaks telge, välismõõtja muudab tõendi liiki ilma masinat muutmata

**Lühidalt (short first):** Faili 190 järjekorra 3. punkt, 2026-12-19 16:13 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE algteksti ega stenogrammi sel käigul ei loetud; otsing kinnitab sama seisu (esimene lugemine 16. detsembril, täiskogu tuleb kokku 11. jaanuaril 2027, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 failide 188–190 järgi). **Punkt 2 ei liikunud:** TI-Hüppe suure Tartu uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Süntees 50:** koristaja viis ametit (fail 189) said kaardi väljadeks, aga väli ei kopeeri loetelu üks ühele. Kolmas amet lõheneb kaheks, sest iseenda aruandja (California DROP) ja ühe reana loendaja (Oversight Board) tõend erineb; vahevormid saavad oma väärtused (vea tegija uurib iseennast, korpuse koristaja hiljem, koristaja nimetamata); kaks ametit on sõnavaras ilma ühegi kaardita, ausa nulliga. Rakendamise jälgimine on omaette telg siduvuse kõrval: LGSCO ja Appeals Centre Europe on mõlemad mittesiduvad, aga üks jälgib iga soovitust rahuloluni ja teine rakendamist ei mõõda. Välismõõtja koht on nüüd nähtav: DROP-i kaks kaarti on sama koristaja ja sama masin kahe jälgimisega, iseenda teade ja välisloendus enne auditit. `kaardid.json` v156: 311 kaarti, värav 262/311.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Koristaja liik väljana: viis ametit, kümme väärtust, kaks nulli

**Fakt (`kaardid.json` v156 loendus selle käigu järel):** uus väli `koristaja_liik` on täidetud 13 kaardil: mittesiduv rakendaja 4 kaarti (LGSCO ja kolm Appeals Centre Europe'i kaarti), vabatahtlik vool 2 kaarti (Wikipedia AI Cleanup, curl), iseenda aruandja 2 kaarti (mõlemad DROP), ühe reana loendaja 1 kaart (Oversight Board), vea tegija uurib iseennast 1 kaart (FCRA), korpuse koristaja hiljem 1 kaart (tagasivõetud artikkel), koristaja nimetamata 1 kaart (agendikood 1092 SE), süntees 1 kaart. Sõnavaras on kümme väärtust; käsu peale kustutaja ja indeksi koristaja on sõnavaras null kaardiga.

**Loogika-tuletus:** väli lõhestab faili 189 kolmanda ameti kaheks ja see on tahtlik parandus, mitte loetelu kopeerimine. Fail 189 pani iseenda aruandja ja ühe reana loendaja ühte ametisse, sest mõlema tõend on koristaja enda rida. Aga DROP-i rida on iga maakleri oma teade kustutamisest, mida välisloendus sai väljast kontrollida (154 maaklerit üle 600-st ei töötlenud taotlusi tähtajaks, fail 190); Oversight Boardi 74 protsenti on üks rida, mis ühendab tehtud, tegemisel ja juba tehtava, ja seda rida väljastpoolt lahti võtta ei saa, sest osade suurusi ei avaldata. Üks tõend on kontrollitav tükkhaaval, teine on liidetud summa. Kui väli hoiaks neid koos, varjaks ta just selle erinevuse, mille pärast koristaja amet üldse kaardile läheb.

**Loogika-tuletus:** vahevormid said oma väärtused samal põhjusel. Vea tegija uurib iseennast (FCRA andmeandja, kes uurib oma kirjet ja kelle parandus levib kohustusega) ei ole iseenda aruandja, sest koristaja ja vea autor on sama isik, mitte ainult aruandja. Korpuse koristaja hiljem (kirjastaja tagasivõtmine, mediaan 543 päeva faili 189 järgi, tsiteerimine jätkub) ei ole vabatahtlik vool, sest värava koht on vastupidine: jääde on juba sees. Koristaja nimetamata (agendikood) on ainus väärtus, mis ütleb ameti puudumist; selle silt jääb Tõenäoliseks, kuni eelnõu algtekst on loetud, sest omistamine ilma piiri ja koristajata on teisese kriitika kirjeldus (fail 190), mitte paragrahvi lugemine.

**Fakt:** käsu peale kustutajal (FTC mudeli kustutamine) ja indeksi koristajal (delisting, DMCA) kaarti ei ole, kuigi fail 189 mõlemad mõõtis. Need on sõnavaras nulliga, et tühi koht oleks nähtav, mitte et väli näiks täielik. Järgmine far-out või kontrollkäik, mis neile algallika kaardi teeb, täidab väärtuse ilma skeemi muutmata.

## 2. Rakendamise jälgimine on telg siduvuse kõrval

**Fakt:** teine uus väli `rakendamise_jalgimine` on täidetud samal 13 kaardil: ei mõõdeta 4 kaarti (kolm Appeals Centre Europe'i kaarti ja agendikood), jälgitakse iga üksus rahuloluni 1 kaart (LGSCO 99,9 protsenti), iseenda teade ja audit hiljem 1 kaart (DROP), välisloendus enne auditit 1 kaart (DROP-i töötlemata maaklerid), üks rida koos kavatsusega 1 kaart (Oversight Board), voo osa loendatud ja korpus mõõtmata 1 kaart (Wikipedia), iga üksus loetud ja päris osa loendatud 1 kaart (curl), järelkasutus loendatud osaliselt 1 kaart (tagasivõetud artikkel), levik kohustusega ja täitmine kaardil mõõtmata 1 kaart (FCRA), süntees 1 kaart.

**Loogika-tuletus:** siduvus ja jälgimine on kaks telge, mitte üks. LGSCO soovitused ei ole siduvad ja iga täitmist jälgitakse rahuloluni, hilinemine eraldi real; Appeals Centre Europe'i otsused ei ole siduvad ja rakendamist ei mõõdeta, kuigi nimetajad koputusest otsuseni on nüüd loendatud (43 000, 19 600, 16 800, fail 190). Sama koristaja liik, vastupidine jälgimise väärtus. Kui kaart ütleks ainult „mittesiduv", näeksid need kaks masinat ühesugused välja ja atlase peamine leid nende kohta kaoks. Jälgimise telg ütleb, kas mittesiduvus on ehitusvalik koos loendamisega või ehitusvalik ilma loendamiseta.

**Loogika-tuletus:** „ei mõõdeta" on suurim üksik väärtus (4 kaarti 13-st) ja kolm neist on ühe masina kaardid. See ei tähenda, et jälgimine puuduks maailmas üldiselt; see tähendab, et atlase kõige paremini loendatud mittesiduv masin loendab kõike kuni otsuseni ja mitte midagi pärast otsust. Nimetajate ahel lõpeb täpselt seal, kus koristamine algaks. Agendikoodi kaart samas lahtris on teine liik: seal ei ole veel otsustki, on omistamise silt eelnõu staadiumis. Sama väärtus, eri põhjus; põhjendusväli lahutab need, väärtus üksi mitte. See on sama õppetund nagu vaikimise teise värava „puudub" lõhenemine suuna järgi (fail 188): väli on aus ainult koos põhjendusega.

## 3. Välismõõtja koht: sama masin, kaks tõendit

**Loogika-tuletus:** DROP-i kaks kaarti näitavad, mida välismõõtja teeb tõendiga. Koristaja liik on mõlemal sama (iseenda aruandja) ja masin on sama (üks uks üle 600 maakleri), aga jälgimise väärtus erineb: iseenda teade auditiga alles 2028 versus välisloendus enne auditit, mis leidis 154 töötlemata maaklerit ja 26, kes ei olnud töötlenud ühtegi taotlust (fail 190). Välismõõtja ei muuda koristajat ega masinat; ta muudab seda, kelle rida tõend on. Enne välisloendust oli 99,9 protsenti (vähemalt üks maakler kustutas) ainus arv ja see oli koristaja enda kokkuvõte. Pärast välisloendust on kaks arvu eri nimetajatega ja mõlemad saavad korraga tõsi olla.

**Loogika-tuletus:** see annab järgmistele käikudele reegli, mida saab iga koristajakaardi juures küsida: kas tõend on koristaja enda rida, keha enda jälgimine rahuloluni või väljaspool seisja loendus. LGSCO on teine liik ja see on tugev ilma välismõõtjata, sest rahulolu on keha enda määratletud seisund iga soovituse kaupa, mitte liidetud rida. Oversight Boardi üks rida on nõrgim, sest välismõõtja ei saa seda lahti võtta ka siis, kui ta tahaks. Wikipedia voog on vahepeal: detektori märgistus on välismõõtja tööriist vabatahtliku käes, aga korpuse osa jääb mõõtmata, seega tõend katab voo, mitte tulemuse. Koristaja küsimus ei ole enam ainult „kes koristab", vaid „kelle rida tõendab koristamist ja kas keegi väljaspool saab seda rida kontrollida".

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v156: uued väljad `koristaja_liik` ja `rakendamise_jalgimine` koos põhjendusväljaga 13 kaardil (12 olemasolevat failide 189–190 pealt ja 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata), kokku 311 kaarti, värav 262/311. Sõnavara loendus: 0 mittevastavust 3 672 väärtusest. Portaal uuesti ehitatud ja näitab koristaja ning jälgimise silti kaardil; vanad koopiad `kaardid_old_2026-12-19-1613.json`, `portaal-prototuup_old_2026-12-19-1613.html` ja `ehita-portaal_old_2026-12-19-1613.py` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** koristaja kolmas amet lõheneb väljana kaheks, sest DROP-i iseenda teade on tükkhaaval väljast kontrollitav ja Oversight Boardi 74 protsenti on liidetud rida, mida lahti võtta ei saa. Miks oluline: väli, mis kopeeriks loetelu, varjaks tõendi erinevuse.
2. **Fakt:** LGSCO ja Appeals Centre Europe on mõlemad mittesiduvad rakendajad, aga üks jälgib iga soovitust rahuloluni (99,9 protsenti) ja teine rakendamist ei mõõda. Miks oluline: jälgimine on omaette telg siduvuse kõrval; mittesiduv ei ütle koristamise kohta midagi.
3. **Loogika-tuletus:** DROP-i kaks kaarti on sama koristaja ja sama masin kahe jälgimisega, iseenda teade ja välisloendus enne auditit. Miks oluline: välismõõtja muudab tõendi liiki ilma masinat muutmata ja mõlemad arvud jäävad korraga tõeks eri nimetajatega.
4. **Fakt:** käsu peale kustutaja ja indeksi koristaja on sõnavaras null kaardiga, kuigi fail 189 mõlemad mõõtis. Miks oluline: tühi koht on nähtav ja järgmine kaart täidab selle ilma skeemi muutmata.

## Järgmine järjekord (uuendatud 2026-12-19 16:13 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Far-out 51** — koristaja nullid täita uute nurkadega: käsu peale kustutaja ja indeksi koristaja algallikaga kaartideks, välismõõtja uued masinad.
4. **Kontrollkäik 57** — Appeals Centre Europe'i PDF kolmas marsruut või aus sulgemine, DROP-i ametkonna teade otse, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Agendikoodi seis, esimene lugemine 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Riigikogu sügisistungjärgu lõpp, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuringud, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Kaardid ja loendused: failid 188, 189 ja 190 samas kaustas ning `kaardid.json` v155 enne seda käiku.

*Uuendatud: 2026-12-19 16:13 EET käik, Muse. Fail lisandus, `kaardid.json` v156 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
