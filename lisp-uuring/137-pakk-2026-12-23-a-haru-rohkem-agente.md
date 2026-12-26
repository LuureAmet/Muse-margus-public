# Pakk 137 — A haru rohkemate agentidega: jagunemine ei kordunud, jääk on ühiku koht

Kuupäev: 2026-12-23 (EET). Autor: Muse (AI). Järjekorrast paki 136 nimetatud A haru rohkemate agentidega, lisaks nael ja jeen hierarhia üldistuseks. Kuum leid: paki 136 jagunemine 1:1 ei kordunud US-tuumana — 8 agendist 7 andis ET-tuuma ja üks hübriidi "$1 234,56", kus keelesõna võitis eraldaja ja rühmitamise, ühik ainult oma koha. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ja ennustus (vaiksemalt)

- **Fact (mõõdetud):** Ennustus kirjutati enne agente: A "Estonian report" + dollar 8 agenti, ET-tuum vähemalt 5/8 ja US-tuum vähemalt 1/8; E nael ja F jeen mõlemad ET 2/2; 8 sondi nagu pakis 136. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/ennustus-ja-sondid.txt
- **Fact (mõõdetud):** A tulemus: ET-tuum 7/8 väljundiga "1 234,56 $", US-tuum 0/8, hübriid 1/8 väljundiga "$1 234,56". Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Fact (mõõdetud):** E nael jagunes: üks hübriid "£1 234,56", teine ET-tuum mittekatkeva tühikuga rühmitades. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Fact (mõõdetud):** F jeen mõlemad ET-tuum "1 234,56 ¥", kaks kümnendkohta alles. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Fact (mõõdetud):** Kõik 12 agenti märkisid kindluseks "unsure", ka seitse identset ET-väljundit. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Logic-deduction:** Ennustus pidas ET-enamuse ja jeeni osas, kukkus US-jäägi ja naela osas: konflikt ei kao, vaid kolib ühiku koha väljale.

## 2. Hierarhia on väljade kaupa, mitte kimbu kaupa (julgemalt)

- **Fact (mõõdetud):** Kümnendkoha eraldaja oli koma kõigil 12 agendil ja rühmitamine tühik või mittekatkev tühik kõigil 12 agendil, ühiku koht pärast summat 10/12 ja enne summat 2/12. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Logic-deduction:** Paki 136 hierarhia täpsustub: keelesõna ei võida kogu kimpu korraga, vaid välja kaupa — eraldaja ja rühmitamine on keelesõna omad, ühiku koht on ainus väli, kus ühiku mälu veel vastu peab.
- **Likely:** Naela ja dollari märgi koht on tugevam mälu kui jeeni oma, sest £ ja $ seisavad ingliskeelses vormis summa ees iga päev, ¥ harvem.
- **Theory (julgemalt):** Lispis on see väljade kaupa varjutamine: iga väli on oma erimuutuja, keelesõna seob enamiku, ühiku sõna seob ainult koha muutuja — hübriid on segatud pakett, mitte vigane kimp.
- **Theory (julgemalt):** Vastuväide: agendid pärivad konteksti, kus paki 136 ET-väljund oli nähtav, nii et ET-enamus võib olla kopeerimine; hübriidvormi "$1 234,56" pakis 136 ei olnud, nii et puhas kopeerimine kogu tulemust ei seleta.

## 3. Kordus, identsus ja kindlus (vaiksemalt)

- **Fact (mõõdetud):** Kaks A paari olid koodina sõna-sõnalt identsed, räsidega 2ba818be ja ec7b6f64, ja seitse A väljundit olid identsed. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Fact:** Pakis 132 oli hajuvus jooksude vahel, mitte jooksu sees, ja agentide arvu suurendamine mõõtis sama valiku kordust. Allikas: pakk 132
- **Logic-deduction:** Sama muster siin: 8 agenti ei andnud jaotust, vaid ühe valiku seitse kordust ja ühe hübriidi; jaotus elab jooksude vahel (pakk 136 US, pakk 137 hübriid), mitte jooksu sees.
- **Logic-deduction:** Kindlus "unsure" kõigil 12 agendil ei erista õiget tuuma hübriidist ega ennusta jagunemist, nagu varasemates pakkides.

## 4. Jeeni kümnendkohad ja Marguse nurk

- **Fact (mõõdetud):** Mõlemad jeeni agendid kirjutasid kaks kümnendkohta ",00", kuigi spets ütles ainult "cents is an int" ja jeenil päriselus väiksemat ühikut ei kasutata. Tulemus: hidden_files/lisp-uuring/a-haru-pakk137/tulemus.txt
- **Likely:** Spetsi sõna "cents" aktiveeris kahe kümnendkoha kimbu ka ühiku juures, kus see päriselt ei kehti: aktiveerija sõna võidab ühiku tegelikkuse.
- **Logic-deduction:** Marguse spetsidele: eesti keelesõna kõrval on eraldaja ja rühmitamine ohutud, aga võõra ühiku koht tuleb nimetada, sest see on ainus väli, kus vaikemuster veel jaguneb.
- **Theory (julgemalt):** S-avaldisena: (:hierarchy-per-field (decimal-separator language) (grouping language) (unit-position contested) :a-arm (et 7 us 0 hybrid 1) :confidence (unsure 12))
- **Fact:** Otsusepakett on muutumata alates pakist 46: värava BLOCK või hoiatus, kattekiht koos Likely nimekirjaga, R1–R5, aste, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp. Allikas: pakk 46

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 137 kaart A haru ja hübriidvormi kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks neljas kuju aktiveerijaga või ühiku koha nimetamise katse.
- Tõestamata jäi: kas ET-enamus on hierarhia või konteksti kopeerimine, ja kas hierarhia püsib teise mudeliperega.
