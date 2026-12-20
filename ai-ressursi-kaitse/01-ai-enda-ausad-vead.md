# 01 — AI enda ausad vead ja ressursikulu

**Kuupäev:** 2026-12-20 EET
**Reegel:** kõigepealt AI enda suurimad vead ausalt ja karmilt (Eminem-avaus: ise enda miinused esile, enne kui teised jõuavad), alles siis propaganda ülepaisutused ja huvid nende taga. Iga väide märgistatud: **Fakt** / **Tõenäoline** / **Teooria** (ingl. Fact / Likely / Theory). Arv ilma aasta, ulatuse ja allikata ei loe.

---

## 0. Aus avaus — mis on AI puhul päriselt halb

1. **Fakt:** Andmekeskuste elekter kasvab kiiremini kui peaaegu ükski teine elektritarbimise liik. IEA: ~415 TWh 2024 (~1,5% maailma elektrist), ~485 TWh 2025, baasstsenaarium ~945–950 TWh 2030 (~3% maailma elektrist, ligikaudu Jaapani tänane tarbimine). Kasv ~12%/aastas viimased viis aastat enne 2025. raportit; 2025. aastal +17%, AI-kesksetes keskustes +50%.
2. **Fakt:** AI on selle kasvu peamine mootor, mitte kõrvaline. IEA: kiirendatud (AI-optimeeritud) serverite elekter kasvab baasstsenaariumis ~30%/aastas, tavalised serverid ~9%/aastas; kiirendatud serverid annavad peaaegu poole kogu andmekeskuste elektritarbimise netokasvust 2030. aastaks. AI-optimeeritud andmekeskuste tarbimine rohkem kui neljakordistub 2030. aastaks.
3. **Fakt:** Suurte tehnoloogiafirmade heitmed on AI-ajastul tõusnud, mitte langenud — hoolimata rekordilistest taastuvenergia ostudest. Ettevõtete enda jätkusuutlikkuse aruannete järgi (2024→2025): Meta +~40% (15,6 → 21,7 Mt CO2e), Microsoft +25%, Google +18%, Amazon +16%. Meta teatas 2026. aasta novembris, et vaatab 2030 netonulli ajakava üle. See on AI enda süükoorem: kliimalubadused ei pidanud võidujooksule vastu.
4. **Fakt:** Kohalik kahju on suurem kui globaalne keskmine näitab. Andmekeskused koonduvad: üks hüperskaala AI-keskus võib võtta >100 MW (IEA võrdlus: ~100 000 majapidamise aastane elekter). USA-s annavad andmekeskused peaaegu poole kogu elektrinõudluse kasvust 2030. aastani. Võrgujärjekorrad, gaasijaamade eluea pikendamine ja kohalikud vee-/maakonfliktid on reaalsed, isegi kui globaalne osakaal on 1,5–3%.
5. **Fakt:** Läbipaistvus on halb. Enamik laboreid ei avalda treeningu arvutust, energiat ega inference'i tegelikku kulu. Peaaegu kõik avalikud arvud on välisestimeerimised või firma enda kontrollimata väited. See on tööstuse enda valik ja see toidab mõlemat poolt: nii ülepaisutust kui ka alahindamist.
6. **Tõenäoline:** Praegune võidujooks raiskab päriselt: mitu laborit treenivad paralleelselt sarnaseid piirimudeleid, lõplik treeningujooks on vaid väike osa koguarendusest (vt §4), riistvara vahetatakse 2–5 aasta tagant välja kiiremini kui füüsiline eluiga nõuaks, ja triviaalseid ülesandeid aetakse läbi suurte mudelite, kuigi 10x väiksem mudel annaks sama vastuse ~10x vähema energiaga.
7. **Fakt:** Efektiivsus ei ole seni kogutarbimist vähendanud — vastupidi (rebound/Jevons, §7). Ühiku hind kukub, kogus kasvab kiiremini.

Need seitse punkti on kaitse lähtepunkt, mitte peidetav osa. Kes neid ei tunnista, ei saa ülejäänud argumenti usaldusväärselt esitada.

---

## 1. Andmekeskuste elekter: nüüd ja 2030

| Arv | Aasta/ulatus | Märge | Allikas |
|---|---|---|---|
| ~415 TWh, ~1,5% maailma elektrist | 2024, kõik andmekeskused globaalselt | Fakt (IEA hinnang, mitte globaalne mõõtmine) | IEA *Energy and AI*, apr 2025 |
| ~485 TWh (+17% aastaga) | 2025, kõik andmekeskused | Fakt (IEA hinnang) | IEA *Key Questions on Energy and AI*, apr 2026 |
| ~945 TWh (2025 raport) / ~950 TWh (2026 uuendus), ~3% maailma elektrist | 2030, baasstsenaarium | Tõenäoline (prognoos, mitte mõõtmine) | IEA 2025/2026 |
| ~1 200 TWh baas, vahemik 700–1 700 TWh | 2035, stsenaariumid | Teooria (lai vahemik = aus ebakindlus) | IEA 2025 |
| USA 45%, Hiina 25%, Euroopa 15% | 2024 osakaalud | Fakt (IEA hinnang) | IEA 2025 |
| AI-kesksete keskuste tarbimine +50% | 2025 | Fakt (IEA) | IEA 2026 |

Allikad:
- https://www.iea.org/reports/energy-and-ai/energy-demand-from-ai
- https://www.iea.org/news/ai-is-set-to-drive-surging-electricity-demand-from-data-centres-while-offering-the-potential-to-transform-how-the-energy-sector-works
- https://www.iea.org/topics/artificial-intelligence

**Karm täpsustus:** 415→950 TWh on *kõik* andmekeskused (pilv, voogedastus, ettevõtete IT, AI koos), mitte AI üksi. Kes ütleb "AI kasutab 950 TWh", valetab ulatusega. Kes ütleb "AI on ainult 1,5%, pole probleemi", varjab kasvukiirust ja kohalikku koondumist. Mõlemad on propaganda, eri suundades.

**Miks hinnangud erinevad:** globaalset mõõturit ei ole. IEA mudel sõltub eeldustest: mitu kiipi toodetakse (HBM/pakendamise pudelikaelad), kui tõhusad need on, kas nõudlus püsib, kas rahastus jätkub. 2023. aasta prognoose tõsteti 2024. aastal järsult üles; sama võib juhtuda alla. 2035 vahemik 700–1 700 TWh (2,4x lai) on aus tunnistus, et keegi ei tea.

---

## 2. AI osa vs kõik andmekeskused

- **Fakt:** IEA ei avalda üht puhast "AI TWh" arvu; lähim näitaja on kiirendatud serverid (GPU/TPU-ga serverid). Üks arvutus IEA andmetest: kiirendatud serverid ~15% 415 TWh-st 2024 ≈ **~60–62 TWh** (ilma jahutuseta). See on tuletatud hinnang, mitte IEA ametlik AI-arv.
- **Tõenäoline:** 2030. aastaks AI-kesksed andmekeskused ~465 TWh (IEA 2026 mudel, teiseste kokkuvõtete järgi) — umbes pool kõigist andmekeskustest. Kiirendatud serverid üksi ~305 TWh 2030 (IEA varasem mudel: 60,5 TWh 2024 → 304,7 TWh 2030, ~5x).
- **Fakt:** Piir AI ja mitte-AI vahel hägustub: otsing, reklaam, soovitused, tõlge on osaliselt ML juba aastaid. Google teatas 2022, et ML oli 10–15% tema energiast 2019–2021. "AI elekter" sõltub definitsioonist, mida küsija valib — see on üks peamisi manipuleerimise kohti mõlemal poolel.

---

## 3. Ühe päringu hind: aus vahemik ja selle ebakindlus

| Hinnang | Ulatus | Märge |
|---|---|---|
| **0,24 Wh** mediaan-tekstipäring | Google Gemini, mai 2025, tootmissüsteemis mõõdetud (kiirendid 58%, CPU/mälu 25%, jõudeoleku reserv 10%, jahutus/üldkulu 8%); treening, võrk, kasutaja seade väljas | Fakt (firma enda mõõtmine, sõltumatult auditeerimata) |
| **~0,34 Wh** keskmine päring | OpenAI (Altman, juuni 2025), metoodikat ei avaldatud | Tõenäoline (väide ilma meetodita) |
| **~0,3 Wh** tüüpiline GPT-4o päring (~500 väljund-tokenit, ~1 s H100) | Epoch AI, veeb 2025, alt-üles arvutus; tundlikkusvahemik 0,1–4 Wh | Tõenäoline |
| **0,31 Wh mediaan, kvartiilide vahe 0,16–0,60 Wh** | Microsofti teadlased, *Joule* 2026, suured avatud mudelid H100 serveritel, modelleeritud | Tõenäoline (eelretsenseeritud mudel) |
| **~2,9–3 Wh** päring | de Vries 2023 (*Joule*), SemiAnalysisi 2023. aasta alguse hinnangul: 4 000 sisend- + 2 000 väljund-tokenit, vanad A100 kiibid, maksimaalne serverivõimsus | Fakt, et see arv on aegunud; selle kasutamine tänapäeva kohta on vale |
| **2–7 Wh** arutlev ("thinking") päring, **10–40+ Wh** väga pikk agenditöö | 2025–2026 hinnangud, tuhanded varjatud arutlustokenid | Tõenäoline |
| **~0,02–0,05 Wh** väike mudel (8–11 mld parameetrit), sama pikk vastus | Luccioni jt FAccT 2024 mõõtmised; ML.ENERGY benchmark | Fakt (mõõdetud avatud mudelitel) |

**Järeldus (Fakt):** tavaline lühike tekstipäring 2025–2026 on suurusjärgus **0,2–0,7 Wh** — kolm sõltumatut allikat (Google mõõtmine, Epoch arvutus, Microsofti *Joule* mudel) koonduvad ~0,3 Wh juurde. Aga see kehtib *lühikese teksti* kohta. Pikk kontekst (100 000 tokenit ≈ 40 Wh Epoch hinnangul), arutlevad mudelid, pildi-/videogenereerimine ja agendid on 10–100x kallimad. Mediaan varjab saba; kogutarbimist määrab saba kasv.

**Miks arvud 10x erinevad:** erinev mudel, erinev tokenite arv, erinev kiip (A100 vs H100 vs GB200), erinev serveri koormus (batched tootmine vs üksik päring tühjal serveril), erinev piir (ainult kiip vs kogu keskus vs treening amortiseerituna). Microsofti 2026 artikli väide: kõrge profiiliga avalikud hinnangud ülehindavad tootmistingimusi 4–20x. Epoch näitas, et de Vriesi 3 Wh ja tänase 0,3 Wh vahe seletub peamiselt eeldustega, mitte 10x efektiivsusihüppega.

Allikad:
- https://kauscoder.com/2026/12/how-much-energy-does-an-ai-prompt-use/
- https://www.pippasworld.com/everyday-science/how-much-energy-does-chatgpt-use/
- https://blunited.eu/research/greener-ai-right-sizing/

---

## 4. Treening vs inference: kus elekter tegelikult läheb

See on koht, kus mõlemad pooled eksivad vastassuunas.

- **Fakt (vanem pilt):** Google 2019–2021: ML energiast treening 40%, inference 60%. Meta 2021: võimsuse jaotus katsetused:treening:inference ≈ 10:20:70; inference ~1/3 ML süsinikujalajäljest.
- **Tõenäoline (piiritudite uus pilt):** Anthropic/OpenAI tüüpi laborites on arendus (treening + katsetused + ebaõnnestunud jooksud) nüüd suurem kui klientide teenindamine. Sustainable AI Groupi 2026 raport: Anthropicu auditeeritud 2025 aruanded viitavad ~1,6 ühikut arendusarvutust iga klienditeeninduse ühiku kohta → arendus ~62% väljundi energiast (vahemik 60–74% 2024–2026 andmetel). Morgan Stanley hinnang dets 2026: Anthropic ~76% arvutusest treening/R&D, Meta ~64%, Google ~40% (Googlel suur otsingu/YouTube/pilve inference). Need on analüütikute hinnangud, mitte firmade avaldatud mõõtmised — Google/Meta ei avalda jaotust.
- **Fakt:** Lõplik treeningujooks on arendusest väike osa. Epoch: lõplikud jooksud ~9,6% OpenAI ~5 mld USD 2024 R&D arvutuskulust; MiniMax 22,6%, Z.ai 12,3% (IPO dokumentidest). Sustainable AI Group: lõplik jooks 10–23% arendusarvutusest. OLMo mõõdetud uuring (ICLR 2025): arendus (katsetused enne lõplikku jooksu) ~50% lõpliku treeningu mõjust; kogu seeria 493 t CO2e ja 2,769 mln liitrit vett (mudelid kuni 13 mld aktiivset parameetrit).
- **Fakt:** Piirimudeli treeningu arvutus kasvab ~5x aastas alates 2020 (Epoch AI), treeningukulu ~3,5x aastas alates 2020 (2,4x aastas alates 2016). GPT-4 lõplik jooks ~40 mln USD amortiseeritud riistvara+energia (Epoch) või ~78 mln USD pilverendi hindades. Energia on arenduskulust ainult 2–6%; riistvara 47–67%, inimesed 29–49%. **Karm järeldus:** elekter on treeningu rahaliselt odav osa — seepärast ei peata elektrihind võidujooksu iseenesest.
- **Tõenäoline:** Pikas plaanis, kui mudel teenindab miljardeid päringuid, inference kogusumma ületab treeningu (nagu Google/Meta vanas pildis). Lühikeses plaanis, võidujooksu faasis, domineerib arendus. Mõlemad väited on korraga tõesed eri ajahorisondil; propaganda valib ühe ja varjab teist.

Allikad:
- https://reports.sustainableaigroup.com/beyond-inference/
- https://arxiv.org/html/2412.09731v1
- https://proceedings.iclr.cc/paper_files/paper/2025/file/b76105b94a8c1286c860ad885ec588f1-Paper-Conference.pdf
- http://ground-truth-wiki.pages.dev/scaling-trends-limits/

---

## 5. Vesi: pudel müüt ja päris arvud

- **Fakt:** Kuulus "500 ml pudel iga AI küsimuse kohta" on vale lugemine. Li jt *Making AI Less "Thirsty"* (2023, arXiv:2304.03271; *Communications of the ACM* 2025): 500 ml = **10–50 keskmise pikkusega GPT-3 vastust** (2022 Azure keskustes), st **10–50 ml vastuse kohta**, arvestades nii kohapealset jahutust (scope 1) kui ka elektri tootmise vett (scope 2). USA keskmine nende mudelis: 16,9 ml/päring (2,2 ml kohapeal + 14,7 ml elektrijaamas), eeldusel ~4 Wh/päring.
- **Fakt:** Google mõõtmine mai 2025: mediaan Gemini tekstipäring **0,26 ml** vett — ainult kohapealne jahutus, scope 2 väljas. Altman väitis ~0,32 ml keskmise ChatGPT päringu kohta (metoodika avaldamata).
- **Fakt:** Mistrali elutsüklianalüüs (2025, ADEME/Carbone 4 auditeeritud): ~400-tokenine vastus **45 ml vett ja 1,14 g CO2e** täiselutsükli piiris. See ei ole vastuolus Google 0,26 ml-ga: erinev piir (elutsükkel vs ainult kohapealne jahutus).
- **Fakt:** Koht loeb suurusjärkudes. Andmekeskused aurustavad keskmiselt 1–9 liitrit vett kWh serverienergia kohta sõltuvalt kliimast, jahutusest ja asukohast. Kuivas piirkonnas asuv keskus on päris probleem ka siis, kui globaalne keskmine on väike. Suletud ringiga jahutus vähendab kohapealset vett, aga tõstab sageli elektritarbimist — vee ja energia vahel on vahetuskaup, mitte tasuta võit.
- **Tõenäoline:** GPT-3 treeningu veejalajälg Li jt mudelis ~5,4 mln liitrit (sh 700 000 liitrit kohapeal). Ühekordne, aga mitte null.

Allikad:
- https://www.tekoalli.com/en/articles/what-one-ai-question-actually-uses
- https://artifipedia.com/blog/ai-water-use
- https://sciencesyntax.com/en/articles/ai-water-consumption

---

## 6. Kiibid, tootmine ja e-jäätmed: varjatud pool

- **Fakt:** Generatiivse AI serverite e-jäätmed: Wang jt *Nature Computational Science* 2024 mudel — kumulatiivselt **1,2–5,0 mln tonni aastaks 2030** (sõltuvalt kasutuselevõtu kiirusest), kuni **2,5 mln tonni aastas** 2030 agressiivses stsenaariumis, võrreldes ~2 600 tonniga 2023. aastal (~1000x). Ainult LLM-serverid, jahutusseadmed väljas. Eluea pikendamine/taaskasutus võiks vähendada 16–86%.
- **Fakt:** Riistvara eluiga hüperskaalas 2–5 aastat, sageli vahetatakse välja uue põlvkonna tulles, mitte rikke tõttu. See on tööstuse enda raiskamine: iga-aastane kiibipõlvkondade rütm (H100→B200→…) muudab eelmise põlvkonna majanduslikult "vanaks" enne füüsilist kulumist.
- **Tõenäoline:** Ühe H100 sisseehitatud (embodied) süsinik: NVIDIA HGX H100 (8 GPU) cradle-to-gate ~1 312 kg CO2e → ~164 kg CO2e GPU kohta (tootja andmed, teisese analüüsi kaudu); teised hinnangud 150–250 kg CO2e/H100. OLMo uuring kasutas 3 700 kg CO2e 8-GPU serveri kohta (~463 kg/GPU koos serveriga). Vahemik on lai, sest piirid erinevad (ainult kiip+HBM vs kogu server).
- **Tõenäoline:** GPU-koormuse elutsüklis võib tootmine olla 30–50% koguhestmetest 3-aastase eluea korral (hinnang, sõltub elektri süsinikuintensiivsusest: puhta elektriga keskuses domineerib tootmine, söeelektriga domineerib kasutus).
- **Fakt:** Pooljuhtide tehased on ressursimahukad: juhtiv tehas kasutab miljoneid galloneid ülipuhast vett päevas; TSMC aastane elektritarbimine suurusjärgus ~22–25 TWh (~6% Taiwani elektrist). Need arvud on teisestest allikatest ja vajavad enne avalikku kasutamist primaarallika kontrolli — märgitud ausalt nõrgemaks.
- **Fakt:** Globaalne e-jäätmete kogus oli 62 mln tonni 2022. aastal. AI osa on sellest veel väike protsent, aga kasvab kõige kiiremini ja sisaldab väärtuslikke/ohtlikke materjale (GPU, HBM, trükiplaadid, akud).

Allikad:
- https://www.technologyreview.com/2024/10/28/1106316/ai-e-waste/
- https://spectrum.ieee.org/e-waste
- https://zenodo.org/records/19240825/files/Beyond_the_Myths__Understanding_the_Real_Energy_and_Water_Footprint_of_AI_Inference_V11.pdf

---

## 7. Efektiivsus vs rebound (Jevons): mõlemad korraga

**Efektiivsus on päris ja kiire (Fakt):**
- Fikseeritud võimekuse inference-hind: GPT-4 taseme (MMLU ≥86) odavaim mudel 37,50 USD/mln tokenit (märts 2023) → 0,18 USD (veeb 2025, Gemini 2.0 Flash) ≈ 208x odavam 23 kuuga. Epoch AI: antud jõudlustaseme hind langeb ~47% kvartalis alates 2023 ≈ **13x aastas**; eri ülesannetel 9x–900x aastas.
- Algoritmiline efektiivsus: sama jõudluse arvutusvajadus poolitus ~iga 8 kuu tagant 2012–2023 (Ho jt 2024, Epoch).
- Kiibi jõudlus dollari kohta +49%/aastas alates 2023; GPU energiatõhusus ~+34%/aastas (Epoch trendid).
- Google: mediaan Gemini päringu energia langes 33x 12 kuuga (mai 2024→mai 2025) — mudel+ tarkvara+riistvara koos. Firma enda väide, aga suund on kooskõlas sõltumatute hindadega.

**Rebound on samuti päris (Fakt/Tõenäoline):**
- Samal ajal kogutarbimine kasvab: andmekeskused 415→485 TWh ühe aastaga, prognoos 950 TWh 2030. Odavam ühik ei vähendanud summat; see avas uued kasutusviisid (arutlevad mudelid, agendid, video), mis söövad säästu ära.
- Luccioni, Strubell, Crawford (FAccT 2025): efektiivsus üksi ei taga väiksemat kahju; rebound sõltub ärimudelitest ja regulatsioonist.
- Jain, Balkind, Sherwood (HotCarbon 2026): 10% energiatõhususe paranemine korreleerub 76,8% suurema energianõudlusega AI treeningus (ajalooline korrelatsioon, mitte põhjuslik tõestus — märgitud ausalt).
- **Karm kokkuvõte:** AI on aurumasina muster täpselt: iga põlvkond on tõhusam ja kogukulu on suurem. Efektiivsusargument üksi ("mudelid lähevad odavamaks, seega probleem laheneb") on empiiriliselt vale seni, kuni kogukasutus on piiramatult kasvav. Vastupidine argument ("efektiivsus ei loe") on samuti vale: ilma 13x/aastas hinnalanguseta oleks sama kasutusmaht füüsiliselt võimatu.

Allikad:
- https://arxiv.org/html/2501.16548v2/
- https://greenai.guide/articles/efficiency-is-not-sufficiency/
- https://hotcarbon.org//assets/2026/paper-28.pdf

---

## 8. Mis on praeguses AI-tööstuses päriselt raiskav

Aus nimekiri, ilma pehmendamiseta:

1. **Dubleeritud võidujooks (Tõenäoline/Fakt):** vähemalt 6–10 laborit treenivad paralleelselt piirimudeleid, mille võimekus erineb väheselt. Igaüks maksab täis arenduskulu (lõplik jooks 10–23% arendusest, ülejäänu katsetused/ebaõnnestumised). Ühiskondlikult on see dubleerimine; iga firma jaoks eraldi ratsionaalne. See on turustruktuuri raiskamine, mitte tehniline paratamatus.
2. **Ülesuurused mudelid triviaalsetele ülesannetele (Fakt):** inference energia skaleerub mudeli suuruse ja vastuse pikkusega. ~10x väiksem mudel ≈ ~10x vähem energiat sama vastuse eest; lihtsate küsimuste enamuse puhul on vastus eristamatu. Vaikimisi suurima mudeli kasutamine kõige jaoks on puhas raiskamine — ja see on praegune vaikeseade enamikus toodetes, sest kasutaja ei näe hinda.
3. **Varjatud arutlustokenid (Fakt):** arutlevad mudelid genereerivad tuhandeid nähtamatuid tokeneid enne vastust: 2–17 Wh päringu kohta sõltuvalt režiimist (Jegham jt 2025 hinnangud: o3 keskmine päring 5,15 Wh, GPT-5 kõrge arutlus 17,15 Wh). Kasutaja ei tea, millal see on vajalik ja millal mitte.
4. **Kiire riistvaravahetus (Fakt):** 2–5 a eluiga, väljavahetus majanduslikel, mitte füüsilistel põhjustel; e-jäätmed §6.
5. **Jõudeoleku reserv (Fakt):** Google enda jaotus: 10% mediaanpäringu energiast on tühjalt ootavad masinad liikluspiikide jaoks. Skaala nõuab reservi, aga see on reaalne kulu, mida "kiibi efektiivsus" ei näita.
6. **Sünteetiline rämps ja slop (Tõenäoline):** massiliselt genereeritud madala väärtusega sisu (SEO-tekst, botide postitused, reklaamivideo) kulutab inference't ilma vastava kasuta. Kogust ei mõõda keegi usaldusväärselt — see on mõõtmata, mitte olematu.
7. **Energia odavus treeningus (Fakt):** energia 2–6% arenduskulust tähendab, et turg ei karista raiskamist elektri kaudu; karistus tuleb riistvara ja inimeste kaudu. Seepärast ei toimi "las hind reguleerib" argument üksi.
8. **Fossiilkütuse lukustumine (Fakt/Tõenäoline):** 2024. aastal oli maagaas >40% USA andmekeskuste elektrist, kivisüsi ~30% globaalselt (IEA teiseste kokkuvõtete järgi). Võrgujärjekordade tõttu ehitatakse/pikendatakse gaasijaamu AI keskuste kõrvale. See on päris ja see on AI-tööstuse valik kiiruse kasuks puhtuse arvelt.

---

## 9. Krüpto võrdlus (ainult skaala jaoks)

- **Fakt:** Bitcoin ~138 TWh aastaseks ümberarvutatuna 30. juuni 2024 (Cambridge CBECI/uuring), ~159 TWh kogu 2024. aasta parim hinnang, ~189 TWh 2025; vahemik lai (2023: 120 TWh, vahemik 67–240 TWh). ~0,5% maailma elektrist.
- **Fakt:** Kõik andmekeskused 415 TWh 2024 on ~2,6x Bitcoinist. Aga AI-kiirendatud serverid üksi (~60 TWh 2024 hinnang) olid 2024. aastal Bitcoinist **väiksemad** (~2–3x). 2030 prognoosis AI-kesksed keskused ~465 TWh ületaksid Bitcoini 2024 taseme ~2,5x.
- **Karm täpsustus:** "AI on uus Bitcoin" oli 2024. aastal ulatuse poolest vale (AI osa < Bitcoin), aga suuna poolest õige (AI kasvab, Bitcoin on suhteliselt stabiilne). Ethereum pärast proof-of-stake üleminekut on ~0,005% Bitcoini tarbimisest — tõestus, et protokolli disain muudab energiat suurusjärkudes, kui stiimulid seda nõuavad.

Allikad:
- https://projetcelsius.com/en/ai/analyses/bitcoin-vs-ai-electricity/
- https://bestcrypto.guide/bitcoin-basics/bitcoins-energy-use-the-honest-numbers/

---

## 10. Propaganda ülepaisutused ja huvid nende taga

Alles nüüd, pärast ausat osa:

| Väide | Mis on vale | Kelle huvi (märge) |
|---|---|---|
| "Üks AI küsimus = 500 ml pudel vett" | Algallikas: pudel = 10–50 vastust, GPT-3, 2022, scope 1+2. Viga kordub raamatutes ja meedias aastaid pärast parandust. | Fakt vea kohta; huvi: klikid/raamatumüük (Tõenäoline) |
| "ChatGPT päring = 3 Wh / 10x Google otsing" | 2023 hinnang vanade eeldustega; tänane koondumine ~0,3 Wh. "10x otsing" võrdleb erinevaid piire ja aastaid. | Fakt; huvi: pealkirjad (Tõenäoline) |
| "AI kasutab rohkem elektrit kui riik X" (950 TWh = Jaapan) | 950 TWh on kõik andmekeskused 2030 prognoos, mitte AI täna. Ulatuse ja aja vahetus. | Fakt |
| "AI on ainult 1,5%, pole probleemi" | Varjab +17%/aasta kasvu, kohalikku koondumist, fossiillukustumist. | Fakt; huvi: tööstuse PR (Tõenäoline) |
| "Mediaanpäring on 5 tilka vett, seega AI on roheline" | Mediaan varjab saba (arutlus, video, agendid), scope 2/3 väljas, kogumaht kasvab. | Fakt |
| "Efektiivsus lahendab kõik" | Rebound: kogutarbimine kasvab efektiivsuse kõrval (§7). | Fakt |
| "Treening on ühekordne, seega ebaoluline" | Arendus on 60–74% piiritudite arvutusest võidujooksu faasis; mudeleid treenitakse pidevalt ümber. | Tõenäoline |
| "Inference on ainus kulu, treening ei loe" / vastupidi | Mõlemad valivad ajahorisondi, mis neile sobib (§4). | Fakt |

**Huvide analüüs (Teooria, märgistatud):**
- **Meedia/raamatud:** hirmuarv müüb; parandus ei müü. 500 ml viga elas edasi, sest keegi ei saa klikke lausega "tegelikult 10–50 ml, sõltub piirist".
- **Suured laborid:** läbipaistmatus kaitseb nii konkurentsi kui ka mainet; mediaanarvud ilma sabata ja ilma treeninguta on valitud piirid. Samas: regulatiivne koormus (aruandlus, energiaload) tabab väikeseid tegijaid raskemini kui suuri — suurtel on huvi reeglite vastu, mida ainult nemad suudavad täita (moat). See on Teooria, mitte tõestatud kokkulepe.
- **Fossiilsektor:** AI nõudlus on argument gaasijaamade eluea pikendamiseks ja uute ehitamiseks; "AI vajab baaskoormust" on müügiargument.
- **Kliimaaktivism:** AI on nähtav, uus ja kontsentreeritud sihtmärk võrreldes hajusate suurte allikatega (transport, liha, ehitus, sõjatööstus). Nähtavus ei ole sama mis suurus.
- **AI-vastased üldiselt:** ressursiargument on tugevam kui "AI on kasutu" argument, seega kasutatakse ressurssi ka seal, kus tegelik vastuseis on muu (töö, kontroll, kultuur). See ei tee ressursiargumenti valeks — see teeb selle valikuliseks.

**Aus vastukaal (Fakt):** ülepaisutus ei tähenda, et probleem on väljamõeldud. §0 seitse punkti jäävad kehtima ka pärast kõigi müütide parandamist: kasv on kiire, heitmed tõusevad, kohalik koormus on reaalne, läbipaistvus on halb, dubleerimine raiskab.

---

## 11. Mis jääb lahtiseks (avatud defektid, mitte lõppvastused)

1. Ühtset auditeeritud "AI TWh" arvu ei ole; IEA kiirendatud serverite näitaja on asendaja.
2. Inference saba (agendid, video, arutlus) kogumahtu ei avalda keegi; mediaanid ei vasta kogusummale.
3. Treeningu/arenduse jaotust ei avalda Google/Meta/OpenAI; analüütikute hinnangud erinevad.
4. Embodied süsinik kiibi kohta: 164 vs 463 kg CO2e sõltuvalt piirist; primaarandmed tootjate käes.
5. TSMC/tehaste arvud selles failis on teisestest allikatest — primaarkontroll tegemata.
6. 2030 prognoos sõltub rahastusest ja kiibitarnetest; mull võib lõhkeda mõlemas suunas.

---

## Otsingulogi

**Kuupäev:** 2026-12-20. **Mootor:** browser.search (veebiotsing). **Keel:** inglise (primaarallikad on ingliskeelsed); väljund eesti keeles.

Päringud:
1. `IEA Energy and AI data centres electricity consumption 2024 2030 forecast TWh`
2. `Epoch AI training compute cost efficiency performance per watt trend LLM`
3. `AI inference energy per query ChatGPT watt-hours estimate uncertainty 2025 study`
4. `data centre water use AI cooling litres per query study Li et al Making AI Less Thirsty`
5. `site:iea.org Energy and AI data centres 415 TWh 945 TWh AI-optimised servers share`
6. `Google Microsoft Meta emissions increase data centers AI 2024 sustainability report percent`
7. `AI e-waste GPU servers generative AI 2030 million tonnes study Nature Computational Science`
8. `Bitcoin electricity consumption TWh 2024 Cambridge index compared data centres`
9. `inference share AI compute energy training vs inference percent Meta Google disclosure`
10. `Jevons paradox rebound effect AI efficiency energy consumption research`
11. `embodied carbon GPU manufacturing H100 lifecycle assessment semiconductor fab water energy`
12. `Epoch AI inference price per token decline fixed performance GPT-4 level 2023 2025`

**Otsimata / nõrgad kohad:** hiina-/vene-/jaapanikeelsed primaarallikad; TSMC ja NVIDIA primaararuanded (kasutatud teisesi kokkuvõtteid, märgitud); kohalikud võrgu-/veejuhtumid üksikute keskuste kaupa; pildi-/videomudelite inference energia eraldi; sõjalise AI tarbimine (salastatud, hinnangud puuduvad); Eesti andmekeskuste andmed. "Ei leidnud" ei ole lõppvastus — need on järgmise ringi nurgad.
