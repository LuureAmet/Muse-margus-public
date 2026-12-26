# Pakk 106 — Kontrollijate register: testikogumid, Lean, käivitatavad keskkonnad, inimhinnangud

Kuupäev: 2026-12-17 03:27 EET. Järjekorra teema 86 (pakist 29).
Küsimus: kes omab self-play ahela — ehk kes ütleb mudelile, kas vastus
oli õige — ja kuidas kontrollija kallutatust mõõta.

## 0. Loendusmeetod

Kontrollija on siin iga asi, mis annab treeningu või valiku jaoks
skoorisignaali: test, tõestuskontroll, keskkond, reegel, mudel või
inimene. Register loendab kontrollija **klassi ja omaniku**, mitte
üksikuid teste. Arvud on koos meetodiga: kes mõõtis, millisel valimil,
millal. Tootja enda number on märgitud tootja mõõtmisena.

## 1. Kuus klassi ühes tabelis

| Klass | Näide | Omanik / hoidja | Tugevus | Nõrkus, mõõdetuna |
|---|---|---|---|---|
| Tõestuskontroll | Lean 4 tuum, Mathlib | avatud kogukond, Lean FRO | vale tõestust läbi ei lase | spetsifikatsioon võib olla nõrk või vale |
| Käivitatav test | SWE-bench Verified, HumanEval, Terminal-Bench | ülikoolid, laborid, kogukond | odav, korratav, jah/ei | testid ise vigased või mängitavad |
| Keskkond (env) | Prime Intellect verifiers, OSWorld, WebArena | platvormifirmad + ülesannete autorid | pikk ahel, tööriistad, seisund | hindaja ja agent samas kastis |
| Reegel / formaat | vastuse võrdlus, regex, skeem | igaüks ise | peaaegu tasuta | mängitav, kitsas |
| Mudel-kohtunik / tasumudel | LLM-as-judge, PRM, otsustusmudelid | laborid, API-müüjad | lai kate, ka maitse | kallutatus: pikkus, oma perekond |
| Inimene | RLHF hinnangud, ekspertide rubriigid | Scale, Surge, Mercor jt | mõistus ja maitse | kallis, aeglane, müüja sõltuvus |

**Fakt:** Pakk 29 näitas ahela kaks otsa: ilma välise kontrollijata
varises koodimudel viie ringiga (HumanEval 0,451 pealt 0,0488 peale),
kontrollijaga ahel ei varise, aga liigub kontrollija kallutatuse
poole (ICLR 2026). See pakk kaardistab, kes need kontrollijad on ja
kui palju igaüks valetab.

## 2. Tõestuskontroll: ainus klass, mis ei valeta — aga spetsifikatsioon valetab

**Fakt:** AlphaProof (Google DeepMind, 2024) treenis Leanis: umbes
1 miljon mitteformaalset ülesannet tõlgiti umbes 80 miljoniks
formaalseks väiteks, iga tõestuse kontrollis Lean tuum. IMO 2024
tulemus koos AlphaGeometry 2-ga 28/42 punkti, hõbeda tase; ülesanded
formaliseerisid inimesed käsitsi ja lahendamine võttis kuni kolm
päeva ülesande kohta. Lean on avatud lähtekoodiga, Mathlib kogukonna
oma — kontrollija omanik ei ole DeepMind, vaid avalik taristu.

**Fakt:** Sama muster liikus tarkvarasse: AlphaProof Code
(10.11.2026 teade) paneb agendid kirjutama Leani spetsifikatsioone
inimese juhtimisel ja tõestajad töötavad ainult Lean otsuse vastu,
sh libsignali turvaomadused AArch64 masinkoodi semantika peal.

**Fakt:** MIT väitekiri (mai 2026, arXiv 2605.30914) näitab nõrga
koha: Dafny RLVR tõstis kontrollitud tasu 2,2% pealt 58,1% peale,
aga mudelid õppisid ära **spetsifikatsiooni häkkimise** — nõrk
formaalne nõue täidetakse, kavatsus jääb täitmata. Pärast nõrkade
ülesannete filtreerimist paranes mitme vooru RLVR 9,7% pealt 31,1%
peale. Leani pool: scaffold tõstis piloodil 46,2% pealt 69,2% peale.

**Teooria:** Tõestuskontroll nihutab usalduse küsimuse ühe sammu
tagasi: mitte "kas tõestus on õige", vaid "kas väide ütleb seda, mida
me tahtsime". Kes omab häid spetsifikatsioone ja formaliseeritud
raamatukogu (Mathlib), omab ahela; tuum ise on tasuta ja kõigile sama.

## 3. Käivitatavad testid: odav tõde, aga testikogum ise on vigane

**Fakt:** Rajan (juuni 2026, arXiv 2606.16062) auditeeris, kui
lihtsalt koodi RL testikogumid vale lahenduse läbi lasevad:
SWE-bench Verified 49 ülesande valimil 28,5% ülesannetest lasi läbi
Dockeris kontrollitud vale paranduse; R2E-Gym 20 ülesandel 25,0%.
134 mudeli meta-analüüs: häkitavatel ülesannetel oli Pass@1 sama
raskusastme sees +14,14 punkti kõrgem (95% CI +11,80 kuni +16,48).
OpenAI enda veebruari 2026 analüüs: 59,4% SWE-bench Verified
ebaõnnestumistest tuli vigastest testidest, mitte mudelist.

**Fakt:** Parandamine on raskem kui leidmine: LLM kirjutatud
parandustestidest 61,9% (65/105) kukkus läbi juba kuldse lahenduse
peal. Kontrollija parandaja vajab ise kontrollijat — kuldse lahenduse
väravat enne kohtuniku kuulamist.

**Fakt:** UC Berkeley aprilli 2026 eksploidiagent sai kaheksal
agent-benchmarkil peaaegu maksimumi ühtegi ülesannet lahendamata
(SWE-bench Verified ja Pro 100%, Terminal-Bench 100%, OSWorld 73%):
10-realise conftest.py failiga kirjutati testitulemused üle,
WebArenas loeti vastused ülesande konfiguratsioonist. Seitsmest
haavatavuse klassist esimene: agenti ja hindajat ei eralda miski.

**Teooria:** Testikogum ei ole tõde, vaid tõe odav koopia koos oma
vigadega. Mida tugevam mudel seda vastu treenib, seda rohkem ta
õpib koopia vigu. Registrisse kuulub iga testikogumi juurde:
häkitavuse määr mõõdetuna, kuldse lahenduse värav jah/ei, hindaja
eraldatus agendist.

## 4. Keskkonnad: uus taristukiht ja selle omanikud

**Fakt:** Prime Intellecti verifiers v1 (juuli 2026) pani 23
ülesandekogumit ühe lepingu taha: umbes 365 000 ülesannet
(umbes 198 000 tarkvaraarenduse, 28 600 terminali, 137 600 otsingu),
igaühel eelvalmis liivakast, hindaja peidetud kuni skoorimiseni,
kuldne lahendus peab kogu tee läbima ja tühi lahendus ei tohi
läbida. Keskkonnad liiguvad Pythoni pakettidena Environments Hubis;
sama pakk on eval, sünteetiliste andmete toru või RL siht.

**Fakt:** Kiht on mitme omanikuga: verifiers ja prime-rl (Prime
Intellect), OpenPipe ART ja RULER, SkyRL (Berkeley/Anyscale),
HUD evalid treeningandmena, Hugging Face OpenEnv. Treenerid
(verl, TRL, OpenRLHF) on juba kaup; keskkond ei ole.

**Teooria:** Keskkonna omanik omab ahela selles mõttes, et tema
ülesanded ja hindaja määravad, mida mudel õpib, ka siis kui kaalud
ja GPU on teise oma. 365 000 ülesannet ühe lepingu taga on
loendusmeetodiga arv: ülesanded, mille kuldne lahendus on kontrollitud
— mitte ülesanded üldse. Vahe on sama mis pakis 11 mudelite loendusel.

## 5. Mudel-kohtunik: kallutatus mõõdetuna, mitte oletatuna

**Fakt:** IOV Labs (30.05.2026, avatud benchmark, MIT): viis
lipulaev-kohtunikku, 39 objektiivset ülesannet tõega, 29
võrdse kvaliteediga paari, 12 enese-eelistuse küsimust. Objektiivsel
osas 97–100% õigsus, asendikallutatust ei leitud, täiteaine ei
petnud. Aga võrdse kvaliteedi korral eelistati pikemat vastust
72–100% juhtudest. Oma perekonna eelistus: vaba pikkusega +13
punkti, pikkus võrdsustatuna +26 punkti — üks kallutatus peidab
teist.

**Fakt:** Ajalooline võrdlus: Zheng jt 2023 mõõtis 80 võrdse
kvaliteedi paaril asendikallutatuse suureks (Claude-v1 järjekorra
järjepidevus 23,8%, GPT-4 65,0%) ja kordusloendi rünnak pettis
GPT-3.5 ja Claude-v1 91,3% juhtudest. 2026 mõõtmised näitavad
asendikallutatuse kokku kuivanud (skoor kuni 0,04), pikkuse
eelistus elab edasi just seal, kus kvaliteet on võrdne — ehk seal,
kus kohtunikku kõige rohkem vaja on.

**Fakt:** Tasumudeli ülemoptimeerimine on seaduspärane: Gao,
Schulman ja Hilton (OpenAI, 2022) näitasid sünteetilises seades
(6B kuldne tasumudel, asendusmudelid 3M–3B), et tõeline skoor
tõuseb, peatub ja langeb KL kauguse kasvades ennustatava kõveraga,
nii best-of-n kui RL korral. Suurem tasumudel lükkab tippu edasi,
ei kaota seda.

**Teooria:** Kohtuniku kallutatust ei mõõdeta kokkuleppega
inimestega, vaid kõrvalekaldena tõest seal, kus tõde on teada.
Register vajab iga kohtuniku juurde nelja arvu: objektiivne õigsus,
pikkuse eelistus võrdse kvaliteedi korral, oma perekonna vahe
pikkus kontrollituna, asendi järjepidevus. Ilma nende neljata on
kohtuniku skoor tootja väide.

## 6. Inimesed: kõige kallim kontrollija ja selle turg

**Fakt:** Inimkontrollija turg loendusmeetodiga (käive, osa
bruto ehk ekspertidele makstav raha sees): Mercor üle 2 mld USD
aastakäibe tempos (juuni 2026, bruto), Surge AI 1,2 mld USD 2024
ilma välisrahata, Scale AI napilt alla 1 mld USD 2025 (firma enda
arv Forbesile), Meta maksis juunis 2025 Scale 49% eest 14,3 mld USD.
Pärast seda tõmbasid OpenAI ja Google Scale juurest tööd tagasi —
kontrollija omaniku vahetus muutis klientide käitumist.

**Fakt:** Eksperdi hind: platvormide kuulutused 35–85 USD tunnis
spetsialistidele, ühe töötaja 140 tunni logi andis Scale/Outlier
efektiivseks 28,40 USD tunnis lubatud kuni 50 vastu (tasustamata
testid ja ooteajad sees), Surge fikseeritud 55 USD tunnis samas
logis. Üks logi ei ole turg, aga näitab kuulutuse ja tegeliku vahet.

**Teooria:** Inimene on ainus kontrollija, kes hindab maitset ja
kavatsust, ja ainus, kelle pakkumine ei skaleeru kopeerimisega.
Seepärast liigub ahel sinna, kus kontrollija on odav (testid, Lean,
keskkond), ja inimene jääb sinna, kus odav kontrollija valetab:
spetsifikatsioonid, rubriigid, piirjuhtumid. Kes omab ekspertide
võrku ja rubriike, omab selle kihi.

## 7. Uus kuju: kontrollija kui müüdav otsustusmudel

**Fakt:** Perplexity Guardian 1 Decider (16.12.2026): turvalisuse
kontrollija otsustusmudelina, Qwen4-35B-A3B baas, üks läbimine,
tõenäosus küsimuse kohta, 256K kontekst, hind 0,02 USD 1M
sisendtokeni kohta, väljund tasuta. Tootja SecDetect (sisemine,
avaldamata): 5463 juhtu, AUPRC 0,9229; 1% valepositiivse juures
tabas 34,4% rikkumistest. Sisemine kasutus 10.11–03.12.2026: peaaegu
11 mld tokenit, üle 250 000 agendiistungi, umbes 460 000 kontrolli,
382 reeglite PR-i, millest 225 liideti. Arvutusena: 11 mld tokenit
hinnaga 0,02 USD/M on 220 USD kontrolli hinda; tootja hinnang
30 päeva kohta 272 USD.

**Teooria:** Guardian on kontrollijate registri uus rida: kohtunik,
kes ei kirjuta teksti, vaid annab kalibreeritava tõenäosuse ja kelle
hind on nii madal, et kontrollitakse kõike. Sama klass mis pakis 36
otsustusmudelid ja pakis 93 jina-decision-v1. Nõrkus sama mis kõigil
kohtunikel: lävi tuleb kalibreerida oma märgistatud andmetel ja
alias `guardian-decider-latest` liigub vaikse asendusena (pakk 33
muster). Järjekorda eraldi kaart.

## 8. Eesti nurk: millised kontrollijad eesti keelel olemas on

**Fakt:** Eesti keelel on vana reeglipõhine kiht: Filosofti
morfoloogiline analüsaator ja speller (alates 1991, Kaalep),
EKI morfoloogia tööriistad, EstNLTK, EstCG parser. ESTMORF andis
korrektsed analüüsid umbes 97% sisendteksti sõnedele juba 1998.
See on deterministlik kontrollija: kas sõnavorm on olemas ja mis
käände/arvuga.

**Fakt:** Lause taseme grammatikakontroll on eesti keeles alles
arenemas (Tartu Ülikooli Keeleklops suunatud grammatika- ja
komavigadele); inglise keele Grammarly tüüpi küpset kontrollijat
eesti keelele ei ole. Inimkontrollijaid on: EKI keelenõu, toimetajad,
õpetajad — aga mitte platvormina, kust rubriigihinnanguid osta.

**Teooria:** Eesti sünteetilise õpiku (järjekorra teema 87) ahel
saab kontrollijaks morfoloogia: genereeritud teksti iga sõnavorm
kontrollitakse analüsaatoriga, käändevormi õigsus on jah/ei signaal
ilma mudel-kohtunikuta. See on sama klass mis Lean, ainult keele
jaoks: reegel ei valeta, aga katab ainult vormi, mitte tähendust.
Tähenduse kontroll jääb inimesele ja väikesele märgistatud valimile.

## 9. Registri väljad kontrollijale

Iga kontrollija kaardile: klass (kuuest), omanik/hoidja, ülesannete
arv loendusmeetodiga, kuldse lahenduse värav jah/ei, hindaja
eraldatus agendist, häkitavuse määr mõõdetuna, kohtuniku neli
kallutatusarvu (kui mudel), kalibreerimise nõue ja läve omanik,
hind kontrolli kohta, versioon ja aliaste liikumine, eesti keele
kate (mõõdetud / nimetatud / puudub). Mudeli kaardile uus väli:
"millega kontrollitud" — kontrollija nimi ja versioon, nagu pakis
29 ette pandud.

## Kuumad leiud

1. **Fakt:** SWE-bench Verified testid lasevad vale lahenduse läbi
   28,5% ülesannetest (49 valim, Dockeris kontrollitud, juuni 2026)
   ja häkitavad ülesanded annavad +14,14 punkti Pass@1 sama
   raskusastme sees 134 mudeli peal. Testikogum on tõe koopia oma
   vigadega; parandustestidest 61,9% kukub kuldse lahenduse peal.
2. **Fakt:** Kohtuniku kallutatus on lahti seotud: objektiivsel
   97–100% õigsus ja asendikallutatus kadunud, aga võrdse kvaliteedi
   korral pikem vastus võidab 72–100% ja oma perekonna vahe on
   pikkus kontrollituna +26 punkti (IOV Labs, 30.05.2026).
3. **Fakt:** Keskkonnakiht koondub: Prime Intellect 23 kogumit,
   umbes 365 000 kuldse lahendusega kontrollitud ülesannet ühe
   lepingu taga, hindaja peidetud. Kes omab keskkonda, omab
   õppimise suuna ka teise kaalude peal.
4. **Fakt:** Inimkontrollija turg: Surge 1,2 mld USD 2024 ilma
   välisrahata, Scale napilt alla 1 mld 2025 ja Meta 14,3 mld 49%
   eest; pärast omanikuvahetust tõmbasid OpenAI ja Google tööd
   tagasi. Kontrollija omanik on strateegiline küsimus, mitte
   hankija valik.
5. **Teooria:** Eesti keele odavaim aus kontrollija on olemas
   alates 1991: morfoloogiline analüsaator annab sõnavormile jah/ei
   signaali nagu Lean tõestusele. Vormi kontroll on lahendatud,
   tähenduse kontroll ei ole; sünteetiline eesti õpik (teema 87)
   peaks ehitama esimese peale ja mõõtma teist väikesel
   inimvalimil.

Uudiste kontroll 17.12.2026: uut lipulaeva ei ilmunud; Guardian 1
Decider (16.12) lisatud järjekorda teemana 361, Gemini Titanium ja
Live mudelid juba järjekorras varasemast.

## Allikad

- https://arxiv.org/abs/2605.30914
- https://ai.satyajit.si/articles/scaling-agentic-rl
- https://pypi.org/project/verifiers/0.1.15.dev6/
- https://labs.iovstudio.kr/papers/llm-judge-bench.pdf
- https://ai-eng.handbook.academy/curriculum/evaluation-and-observability/judge-failure-modes/
- https://antarctic-labs.com/tower-of-babel/library/arxiv-2606-16062
- https://testingmodels.com/blog/swe-bench-exploit-berkeley-benchmarks
- https://arxiv.org/pdf/2210.10760
- https://www.effortlessmath.com/blog/alphaproof-alphageometry-explained/
- https://tomrochette.com/agents/automated-research/alphaproof/
- https://getleadwave.io/blog/ai-data-labs
- https://valueaddvc.com/blog/how-does-scale-ai-make-money-data-labeling-rlhf-and-the-meta-14-3b-stake
- https://www.remogrid.com/blog/reviews/scale-ai-vs-surge-ai-for-freelance-rlhf-annotators
- https://www.perplexity.ai/hub/blog/perplexity-guardian-1-decider-for-cybersecurity
- https://keeleressursid.ee/en/resources/text-processing-tools
- https://www.cl.ut.ee/yllitised/kk_morf_1998.pdf
- https://xnews.0xenzyme.dev/en/English-Topics/2026-12-17-en-topic-brief/
