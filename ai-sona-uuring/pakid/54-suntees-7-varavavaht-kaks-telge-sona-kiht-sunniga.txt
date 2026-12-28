# Süntees 7: väravavahil on kaks telge, sõna kiht kasvas sunniga, kiire klass ikka tõestamata

**Lühidalt (short first):** Faili 53 järjekorra 3. punkt, 2026-12-15 11:45 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogu istungil koos kosmosetegevuse seaduse ja maakatastriseaduse muutmisega (MKM eelinfo), TI-Hüppe suure uuringu tulemusi ei ole avaldatud (uuring käib, esimesi tulemusi oodatakse 2026 lõpuks). Süntees 7 vastab faili 53 neljale küsimusele. Esiteks: aegumise kiire klass ei ole ikka veel ühtegi kaarti uuesti mõõtma sundinud — agendikood, METR ja ClockBench ootavad sündmust, mis ei ole juhtunud; kiire klass kasvas samal ajal 8 kaardilt 10 kaardile, sest uued kaardid (Diella, KDP) said kiire sildi, mitte sest vanad aegusid. Teiseks: väravavahi raam pidas Diella ja vangla nurga vastu, aga ainult siis, kui raamil on kaks telge — värava tugevus ja vaidlustamisõigus; Diella on nõrk värav ilma vastutuseta, vangla kõnemärge tugev värav ilma apellatsioonita. Kolmandaks: sõna kiht kasvas 5 kaardilt 7 kaardile, aga ainult järjekorra sunnil, nagu süntees 6 ennustas; nime kiht on 4 kaardiga atlase väikseim ja ei kasvanud. Neljandaks: paranduste seadus pidas ka seitsmenda kontrollkäigu vastu ilma uue liigita — pealkirja-arv jäi, tähendus parandati.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Vangla mehhanism märgitakse siin ainult raami testina; sõda ja jälgimine jääb Protei/SORM silla taha (fail 20 otsus).

## 1. Kiire klass: skeem kasvab, tõend ei tule

**Fakt:** Kiire aegumisklassiga kaarte on nüüd 10 (failis 51 oli 8), keskmise klassiga 12, aeglasega 6, astmega kaarte kokku 21. Kasv tuli uutest kaartidest, mille päästik on sündmus (Diella hankesüsteemi valmimine või 83 abilise tähtaeg 2026 lõpus, KDP piiri muutus), mitte vanade kaartide aegumisest.

**Fakt:** Kolm nimetatud testi ei ole toimunud. Agendikoodi I lugemine on 16.12.2026, homme. METR-i aja-horisondi kaart (110 päeva, fail 22) ootab uut mõõtmist või uut mudelit samas protokollis; atlases ei ole selle kaardi uuesti mõõtmist kirjas. ClockBenchi kaart (87,8% lugemine 6.12.2026, fail 42) ootab järgmist lugemist; lõhe sulgumine oli katse avaldamise tagajärg, mitte aegumisklassi töö.

**Loogika-tuletus:** Aegumisklass on praegu lubadus, mitte mehhanism. Ta töötab ainult nii hästi, kui järjekord sündmust märkab — ja järjekord ongi klassi kell (fail 51). Homme on esimene päris test: kui agendikoodi I lugemise järel kaart uuendatakse auastme ja kuupäevaga, on kiire klass ühe korra töötanud; kui kaart jääb vana tekstiga, on klass silt ilma jõuta. Süntees 7 ei tohi seda ette ära otsustada.

**Fakt (kõrvalnäide):** Üks aegumine toimus ilma klassita: agentide emoji käekiri (macro-F1 0,62) langes aja-jagamisel umbes 0,45–0,56 peale (fail 53). See leiti kontrollkäigul, mitte aegumispäästikul. Mõõtmine aegus, klass vaikis, kontrollkäik püüdis kinni — järjekord on tugevam kui klass.

## 2. Väravavaht kahe teljega: Diella ja vangla

Fail 51 raam: AI väljund on luba või keeld, vea hind ebasümmeetriline, keskne küsimus vaidlustamisõigus. Fail 52 tõi kaks äärmust, fail 53 kontrollis Diella üle.

**Fakt:** Diella (albaania *Diella*, päike) on tiitel ilma määruseta: presidendi 12. ja 15.09.2025 määrused ei loetlenud teda kabineti isikuna, kohus ütles 08.10.2026, et AI ei asenda vastutust, hankesüsteem on valmimata ja 83 digiabilise töötamine on tõendamata (failid 52–53). Väljund ei ole luba ega keeld, väljund on tiitel. Väravat ei ole, aga väravavahi silt on ukse peal.

**Fakt:** Vangla kõnede nurk (fail 52, kaarti ei ole): Securus Technologies ja ViaPath Technologies kontrollivad koos üle 80% USA vanglakommunikatsiooni turust; süsteemid märgivad märksõnu, hindavad tooni ja kaardistavad võrgustikke, S.T.O.P. aruanne 28.05.2026 dokumenteerib vigu eriti mustanahaliste ja ladinaameerika meeste kõnes. Väljund on märge, mille vastu kõnelejal apellatsiooni ei ole. Värav on tugev, vaidlustamisõigus null.

**Loogika-tuletus:** Raam peab vastu ainult kahe teljega. Telg üks: värava tugevus — kas väljund tegelikult lubab, keelab, märgib või ainult nimetab. Telg kaks: vaidlustamisõigus — kas inimene saab otsuse vastu vaielda ja kelle juures. Neli nurka: tugev värav koos vaidlustusega (Hawk-Eye enne vaidlustamisõiguse kadumist, fail 49), tugev värav ilma vaidlustuseta (vangla märge, KDP piir), nõrk värav koos vastutusega (Utah teavitus, kus terapeut peab ütlema, et ei ole inimene), nõrk värav ilma vastutuseta (Diella). Ühe teljega raam oleks Diella ja vangla sama asja sisse pannud; kahe teljega on nad sama raami vastasnurgad.

**Fakt (auk):** Vangla nurgal ei ole kaarti, kuigi tal on mõõtja, nimetaja (üle 80% turust) ja algallikas failis 52. Raami test tehti teksti, mitte kaardi peal. Järgmine far-out või kontrollkäik peab selle kaardi tegema või ausalt ütlema, miks ei tee; Protei/SORM sild ei keela kaarti, ta keelab mehhanismi avamise siin.

## 3. Sõna kiht kasvas sunniga, nime kiht ei kasvanud

**Fakt:** Kaartide jaotus kihtide kaupa 2026-12-15: tagajärg 27, tehnoloogia 25, raha 14, sõna 7, nimi 4; kokku 77 kaarti. Sõna kiht oli 5 kaarti failist 21 kuni failini 51. Kasv tuli kahest kaardist: aasta sõnad 2026 (fail 52, kus järjekord nõudis vähemalt ühte sõna-kihi nurka) ja agentide emoji (fail 53, kontrollkäigu kaart samast nurgast).

**Loogika-tuletus:** Süntees 6 ennustus pidas täpselt: sõna kiht kasvab ainult siis, kui järjekord seda eraldi küsib. Ilma sunnita kasvab atlas tagajärje suunas, sest iga far-out nurk küsib „mis juhtub". Tagajärg (27) on nüüd tehnoloogiast (25) ees; see ei ole plaan, see on triiv, mida järjekord peab iga tsükli alguses ausalt nimetama.

**Fakt:** Nime kiht on 4 kaarti (Dartmouth, küberneetika, tehisaru, KrattAI) ja ei ole kasvanud alates failist 12. Sõna atlase väikseim kiht on nimi — kuigi nime valik oli atlase teine põhiküsimus (fail 00). Faili 53 järjekord nõuab far-out 8-lt vähemalt ühte nime-kihi nurka; süntees 7 kinnitab selle nõude, sest ilma sunnita ei kasva ka nimi.

## 4. Paranduste seadus seitsmenda kontrollkäigu vastu

Fail 48 seadus: pealkirja-arv jääb, tähendus parandatakse. Fail 51 tabel: nimetaja, põhjus, mudeli nimi, loendamisreegel, küsimus, auaste/kuupäev, piiride arv.

**Fakt:** Kontrollkäik 7 (fail 53) parandas kuus väidet ja ükski ei vajanud uut liiki. Nimetaja: *slopaganda* +1 300% sai baasi 1,8 kasutusjuhtu 10 miljoni sõna kohta, ALERTCalifornia 38% ja „üle 50%" osutusid eri nimetajatega murdudeks. Auaste: LeakTraceri sääst on „kuni" ja tingimuslik, Diella 83 abilist on lubadus, emoji 0,62 on ühe protokolli arv. Põhjus ja konstruktsioon: Diella tiitel ilma määruseta.

**Loogika-tuletus:** Seadus tugevnes, sest seitsmes käik ei lisanud liiki, vaid täitis olemasolevaid. Kaks täpsustust jäävad tabeli serva: baas peaaegu nullist (kasvuprotsent ilma absoluutarvuta on pealkiri, mitte tõend) ja sõna „kuni" pealkirjas (tingimus, mille väljajätmine muudab hinnangu faktiks). Mõlemad on nimetaja ja auaste alaliigid, mitte uued seadused.

**Fakt:** Atlas mõõdab ennast: 77 kaardist 72-l on algallikas, 5 ilma on 5 sünteesikaarti (tagajärje kiht, seitsmenda kihi lõhenemine, ristiväli, paranduste seadus, väravavaht) — põhimõtteline erand, algallikat ei teeselda. Alamkiht: 7a mõõtmine 28, mõlemad 20, 7b tagajärg 12, ei kohaldu 12, süntees 5. Hindamata kaarte ei ole.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Väravavahil on kaks telge — värava tugevus ja vaidlustamisõigus. Diella (nõrk värav, vastutuseta) ja vangla märge (tugev värav, apellatsioonita) on sama raami vastasnurgad. Miks oluline: ühe teljega raam paneb tiitli ja karistuse ühte kasti.
2. **Fakt:** Kiire aegumisklass kasvas 8 kaardilt 10 kaardile uute kaartide, mitte aegumise tõttu; ükski kaart ei ole klassi sunnil uuesti mõõdetud. Miks oluline: esimene päris test on homme agendikoodi I lugemine — klass on lubadus, kuni järjekord ta tööle paneb.
3. **Fakt:** Sõna kiht 5 → 7 ainult järjekorra sunnil, nime kiht 4 kaardiga väikseim ja kasvamata alates failist 12. Miks oluline: sõna atlas triivib tagajärje suunas (27 kaarti), kui järjekord sõna ja nime eraldi ei küsi.
4. **Fakt:** Paranduste seadus pidas seitsmenda kontrollkäigu vastu ilma uue liigita. Miks oluline: küsi iga arvu juures baasi ja sõna „kuni" — kasv peaaegu nullist ja tingimuslik sääst on pealkirja kaks vaikseimat valskust.

## Järgmine järjekord (uuendatud 2026-12-15 11:45 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b, aegumine kiire. Aegumise kiire klassi esimene test.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 8** — uued nurgad, mida failid 15, 29, 41, 46, 49 ja 52 ei katnud; vähemalt üks nurk nime kihist (4 kaarti, atlase väikseim kiht); vangla nurga kaart teha või ausalt põhjendada, miks mitte.
4. **Kontrollkäik 8** — far-out 8 nõrgemad arvud ja NMED kokkuvõtte enda lugemine LeakTraceri 906 punkti kohta.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- Agendikoodi I lugemine 16.12.2026, MKM eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused ja Riigikogu eelinfo: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüppe uuring käib, tulemusi ei ole: https://tihupe.ee/hange/ ja https://www.tlu.ee/taxonomy/term/2443/meediavarav/blogid/seminaril-arutleti-kuidas-uurida-tehisintellekti-moju
- Atlase enda arvud: `kaardid.json` v18 (77 kaarti) ja failid 51–53 samas kaustas.

*Uuendatud: 2026-12-15 11:45 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
