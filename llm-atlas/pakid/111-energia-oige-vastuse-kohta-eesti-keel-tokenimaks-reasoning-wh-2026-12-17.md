# Pakk 111 — Energia õige vastuse kohta eesti keeles: tokenimaks, reasoning eelarve ja Wh ühes tabelis

Valmis: 2026-12-17 07:12 EET run (cron `llm-keelemudelid-45m`).
Järjekorra teema nr 91 INDEX-ist (pakist 30). Sildid: **Fakt / Tõenäoline / Teooria**.
Iga arv koos meetodiga: kes mõõtis, mis piiriga (GPU / server / kogu teenus),
millal loetud. Arvutused on eraldi märgitud, need ei ole mõõtmised.

Põhiküsimus: mitte "mitu Wh päringu kohta", vaid **mitu Wh õige vastuse
kohta eesti keeles**. Õige vastuse hind = kogu energia / õigete vastuste arv.
See üks jagamine muudab järjestust, sest nõrgem keel maksab kaks korda:
rohkem tokeneid ja vähem õigeid vastuseid sama energia eest.

---

## 0. Uudiste kontroll (17.12.2026 hommik)

**Fakt:** Öö uudised (Gemini Titanium, Gemini Live 1 ja Live Duplex 1,
Perplexity Hydra 1 Flash ja Guardian 1 Decider, Muse Video 2 / Image 2,
Cohere Parse 5.1, LangChain raven-1) on juba järjekorras teemadena
342, 355, 356, 361, 364–366 ja 372. Uut kohe kaarti vajavat mudelit
selle runi uudistest ei lisandunud.

**Fakt (uus järjekorda):** Theta (Weight Space Labs ja St. Galleni ülikool,
release 08.12.2026, arXiv 2612.25075 15.12.2026) on transformer-autoenkoodrite
perekond 200M / 1B / 3B, mis õpib teiste närvivõrkude kaaludest: treenitud
170B kaalutokenil 50 000 avatud mudelist, mis valiti üle 3,2 miljoni
Hugging Face'i mudeli hulgast. Surub kaalud 2x kokku latentsesse ruumi ja
dekodeerib tagasi töötavateks kaaludeks. See on sarnane tehnoloogia atlase
mõttes (mudel, mille andmed on mudelid), läheb järjekorda.
Allikad: https://arxiv.org/abs/2612.25075v1 ;
https://huggingface.co/papers/2612.25075

---

## 1. Mõõdetud eesti number: Qwen3-8B, Belebele, 900 küsimust

Allikas: Deng jt, "The Language–Energy Divide" (EMNLP 2026, Michigani
ülikool), ML.Energy raamistik, sama mudel ja riistvara kõigil 122 keelel,
900 valikvastusega lugemisülesannet keele kohta. Piir: GPU energia,
mitte kogu server ega andmekeskus. Tabel 5 annab keele kohta J/token,
väljundtokenite koguarvu ja täpsuse; ülejäänud veerud on meie arvutus
(koguenergia / 900; õige vastuse hind = energia päringu kohta / täpsus).

| Keel | J/token | Väljundtokeneid päringu kohta | Täpsus | Wh päringu kohta | Wh õige vastuse kohta |
|---|---|---|---|---|---|
| Inglise | 0,10 | 186 | 94,6% | 0,0054 | 0,0057 |
| Eesti | 0,12 | 479 | 76,2% | 0,0160 | 0,0209 |
| Soome | 0,12 | 442 | 78,4% | 0,0147 | 0,0188 |
| Läti | 0,13 | 647 | 83,6% | 0,0234 | 0,0280 |
| Leedu | 0,12 | 427 | 83,9% | 0,0142 | 0,0170 |
| Vene | 0,12 | 411 | 90,9% | 0,0134 | 0,0148 |

Allikas: https://www.paperpeel.com/paper/2606.21869 (tabel 5 täistekst);
projekti leht: https://lit.eecs.umich.edu/language-energy-divide/

**Fakt (arvutus samast tabelist):** Eesti keel maksab sellel mudelil ja
ülesandel 2,94x rohkem energiat päringu kohta kui inglise keel
(51 689 J vs 17 588 J 900 küsimuse peale) ja **3,65x rohkem õige vastuse
kohta** (75,4 J vs 20,7 J), sest täpsus on 76,2% vs 94,6%. Kolm osa:
väljundtokeneid 2,57x rohkem, energia tokeni kohta 1,2x rohkem
(0,12 vs 0,10 J/token), õigeid vastuseid vähem.

**Fakt:** Maali Tars (Eesti Keele Instituut) vahendas sama uuringu eesti
numbri umbes 3x energiana ja hoiatas otse, et see ei tähenda iga eesti
vestluse kolmekordset energiat: üks mudel, üks ülesanne.
Allikas: https://thesunreport.com/article/why-ai-models-use-more-energy-and-tokens-for-estonian-535168/

**Fakt (naabrite järjestus õige vastuse hinnas):** vene 0,0148 < leedu
0,0170 < soome 0,0188 < eesti 0,0209 < läti 0,0280 Wh. Läti on naabritest
kalleim mitte täpsuse (83,6%, parem kui eesti), vaid väljundpikkuse pärast:
647 tokenit päringu kohta, kõige rohkem selles kuueses. Väljundpikkus on
käitumine, mitte keele saatus: mudel lobiseb nõrgemas keeles rohkem ja
kordab ennast (uuringu enda mehhanism: nõrkades keeltes kuni 20–25x
rohkem väljundtokeneid kui inglise keeles).

**Teooria:** Õige vastuse hind on keele kvaliteedi ja hinna ühine mõõt,
mida kumbki eraldi ei näita. Mudel, mis eesti keeles 5 punkti täpsust
juurde saab sama tokenihulgaga, odavneb õige vastuse kohta umbes 6%
ilma ühegi riistvaramuutuseta. Tokenizeri parandus (pakk 38: Purason
2,64 pealt 4,46 baidini tokeni kohta) ja väljunddistsipliin (peatumine,
korduste vältimine) on mõlemad energiaparandused, teine neist on odavam.

---

## 2. Reasoning eelarve: tokenid otsustavad, mudeli nimi peaaegu mitte

Kolm sõltumatut mõõtmist/modelleerimist, kolm eri piiri. Neid ei tohi
üheks arvuks keskmistada; koos näitavad nad suurusjärku ja mehhanismi.

| Allikas | Piir | Otsene vastus | Reasoning | Suhe |
|---|---|---|---|---|
| Microsoft Research, Joule aprill 2026 (modelleeritud) | kogu teenus, optimeeritud lipulaev | 0,31 Wh (500 sisse / 300 välja tokenit) | 3,91 Wh (umbes 5000 väljundtokenit) | 12,6x |
| ML.ENERGY Leaderboard v3, dets 2025 (mõõdetud, B200, miinimumenergia konfiguratsioon) | GPU + CPU/DRAM (NVML + RAPL) | vestlus keskmine 184 J = 0,051 Wh, 717 tokenit | probleemilahendus keskmine 4625 J = 1,28 Wh, 6988 tokenit | 25x energia, 10x tokenid |
| HF AI Energy Score v2, dets 2025 (mõõdetud, H100, batch 1) | ainult GPU (CodeCarbon) | sama mudel reasoning väljas: 0,018–0,050 Wh päringu kohta (3 mudelit) | reasoning sees: 7,63–12,79 Wh päringu kohta | 154–697x samal mudelil; perekondade keskmine 30x |

Allikad: https://sulayman-bowles.dev/research/ai-systems/ai-prompt-energy-water
(Joule mudeli kokkuvõte arvudega);
https://ml.energy/blog/measurement/energy/diagnosing-inference-energy-consumption-with-the-mlenergy-leaderboard-v30/ ;
https://huggingface.co/blog/sasha/ai-energy-score-v2

**Fakt:** HF kolm paari täpselt: DeepSeek-R1-Distill-Llama-70B 49,53 pealt
7626,53 Wh peale 1000 päringu kohta (154x), Phi-4-reasoning-plus 18,42
pealt 9461,61 (514x), SmolLM3-3B 18,35 pealt 12 791,22 (697x). Põhjus
autoritelt: reasoning genereerib 300–800x rohkem tokeneid kui otsene
vastus samadele promptidele. Batch 1 on tootmisest kallim režiim, seega
need on ülempiiri laadis arvud, mitte API arve.

**Fakt:** Tootmisnumbrid mediaanina (pakk 30): Google Gemini mediaan
tekstiprompt 0,24 Wh (aug 2025, kogu teenus koos reservi ja
andmekeskusega), OpenAI juuli 2026 mediaan 0,33 Wh, keskmine 2,9 Wh,
ülemine kümnendik üle poole tarbimisest. Mediaan on otsese vestluse arv;
reasoning ja agendid elavad sabas, kus keskmine on.

**Fakt (SIMPLE seadus, 2026 eeltrükk, 13 tihedat mudelit H100 peal,
R2 = 0,969 ilma mudelipõhise kalibreerimiseta):** reasoning eelarve
kasvatamine viib väljundpikkuse energia miinimumist mööda ja energia
kasvab superlineaarselt (iga token tõstab järgmiste hinda KV-vahemälu
kaudu); "intelligentsus džauli kohta" tipneb vahepealsel eelarvel ja
langeb kuni 3,14x neljakordse eelarvevahemiku peal. Agendi režiim
maksab 13,0x rohkem päringu kohta; prefiksivahemälu eemaldab umbes
93% prefilli hinnast, aga KV osa jääb, seega vahemäluga agent maksab
ikka 4,8x.
Allikas: https://thelatestinai.com/papers/2611.03330?density=list

### Eelarve tabel (arvutus, mitte mõõtmine)

Joule mudeli kahest punktist: otsene 0,31 Wh, 5000 väljundtokenit
3,91 Wh, ehk umbes 0,78 Wh iga 1000 väljundtokeni kohta selles
suurusjärgus. Lineaarne jätk on stsenaarium; SIMPLE seaduse järgi
kasvab tegelik hind pikkuse peal kiiremini kui lineaarselt.

| Reasoning eelarve (väljundtokeneid) | Wh päringu kohta (stsenaarium) | Kui täpsus 50% / 80% / 95%: Wh õige vastuse kohta |
|---|---|---|
| 0 (otsene, 300 tokenit) | 0,31 | 0,62 / 0,39 / 0,33 |
| 1000 | umbes 1,1 | 2,2 / 1,4 / 1,2 |
| 4000 | umbes 3,4 | 6,9 / 4,3 / 3,6 |
| 16 000 | umbes 12,8 (alampiir, superlineaarne osa sees ei ole) | 25,6 / 16,0 / 13,5 |
| 64 000 | umbes 50 (alampiir) | 101 / 63 / 53 |

**Teooria:** Eelarve kahekordistamine tasub energia mõttes ainult siis,
kui täpsus kasvab samas proportsioonis. 4000 pealt 16 000 tokenile
minnes peab täpsus näiteks 50% pealt üle 95% tõusma, et õige vastuse
hind ei tõuseks; enamikul ülesannetel täpsuskõver nii ei käitu, seega
on energia-optimum peaaegu alati väiksem eelarve kui täpsuse-optimum.
See on sama järeldus, mille SIMPLE seadus mõõtmisest sai, ainult
õige vastuse ühikutes.

---

## 3. Eesti keele osa eelarves: kus tokenimaks päriselt loeb

**Fakt (pakid 12, 38, 40):** Eesti tokenimaks on 2,26x (2,78 vs 1,23
tokenit sõna kohta, kuue tokenizeri keskmine, SIB-200). Reasoning
ahelad ei kasva proportsionaalselt: kõrge viljakusega keeltes
surutakse ahel kokku ja kogusuhe jääb umbes 1,2–1,6x peale
(arXiv 2612.13913, 14 mudelit). Belebele mõõtmises oli väljundtokenite
suhe siiski 2,57x, sest ülesanne oli lugemine ja vastus, mitte
mõtlemisahel, ja mudel kordas nõrgemas keeles rohkem.

| Osa | Eesti vs inglise suhe | Allikas / meetod |
|---|---|---|
| Sisendtekst (sama sisu) | 2,26x tokeneid | pakk 12, SIB-200, 6 tokenizerit |
| Väljund, lugemisülesanne Qwen3-8B | 2,57x tokeneid, 1,2x J/token | Deng jt tabel 5, arvutus |
| Reasoning ahel | umbes 1,2–1,6x tokeneid | arXiv 2612.13913, pakk 40 |
| Energia päringu kohta (Belebele) | 2,94x | Deng jt, arvutus |
| Energia õige vastuse kohta (Belebele) | 3,65x | Deng jt, arvutus |

**Tõenäoline:** Päris eesti reasoning päringu energiasuhe inglise vastu
jääb vahemikku 1,5–3,5x sõltuvalt sellest, kumb domineerib: ahela
kokkusurumine (langetab) või kordused ja madalam täpsus (tõstavad).
Ühte arvu ei ole; on kolm mõõdetavat osa. Kes ütleb ühe arvu ilma
ülesande ja eelarveta, müüb midagi.

**Teooria:** Eesti keele energiaparanduse järjestus hinna järgi:
1) väljunddistsipliin (peatumistreening, pakk 41: ARLCP -53% pikkust
+5,8% täpsust inglise mõõtmises) — tasuta riistvara mõttes;
2) eelarve valik ülesande raskuse järgi (SIMPLE optimum);
3) tokenizeri laiendus ja CPT (pakk 38) — kallis treening, püsiv kasu;
4) väiksem mudel sama täpsusega (ML.ENERGY: MoE umbes 3x vähem
J/token kui tihe sama aktiivse suurusega, INT4 kuni -79% FP16 vastu
soodsates tingimustes; üks kokkuvõte kolme leaderboardi pealt).

---

## 4. CO2: kolm Eesti arvu, kolm piiri

Energia muutub heitmeks ainult asukoha ja arvestuspiiri kaudu. Mudel
ei jookse tavaliselt Eestis; tabel on selleks, et sama Wh oleks
võrreldav, kui jookseks.

| Piir | g CO2/kWh | Kes / millal |
|---|---|---|
| Voolujälgitud tarbimine (flow-traced) | 243,4 (2025 keskmine) | Electricity Maps, tunnipõhine vool |
| Tootmine Eestis | 319 (2025) | Ember aastastatistika |
| Jääksegu tarbijale (residual mix) | 467,35 (2025) | Elering/Elextra, AIB metoodika, 76,35% tarbimisest GO-ga katmata |

Allikad: https://www.electricitymaps.com/grid-in-review-2025/estonia ;
https://worldpowermonitor.com/countries/estonia/ ;
https://www.elextra.ee/en/segajaak

**Fakt (arvutus):** Üks 3,91 Wh reasoning päring on Eesti piirides
0,95 g (voolujälgitud) / 1,25 g (tootmine) / 1,83 g (jääksegu) CO2.
1000 sellist päringut: 0,95–1,83 kg sõltuvalt piirist. Üks otsene
0,31 Wh päring: 0,08–0,14 g. Piiri valik liigutab arvu 1,9x, rohkem
kui enamik mudelivahetusi samas klassis.

**Teooria:** Atlase kaardile kuulub energia Wh õige vastuse kohta koos
piiriga (GPU / server / teenus) ja CO2 ainult koos asukoha ja
arvestusmeetodiga. Ilma piirita CO2 arv on sama kasutu kui ilma
eelarveta benchmarki skoor (pakk 30 reegel).

---

## 5. Mõõtmisprotokoll: eesti Wh õige vastuse kohta ühe jooksuga

Eesmärk: asendada stsenaariumid mõõtmisega avatud mudelitel, üks
protokoll, korratav.

1. **Mudelid:** EstLLM-8B, EuroLLM-9B, Qwen3-8B (kontroll, Deng jt
   number olemas), üks MoE (näiteks Qwen3-30B-A3B klass). Sama
   kvantiseerimine kõigil, kirjas.
2. **Ülesanded:** EstLLM 8 testi (pakk 37) + GSM-Symbolic eesti mallid
   (pakk 40) + Belebele-et 900 (Deng jt kordus). Iga ülesanne et ja en
   paarina, sama sisu.
3. **Eelarved:** reasoning väljas / 1K / 4K / 16K väljundtokenit,
   temperatuur ja seeme fikseeritud, katkestus loetakse valeks ja
   energia läheb ikka arvele.
4. **Serveerimine kaks punkti:** batch 1 (interaktiivne, HF Energy
   Score piir) ja suur batch (ML.ENERGY miinimumenergia piir),
   ITL kirjas. Kaks punkti, sest latentsus liigutab J/token kuni
   10–19x (ML.ENERGY 565 konfiguratsiooni analüüs: Qwen3-235B
   0,24 pealt 4,55 J/token, DeepSeek V3.1 0,61 pealt 6,07 J/token,
   kui ITL surutakse 25 ms peale).
5. **Mõõtmine:** Zeus (NVML + RAPL) ja seinamõõtja kontroll ühel
   masinal; tühikäik eraldi, PUE stsenaarium 1,2 kirjas eraldi
   veeruna, mitte peidetult.
6. **Väljund iga lahtri kohta:** tokenid sisse/välja, täpsus,
   Wh päringu kohta (mediaan ja p90), **Wh õige vastuse kohta =
   kogu Wh / õigete arv**, CO2 kolme Eesti piiriga tabelist 4.
7. **Loendusmeetod:** lahtreid 4 mudelit x 2 keelt x 4 eelarvet x
   2 serveerimispunkti = 64; iga lahter vähemalt 200 ülesannet,
   et täpsuse Wilsoni vahemik jääks alla umbes 7 punkti.

Allikas latentsusklifi kohta: https://leanlm.ai/blog/llm-energy-per-million-tokens
(modelleeritud suletud mudelid, mõõdetud ML.ENERGY konfiguratsioonid;
kasutame ainult mõõdetud osa).

---

## 6. Kuumad leiud

1. **Fakt:** Eesti õige vastus maksab Qwen3-8B Belebele mõõtmises
   3,65x inglise oma (75,4 J vs 20,7 J; 900 küsimust, GPU piir).
   Päringu hind üksi on 2,94x; vahe teeb täpsus 76,2% vs 94,6%.
   Miks oluline: keele hind on kvaliteedi hind, mitte ainult
   tokenizeri hind.
2. **Fakt:** Naabritest on õige vastuse energiahind kõige kõrgem
   läti keelel (0,0280 Wh), mitte eesti keelel (0,0209 Wh), kuigi
   läti täpsus on parem. Põhjus on väljundpikkus 647 vs 479 tokenit.
   Miks oluline: lobisemine on energiakulu, mida saab treeninguga
   parandada ilma tokenizerit puutumata.
3. **Fakt:** Reasoning korrutab energia 12,6x (Joule mudel, 5000
   tokenit), 25x (ML.ENERGY mõõdetud keskmised) või 154–697x
   (HF batch 1, sama mudel sees/väljas). Kolm arvu, kolm piiri,
   üks mehhanism: väljundtokenid. Miks oluline: eelarve on
   energiapoliitika, mitte ainult kvaliteedinupp.
4. **Fakt:** SIMPLE seadus (13 mudelit, H100, R2 = 0,969):
   intelligentsus džauli kohta tipneb vahepealsel eelarvel ja langeb
   kuni 3,14x; agent 13,0x, vahemäluga agent ikka 4,8x. Miks
   oluline: maksimaalne eelarve on peaaegu kunagi energia-optimum.
5. **Fakt:** Eesti CO2 arv sama Wh kohta liigub piiriga 243 pealt
   467 g/kWh peale (1,9x): voolujälgitud, tootmine, jääksegu.
   Miks oluline: ilma piirita heitme arv mudeli kaardil on
   reklaam, mitte mõõtmine.
6. **Teooria:** Eesti energiaparanduse odavaim järjekord on
   väljunddistsipliin, eelarve valik, tokenizer, väiksem mudel.
   Tokenizer on kõige nähtavam ja kõige kallim parandus; kolm
   odavamat on käitumise, mitte arhitektuuri küsimused.

## 7. Järjekorda lisatavad teemad

- Theta kaart algallikast: kaalude autoenkooder 200M/1B/3B, 50 000
  mudelit 3,2M hulgast, litsents ja kaalude avatus, kas latentne
  optimeerimine töötab üle väikeste CNN/ViT/MLP näidete (17.12.2026
  uudiste kontroll, pakist 111).
- Eesti Wh õige vastuse protokolli jooks pakist 111: 64 lahtrit,
  Zeus + seinamõõtja, Belebele-et kordus Deng jt numbri vastu;
  vajab GPU masinat (pakist 111).
- Väljundpikkuse distsipliin eesti keeles: peatumistreeningu kordus
  EstLLM/Qwen baasil, tokenid ja täpsus ja Wh koos (pakist 111,
  ühendab teema 132).
- Latentsuskliff registri väljana: J/token kahe ITL punkti peal
  (25 ms ja miinimumenergia) mudeli kaardile, millised pakkujad
  avaldavad serveerimisrežiimi (pakist 111).
