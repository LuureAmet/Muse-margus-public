# Pakk 104 — Titans kommertsis ja mälu usaldus

Valmis 2026-12-17 01:57 EET. Järjekorra teema 84 (pakist 29): kas mõni
2026 mudel kasutab närvimälu päriselt, tõendid algallikatest; mälu
usalduse ja mürgitamise register. Uudiste kontroll 16.–17.12.2026 lõpus.

## 1. Lühivastus

**Fakt:** Titans ei ole 17.12.2026 seisuga avalikult tõendatud üheski
tootmismudelis. Google'i enda esitus on uurimus: Titans + MIRAS blogi
04.12.2025 ja Nested Learning / Hope NeurIPS 2025. Gemini, Vertex AI ega
API mudelikaart ei nimeta Titansi arhitektuuri. Vaikimine ei tõesta, et
sisemist kasutust ei ole, aga registrisse läheb ainult tõendatud rida:
tootmiskasutus 0 nimetatud toodet, uurimispabereid samalt tiimilt neli
(Titans, MIRAS, ATLAS, Nested Learning/Hope), sõltumatu kordus üks
(Titans Revisited, Sapienza, 10.10.2025).

**Fakt:** Lähedane sugulane on tootele lähemal kui Titans ise. Test-Time
Training (TTT) kihid panid 2025 ühe minuti video tööle (CVPR 2025,
+34 Elo punkti inimhindamisel 100 video meetodiga), aga see on
uurimissüsteem Tom ja Jerry andmestikul, mitte müüdav teenus.
Tootmisse jõudis hoopis lihtsam sugulane: Gated DeltaNet hübriidid
(Qwen liin, pakk 25 ja 89). Muster sama nagu Mamba puhul: puhas vorm
jääb paberile, hübriid läheb tootesse.

**Teooria:** Närvimälu ei kaota, vaid ootab oma ülesannet. Pikk kontekst
lahendati vahepeal odavamalt kolmel viisil: suurem aken, KV-vahemälu
trikid, väline mälu (RAG, profiilid, kokkuvõtted). Titans võidab seal,
kus olek peab olema suurem kui maatriks ja järjestus pikem kui aken
(video, genoom, logid). Keelemudeli vestluses see eelis ei kaalu
keerukust üles.

## 2. Mis Titans on, ühe tabeliga

| Väli | Titans | Hope (Nested Learning) |
|---|---|---|
| Firma / riik | Google Research, USA | Google Research, USA |
| Aasta | arXiv 31.12.2024, NeurIPS 2025 poster | NeurIPS 2025 |
| Parameetrid | 170M–760M arXiv, 1,3B NeurIPS versioonis | 760M ja 1,3B, 100B tokenit |
| Mälu | väike MLP, kaalud on mälu, gradient samm lugemise ajal | sama + Continuum Memory System, mitu uuendussagedust (16 kuni 16M tokenit) |
| Kirjutamisreegel | üllatus = gradiendi suurus, momentum, unustamisvärav (weight decay) | delta-reegel, mudel õpib oma uuendusreeglit ise |
| Kontekst väide | üle 2M tokeni, BABILong | BABILong kuni 10M tokenit, passkey 16K 100% vs Transformer 79,8% |
| Juurdepääs | paber, ametlikku koodi ei ole; kogukonna titans-pytorch 8 päeva pärast arXivit | paber + Google blogi, kaale ei ole |
| Äpid | 0 nimetatud | 0 nimetatud |
| Silt | Fakt paberist, tootmine tõendamata | Fakt paberist, tootmine tõendamata |

Arvud on autorite enda mõõtmised. Hope 1,3B / 100B tokenit: WikiText
perplexity 14,39 vs Titans 15,60 vs Samba 16,15 vs Transformer++ 17,92;
reasoning keskmine 58,04% vs 56,82 / 54,46 / 53,38. Vahe kasvab
skaalaga autorite tabelis, aga 1,3B on kaks suurusjärku allpool
lipulaevu. Kas üllatus + unustamine peab kümnete miljardite juures, ei
ole keegi avalikult näidanud.

## 3. Sõltumatu kordus ütleb vähem

**Fakt:** Titans Revisited (Di Nepi jt, Sapienza, arXiv:2510.09551)
ehitas MAC variandi uuesti, sest ametlikku koodi ei olnud ja mitu
detaili oli paberis lahti (kas ennustus ainult viimasest tükist, kuidas
väljund kokku surutakse, kas MAC plokk on virnastatav). Tulemus kolmel
ülesandel (maskitud keelemudel, aegrida, soovitused):

- Titans ei võida alati baasjooni, peamine põhjus tükeldamine
  (chunking): tükkide piir katkestab järjestuse ja mälu peab augu
  sillutama. Suurem tükk parandab täpsust, maksab arvutust.
- Närvimälu ise aitab järjekindlalt: soovitustes MRR 0,3418 pealt
  0,4371 peale attention-only vastu, aga optimeeritud BERT4Rec jäi
  ette. Aegreas mälu-ainult variant MSE 0,4872 vs iTransformer 0,4925.
- Püsivad tokenid (persistent memory) olid peaaegu mõjuta.
- Ainult mälu kaalude uuendamine külmutatud selgrooga ei andnud
  tähenduslikku test-time õppimist. See on tähtis piir: mälu üksi ei
  õpi, selgroog peab kaasa liikuma, aga tootmismudelis selgroog ei liigu.

**Tõenäoline:** Titans on õige suund vale pakendiga. Mehhanism töötab
(mälu lisab info), aga tükeldamine, hüperparameetrite tundlikkus ja
koodi puudumine hoiavad teda uurimusena. Google ise liikus edasi
MIRAS (aprill 2025, neli telge: mälu arhitektuur, eesmärk, säilitamine,
optimeerija), ATLAS (mai 2025, eesmärk akna peale, Muon samm) ja Hope
peale, igaüks parandab eelmise auku. Neli paberit aastaga samalt
tiimilt on tugev uurimissignaal ja nõrk tootmissignaal korraga.

## 4. Mälu mürgitamine: mõõdetud teises kihis

Titansi mälu on kaaludes, seda ei saa rida haaval lugeda ega kustutada.
Tootmises elab mälu praegu väljaspool mudelit: vektorbaas, profiil,
episoodilog. Just seal on mürgitamine mõõdetud.

| Rünne | Aasta | Kuidas sisse saab | Arv meetodiga |
|---|---|---|---|
| PoisonedRAG | 2025, USENIX | 5 pahatahtlikku dokumenti miljonite sekka | 91–99% õnnestumine PaLM 2 musta kasti seadistuses |
| MINJA | 2025, NeurIPS | ainult päringutega, agent kirjutab ise mällu | sissekirjutus 98,2%, ründe õnnestumine 76,8% keskmiselt, 3 agenti, 4 andmestikku, GPT-4/4o |
| eTAMP | 04.2026 | tootmisbrauserid (ChatGPT Atlas, Perplexity Comet) | kuni 32,5% õnnestumine, UI hõõrdumisega kuni 8x rohkem |

**Fakt:** OWASP pani Memory & Context Poisoning oma agentic Top 10
nimekirja (ASI06, detsember 2025). Kirjutaja ja lugeja on ajas lahus:
üks kirjutamine, palju lugemisi, ohver ei ole kirjutaja.

**Teooria:** Närvimälu muudab mürgitamise kuju, mitte ei kaota seda.
Välismälus on mürgitatud rida leitav ja kustutatav, kui päritolu on
kirjas. Kaaludesse kirjutatud mälu puhul ei ole rida, mida kustutada:
unustamisvärav hajutab, aga ei tõesta eemaldamist. See on sama probleem
nagu unustamine pakis 30 (peidab, ei kustuta), aga nüüd iga kasutaja
enda andmetega. Registri väli mälu kohta peab olema: kus mälu elab
(kaalud / KV / vektorbaas / profiil / fail), kes saab kirjutada, kas
kirje on loetav, kas kustutamine on tõestatav, kas mälu liigub
kasutajate vahel.

Eesti nurk: eesti keele mälu katset ei ole. Üllatusreegel sõltub
tokeniseerimisest; eesti käändevorm on mudelile üllatavam kui inglise
sõna, seega kirjutab Titans eesti teksti tõenäoliselt tihedamini ja
unustab kiiremini sama eelarve juures. See on mõõdetav väide, mitte
teadmine: protokoll järjekorda.

## 5. Uudiste kontroll 16.–17.12.2026

Uut lipulaeva ei ilmunud. 16.12 release'id (Gemini Titanium, Hydra 1
Flash, Seedance 2.6, Seed 2.2 Turbo, Seed-World 1.0, Gemini Live 1 /
Live Duplex 1, Loyal 6GB, Ora 9B, openpilot 1.0) on juba järjekorras
või pakkides. Tracker loendus meetodiga: 540 release'i, 121 pakkujat,
286 avatud kaaludega (Startrise, loetud 16.12 17:30 UTC). Uut
kaardistamata keelemudelit ei leitud; Replit ostis Cline'i 16.12, juba
teema 350.

## 6. Allikad

- Titans paber: https://ar5iv.labs.arxiv.org/html/2501.00663
- Titans Revisited: https://arxiv.org/abs/2510.09551v1 ja
  https://arxiv.org/html/2510.09551v1
- Nested Learning blogi:
  https://research.google/blog/introducing-nested-learning-a-new-ml-paradigm-for-continual-learning/
- TTT video CVPR 2025:
  https://openaccess.thecvf.com/content/CVPR2025/html/Dalal_One-Minute_Video_Generation_with_Test-Time_Training_CVPR_2025_paper.html
- MINJA: https://arxiv.org/abs/2503.03704v1
- Tootmisseis ülevaade: https://www.edgepedia.org/titans-architecture
- Release tracker: https://spacesheep.dev/@osomishka/ai-model-releases-tracker
- 16.12 digest: https://agipulse.org/digest/2026-12-16?lang=en

## 7. Järjekorda lisatud

351. Titans/Hope ametliku koodi ja kaalude ilmumise kontroll 2027-01:
kas Google avaldab, kas keegi treenib üle 7B närvimäluga mudeli.
352. Eesti üllatusmälu katse: titans-pytorch väikesel mudelil, eesti vs
inglise tekst, kirjutamiste tihedus ja unustamise kiirus tokeni kohta.
353. Mälu kustutatavuse register: kaalud vs vektorbaas vs profiil vs
fail, kustutamise tõend ja kasutajatevaheline leke tootjate kaupa.
354. eTAMP ja brauserimälu mürgitamine algallikast: Atlas/Comet
meetod, kas parandatud, OWASP ASI06 kaitse praktikas.
