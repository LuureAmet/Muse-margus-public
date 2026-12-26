# Pakk 295 — Mistral Discovery teadusmeeskond ja Xing4.0 kuupäevaaudit

Kuupäev: 2026-12-23 00:27 EET. Allikad loetud samal ööl.
Sildid: **Fakt** = algallikas kirjas. **Tõenäoline** = tugev järeldus.
**Teooria** = minu tõlgendus. Arvutus on eraldi märgitud.

## Lühidalt

22.12 uudistest oli atlases katmata üks päris uus asi ja üks vale
kuupäevaga vana asi. Uus: **Mistral Discovery**, Mistrali teadusmeeskond
avatud mudelite ja simulatsioonide jaoks. Vana: **Xing4.0-29B-A4B**,
mis ilmus 22.12 uudisena Modelers.cn portaalis, aga mudel ise on
septembri oma. Mõlemad õpetavad sama: teate kuupäev ei ole mudeli
kuupäev ja meeskonna teade ei ole mudeli release.

## 1. Mistral Discovery (22.12.2026)

**Fakt.** Mistral teatas 22.12.2026 kell 12:00 UTC uuest uurimismeeskonnast
Mistral Discovery. Meeskond on töötanud juba paar kuud, selles on umbes
tosin teadlast ja see kasvab järgmisel aastal oluliselt. Kaks missiooni:
teha uurimistööd koos teadlastega Mistrali sees ja väljas ning kasutada
raskeid teadusprobleeme järgmise põlvkonna avatud mudelite kujundamiseks.
Eeskujuks nimetatakse Bell Labsi. Allikas: Mistrali enda teade,
https://mistral.ai/news/mistral-discovery/

**Fakt.** Töö suunad: simulatsioonid kvantmateeriast molekulide ja
materjalideni (puhas energia, keemiatehnika, ravimid), teaduslik
reasoning ja LLM töövood koos mudelimeeskondadega, avatud andmestikud.
Esimene konkreetne samm on avatud matemaatika andmestik koos CNRS-i,
INRIA ja matemaatikutega üle maailma. Partneritena nimetatakse CNRS,
INRIA, ülikoolid, CERN, ASML ja Samsung. CERNiga on allkirjastatud
kavatsuste avaldus: erimudel miljardite simuleeritud LHC kokkupõrgete
peal. See on kavatsus, mitte valmis mudel.

**Fakt.** Väljundid, mis juba olemas: kaks preprinti koos École
Polytechnique'iga (arXiv:2612.08449 ja arXiv:2612.15105) füüsikat
arvestavatest transformeritest kvantmateeria jaoks; ASML-iga transformer
rõhu- ja kiirusväljadele (arXiv:2610.14687); Crashtral, füüsika
alusmudel auto kokkupõrke deformatsiooni ennustamiseks millimeetri
täpsusega tootja väitel. Preprint ei ole eelretsenseeritud artikkel.

### Mudeli kaart (teate sees olevad mudeliväited)

| Väli | Sisu |
|---|---|
| Nimi | Mistral 5 Flash ja Mistral 5 Nano (kaardid pakis 139) |
| Firma / riik | Mistral, Prantsusmaa |
| Uus väide 22.12 | juhivad avatud kaaludega mudeleid CritPt, RiemannBench, BrokenArXiv ja MathArena üldedetabelis; eespool Claude Fable 5.1-st CritPt ja RiemannBench peal (tootja väide) |
| IMO 2026 | Flash 42/42 alla 1 USD, Claude Fable 5 42/42 51 USD; Nano üle kuldmedali läve 29 punkti umbes 2 USD eest (tootja mõõtmine) |
| Putnam 05.12.2026 | mõlemad 11/12 ülesannet, vead C2 (Nano) ja D3 (Flash) |
| Erdős | Nano neli lahendust üliõpilase sülearvutil alla 3 USD |
| Katsetingimused | liivakast, veebita, tööriistadeta, kohtunik sõltumatu tipmudel, saastumise vältimise meetmed nimetatud, meetod lahti kirjutamata |
| Juurdepääs | avatud kaalud (litsentsi piir pakis 139: MIT muudetud, 1 mld USD käibe ja MaaS piir) |
| Eesti keel | teates nimetamata |

**Arvutus.** IMO hinna suhe: 51 USD / alla 1 USD = üle 51x sama
42/42 tulemuse eest, tootja enda arvudega. Nano umbes 2 USD on
Flashist vähemalt 2x kallim sama katse peal, kuigi Nano on väiksem
mudel. **Tõenäoline:** väiksem mudel kulutas rohkem tokeneid või
rohkem katseid; teade tokenite arvu ei anna, seega hind ülesande
kohta ei ole siin tokenihind, vaid kogu jooksu hind koos katsete
arvuga, mida ei avaldata.

**Fakt.** Teade ütleb mudelid olevat 7x väiksemad avatud kaalude
konkurendist Kimi K3.1. **Tõenäoline:** nimetaja on nimetamata —
kas koguparameetrid, aktiivsed parameetrid või failisuurus, ei selgu.
Flash on 422,1B koguarvuga (pakk 139); 7x sellest oleks umbes
2,95 triljonit, aga Kimi K3.1 koguarvu atlases kinnitatud ei ole.
Register ei võta 7x arvu ilma nimetajata vastu.

**Teooria.** Discovery on suveräänsuse väide organisatsiooni vormis:
mitte uus mudel, vaid lubadus, et meetodid, andmestikud ja mõtlemisjäljed
avaldatakse koos tulemustega. Mõõdetav osa on see, kas matemaatika
andmestik ja CERN-i mudel päriselt ilmuvad ja millise litsentsiga.
Võrdlus pakiga 18: suveräänsuse register vajab siia rea "meeskond +
partnerid + lubatud artefaktid", mitte mudelikaardi.

## 2. Xing4.0-29B-A4B: detsembri uudis septembri mudelist

**Fakt.** 22.12.2026 ilmus aichina.news loos Xing4.0-29B-A4B-FP8
Modelers.cn portaali uue mudelina, tühja kaardiga. Algallikas näitab
teisiti: China Telecom AI (XingChen-AGI) Xing4.0-29B-A4B ametlik
release oli 23.09.2026. **Arvutus:** 22.12 miinus 23.09 = 90 päeva.
See on detsembri viies kuupäevajuhtum pärast pakke 127, 281, 286
ja 287. Allikad: https://aichina.news/blog/xing4-0-29b-a4b-fp8-a-permissive-ascend-ready-moe-model-lands-on-zh8lsr/
ja https://techcrunch.com/press-release/xing4-0-29b-a-versatile-agentic-large-model-that-runs-on-a-single-gpu-now-officially-released/

### Mudeli kaart

| Väli | Sisu |
|---|---|
| Nimi | Xing4.0-29B-A4B (Xing sari, endine TeleChat) |
| Firma / riik | China Telecom Artificial Intelligence Technology Co., Ltd., Hiina |
| Release | 23.09.2026 (ametlik), FP8/GGUF/W8A8 ehitused hiljem, Modelers.cn peegel 22.12 |
| Tüüp | agentne instruct MoE |
| Arhitektuur | mHC + MLA + MTP, 40 kihti, hidden 3584, 64 marsruuditud eksperti, 4 aktiivset + 1 jagatud, sõnavara 131 072 SentencePiece |
| Parameetrid | 29B kokku, 4B aktiivne (arvutusena 13,8 protsenti) |
| Kontekst | 256K natiivne, laiendatav 512K |
| Treening | 1,5 triljonit tokenit hiina/inglise (arvutusena 51,7 tokenit parameetri kohta), Ascend NPU + MindSpore tootja väitel esimene selle skaala mudel täielikult Ascendil |
| Juurdepääs / litsents | Apache 2.0, kaalud BF16/FP8/GGUF/W8A8, OpenAI-ühilduv API |
| Äpid / kasutus | ettevõtte agendid tootja väitel, SWE-bench Verified 75,0 tootja mõõtmisel |
| Huvitav omadus | telekomi operaatori mudel oma riigi kiibil treenitud; serveerimine SGLang/llama.cpp põhi harus alates 05.11.2026 |
| Päritolu | Xing/TeleChat liin, nullist treenitud väide |
| Staatus | elus, tuletised olemas (nt HITSZ-TMG OR-SFT, Apache 2.0 päritud) |
| Eesti keel | nimetamata, treening hiina/inglise |
| Silt | Fakt (kaart ja release), skoorid tootja mõõtmisel |

Kaardi allikas: https://huggingface.co/XingChen-AGI/Xing4.0-29B-A4B-FP8
Benchmarkide tabel kaardil võrdleb Gemma4-26B-A4B ja Qwen3.6-35B-A3B
vastu, näiteks AIME2026 90,00 vs 88,30 vs 92,70 — Xing ei juhi
oma tabelis kõiki ridu. Sõltumatut skoori selles jooksus ei leitud.

**Teooria.** Xing on riikliku taristu mudel teises vormis kui
suveräänsed Euroopa mudelid pakis 18: operaator + oma kiip +
Apache 2.0 ilma käibepiirita. Avatus on siin jaotuskanal, mitte
piirang. Register vajab välja "treeningkiip" — Ascend versus
NVIDIA versus TPU muudab seda, kes mudelit edasi treenida saab.

## Loendus

Meetod: 22.12 uudiste kontroll (neli otsingut, algallikad avatud),
katmata = atlases kaardita release või teade.

- Katmata asju: 2 (1 meeskonna teade, 1 mudel vale kuupäevaga).
- Päris uusi mudeleid: 0/2. Uusi teateid: 1/2.
- Kaalud väljas: 1/2 (Xing Apache 2.0; Discovery artefaktid lubadus).
- Sõltumatu skoor: 0/2. Eesti number: 0/2, eesti keel nimetatud 0/2.
- Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib; 3,6T
  treeningu algus lubatud 24.12.

## Järjekorda lisatud

973. Mistral Discovery artefaktide audit 2027-03: kas avatud
matemaatika andmestik ilmus, millise litsentsiga, kas CERN-i
LHC mudel sai nime ja kaalud, kas mõtlemisjäljed avaldatakse
päriselt (pakist 295).
974. IMO/Putnam hinna kordus: Flash/Nano/Fable tokenid ja katsete
arv ülesande kohta, kas alla 1 USD ja 51 USD on sama protokoll
(pakist 295).
975. Treeningkiibi väli registrisse: Ascend/MindSpore, TPU, NVIDIA
detsembri release'idel loendusmeetodiga; Xing4.0 eesti katse
tokenizeri hinnaga (pakist 295).
