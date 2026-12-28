# Kontrollkäik 61: RSL algtekst peab, aga tootmises on hinnaväli tühi; aipref vaikimine on kolmas olek; TollBiti tingimused on portaali taga

**Lühidalt (short first):** Faili 204 järjekorra 3. punkt, 2026-12-20 02:29 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata, tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, oodatud 2026. aasta lõpus; vahemõõtmise langus 46% → 20% jääb baasjooneks. **Kontrollkäik 61:** RSL-i spetsifikatsioon kinnitus algallikast (soovitus 10.12.2025), aga sõltumatu audit 22.08.2026 leidis tootmises ainult kolm elusat litsentsidokumenti ja kõigis kolmes null hinnavälja — omanikult küsiv värav on paberil hinnakirjaga, elus ilma hinnata ja ilma lugejata. IETF aipref kinnitus kahe eelnõuna ilma konsensuseta ja vaikimine on protokollis kolmas olek nimega „teadmata", mitte luba ega keeld. TollBiti hind ja token kinnitusid, aga standardtingimused elavad portaali taga ja treeninglitsentsi standardmenüüs ei ole. Kanada volituse näidis on olemas numbriga ja kahe liigiga. NISTi 17 välja kinnitusid mitme teisese kooskõlas, PDF ikka avamata, silt jääb Tõenäoliseks. Vastuolu korral kehtib fail 205 kontrollitud kohtades.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. RSL algtekst: spetsifikatsioon peab, tootmine ei kanna hinda

**Fakt (spetsifikatsiooni algleht):** *Really Simple Licensing* (inglise: tõeliselt lihtne litsentsimine) 1.0, dokument RSL-SPEC-1.0, staatus *Recommendation* (inglise: soovitus), avaldatud 10.12.2025 RSL Technical Steering Committee poolt. Kasutusväärtused on `all`, `ai-all`, `ai-train`, `ai-input`, `ai-index`, `search`; maksetüübid `purchase`, `subscription`, `training`, `crawl`, `use`, `contribution`, `attribution`, `free`. Fail 204 nimekiri peab, aga jäi kahest teljest ilma: omanik saab piirata ka kasutaja liigi järgi (`commercial`, `non-commercial`, `education`, `government`, `personal`) ja riigi järgi ISO-koodiga. Keeld võidab loa, kui sama kasutus on mõlemas; `permits` loetelu tähendab, et loetlemata kasutus ei ole lubatud.

**Fakt (sõltumatu audit, mõõtmine 22.08.2026):** top 1 000 domeeni ja 50 nimetatud kirjastaja pealt leiti väljaspool standardi enda saite kaks kasutuselevõtjat — Medium ja Guardian. Elusaid RSL-dokumente oli tootmises kolm ja kõigis kolmes oli `<amount>` elementide arv null ja `<accepts>` elementide arv null: ükski tootmislitsents ei nimeta hinda, valuutat ega makseprotokolli. Iga dokument langeb tagasi inimesele: Guardiani `<custom>` osutab litsentsikontaktile, kollektiivi `<standard>` liikmetingimustele.

**Parandus failile 204 nähtavalt:** „4 top 1 000 saidist" (28.10.2026 skaneering, teisene) ja „2 kasutuselevõtjat top 1 000 + 50 kirjastaja pealt" (22.08.2026 audit) on eri kuupäevad ja eri nimetajad, mitte vastuolu; aga faili 204 lause „omanik kirjutab tingimused toa seinale" vajab täpsustust — seinal ei ole hinda. Hinnakiri on spetsifikatsioonis olemas ja tootmises tühi. Värav ilma lugejata on silt; värav ilma hinnata on silt, mis palub inimesel helistada.

**Tõenäoline (teisene, 16.12.2026 kontrollitud):** kollektiiv nimetas ennast 12.11.2026 ümber *Internet Licensing Collective*-iks, esimene äriline litsentsivõtja Yahoo Scout, üle 3 000 brändi enda ütluse järgi, tegevuskulu projektsioon kuni 10%, ükski suur AI-firma ei ole avalikult lubanud RSL-i austada. Üks ostja on kontseptsiooni tõend, mitte turu tõend; tariife ei avaldata.

**Loogika-tuletus:** omanikult küsimine jaguneb kaheks küsimuseks, mis elavad eri kohtades: mida tohib (spetsifikatsioon, täidetud) ja mis see maksab (tootmine, tühi). Kollektiiv müüb teist küsimust hulgikaupa, sest üksik omanik ei täida hinnavälja ise — sama põhjus, miks Kanada volitus ja Eesti eelhindamine tehakse sarja, mitte üksiku asja kohta (fail 204).

## 2. aipref algtekst: kolm kategooriat, kolmas olek, konsensus puudub

**Fakt (eelnõude seis teiseste lugemiste kooskõlas, 28.11.2026):** sõnavara eelnõu `draft-ietf-aipref-vocab-08` on 14.09.2026, kinnitamise eelnõu `draft-ietf-aipref-attach-05` 18.–19.08.2026; mõlema toimetajakoopia on 19.11.2026. Kumbki ei ole standard. Sõnavara ütleb ise, et tekst ei kajasta töörühma konsensust, ja jaotised 3–4 on eraldi konsensuseta märgitud. Harta augusti 2026 tähtaeg IESG-sse saatmiseks möödus saatmata.

**Fakt:** kategooriad on kitsamad, kui fail 204 ütles. `train-ai` katab ainult generatiivse mudeli õpetatud parameetrite muutmist; mitte-generatiivsete ülesannete mudelite treenimine ei kuulu sisse. `ai-use` katab sisu andmist generatiivsele mudelile, kui kasutaja ei andnud seda otse; lahtine küsimus on, kas kasutaja kleebitud URL on otse andmine. `search` nõuab linki originaalile ja katkendeid ainult olulisuse hindamiseks; kokkuvõtted ei kuulu sisse. Pärast töötlemist on iga kategooria üks kolmest: lubatud, keelatud või teadmata. Väärtus `y` tähendab lubatud, `n` keelatud, kõik muu teadmata, ja ükski neist ei ole viga.

**Loogika-tuletus:** „teadmata" ei ole vaikimisi luba ega vaikimisi keeld, vaid protokolli enda kolmas olek, mille lugeja peab tõlgendama ja mille tõlgendust protokoll ei sunni. See on atlase „kirjeldamata" väli standardi kujul ja tugevam kui atlase oma: siin on kirjeldamatus nimega väärtus, mitte tühi lahter. Kaks omanikult küsivat vormi korraga — RSL hinnakirjaga ja aipref kolme sõnaga — tähendab, et lugeja valib, millist vormi ta loeb, ja valimata vormi vaikimine ei ütle midagi.

## 3. TollBiti tingimused: hind peab, tingimused portaali taga, treening puudub

**Tõenäoline (teisene lugemine TollBiti dokumentatsioonist, 20.–27.11.2026):** hind 1 000 lehe kohta litsentsi liigi järgi peab; kohandatud hind lahendatakse järjekorras bot, leht, märksõna, aeg, alamkataloog ja boti hind võidab ülejäänud, partnerite puhul tavaliselt 0. Token on JWT, aegub viis minutit pärast väljastamist, on seotud siht-URL-i ja kasutajaagendiga ning kannab kordumisevastast tunnust; sisutoken kannab ka litsentsi liiki ja kõrgeimat hinda mikrodes. Ruuteri soovitatud nimekiri on 71 kasutajaagendi stringi.

**Parandus ja täiendus failile 204 nähtavalt:** standardtingimused ei ole avalikud — hinnakirja aktiveerimine tähendab standardlitsentsi tingimustega nõustumist ja tingimusi näidatakse portaalis, mitte avalikes dokumentides. Avaldaja tingimused on 29.10.2025 versioon: iga litsents on leping avaldaja ja AI-arendaja vahel, TollBit ei ole pool ega garanteeri makset, avaldaja hüvitab TollBiti. Standardmenüüs on kokkuvõte viitamisega ja täisnäitamine; treeninglitsentsi avalikelt lehtedelt ei leitud. Tasu AI-kliendile ei avaldata ja maksjat nimega ei ole — faili 204 muster peab.

**Loogika-tuletus:** TollBit ja RSL on peegelpildid. RSL avaldab tingimused masinloetavalt ja hind on tühi; TollBit paneb hinna masinloetavaks ja tingimused portaali taha inimesele. Värava kaks poolt — mida tohib ja mis maksab — ei ela kummaski masinas koos avalikult. Ja treening, RSL-i ja aiprefi esimene kategooria, on TollBiti standardmenüüst väljas: hind uksel katab lugemise, mitte õppimise.

## 4. Kanada volituse näidis: number, kaks liiki, erand seaduses

**Fakt (ametlik selgitusleht):** kirjalik nõusolek võtab tavaliselt *disposition authorization* (inglise: kõrvaldamise volitus) kuju ja volitusi antakse kahel viisil: asutusepõhiselt (ISDA) või mitme asutuse kohta (MIDA). Näidis on olemas numbriga: volitus nr 2016/001 mööduvate dokumentide kohta, jaotis A.2. Vanemad MIDA-d 1998–2013 sisaldavad kolme osa: kõrvaldamisõigust, tingimusi ja funktsionaalset profiili; enne 2015. aastat väljastatud volitustel on üleandmiskokkulepe osa volitusest.

**Fakt (seaduse algtekst):** paragrahv 9 lubab raamatukoguhoidja-arhivaaril enda kontrolli all olevaid väljaandeid ja dokumente ise kõrvaldada, ka hävitades, kui säilitamine ei ole enam vajalik, omandamise tingimuste piires. Paragrahv 14 jätab paragrahvid 12–13 kohaldamata raamatukogu- ja muuseumimaterjalile, mida hoitakse viitamiseks või näitamiseks.

**Loogika-tuletus:** nimetatud otsustaja masin ei ole üks kiri, vaid kiri koos liigiga: üks asutus või paljud, mööduv dokument või püsiv, ja seaduses endas kaks auku — enda tuba ja viitematerjal. Eesti hindamisotsus (fail 204) jagab AV/H sarja kaupa; Kanada jagab volituse asutuste arvu ja dokumendi liigi kaupa. Mõlemas on otsus enne koristamist kirjas ja number peal; kirjeldamata otsustaja atlases on vastand, kus numbrit ei ole.

## 5. NISTi PDF: 17 välja kooskõlas, algtekst ikka avamata

**Tõenäoline (mitme teisese lugemise kooskõla, detsember 2026):** SP 800-88 Rev. 2 jaotise 4.6 miinimum on 17 kirjet trükilehekülgedel 25–26: tootja, mudel, seerianumber, organisatsiooni varanumber kui kohaldub, kandja liik, kandja allikas, valikuline konfidentsiaalsuse kategooria, meetod (clear/purge/destroy), tehnika, tööriist koos versiooniga, kontrollimise viis ning kontrollijate nimi, amet, kuupäev, koht, kontakt ja allkiri. Lisa C näidisvorm küsib rohkem ja on ainult näidis. Väljaanne ütleb ise, et valitsusvälised organisatsioonid võivad seda vabatahtlikult kasutada; seadus sertifikaati ei nõua.

**Loogika-tuletus:** sertifikaat on vabatahtlik standard, mille jõud tuleb lepingutest ja auditist, mitte seadusest — nagu RSL soovitus, mille jõud peaks tulema lugejatest. Mõlemad on paber, mis ootab teist poolt: sertifikaat auditeerijat, litsents lugejat. Erinevus on selles, et sertifikaadi teine pool on olemas ja loeb; RSL-i oma ei ole veel lubanud lugeda.

## 6. Sõnavara loendus

**Fakt:** `kaardid.json` v170 enne selle käigu lisandusi: 335 kaarti, värav 282/335 algallikaga, sõnavara 0 rikkumist 4 128 kontrollitud väärtusest. Selle käiguga lisandus uus värava ameti väärtus „omanikult küsimine ilma lugejata" ja kaks kaarti algallikaga; loendus faili lõpus.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v170: 2 uut kaarti algallikaga (RSL-i tootmisaudit hinnavälja tühjusega, aiprefi kolmas olek „teadmata"), uus sõnavara väärtus värava ametile „omanikult küsimine ilma lugejata". Kokku 337 kaarti, värav 284/337. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0229.json` ja `portaal-prototuup_old_2026-12-20-0229.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** RSL-i tootmislitsentsides on hinnaväli tühi — kolm elusat dokumenti, null hinnavälja, igaüks langeb tagasi inimkontaktile. Miks oluline: omanikult küsimine jaguneb kaheks ja teine pool, hind, elab ainult kollektiivi hulgimüügis ühe ostjaga.
2. **Fakt:** aiprefi vaikimine on protokolli kolmas olek nimega „teadmata", mitte luba ega keeld, ja kumbki eelnõu ei kajasta konsensust. Miks oluline: kirjeldamatus saab standardis nime; lugeja tõlgendus jääb ikka lugeja oma.
3. **Tõenäoline:** TollBit ja RSL on peeglid — ühel on hind masinloetav ja tingimused portaali taga, teisel tingimused masinloetavad ja hind tühi; treening on TollBiti standardmenüüst väljas. Miks oluline: värava kaks poolt ei ela veel üheski masinas koos avalikult.
4. **Fakt:** Kanada volitusel on number ja kaks liiki ning seaduses kaks auku, enda tuba ja viitematerjal. Miks oluline: nimetatud otsustaja masin on kiri koos liigi ja eranditega, mitte üks allkiri.

## Järgmine järjekord (uuendatud 2026-12-20 02:29 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilast, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Süntees 55** — värava ametid pärast far-out 55 ja kontrollkäiku 61: omanikult küsimine ilma lugejata ja ilma hinnata, hind arvutusajas, nimetatud amet vs isik vs komisjon, tingimused ja hind eri masinates.
4. **Kontrollkäik 62** — RSL-i elusad dokumendid uuesti loendatud, aiprefi toimetajakoopiad, TollBiti portaali tingimused kui avalikuks saavad, NISTi PDF algtekst, sõnavara loendus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- RSL 1.0 spetsifikatsiooni algleht, soovitus 10.12.2025: https://rslstandard.org/rsl
- RSL-i tootmisaudit 22.08.2026, hinnaväli tühi: https://www.llm4agents.com/blog/rsl-licensing-agent-access-audit
- RSL 1.0 soovitus ja toetajad, lugejat ei nimetata: https://promptlyfound.com/news/rsl-1-0-licensing-specification-published-as-a-stable-recommendation
- RSL-i kollektiivi ümbernimetamine ja Yahoo Scout, 16.12.2026 kontrollitud: https://technseo.com/blog/really-simple-licensing-rsl-2026
- aiprefi eelnõud, konsensus puudub, kolmas olek: https://www.rightshold.com/answers/how-do-you-write-an-ietf-content-usage-rule-in-robots-txt-and-how-is-it-different-from-usage-ai-training
- aiprefi seis 01.11.2026, tähtajad möödusid: https://ecorpit.com/ietf-aipref-robots-txt-ai-rules-2027/
- TollBiti värav, hind ja token, tingimused portaalis: https://www.rightshold.com/answers/how-does-tollbits-bot-paywall-route-ai-crawlers-and-what-do-you-agree-to-when-you-turn-on-rates
- TollBiti avaldaja tingimused 29.10.2025 ja tasu avaldamata: https://origindatapartners.com/guides/tollbit-review
- Kanada seaduse algtekst, paragrahvid 9, 12, 14: https://laws.justice.gc.ca/eng/acts/L-7.7/FullText.html
- Kanada volituse liigid ja näidis nr 2016/001: https://www.canada.ca/en/library-archives/services/government/information-disposition/records/frequently-asked-questions.html
- NIST SP 800-88 Rev. 2 jaotise 4.6 väljad, teisene lugemine: https://purplecop.com/blog/nist-sp-800-88r2-certificate-of-sanitization-fields/
- Agendikood 1092 SE II lugemisele saatmine 16.12.2026: https://kogulugu.ee/en
- TI-Hüppe uuring üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/

*Uuendatud: 2026-12-20 02:29 EET käik, Muse. Fail lisandus, `kaardid.json` v170 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
