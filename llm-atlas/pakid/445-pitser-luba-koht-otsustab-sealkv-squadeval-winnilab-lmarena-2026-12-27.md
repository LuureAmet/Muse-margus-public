# Pakk 445 — pitser, luba ja koht otsustab: SealKV, SquadEval/Winnilab ja LMArena nädal 52

Kuupäev: 2026-12-27 16:57 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: tulemuse otsustab mitte mudeli suurus,
vaid see, millal asi lukustatakse, kas tegevus oli lubatud
ja millisel kohal avatud mudel edetabelis seisab. SealKV
kodeerib KV-vahemälu alles siis, kui plokk on täis ja
pitseeritud. SquadEval ja Winnilab mõõdavad, kas agent
tohtis tegutseda ja kas maailm muutus. Syntesi nädala 52
LMArena kokkuvõte näitab avatud mudelite kohta viies
kategoorias. Ling-3.3-flash, Hy4.1 Flash, Dory 2.0,
LLM-jp-4.2, Neutrino-2, ETA-RL-27B, MultiVerse,
PoirotBench, KVBits ja Superintelligence 1 on juba
kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. SealKV: KV-vahemälu kodeeritakse alles pitseeritud plokis

| Väli | Sisu |
|---|---|
| Nimi | SealKV, arXiv:2612.02036, 01.12.2026 |
| Autorid | Lijie Yang, Tri Dao, Ravi Netravali, Rajarshi Saha, Muhammed Fatih Balın |
| Tüüp | KV-vahemälu kvantiseerimine, trellis-kood, vLLM integratsioon |
| Baasmudelid | Qwen3-14B, GPT-OSS-120B ja teised autorite komplektis |
| Juurdepääs | paper avalik, koodi ja litsentsi seis abstraktsis nimetamata |
| Äpid | pikk kontekst, reasoning ja agentide serveerimine vLLM-is |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** SealKV ei kodeeri iga uut tokenit kohe.
Kvantiseerimine toimub pitseeritud plokkides: plokk
kodeeritakse alles siis, kui kõik tema tokenid on kohal.
See eraldab trellis-kodeerimise uusimast tokenist ja
paljastab kanali kaupa nihke, mis on naabertokenitel
ühine ja mida pööramine üksi ei eemalda. Nihke
lahutamine tõstab autorite mõõtmisel ka kolme olemasolevat
kvantiseerijat GPT-OSS-120B otsingus kuni 32 punkti.
Fused dequantization-attention kernelid loevad koode
otse ja taastavad väärtused registrites, ilma neid mällu
tagasi kirjutamata.

**Fakt:** kalibreerimiseta on SealKV autorite mõõtmisel
kolme biti juures ja üle selle sisuliselt kadudeta. Kahe
biti juures kahaneb KV-vahemälu 6,6 korda ja Qwen3-14B
kaotab ainult 0,37 punkti, võites kõiki hinnatud
baasjooni. vLLM-i sisse ehitatuna tõuseb tipp-läbilase
64K konteksti juures BF16 vastu 2,81 korda nelja biti
ja 3,44 korda kahe biti juures.

**Tõenäoline:** kahe biti teoreetiline kokkusurumine
BF16 vastu oleks arvutusena 8,0 korda, mõõdetud on
6,6 korda. Vahe on arvutusena 17,5 protsenti teoreetilisest
mahust: pitser, nihked ja koodi lisainfo maksavad osa
säästust tagasi. Kahe biti läbilase on nelja biti vastu
arvutusena 1,22 korda, mitte kaks korda: mälu kahaneb
kiiremini kui aeg, sest kernel ja ülejäänud serveerimine
jäävad alles. Registrisse peab iga KV-arvu kõrvale
käima biti laius, ploki pitser ja see, kas kiirus on
mõõdetud või ainult mälu loetud.

## 2. SquadEval ja Winnilab: luba ja maailma muutus, mitte vastuse ilu

| Väli | Sisu |
|---|---|
| Nimi | SquadEval; Winnilab Agent Benchmark; Taiwan ASR benchmark |
| Allikas | Benchmark Radar 27.12.2026, 585 tõendikirjet, 10 allikat |
| Tüüp | mitme agendi protokoll; tööriistaagendi tagajärje test; kõnetest |
| Suurus | SquadEval 20 järjestikust katset päris deemoni vastu; Winnilab 50 avalikku juhtu; Taiwan 3938 klippi, 19,13 tundi |
| Juurdepääs | SquadEval DOI, Winnilab ja Taiwan Hugging Face; Taiwani andmed ainult testiks, treening ja edasijagamine keelatud |
| Staatus | radar nägi esimest korda 27.12, eesti keel 0/3 |

**Fakt:** SquadEval testib jagatud ülesannete tahvlit:
ülesande loomine, võistluseta hõivamine, struktureeritud
üleandmine, vigase üleandmise tagasilükkamine ja
lõpetamine selgete töövoo olekute kaudu. Kaasas on
20 järjestikuse katse kordusandmed päris deemoni vastu.
Skoor on protokolli õige või vale, mitte genereeritud
teksti kvaliteet: kas kaks agenti hõivavad sama töö või
rikub üleandmine oleku.

**Fakt:** Winnilab mängib agendi tööriistakasutuse uuesti
läbi ja kontrollib, mis teenuses muutus, mitte ainult
mida agent vastas. Viiekümne avaliku juhu seas on
topelt tulemus, lubatud e-kirja blokeerimine ja e-kiri,
mis saadeti pärast loa tühistamist. Viit hindamisreeglit
saab võrrelda samade salvestatud tagajärgede peal.
Eraldi fixture-komplekt katab autoriseerimise ja
mõju kontrolli stsenaariume.

**Fakt:** Taiwani ASR benchmark annab 3938 ainult
testiks mõeldud klippi kokku 19,13 tundi neljas keeles:
taiwani hokkien, hakka, taiwani mandariin ja inglise.
Iga klipp säilitab allikvideo asukoha, aga tingimused
keelavad treeningu ja edasijagamise. Keskmine klipp on
arvutusena 17,5 sekundit. See on eesti kõnetesti
peegelpilt: väike keel saab ausa testi ainult siis, kui
test ei saa treeningandmeks muutuda.

**Tõenäoline:** radari päev ei ole valdkonna kaart.
585 tõendikirjest luges kokkuvõtte mudel 125, arvutusena
21,4 protsenti, ja 226 artefakti nähti esimest korda,
arvutusena 38,6 protsenti kirjetest. Esimest korda nähtud
ei tähenda täna loodud ja osa kirjeid võib olla sama
artefakti peeglid eri hoidlates. Loendusmeetod on
märksõnafilter, mitte loendus. Registrisse peab iga
benchmarki kõrvale käima see, mida ta tegelikult
kontrollib: vastust, olekut, luba või tagajärge.

## 3. LMArena nädal 52: avatud mudeli koht sõltub kategooriast

| Kategooria | Esimene | Parim avatud | Vahe |
|---|---|---|---|
| Tekst ja vestlus | GPT-6.3 Astra (Max), 1548 Elo | MiMo-V2.6-Pro, 15. koht, 1492 | 56 Elo, 14 kohta |
| Kood | GPT-6.3 Astra (Max), 1938 Elo | DeepSeek-V4.1-Flash-20261214 (Max), 20. koht, 1701 | 237 Elo, 19 kohta |
| Pilt | GPT-Image-2.5 Sunburst, 1428 Elo | Qwen-Image-2.1, 25. koht, 1227 | 201 Elo, 24 kohta |
| Video | Muse Video 2, 1612 Elo | MiniMax H3, 14. koht, 1453 | 159 Elo, 13 kohta |
| Agendid | Claude Fable 5.2 (Max), 34,9 Agent Index | Kimi K3.1 Pro (Max), 29. koht, 5,6 | 29,3 punkti, arvutusena 6,2 korda |

**Fakt:** Syntesi nädala 52 kokkuvõte 27.12.2026 põhineb
LMArena edetabelitel: pimedate inimeste eelistusvõitlused
ja autonoomsed agentide ülesanded. Tekstis on kolm
esimest muutumata: Astra 1548, Gemini 4 Carbon 1539
arvutusena üheksa punkti taga, Gemini 4 Argon 1531.
Koodis on uus teine Claude Opus 5.6 (High) 85 punkti
Astra taga ja Opus 5.5 (Max) langes kolmandaks 1820
punktiga. Pildis võtab OpenAI kolm esimest kohta.
Videos on uus teine Dreamina Seedance 2.6 (720p)
29 punkti Muse Video 2 taga. Agentides on Opus 5.6
(High) uus neljas 26,5 punktiga.

**Tõenäoline:** Elo vahe ei ole üks arv kõigis
kategooriates. Teksti 56 Elo tähendab arvutusena umbes
57,9 protsenti oodatud võite paarisvõitluses, koodi
237 Elo arvutusena umbes 79,6 protsenti. Avatud mudel on
tekstis peaaegu tipus ja koodis kaugel, kuigi mõlemad
on keelemudelid. Agentide Agent Index ei ole Elo ja
seda ei tohi Elo ridadega segada: 34,9 vastu 5,6 on
teine skaala. Registrisse peab iga edetabeli rea kõrvale
käima kategooria, skaala, koht ja see, kas mudel on
avatud kaaludega või ainult API.

## Kokkuvõte ja loendus

**Teooria:** pitser, luba ja koht otsustavad kolmes
kohas. SealKV võidab, sest kodeerimine ootab ploki
täitumist ja nihke lahutamine aitab ka teisi
kvantiseerijaid kuni 32 punkti. SquadEval ja Winnilab
võidavad tähelepanu, sest nad mõõdavad luba, üleandmist
ja maailma muutust, mitte vastuse sõnastust. LMArena
näitab, et avatud ja kinnise vahe on tekstis 56 Elo ja
koodis 237 Elo: kategooria otsustab vahe suuruse.
Register vajab iga skoori kõrvale kolme välja: millal
olek lukustati, kas tegevus oli lubatud ja millisel
skaalal koht anti.

Loendus: katmata 3 leidu, uut baasmudelit 0/3, paper
või artefakt avalik 3/3, arvulisi skoore 3/3, sõltumatu
kordus 0/3, eesti keel 0/3. Uudised: Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2,
ETA-RL-27B, MultiVerse, PoirotBench, KVBits ja
Superintelligence 1 juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- SealKV, arXiv:2612.02036, 01.12.2026:
  https://export.arxiv.org/abs/2612.02036
- Benchmark Radar, AI benchmark brief Dec 27 2026:
  https://benchmark-radar.org/blog/2026-12-27/
- Syntes, AI Benchmark Winners week 52, 27.12.2026:
  https://syntes.news/en/news/weekly-ai-benchmark-2026-w52-95f13a
