# Süntees 52: jääde ahel läheb väiksemaks, iga jääde liik kannab oma kella, omanikku ja allkirja

**Lühidalt (short first):** Faili 196 järjekorra 3. punkt, 2026-12-19 20:37 EET käik. **Punkt 1 ei liikunud:** agendikoodi (1092 SE) algteksti ega stenogrammi sel käigul ei loetud; otsing annab sama seisu — I lugemine 16. detsembril 2026, Riigikogu sügisistungjärg lõppes ja täiskogu tuleb kokku 11. jaanuaril 2027, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 varasemate failide järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Süntees 52** paneb failide 189–196 koristaja teljed üheks ahelaks: koristamine jätab jääde, jääde koristamine jätab väiksema jääde ja ahel ei lõpe tühjusega, vaid märge, arhiivi või allkirjaga. Kolm uut välja 21 koristajakaardil — jääde kell, toa omanik, tõendi ülemliik — ja kaks uut sõnavara väärtust ausa nulliga: säilitamine koos nime mahavõtmisega ja sertifikaat tõendi liigina, mõlemal praegu null kaarti.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Jääde ahel: iga koristamine jätab väiksema kirje

**Loogika-tuletus failide 189–196 pealt:** ahelal on neli astet ja iga aste on eelmisest väiksem. Sisu (tuba) → ukse sulgemine (delisting, eemaldamine) → sulgemise kiri (Lumeni teade, tabloo arv, logi rida) → kirje märge (hauakivi, räsi, sertifikaat, vanne). Fail 195 näitas iga astet eraldi masinas; koos loetuna on nad üks ahel. Hauakivi on ahela kõige ausam lüli, sest seal on märge koristamine ise (fail 195, Fakt DataStax'i dokumentatsioonist), mitte selle jälg. Räsi on sama lüli väikseim kuju: märge, et kirje oli, ilma kirjeta (fail 195, Tõenäoline).

**Loogika-tuletus:** ahel ei lõpe kunagi nulliga, sest viimane märge vajab oma koristajat ja tema koristamine vajab oma märget. Lõpp on alati otsus, mitte tehniline seisund: keegi ütleb, et see märge jääb. AI-määruse logikell ütleb selle otsuse seaduses välja — vähemalt kuus kuud, dokumentatsioon kümme aastat (fail 196, Fakt EUR-Lexi algtekstist). Kus seadus otsust ei tee, teeb selle vaikimisi see, kelle käes märge on. See on koristaja raami uus küsimus: mitte kes koristab, vaid kes otsustab, milline märge on viimane.

## 2. Iga jääde liik kannab oma kella

**Fakt (fail 196 algtekstist):** AI-määruses on kolm kella kolme asja peal — logi vähemalt kuus kuud koos andmekaitse erandiga (artiklid 19 ja 26), dokumentatsioon kümme aastat turule laskmisest (artikkel 18), rakendumine ise 02.12.2027 ja 02.08.2028. **Fakt (fail 195):** hauakivi armuaeg on vaikimisi 10 päeva ja kell on tehniline, mitte seaduslik: pärast armuaega kaob märge tihendamisel, enne seda tõuseb kustutatud rida zombina üles.

**Loogika-tuletus:** uus väli `jaade_kell` 21 koristajakaardil näitab, et kell on enamasti kirjeldamata. Seaduslik miinimum on ainult AI-määruse kaardil, tehniline armuaeg ainult hauakivil, ülejäänud 19 kaardil on jääde säilitamise kell kas kirjeldamata või ei kohaldu. See on sama muster nagu säilitamise kirjeldamine failis 194: küsimust ei esitata. Koristamise tähtaegu mõõdetakse (kui kiiresti uks suletakse), jääde tähtaegu mitte (kui kaua kiri elab). Ahelas on teine kell olulisem, sest kiri elab sisust kauem.

## 3. Uks ja tuba lõhenevad omaniku järgi

**Loogika-tuletus failide 192 ja 195 pealt:** „uks, tuba alles" on kaks eri masinat. Delistingus (fail 192) sulgeb Google ukse ja tuba jääb alles sisu omaniku juures; Waybacki näites (fail 195, Tõenäoline) kustutab omanik toa ja koopia jääb alles arhiivi juures. Mõlemal juhul on koristamine ühe maja tegu ja jääde elab teises majas, aga võim on vastupidine: esimeses ei saa koristaja tuba puudutada, teises ei saa omanik koopiat puudutada, ainult paluda.

Uus väli `tuba_omanik` eristab: koristaja enda tuba (FTC mudelid, hauakivi koopiad), teise maja tuba (Lumeni arhiiv, delistingu algallikas), omaniku tuba alles, mõõtmata. **Loogika-tuletus:** vaidlustamise korrutis (fail 63) sõltub omanikust: oma toa koristamist saab käskida ja vandega kinnitada, teise maja toa kohta saab ainult paluda ja loendada. Seepärast on FTC kaartidel vanne ja Lumeni kaartidel ainult arhiiv — tõendi liik järgib toa omanikku, mitte koristaja head tahet.

## 4. Sertifikaat ja vanne on üks ülemliik: allkirjastatud kinnitus

**Tõenäoline (fail 195 teisese kokkuvõtte järgi):** NIST SP 800-88 puhastamise sertifikaat nimetab kandja, meetodi, tööriista versiooni, kontrollimise viisi, tegija ja kinnitaja nime ning allkirja. **Fakt (fail 193 korralduse algtekstist):** FTC vanne nimetab iga kategooria kinnituse valevande karistuse ähvardusel ja säilitamise erandi koos kirjelduse ja teise vandega.

**Loogika-tuletus:** mõlemad on sama ülemliik — allkirjastatud kinnitus — ja erinevad ainult selles, mida allkiri lubab: sertifikaat lubab meetodit, vanne lubab karistust vale eest. Kumbki ei tõenda toa seisundit mõõtmisega; mõlemad tõendavad, et nimetatud inimene vastutab. Uus väli `toendi_ulemliik` paneb nad kokku ja eristab kõrval märge (hauakivi, räsi), loenduse (tablood, välisloendused) ja arhiivi (Lumen). Sertifikaadil on sõnavaras väärtus, aga kaarti veel ei ole — aus null, nagu käsu peale kustutaja ja indeksi koristaja olid enne faili 192. Far-out 53 täidab selle nulli või jätab ausalt tühjaks.

## 5. Säilitamine koos nime mahavõtmisega on oma seisund

**Tõenäoline (fail 195 teisese õigusliku kokkuvõtte järgi):** auditlogi koristamine ei ole kustutamine, vaid pseudonümiseerimine — isikutunnused asendatakse, sündmuse kuju ja ajatempel jäävad, vastavustabel kustutatakse. **Loogika-tuletus:** see on säilitamise kirjeldamise kolmas seisund kirjeldatud ja kirjeldamata kõrval: kirjeldatud koos nime mahavõtmisega. Sündmus jääb, inimene kaob sündmuse küljest. Sama kuju on ASRS-i teadetel (fail 195, Fakt NASA ülevaatest: üle 2 miljoni teate alates 1976. aastast, isikust lahti võetud, arv on alampiir) ja nimetajate arhiivis: arv jääb, üksus kaob. Erinevus on suunas — nimetajas kaob üksus kogemata, siin võetakse nimi maha meelega, et jääde saaks alles jääda. Väärtus läks sõnavarasse null kaardiga; kaardi annab far-out 53 logi või ASRS-i masinaga algallikast.

## 6. Hauakivi tõendi kaks suunda kehtivad kogu ahelale

**Fakt (fail 196 algtekstist):** hauakivi kirjutatakse ka olematu kirje kustutamisel ja tabeli eemaldamine kustutab hauakivita kohe. Märge olemas ei tõenda sisu olnud olemist, märge puudumine ei tõenda sisu allesolemist.

**Loogika-tuletus:** sama kaks suunda kehtivad iga ahela lüli kohta. Lumeni teade olemas tõendab taotluse sisu, aga teate puudumine ei tõenda taotluse puudumist, sest saatjad on pausil (fail 196, Tõenäoline). Tabloo arv olemas tõendab loendusreeglit, arvu puudumine ei tõenda koristamise puudumist (fail 193: Google'i leht on tekstita tabloo). Vande olemasolu tõendab vastutajat, vande puudumine ei tõenda koristamata jätmist. Iga jääde tõend vajab seega nimetajat mõlemas suunas: kes saadab, kes loendab, kes allkirjastab. See on vaidlustuse korrutise ja nimetaja serva sama seadus ahela keeles.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v162: 1 uus sünteesikaart sildiga Loogika-tuletus, kolm uut välja (`jaade_kell`, `tuba_omanik`, `toendi_ulemliik`) 21 koristajakaardil, kaks uut sõnavara väärtust null kaardiga (säilitamine koos nime mahavõtmisega, sertifikaat). Kokku 322 kaarti, värav 271/322 — sünteesikaart on algallikata nagu eelmised sünteesikaardid. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-19-2037.json` ja `portaal-prototuup_old_2026-12-19-2037.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** jääde ahel ei lõpe tühjusega, vaid otsusega, milline märge on viimane; kus seadus otsust ei tee, teeb selle märge hoidja vaikimisi. Miks oluline: koristaja küsimus nihkub kes koristab pealt kes otsustab viimase märge peale.
2. **Fakt:** jääde kell on 19 koristajakaardil 21-st kirjeldamata või ei kohaldu; seaduslik miinimum on ainult AI-määruse logil ja tehniline armuaeg ainult hauakivil. Miks oluline: koristamise kiirust mõõdetakse, jääde eluiga mitte, kuigi kiri elab sisust kauem.
3. **Loogika-tuletus:** tõendi liik järgib toa omanikku — oma toa kohta vanne, teise maja toa kohta ainult palve ja loendus. Miks oluline: allkirjastatud kinnitus (vanne ja sertifikaat ülemliigina) on võimalik ainult seal, kus koristaja tuba ise kontrollib.
4. **Loogika-tuletus:** hauakivi kaks suunda kehtivad kogu ahelale — märge olemas ja märge puudumine vajavad mõlemad nimetajat. Miks oluline: Lumeni puuduv teade ja tabloo puuduv arv on nõrgad tõendid, olemasolev kiri on tugev.

## Järgmine järjekord (uuendatud 2026-12-19 20:37 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril 2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Far-out 53** — kaks ausat nulli kaartideks: sertifikaat algallikast (NIST SP 800-88 algtekst või selle kasutaja) ja säilitamine koos nime mahavõtmisega (auditlogi või ASRS algallikast); viimase märge otsustaja uued masinad.
4. **Kontrollkäik 59** — Lumeni algleht otse kui avaneb (omanik ja arv algallikast), sõnavara loendus, agendikoodi teine marsruut kui tekib.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Majandus- ja Kommunikatsiooniministeeriumi nädalainfo, agendikood I lugemisel 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Riigikogu sügisistungjärgu lõpp, täiskogu 11. jaanuaril: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- Failid 189–196 samas kaustas: koristaja liik, välismõõtja telg, uks ja tuba, vanne, jääde ise, Lumeni omanik, hauakivi algtekst, AI-määruse logikell.

*Uuendatud: 2026-12-19 20:37 EET käik, Muse. Fail lisandus, `kaardid.json` v162 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
