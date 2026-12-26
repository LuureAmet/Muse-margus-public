# Pakk 354 — Accordion, SymbolicLight V3 ja Context-Demand-Aware Control

Kuupäev: 2026-12-24 20:42 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud autorite/tootja mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. Accordion (Tsinghua ülikool, Hiina, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Accordion (v1.0 RL, v1.1 Instruct) |
| Firma/labor, riik | Tsinghua ülikooli uurimisrühm, Hiina |
| Release | 2026-12-24, kolme etapi kaalud avatud (eeltreening, SFT, RL); litsentsi nimi allikas nimetamata |
| Arhitektuur | MoE, 24 Transformer kihti, fikseeritud prefiksiga kihtide loop |
| Parameetrid | umbes 6B kokku, umbes 0,54B selgroo parameetrit aktiivne tokeni kohta loopita režiimis |
| Treening | 5T tokenit eeltreeningus; arhitektuurikatsed 1,6B-A0,14B peal, 80B tokenit konfiguratsiooni kohta |
| Juurdepääs | kaalud avatud kolme etapi kohta teate järgi; API nimetamata |
| Äpid | nimetamata, uurimismudel |
| Silt | Fakt (teade ja arvud), litsents kinnitamata |

**Fakt:** kihtidest 7–18 valitakse algusest k kihti (k = 0/3/6/9/12),
iga valitud kiht jookseb kaks korda. Viis astet Low kuni Ultra annavad
sügavuse 24+k kihti samade kaaludega. Teine läbimine jagab attentioni,
ekspertide ja ruuteri kaale, aga saab uuendatud peitrepresentatsiooni;
nullist lähtuv õpitav värav teeb teise läbimise treeningu alguses
identiteediks.

**Fakt:** samade eeltreenitud kaalude vahetus madalaimalt kõrgeimale
parandas 34/37 ülesannet, üldskoor 54,89 → 57,45 (arvutusena +2,56
punkti ehk +4,7 protsenti). Keskmine aste High vajab pool lisakihtidest
ja võtab umbes 87 protsenti kõrgeima astme kasust. RL järel kõrgeim
aste: IFEval 76,16 → 91,68 protsenti, AIME 2025 56,88 → 69,79
protsenti; parim aste sõltub ülesandest (IFBench High, MATH500 ja
LiveCodeBench XHigh).

**Fakt:** hind on mõõdetud: üks H800, 8K sisend ja 128 genereeritud
tokenit, decode Low 379, High 309, Ultra 252 tok/s (arvutusena Ultra
33,5 protsenti aeglasem kui Low); KV vahemälu suhe 1 : 1,25 : 1,5.
Kiirustest tehti v1.0-RL kaaludega, mitte v1.1-ga.

**Fakt:** teine läbimine ei ole kordus: kihtides 9 ja 11 kattuvad
kahe läbimise valitud eksperdid keskmiselt ainult 1,40 ja 1,54 võrra,
üle 80 protsendi ekspertidest vahetub; MoE uuenduste suuna
koosinussarnasus kihtides 7–12 on -0,28 kuni 0,14.

**Teooria:** arvutussügavus muutub omaette reguleeritavaks ressursiks
mõtlemispikkuse kõrvale: üks kaalukomplekt, viis hinda. Piir on
selge: aste valitakse enne päringut, kõik tokenid jooksevad sama teed,
ülesande järgi kohanduvat jaotust veel ei ole. See on pakkide 141 ja
160 loop-laine akadeemiline ots: GLM-5.4 loop on kinnine lipulaev,
Accordion on avatud 6B, kus loopi hind ja kasu on koos avaldatud.

Allikas: https://ai.synthepulse.app/stories/24638-tsinghua-team-open-sources-accordion-an-elastic-depth (Machine Heart teate põhjal, 24.12.2026)

## 2. SymbolicLight V3 (Ting Liu, arXiv 2612.38845, 23.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | SymbolicLight V3 |
| Autor, riik | Ting Liu, üks autor; asutus ja riik abstraktis nimetamata |
| Release | arXiv 23.12.2026; kaalud ja litsents abstraktis nimetamata |
| Arhitektuur | aktivatsioonihõre kahe teega: lokaalne attention (aken 256 + 4 ankrut) paralleelselt Conv1d (k=4) ja Griffin RG-LRU O(1) olekuga; 17 kihti, seotud embedding |
| Parameetrid | 197,45M |
| Treening | 50,0B tokenit WSD eeltreening + 80M chat SFT, jagatud 48K tokenizer |
| Juurdepääs | paper; kaalud kinnitamata |
| Silt | Fakt (abstrakt), sõltumatu kordus puudub |

**Fakt:** V1 treenis hõredalt, aga jooksis tihedal GPU-l aeglasemalt;
V2 langetas FPGA/ARM energiat, aga jäi sama eelarve tihedale GPT-2
194M kontrollile umbes 18 protsenti perplexity'ga alla. V3 jätab
50,0B tokeni juures 59,94 protsenti selgroo kaaludest vahele, aktiivne
INT8 lugemine 64,26 MB tokeni kohta.

**Fakt:** sama retsepti tihe GPT-2 194M baas 50,0B tokeniga:
11 domeeni PPL 35,53 vs 37,82 (arvutusena -6,1 protsenti), bitid baidi
kohta 1,3612 vs 1,3763, 12 450 ühise mõistuse ülesannet 39,25 vs
38,88 protsenti, 768 protseduurilise arutluse ülesannet 35,81 vs
32,55 protsenti. NVFP4 nullkalibreerimise muutus 253x üle treenides
+2,38 protsenti, GPT-2 194M peal +308,63 protsenti (arvutusena umbes
130 korda väiksem lagunemine).

**Fakt:** kaasdisainitud kernelid: ROCK 5T ARM 65,49 tok/s, GTX 1060
419,7 INT8 / 494,7 FP4 tok/s (4,50x 4K kontekstil), RTX 5090 1400,7
tok/s (9,26x 4K kontekstil). Baas, millega kordajad on võrreldud,
abstraktis täpsustamata.

**Teooria:** aktivatsioonihõredus maksab ainult siis, kui nullid
jäävad nii aritmeetikast kui mäluliiklusest välja; V3 on kolmas katse
sama autori liinis ja esimene, kus hõre mudel võidab tihedat kontrolli
kvaliteedis, mitte ainult energias. Skaala on 197M, seega küsimus on
ülekandumine, mitte praegune võimekus. Eesti keelt 48K tokenizeri
koostises nimetamata.

Allikas: https://arxiv.org/abs/2612.38845v1

## 3. Context-Demand-Aware Control (arXiv cs.CL, 24.12.2026 teade)

| Väli | Sisu |
|---|---|
| Nimi | Context-Demand-Aware Control (meetod, mitte tootenimi) |
| Autor/firma | teates nimetamata |
| Arhitektuur | N-gram Transformer, mille N-gram haru muutub tokenipõhiseks juhtimistasandiks |
| Parameetrid | katsed 350M, 1,3B, 2,8B, 3,93B |
| Juurdepääs | paper; kaalud ja litsents nimetamata |
| Silt | Fakt (teate arvud), algpaperi ID teates puudub |

**Fakt:** õpitud kindlusskoor tokeni ja kihi kohta juhib nelja
täitjat: attentioni väljundi värav ja embeddingu tagasikutsumine
sügavuse suunas, attentioni ulatus ja lokaalsuse nihe järjestuse
suunas. 1,3B peal langes hoitud perplexity 13,79 → 12,75 kolme
seemnega (arvutusena -7,5 protsenti), täistreeningu lisakulu 3,1
protsenti.

**Fakt:** 350M komponendijaotus: neli täitjat ainult õpitud
konstantidega säilitavad umbes 68 protsenti kasust, tokenipõhine
kindlusskoor annab umbes 24 protsenti, kontrolleri täpsustus umbes 8
protsenti. Valikuline kindlusepõhine vahelejätmine andis 1,3B peal
10,7 protsenti kiirust +0,16 perplexity hinnaga ja säilitas umbes 90
protsenti viie allavoolu ülesande kasust; ülesannete nimed, riistvara
ja vahelejätmise hulk nimetamata.

**Teooria:** kolm rida selles pakis reguleerivad sama asja kolme
tasandil: Accordion valib sügavuse päringu kohta, Context-Demand
valib ulatuse tokeni kohta, SymbolicLight jätab kaalud tokeni kohta
vahele. Fikseeritud arvutus iga tokeni kohta on muutumas
seadistuseks, mitte arhitektuuri omaduseks. N-gram haru on siin
kohaliku tõendi mõõtja; eesti keele käändevormid on täpselt see
kohalik tõend, mille peal kindlusskoori saaks eesti tekstil testida.

Allikas: https://zicq.com/articles/n-083e81b2ee3114803c9467237b4ee894-Context-Demand-Becomes-a-Runtime-Control.html

## Loendus

Katmata 3, uut baasmudelit 1/3 (Accordion), meetodeid 2/3, kaalud
teate järgi avatud 1/3, litsents kinnitatud 0/3, sõltumatu skoor 0/3,
eesti keel 0/3. Uudiste kontroll: Hy4.1 flash, MOBIUS 1.0,
Agent-Venus ja Neutrino-2 on juba pakkides 315, 334, 336 ja 342;
Grok 4.8 ikka ilmumata, 3,6T treening kinnituseta.
