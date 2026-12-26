# Pakk 177 — INTELLECT-4: rekursiivne keelemudel, tasuta kasutus jälgede vastu

Kuupäev: 2026-12-19 08:42 EET. Uudiste kontroll: 18.12 õhtul /
19.12 öösel ilmus Prime Intellecti INTELLECT-4, atlases katmata.
Teised 18.12 release'id on pakkides 161, 162, 168, 175, 176.

## 1. Mudeli kaart

| Väli | INTELLECT-4 |
|---|---|
| Firma / riik | Prime Intellect, USA (San Francisco; asutajad Vincent Weißer ja Johannes Hagemann, jaanuar 2024) |
| Release | blogi 18.12.2026, HF kaalud 19.12.2026 03:58 UTC |
| Tüüp | agentne post-trained mudel, rekursiivne keelemudel (RLM) |
| Arhitektuur | MoE, DeepSeek-V4-Flash selgroog |
| Parameetrid | 284B kokku, 13B aktiivne (arvutusena 4,6 protsenti) |
| Kontekst | 1M tokenit (1 048 576), väljund kuni 131 072 |
| Modaalsus | ainult tekst; PDF loetakse LiteParse tekstina |
| Päritolu | DeepSeek-V4-Flash-Base, kogu post-training tootja enda peal |
| Juurdepääs / litsents | kaalud HF-il MIT, MXFP8 ja BF16; API Prime Inference ja OpenRouter |
| Hind | OpenRouter 0,10 / 0,40 USD 1M tokeni kohta, vahemälu lugemine 0,01; tasuta variant olemas |
| Äpid / harness | Prime Agent (oma RLM harness), prime-rl, verifiers, nano-rlm, renderers |
| Huvitav omadus | mudel ja harness treenitud koos: püsiv Python kernel, tööriistad koodi kaudu, alamagendid, enda konteksti kokkusurumine |
| Staatus | elus, värske; sõltumatut mõõtmist ei ole |
| Silt | Fakt (tootja blogi ja HF kaart); benchmarkid tootja mõõtmised |

Allikad:
https://www.primeintellect.ai/blog/intellect-4
https://huggingface.co/PrimeIntellect/INTELLECT-4
https://openrouter.ai/prime-intellect/intellect-4

**Fakt:** rekursiivne tähendab siin käitumisvormi, mitte uut
arhitektuuri. Mudel kirjutab Pythonit püsivas kernelis, kutsub
tööriistu koodi seest, annab alamülesandeid alamagentidele ja
surub oma konteksti kokku, et töötada üle 1M tokeni piiri.
Kaart ütleb otse: Jinja chat template'i ei ole, prompt renderdatakse
oma renderers teegiga tokeni-ID-deks ja ajalugu uuesti ei
renderdata, vaid sillatakse järgmisesse vooru. Ise serveerimine
vajab vLLM nightly buildi, kolme oma parserit (tokenizer, reasoning,
tool-call) ja tensor-parallel 4 GPU peal; vLLM 0.37.0 lubatakse
tuge. Arvutusena: MXFP8 kaalud umbes 284 GB, nelja GPU peal umbes
71 GB kaardi kohta enne KV vahemälu — kohalik mudel see ei ole,
andmekeskuse mudel avatud kaaludega.

**Fakt:** sugupuu on neljas põlvkond ja iga põlvkond vahetas
baasi ja töö vormi. INTELLECT-1 (nov 2024) 10B hajustreening 14
sõlmel kolmel kontinendil, INTELLECT-2 (mai 2025) 32B hajus RL
QwQ-32B peal, INTELLECT-3 (nov 2025) 106B MoE 12B aktiivne
GLM-4.5-Air-Base peal ühes klastris, INTELLECT-4 nüüd
DeepSeek-V4-Flash-Base peal. Firma alustas hajutatud arvutuse
turuplatsina ja kollektiivse omandi plaaniga; 2026 vorm on
post-training platvorm. Mudel on platvormi näidis: sama
Model Factory müüakse klientidele.

## 2. Treening arvudes

Tootja arvud blogist ja kaardilt, loendusmeetod tootja oma:

| Mõõdik | Arv |
|---|---|
| SFT järjestusi | 5,2M, kõik majasiseselt genereeritud |
| RL ülesandeid | umbes 21 400 (tarkvara, terminal, ettevõtte teadmustöö, teadus) |
| RL samme | 1130, 9,5 päeva, 456 B200 GPU-d |
| Rolloute | üle 5M, üle 20 000 korraga lennus, tipul üle 60 000 microVM-i |
| Ühe rollouti pikkus | kuni 48 tundi, igaüks oma microVM-is |
| Reasoning tasemed | low / high / max ühe jooksuga treenitud |

Arvutusena: 456 GPU-d x 9,5 päeva = 4332 GPU-päeva ainult RL
faasis; üle 5M rollout'i 1130 sammu peale on üle 4400 rollout'i
sammu kohta. DeepSWE max tase tõusis RL jooksul 38,0 pealt 56,6
peale (viimase viie checkpointi keskmine) ja low tase lõpetas
algse max skoori kohal 33 protsenti vähemate tokenitega. See on
haruldane avalik RL kõver koos tokenikulu teljega; enamik
laboreid avaldab ainult lõpppunkti.

## 3. Benchmarkid: võit teadmuse, kaotus koodi tipus

Tootja tabel, 14 rida, 6 mudelit. INTELLECT-4 jookseb oma RLM
harnessis, rivaalid tootmisharnessides (GLM-5.3 Flash Claude
Code'is, DeepSeek-V4-Flash-0731 DeepSeek Harnessis, Inkling 2 ja
Beam 1.0 Pi sees), kõik kõrgeimal reasoning tasemel. Iga rea puhul
raporteerib tootja kõrgema kahest: autori avaldatud skoor või oma
mõõtmine. See reegel on ausalt kirjas ja teeb tabeli ülempiiride
tabeliks.

Loendus tabelist (meetod: ridade loendus tootja tabelis):

- INTELLECT-4 juhib üksi 6 rida 14-st ja jagab esikohta 1 real
  (PI-OfficeQA v2 76,3 viik Inkling 2 Smalliga).
- Oma baasi, DeepSeek-V4-Flash-0731 vastu võidab 13 rida 14-st;
  ainus kaotus Terminal-Bench 2.1, 81,0 vastu 82,7.
- Keskmine skoor 54,3 protsenti baasi 48,0 vastu (arvutusena
  +6,3 punkti), teadmustöö 62,0 vastu 56,6, kood 43,2 vastu 37,8.
- Suurimad vahed baasi vastu: APEX-Agents 64,3 vastu 55,3,
  AutomationBench 74,5 vastu 65,3, SWE-sweep 2,35 vastu 0,47
  (arvutusena 5,0 korda; mõõdik on leitud vigade arv, mitte
  protsent).
- Koodi tipus jääb alla: DeepSWE 58,0 Inkling 2 Small 72,1 ja
  GLM-5.3 Flash 63,7 vastu; GameDevBench 58,1 GLM 60,4 vastu.
- Kaks rida on tootja enda auditeeritud variandid (PI-AutomationBench,
  PI-OfficeQA v2) ja HLE-Diamond on ainult teksti osa.

**Fakt:** harness ei ole kontrollitud muutuja. Mudel treeniti
Prime Agenti jaoks ja mõõdeti Prime Agentis; rivaalid mõõdeti
teistes harnessides. Tabel mõõdab mudel+harness paari, mitte
kaale üksi. Paki 68 reegel kehtib: benchmarki versioon, kontrollija
versioon, scaffold, katsed, alamkomplekt — siin on scaffold
iga veeru puhul erinev ja see on kirjas, mis on parem kui vaikimine,
aga võrdlus ei eralda kaalude osa.

**Tõenäoline:** +6,3 punkti keskmist sama baasi peal on
post-trainingu ja harnessi ühine saak; kui suur osa tuleb
rekursioonist endast, näitaks sama mudel tavalises harnessis,
mida tootja ei avalda. SWE-sweep 5x vahe baasi vastu vihjab, et
pikk iseseisev otsimine on treenitud käitumine, mitte baasi omadus.

## 4. Tasuta hind: jäljed järgmise versiooni eest

**Fakt:** OpenRouteris on kaks kirjet: tasuline 0,10/0,40 USD
(vahemälu lugemine 0,01, üks pakkuja, Prime Intellect ise,
EL regiooni marsruutimist ei ole) ja tasuta variant. Teiseste
allikate järgi on tasuline ZDR (andmeid ei säilitata) ja tasuta
variant säilitab andmed mudeli parandamiseks; Prime Agentis on
kasutus tasuta ja jäljed aitavad treenida INTELLECT-4.1.
Arvutusena on tasuline hind Gemini Heliumi 1,50/7,50 vastu
sisendil 15 korda ja väljundil 18,75 korda odavam sama 1M
konteksti juures.

**Teooria:** see on Chai ja kaaslaseäppide andmemajanduse
ettevõttevorm: mudel on tasuta, sest kasutaja tööjälg on
treeningandmed, ja järgmine versioon on juba nimetatud enne,
kui jäljed kogutud. Erinevus: siin on tingimus avalikult kirjas
ja kaalud on MIT all väljas, nii et sama mudelit saab joosta
ilma jälgi andmata, kui on 4 GPU-d. Tasuta tee hind on andmed,
avatud tee hind on riistvara, tasuline tee hind on raha ja ZDR.
Kolm teed ühe mudeli juurde on registri väli: juurdepääsu teed
ja iga tee hind eri valuutas.

**Fakt:** eesti keelt kaardil ei nimetata, keelte nimekirja ei
ole, modaalsus ainult tekst. Baas DeepSeek-V4-Flash eesti number
puudub pakist 59 saadik avalikult; INTELLECT-4 eesti mõõtmine
oleks esimene selle baasi perekonna agentse post-trainingu peal.

## 5. Järjekorda

613. INTELLECT-4 eesti mõõtmine OpenRouteri kaudu: EstLLM 8 testi
ja eesti koodiülesannete komplekt pakist 69 Prime Agentis versus
tavalises harnessis, hind lahendatud ülesande kohta, tasuline ZDR
tee (pakist 177).
614. Rekursiooni osa eraldamine: sama mudel Prime Agentis ja Pi
sees samadel ülesannetel, alamagentide ja konteksti kokkusurumise
ablatsioon, tokenid ja seinakell (pakist 177).
615. Tasuta tee andmetingimuste register detsembri mudelitel:
millised tasuta variandid säilitavad jälgi, kuhu need lähevad ja
kas järgmine versioon on nimetatud; INTELLECT-4.1 ilmumine ja
jälgede osa treeningus (pakist 177).

Allikad lisaks:
https://huggingnews.com/ai/prime-intellect-releases-284b-parameter-intellect-4-open-weight-rlm-dba8ff4a
https://rss.bz/post/intellect-4-recursive-language-model-openrouter
https://en.wikipedia.org/wiki/Prime_Intellect
