# Far-out 57: tagatis ei ole hind, ta on raha, mis ootab valet

**Lühidalt (short first):** Faili 210 järjekorra 3. punkt, 2026-12-20 06:53 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE läbis 16.12.2026 I lugemise ja saadeti II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Far-out 57 täidab faili 209 ausa nulli:** `hinna_valuuta` väärtus tagatis saab esimesed kaardid. Tagatise masinaid on kolm liiki ja nad ei ole üks asi. Esiteks *insured agents* (inglise: kindlustatud agendid) — kindlustaja paneb tagatise agendi eest ja saab vastutasuks auditiõiguse agendi sisemusse. Teiseks päris kindlustusturg — üldkindlustus kirjutas AI kahju 2026. aasta jaanuarist vaikimisi välja ja eraldi turg müüb ta tagasi, aga ainult pärast auditit. Kolmandaks escrow (inglise: tingimuslik hoiukonto) — raha ei liigu enne tarnet ja vaikimine maksab töötajale. Maksja ja saaja samasus, mis ERC-8004 valideerimises oli 16/18, on tagatise juures otsustav küsimus: tagatis loeb ainult siis, kui keegi teine saab ta ära võtta.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Kindlustatud agendid: tagatis kolib kindlustaja kätte, auditiõigus on hind

**Fakt (konverentsiartikkel, AAMAS 2026, arXiv 2512.08737):** *Insured Agents: A Decentralized Trust Insurance Mechanism for Agentic Economy* (inglise: kindlustatud agendid: detsentraliseeritud usalduskindlustuse mehhanism agendimajandusele) pakub välja mustri, kus iga agent ei pane ise tagatist. Selle asemel ostab agent poliisi spetsialiseerunud kindlustajaagendilt: kindlustaja paneb *stake* (inglise: tagatiseks lukustatud vara) agendi eest, teenib preemiaid ja kaotab tagatise, kui väärkäitumine tõendatakse. Vastutasuks saab kindlustaja eelisõigusega auditi juurdepääsu läbi *TEE* (inglise: usaldusväärne täitmiskeskkond) — privaatsust säilitava, aga sügava. Autorid nimetavad lähtekohta *agents-at-stake* (inglise: agendid tagatise peal): majanduslikult tähendusrikas, äravõetav tagatis püsiva identiteedi küljes ja väärkäitumise otsustamine kontrollitava tõendiga.

**Loogika-tuletus:** siin on värava kaks poolt ühes masinas, aga hind ei ole raha üksi. Agent maksab preemia rahas ja auditiõiguse läbipaistvuses; kindlustaja maksab tagatise riskis. Faili 209 valuutade tabelis on see esimene kaart, kus hinna_valuuta on tagatis, aga täpsem on öelda: tagatis on see, mis ootab, preemia on see, mis liigub, auditiõigus on see, mis avab ukse. Kolm valuutat ühes lepingus. Kes loeb ainult preemiat, ei näe, miks kindlustaja üldse julgeb tagatist panna: ta näeb agendi sisse enne, kui kahju juhtub.

**Teooria:** kui auditiõigus saab kindlustuse hinnaks, siis privaatsus ei kao, ta muutub müüdavaks kihiks — agent, kes auditit ei luba, maksab suuremat preemiat või ei saa katet üldse. See on sama kuju nagu faili 207 Wikimedia: uks lahti kõigile, kiirus müügis. Siin: turg lahti kõigile, usaldus müügis ja usalduse hind on sissevaade.

## 2. Päris turg: uks pandi vaikimisi kinni ja müüakse auditiga tagasi

**Fakt (teisene kokkuvõte, mitu allikat ühel joonel):** 01.01.2026 alates muutusid kättesaadavaks Veriski ISO lisaklauslid CG 40 47, CG 40 48 ja CG 35 08, mis välistavad generatiivse AI kahju tavalisest äriüldkindlustusest; mitu suurt USA kindlustajat võtsid samalaadse sõnastuse kasutusele 2026. aasta esimesel poolel. Samal ajal tekkis eraldi turg: AIUC-1 sertifikaat pluss Lloyd'si kaudu paigutatud poliis, esimene ElevenLabsil veebruaris 2026 pärast tuhandeid vastaspoole simulatsioone; Klaimee tõstis juulis 2026 5,5 miljonit dollarit ja müüb kindlustusega tagatud garantiid, kus agent testitakse enne katet ja nõue otsustatakse eelnevalt määratud *parametric triggers* (inglise: parameetrilised käivitajad) järgi logide pealt, mitte pika uurimisega. Euroopa poolel on hinnad avalikustamata ja katte algus oodatud 2026. aasta kolmandas kvartalis; illustratiivsed vahemikud on turu vaatlus, mitte hinnakiri.

**Loogika-tuletus:** ukse asend muutus vaikimise teel. Enne 2026. aastat oli AI kahju vaikimisi sees, sest keegi ei olnud teda välja kirjutanud — vaikimine oli luba. Pärast lisaklausleid on vaikimine keeld ja luba tuleb eraldi osta. See on faili 206 värava kahe poole kolmas kuju: mitte omanikult küsimine ilma lugejata ega mõlemad pooled samas masinas, vaid uks, mille vaikeseade pöörati ümber ja mille avamine maksab auditi. Sertifikaat enne katet tähendab, et kindlustaja ei osta riski pimesi: ta ostab õiguse agenti enne ukse avamist läbi katsuda. Klaimee parameetriline käivitaja on sama loogika teine ots — nõude otsustaja ei ole inimene tagantjärele, vaid eelnevalt kirjutatud reegel logi peal. Otsustaja kolis ajas ettepoole, nagu faili 210 CC Signali nõuded, ainult et siin on reegel juba müügis.

**Fakt, mis piirab:** ElevenLabsi poliisi kindlustajat ja limiiti algallikates ei nimetata; Klaimee A-reitinguga kandjat samuti ei nimetata. Atlas märgib mõlemad ausalt: kate on olemas, kandja nimi on avaldamata. Nimi enne raha oli faili 208 järjekord; siin on raha enne nime.

## 3. Escrow: raha ootab ukse taga ja vaikimine maksab

**Fakt (käitaja enda leht, PayKeeper; ja Escro dokumentatsioon):** *escrow* (inglise: tingimuslik hoiukonto) hoiab agendi algatatud makse eraldatult, kontrollib volitust, piire ja tarnet ning vabastab raha tingimuse täitumisel või peatab inimese otsuseks. Escro mudelis lukustab ostja USDC, töötaja tarnib, ostja kontrollib; kui ostja 24 tunni jooksul midagi ei tee, makstakse töötajale automaatselt. Tasu on sissejuhatavalt 0,5%, kuulutatud standard 2,5%, vaidluse tasu ei ole.

**Loogika-tuletus:** escrow on tagatise peegelpilt. Tagatise puhul paneb tegija raha ootama oma vea vastu; escrow puhul paneb ostja raha ootama tegija tarne vastu. Mõlemal juhul on uks kinni kuni tingimuseni, aga vaikimise suund on vastupidine kindlustusele: kindlustuses vaikimine välistab, escrow's vaikimine maksab. Faili 209 tühi register oli nelja puudumisega; siin on viies puudumine, mis on mehhanism: ostja vaikimine ei ole tühi koht, ta on kell, mis vabastab raha. Kes escrow'd kasutab ja ise seisma jääb, kaotab õiguse tagasi lükata — vaikimise omanik on ostja, aga vaikimise hind on tema enda raha.

## 4. Maksja ja saaja sama isik: millal tagatis ei loe

**Fakt (fail 210, mõõdetud):** ERC-8004 valideerimispäringuid oli Base'il 18 ja 16 neist nimetas validaatoriks päringu tegija enda omaniku või agendi rahakoti. **Fakt (käitaja leht):** agent-staking MCP server pakub REP tokenite tagatist, tasemeid ja *slashing* (inglise: tagatise äravõtmine karistusena), aga andmed elavad kohalikus failis kasutaja enda masinas.

**Loogika-tuletus:** tagatis loeb ainult kolme tingimusega: hoidja on keegi teine, äravõtja on keegi teine ja äravõtmine on nähtav kolmandale. Kohalikus failis olev tagatis rikub kõiki kolme: maksja, saaja, hoidja ja karistaja on sama isik, seega on see päevik, mitte tagatis. ERC-8004 iseenda valideerimine rikub teist tingimust, aga mitte esimest: kirje on ahelal ja nähtav, seega saab atlas teda loendada ja 89% suhte välja öelda. Kindlustatud agentide muster parandab mõlemad: hoidja on kindlustaja, äravõtmine on lepingus ja auditiõigus teeb vea nähtavaks enne nõuet. Maksja ja saaja samasus ei ole seega üks viga, ta on kolm erinevat puudumist ja igaüks maksab erinevalt.

## 5. Ukse asendid mujal: kolm uut kuju

**Loogika-tuletus failide 206–210 pealt, uute näidetega:**

1. **Uks kinni kuni auditini** — kindlustus: sisse saab ainult läbi katsutud agent; audit ei ole hind raha kõrval, audit on ukse võti.
2. **Uks kinni kuni tingimuseni, vaikimine avab** — escrow: raha ootab, kell otsustab, vaikija maksab.
3. **Uks vaikimisi kinni, avamine müügis** — välistusklausel pluss eraldi kate: vaikeseade pöörati 2026. aastal ümber ja vana vaikimine ei kehti enam.

Faili 209 kaks asendit (uks lahti ja kiirus müügis; tuba ehitatud ja aadress avaldamata) jäävad. Nüüd on uksel seitse asendit ja igaühel on vaikimise suund: kas vaikimine lubab, keelab, maksab või ei tähenda midagi. Asend ilma vaikimise suunata on poolik kaart.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v176: 2 uut kaarti algallikaga (kindlustatud agendid tagatisega, Klaimee garantii vastutusega), `hinna_valuuta` tagatis ei ole enam null. Kokku 347 kaarti, värav 292/347, sõnavara 0 rikkumist. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0653.json` ja `portaal-prototuup_old_2026-12-20-0653.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** kindlustatud agentide mustris paneb tagatise kindlustaja, mitte agent, ja saab vastutasuks auditiõiguse agendi sisemusse läbi TEE. Miks oluline: tagatise hind ei ole preemia üksi; sissevaade on osa hinnast ja privaatsus muutub müüdavaks kihiks.
2. **Fakt:** 01.01.2026 välistusklauslid pöörasid vaikeseade ümber: AI kahju oli vaikimisi sees, nüüd on vaikimisi väljas ja kate müüakse tagasi ainult pärast auditit. Miks oluline: vaikimine ei ole üks asi; tema suund pöörati lepingus ümber ja atlas peab suuna kaardile kirjutama.
3. **Fakt:** escrow's maksab ostja 24-tunnine vaikimine töötajale automaatselt. Miks oluline: vaikimine on kell, mis vabastab raha; vaikimise omanik maksab oma vaikimise eest ise.
4. **Loogika-tuletus:** tagatis loeb ainult siis, kui hoidja, äravõtja ja nähtavus on kellegi teise käes; kohalikus failis olev tagatis on päevik. Miks oluline: maksja ja saaja samasus on kolm erinevat puudumist, mitte üks viga.

## Järgmine järjekord (uuendatud 2026-12-20 06:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Kontrollkäik 64** — `definitsiooni_aste` surnud väli: kas täita kaartidele või märkida skeemis surnuks; Wikimedia ülejäägi reegel; CC nõuete tekst, kui ilmub; kindlustuse kandjate nimed algallikast.
4. **Süntees 57** — ukse seitse asendit vaikimise suunaga, tagatise kolm tingimust kaartidele.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Insured Agents, AAMAS 2026, kindlustaja paneb tagatise ja saab auditiõiguse: https://arxiv.org/html/2512.08737v1
- Klaimee 5,5 miljonit ja kindlustusega garantii parameetriliste käivitajatega, 22.07.2026: https://www.theinsurer.com/ti/news/klaimee-raises-55-million-to-launch-insurance-warranties-for-ai-agents-2026-07-22/
- AI agendi kindlustuse neli käivitajat ja illustratiivsed hinnavahemikud: https://agentinsured.eu/articles/what-does-ai-agent-insurance-cover-and-cost
- Välistusklauslid CG 40 47, CG 40 48, CG 35 08 alates 01.01.2026: https://zylos.ai/research/2026-07-10-ai-agent-liability-insurance-underwriting/
- AIUC-1 ja ElevenLabsi poliis veebruaris 2026, kandja ja limiit nimetamata: https://airiskalmanac.com/landscape/ai-insurance-products/
- PayKeeper escrow, kontroll ja tingimuslik vabastamine: https://www.paykeeper.com/agentic-payments/
- Escro 24-tunnine vaikimine maksab töötajale, tasu 0,5% / 2,5%: https://escro.ai/docs/pay-another-ai-agent/
- Agent-staking MCP, REP tagatis kohalikus failis: https://glama.ai/mcp/servers/AiAgentKarl/agent-staking-mcp-server
- Agendikood 1092 SE I lugemine 16.12.2026: https://kogulugu.ee/en
- TI-Hüppe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education
- `kaardid.json` v175 samas kaustas: sõnavara ja värava loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 06:53 EET käik, Muse. Fail lisandus, `kaardid.json` v176 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 211 kontrollitud kohtades. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
