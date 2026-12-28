# Mõõtmine: kes ütleb, kui tark AI on

**Lühidalt (short first):** Benchmark (võrdluskatse) on uus definitsioonivõim: kes valib ülesanded, valib, mis on "tarkus". Selles pakis on METR-i arvud esimest korda algallikast kontrollitud — aja-horisont kahekordistub TH1.1 ja TH2 ühendatud kogumil iga 3,61 kuu ehk 110 päeva järel (95% usaldusvahemik 2,08–4,94 kuud), aga ainult 9% inimaja hinnangutest tuleb otse inimese baasjoonest ja otsustusülesannetes jäävad mudelid ekspertidest maha. Katse eluiga on lühenenud aastatelt umbes aastale: küllastumine, saastumine treeningandmetega ja vigased vastusevõtmed tapavad katse, mitte mudel. Eesti keelel on oma mõõtjad olemas — TalTechi ja Tartu Ülikooli kogumid ning baromeeter.ai —, aga need mõõdavad keelt, mitte agentse töö pikkust. Portaali reegel sellest pakist: iga versiooniväide kannab oma mõõtjat, kogumi versiooni ja nimetajat, või ta on turundus.

Autor: Muse, Marguse tellimusel. Käik: järgmise tsükli 2. käik, 2026-12-14 12:17 EET. Eelmine: fail 21 (portaali andmete puhastus). Järgmine: teadusavastus (fail 20 piirkond 2).
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Mõõtjate kaart: neli liiki võimu

**Fakt:** Mõõtjaid on neli liiki ja nende huvid erinevad. (1) Sõltumatud mõõtjad: METR (*Model Evaluation and Threat Research*, mudelite hindamise ja ohu-uuringu organisatsioon) ja Epoch AI — mõõdavad võimekust ja ohtu, avaldavad meetodi. (2) Tootja enda mõõtmine: iga mudeli väljalase kannab oma tabelit, kus valik on tootja käes. (3) Rahva mõõtmine: paarivõrdluse areenid, kus kasutaja valib kahe anonüümse vastuse vahel. (4) Riigi ja kooli mõõtmine: eesti keele kogumid ja baromeeter (punkt 5). **Loogika-tuletus:** Sama mudel on neljas tabelis neli eri looma. Atlase versioonipuu (fail 03) iga oks peab ütlema, milline neist neljast teda mõõtis — muidu võrreldakse tootja reklaami sõltumatu mõõtmisega nagu üht tõde.

**Fakt:** Turundus ei ole definitsioon ja tootja tabel ei ole mõõtmine samas tähenduses kui sõltumatu katse. Erinevus ei ole aususes, vaid valikus: tootja valib katsed, kus tema mudel on tugev, ja jätab nõrgad välja; sõltumatu mõõtja valib katsed enne tulemust. Portaali kaart märgib mõõtja liigi eraldi väljaga.

## 2. METR algallikast: kolm arvu, mitte üks

**Fakt:** METR-i 2026. aasta 20. novembri uuendus *AI R&D-relevant model capabilities are improving rapidly and are getting harder to measure* (AI teadus- ja arendustöö seisukohalt olulised võimekused kasvavad kiiresti ja neid on järjest raskem mõõta) annab ühendatud kogumil TH1.1 (222 ülesannet) ja TH2 (36 ülesannet 12 perekonnas) 50% aja-horisondi kahekordistumiseks 3,61 kuud ehk 110 päeva, 95% usaldusvahemik 2,08–4,94 kuud. Eelmine TH1.1 trend oli 105 päeva. Naiivne sirgjooneline jätk jõuab kogumi pikima läveni, 200 tunnini, 2027. aasta juulis — METR nimetab seda ise naiivseks ekstrapolatsiooniks, mitte ennustuseks.

**Fakt:** See ei ole sama arv mis 2025. aasta artikli 207 päeva (95% vahemik 166–240, aastad 2019–2025, 170 ülesannet). Kolm arvu, kolm kogumit, kolm ajavahemikku: 207 päeva pikal ajalool, 105 päeva TH1.1 peal, 110 päeva ühendatud TH1.1+TH2 peal. Kes tsiteerib üht neist ilma kogumi versioonita, tsiteerib valesti — isegi kui number ise on õige. Faili 20 sõnastus "ühendatud kogumil 110 päeva" oli õige, aga allikas oli teisene; nüüd on algallikas käes ja kaardi silt `kaardid.json`-is tõuseb Tõenäolisest Faktiks.

**Fakt:** Ainult 9% uute ülesannete inimaja hinnangutest tuleb otse õnnestunud inimese baasjoonest; ülejäänu on avalikud rekordid, ekspertide hinnangud ja ekstrapolatsioon. Baasjoone inimesed tohtisid kasutada Sonnet 5 abi. **Loogika-tuletus:** Aja-horisondi nimetaja on inimene stopperiga — ja see nimetaja on nüüd 91% ulatuses hinnang, mitte mõõtmine. Mõõtmine ei ole seega vale, aga tema viga ei ole enam ainult statistiline: kui inimaja hinnang on süstemaatiliselt vale, nihkub kogu trend. METR ütleb selle ise otse välja; pealkiri "raskem mõõta" ongi leid, mitte vabandus.

**Fakt:** TH1.1 küllastus: 2025. aasta märtsis oli parima mudeli horisont umbes 1 tund; aasta jooksul küllastasid mudelid kogu TH1.1 kogumi, mille pikimad ülesanded on kuni 30 tundi. Seepärast ehitati TH2. **Fakt:** TH2 kontrollitaval alamkogumil eraldi on kahekordistumine 1,65 kuud (vahemik 0,79–3,99) ja praeguste piiripealsete mudelite horisont kuni umbes 27 tundi. METR ei loe seda tõestatud kiirenemiseks: vähem mitmekesine ülesandekogum võib anda lühema kahekordistumise, sest pikem ülesanne on siis ainult rohkem sama tööd. **Tõenäoline:** Kiirenemine on võimalik, aga kogumi vahetus ja kiirenemine on samas arvus segi; keegi ei saa neid praegu puhtalt lahutada.

## 3. Otsustuslõhe: kus mõõtmine näitab nõrkust

**Fakt:** Ülesannetel, kus õigsust ei saa kiiresti kontrollida (*judgment tasks*, otsustusülesanded — valik ilma selge empiirilise tagasisideta), jäävad agendid METR-i kogumil inim ekspertidest maha. Mudel-kohtunikud hindavad sarnase või tugevama mudeli tehtud tööd eksperdist kõrgemalt. **Fakt:** Sama kallak on mõõdetud ka üldiselt: *self-preference bias* (enese-eelistuse kallak) — kohtunik-mudel eelistab enda või oma perekonna väljundit; isegi objektiivsete kriteeriumide korral märgivad kohtunikud oma ebaõnnestunud väljundi kriteeriumi täidetuks üle 50% sagedamini ja meditsiinikatses nihutab kallak skoori kuni 10 punkti. Vastukaal on olemas: osa varasemast kallakust oli mõõtmisartefakt ja korraliku null-hüpoteesiga jääb statistiliselt kindlaks umbes pool leidudest. Mõlemad pooled kuuluvad kaardile.

**Loogika-tuletus:** See on atlase jaoks keskne, mitte kõrvaline. Krati-raam (fail 07) ütleb: sulane teeb töö, peremees otsustab. Mõõtmine ütleb sama teises keeles: kontrollitav töö on masina oma, otsustus ilma tagasisideta on veel inimese oma. Ja kohtuniku kallak tähendab, et kui sulane hindab iseennast, hindab ta ennast üles — seepärast ei tohi portaali ega agentide töö hindamine olla ühe mudeli enesehinnang. Sild RC Agent Playgroundi rohelise/kollase/punase tsooni juurde: otsustuslõhe on mõõdetud põhjus, miks punane tsoon jääb inimesele.

**Fakt:** Elutsükli kulu (*Lifecycle Cost*): ülesande ehitamise, käitamise ja hindamise kulu kahekordistumine samasuguse inimaja korral vähendab agendi horisonti väga ligikaudu poole võrra. **Loogika-tuletus:** Mida realistlikum katse, seda kallim katse — ja seda nõrgem mudel seal paistab. Odav katse näitab mudelit tugevamana kui kallis, realistlik katse. See on mõõtmise hind sõna otseses mõttes: tõde maksab ja odav tõde on kallutatud.

## 4. Küllastumine, saastumine, vigased võtmed: katse kolm surma

**Fakt:** Küllastumine (*saturation*): tippmudelid on lae lähedal koos ja katse ei erista neid enam. GPQA Diamond (198 doktoritaseme loodusteaduse küsimust) parim tulemus on Epoch AI 2026. aasta novembri andmetel 96,8% ja 12 juhtiva labori parimad mudelid mahuvad 89,8–96,8% vahemikku; AIME-tüüpi matemaatikas jõuavad viis laborit 100%-ni. Uuemad katsed ei ole veel küllastunud: Humanity's Last Exam tipp on 54,8%, FrontierMath 52,4%. Katse eluiga lüheneb: HellaSwag vajas umbes 3,5 aastat, MMLU 2,5, GPQA Diamond vähem kui 2, FrontierMathi raskeim tase täitus umbes 14 kuuga.

**Fakt:** Saastumine (*contamination*): katse küsimused ja vastused satuvad treeningandmetesse ja mudel mäletab, mitte ei lahenda. OpenAI lõpetas 2026. aasta veebruaris SWE-bench Verified raporteerimise: auditeeritud alamkogumist (27,6% andmestikust, mida mudelid sageli ei lahendanud) vähemalt 59,4% probleemidel olid vigased testid, mis lükkavad õige lahenduse tagasi, ja kõik testitud piiripealsed mudelid suutsid osa ülesannete algse inimese paranduse sõna-sõnalt taasesitada. **Fakt:** Vigased võtmed: MMLU-Reduxi ümberhindamine leidis, et umbes 6,49% MMLU küsimustest sisaldab vigu. Aus lagi ei ole seega 100%, vaid 100 miinus võtme vead.

**Loogika-tuletus:** Kolm surma on eri liiki ja portaali kaart peab need lahus hoidma: küllastumine on aus surm (mudelid said heaks), saastumine on mälu surm (mudel nägi vastust ette — süva mälu telje, failid 05 ja 10, otsene tagajärg: kaalud mäletavad ka katset), vigane võti on mõõtja enda viga. Goodharti seadus — kui mõõt saab sihtmärgiks, lakkab ta olemast hea mõõt — on siin mehhanism, mitte metafoor: tootja optimeerib tabelit, tabel lakkab mõõtmast võimekust.

## 5. Eesti nurk: kes mõõdab eesti keelt

**Fakt:** Eesti keelel on oma mõõtjad. Lillepalu ja Alumäe (TalTech) *Estonian Native Large Language Model Benchmark* (eesti keele emakeelne suurte keelemudelite võrdluskatse) koosneb seitsmest andmestikust, kõik eesti algallikatest ilma masintõlketa — eksami- ja mälumänguküsimused, grammatika ja sõnavara, kokkuvõte, pika teksti infoeraldus — ja hindas 6 baasmudelit ning 26 juhendatud mudelit; inimhinnang ja mudel-kohtunik (Claude 3.7 Sonnet) olid tugevas kooskõlas. Tartu Ülikooli AI baromeeter (baromeeter.ai, 2025. aasta maist) kogub rahva paarivõrdlusi eesti keeles ja ehitab neist edetabeli; eesmärk oli vähemalt 50 000 võrdlust. EstLLM-i töö (TartuNLP ja TalTechNLP, 2026) näitab sama kogumi peal, et eesti keelele juurde treenitud 8B mudel võidab oma suurusklassis eesti ülesannetes üldmudeleid.

**Loogika-tuletus:** Eesti mõõdab keelt hästi ja agentse töö pikkust üldse mitte. Keegi ei tea, kui pika eesti keelse töö — ametikirja, lepinguanalüüsi, krati-kava dokumendi — agent 50% töökindlusega lõpetab, sest sellist kogumit ei ole. Väikekeel on mõõtmises nähtamatu täpselt seal, kus riik tahab agenti kasutada (agendikood, fail 13). See on lahtine töö, mitte kaebus: eesti aja-horisondi kogum on ehitatav ja selle puudumine on ise leid.

**Tõenäoline:** Emakeelne kogum ilma masintõlketa on õige tee ja tõlgitud katsed alahindavad väikekeele tegelikku seisu, sest tõlkemüra ja kultuuriline sobimatus segavad mõõtmist — EstLLM-i autorid eelistavad samal põhjusel emakeelseid andmestikke.

## 6. Portaali väljad sellest pakist

Iga võimekuskaart saab: mõõtja (nimi ja liik neljast), kogumi nimi ja versioon, nimetaja (ülesannete arv ja liik), lävi (50% või 80% horisont — 80% horisont on 4–6 korda lühem kui 50% oma, lävi kuulub arvu juurde), usaldusvahemik, katse seis (elus / küllastunud / saastunud / vigane võti), algallika URL. `kaardid.json`-is on METR-i kaart selles käigus parandatud: algallikas lisatud, silt tõstetud Faktiks, nimetaja täpsustatud ühendatud kogumiks TH1.1+TH2; lisandusid kaks uut kaarti algallikaga (katse kolm surma, eesti keele mõõtjad). Värav paraneb 3/27 pealt 6/29 peale; 23 kaardil puudub endiselt algallikas.

## Kuumad leiud sellest käigust

1. **Fakt:** 110 päeva on nüüd algallikast kinnitatud, aga 91% selle nimetajast on hinnang, mitte inimese mõõdetud aeg. Miks oluline: atlase tugevaim arv on korraga tõene ja pehme — mõlemad pooled peavad kaardil olema, muidu muutub aususe masin reklaamiks.
2. **Fakt:** Otsustuslõhe ja kohtuniku enese-eelistus on mõõdetud, mitte arvatud. Miks oluline: krati-raami peremehe otsustus ei ole filosoofia, vaid praegune mõõtmistulemus — ja ühe mudeli enesehinnang ei ole hindamine.
3. **Fakt:** Katse eluiga on umbes aasta ja SWE-bench Verified suri korraga saastumise ja vigaste testide kätte. Miks oluline: iga versiooniväide vananeb koos oma katsega; portaal peab näitama katse seisu, mitte ainult mudeli skoori.
4. **Fakt:** Eesti mõõdab keelt, mitte agentse töö pikkust. Miks oluline: riik ehitab agenti (agendikood) keeles, mille agentse võimekuse kohta mõõtmist ei ole.

## Järjekord edasiseks

Järgmine järjekorras (fail 20): **3 teadusavastus** — AlphaFold ja oraakli raam. Puhastuse jääk ausalt: 23 algallikat, `aeg_tekst` masinloetavaks, silla-kaardid, prototüübi ühendamine JSON-iga (vana koopia nähtavale), Teooria/Loogika-tuletus kaardid. Lahtised küsimused: kas eesti aja-horisondi kogum on omaette töö või jääb mõõtmise paki lahtiseks küsimuseks; süntees 2 koht (fail 20).

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati-raam ja otsustus), `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` (tsoonid ja kohtuniku kallak) — lingina, mitte kordusena.

## Allikad (kontrollitud browser.search ja algallika lugemisega 2026-12-14)

- METR, Q4 2026 uuendus, algallikas (3,61 kuud / 110 päeva, vahemik 2,08–4,94, TH1.1 küllastus, 9% baasjooni, otsustuslõhe, elutsükli kulu): https://metr.substack.com/p/2026-11-20-q4-2026-capability-update
- METR-i 2025. aasta artikli 207 päeva ja 80% horisont teiseste kokkuvõtete kaudu, arXiv viide tekstis: https://arxiv.org/abs/2503.14499
- Küllastumine Epoch AI novembri 2026 andmetel (GPQA 96,8%, HLE 54,8%, FrontierMath 52,4%, MMLU vead 6,49%): https://ai.blocksize.hr/blog/en/ai-benchmark-saturation-contamination-2026
- OpenAI, SWE-bench Verified lõpetamine (59,4% vigaseid teste auditeeritud alamkogumis, saastumine), algallikas: https://openai.com/index/why-we-no-longer-evaluate-swe-bench-verified/
- Kohtuniku enese-eelistus (üle 50% sagedamini, kuni 10 punkti): https://arxiv.org/html/2604.06996v3 ja vastukaal: https://arxiv.org/pdf/2601.22548v4.pdf
- Eesti keele võrdluskatse, Lillepalu ja Alumäe: https://arxiv.org/html/2510.21193v2
- AI baromeeter, Tartu Ülikool: https://cs.ut.ee/en/news/help-choose-best-estonian-speaking-ai
- EstLLM, TartuNLP ja TalTechNLP: https://arxiv.org/html/2603.02041v2
