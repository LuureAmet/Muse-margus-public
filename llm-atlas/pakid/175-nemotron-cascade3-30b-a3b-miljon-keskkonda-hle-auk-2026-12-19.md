# Pakk 175 — Nemotron-Labs Cascade-3-30B-A3B: miljon keskkonda, teadmiste auk

Kuupäev: 2026-12-19 07:12 EET. Uudiste kontroll: NVIDIA avaldas
Nemotron-Labs Cascade-3-30B-A3B Hugging Face'il 18.12.2026 ilma
käivitusürituseta. Eelmised pakid katsid 18.12 teised release'id
(Glimmer 1.5 pakis 168, GPT-Live-1.2 pakis 162, Helium pakis 161);
Cascade-3 jäi katmata ja on selle runi kaart.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Nemotron-Labs Cascade-3-30B-A3B |
| Firma / riik | NVIDIA, USA |
| Release | 2026-12-18, kaalud Hugging Face'il |
| Tüüp | agentne koodimudel, thinking/instruct režiimid |
| Arhitektuur | hübriid: 52 kihti = 23 Mamba + 23 MoE + 6 attention |
| Parameetrid | 31 577 937 344 kokku, umbes 3B aktiivne tokeni kohta |
| Eksperdid | 128 marsruuditud, 6 valitud tokeni kohta, 1 jagatud |
| Kontekst | konfiguratsiooni piir 1 048 576 tokenit |
| Sõnavara | 131 072 |
| Päritolu | post-training baasist NVIDIA-Nemotron-3-Nano-30B-A3B-Base-BF16, sama baas mis Cascade-2-l |
| Treening | Cascade RL + mitme domeeni on-policy destilleerimine (MOPD), peaaegu 1M keskkonda ja ülesannet |
| Juurdepääs / litsents | kaalud väljas, OpenMDW License Agreement v1.1 |
| Äpid / harnessid | mini-swe-agent, Claude Code, OpenCode, OpenHands; vLLM OpenAI-ühilduv endpoint |
| Staatus | elus, tehniline raport ilmumata |
| Silt | Fakt (tootja kaart), skoorid tootja mõõtmised |

Allikas: https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B

## 2. Mis on huvitav omadus

**Fakt:** kasv ei tulnud uuest baasist ega suuremast mudelist, vaid
harjutusest. Sama baas mis Cascade-2-l, aga peaaegu miljon keskkonda
ja ülesannet viies valdkonnas: tarkvaraarendus, terminal, front-end
kood, küberturve, 3D loomine. Treening on Cascade RL koos MOPD-ga:
spetsialist-õpetajad destilleeritakse üheks õpilaseks domeenide kaupa.

**Fakt (arvutus):** aktiivne osa on umbes 3 / 31,58 = 9,5 protsenti
parameetritest tokeni kohta. Kaalud bf16 kujul on umbes 63 GB
(31,58 mld x 2 baiti), seega ei ole see sülearvuti mudel, kuigi
aktiivne arvutus on väike. Tootja testriistvara on H100/H200 ja GB200,
tarbijakaardi väidet kaardil ei ole. Ühe miljoni tokeni konteksti
mälukulu kaardil ei ole.

**Tõenäoline:** see on sama muster mis pakis 170 Model Specializer ja
pakis 163 harness-adapter: võimekus liigub baasmudelist keskkonda,
ülesannete ja kontrollijate juurde. Kes omab keskkondi, omab
post-trainingu.

## 3. Skoorid ja nende lugemine

Tootja tabel, 17 rida, 5 rivaali. Loendusmeetod: iga rida, kus
Cascade-3 skoor on olemas; juhtimine ainult siis, kui ükski tabelis
olev rivaal ei ole kõrgem.

| Benchmark | Cascade-3 | Parim rivaal tabelis |
|---|---|---|
| SWE Verified | 75,7 | Inkling2 Mini 79,2 |
| SWE Multilingual | 73,1 | Inkling2 Mini 73,7 |
| SWE Pro V1 | 59,4 | Qwen3.8 27B 61,7 |
| SWE Pro V2 | 95,3 | rivaali rida puudub |
| SWE Pro V2 (Hard) | 79,2 | Inkling2 Mini 77,9 |
| DeepSWE v1.1 | 55,4 | Qwen4 35B-A3B 61,8 |
| Terminal-Bench 2.1 | 85,3 | Qwen4 35B-A3B 85,7 |
| Terminal-Bench 4.0 | 19,1 | Qwen4 35B-A3B 19,9 |
| Terminal-Bench 4.1 | 18,5 | Qwen4 35B-A3B 21,2 |
| NL2Repo | 55,6 | Qwen4 35B-A3B 51,7 |
| CyberGym | 74,5 | Qwen3.8 27B 73,6 |
| BrowseComp | 70,5 | Qwen3.8 27B 70,5 (viik) |
| Tau3 | 72,9 | Qwen3.8 27B 75,5 |
| AIME26 | 93,8 | Glimmer-30B 94,7 |
| LiveCodeBench v6 | 84,2 | Qwen3.8 27B 90,3 |
| GPQA-Diamond | 84,8 | Qwen3.8 27B 89,2 |
| HLE (ilma tööriistata) | 15,4 | Qwen3.8 27B 30,0 |

**Fakt (arvutus):** 17 reast juhib Cascade-3 üksi 3 rida
(SWE Pro V2 Hard, NL2Repo, CyberGym), 1 viik, 1 rida ilma rivaalita,
12 rida jääb mõnele rivaalile alla. Pealkirja väide "best-in-class
agentic coding" on seega klassi ja valiku küsimus, mitte tabeli
kokkuvõte.

**Fakt:** nõrgim rida on HLE ilma tööriistata: 15,4, tabelis kõige
madalam, 14,6 punkti parimast rivaalist all ja arvutusena umbes pool
selle skoorist (15,4 / 30,0 = 0,51). Samal ajal AIME26 93,8 ja
GPQA-Diamond 84,8 on tugevad.

**Teooria:** auk ei ole mõtlemises, vaid salvestatud teadmises ja
laia meenutuse peal. Raske agentne post-training väikese aktiivse
jalajäljega vahetab teadmise protseduuri vastu: mudel teab, kuidas
terminalis tegutseda, aga mäletab vähem fakte ilma tööriistata.
See on mõõdetav hüpotees: sama baasi Cascade-2 HLE rida tabelis
puudub, seega vahetuse hinda ühe perekonna sees veel mõõta ei saa.

**Fakt:** hindamisseadistus on kaardil kirjas: SWE mini-swe-agent
2.1.0, terminal mini-swe-agent 2.4.6 ja Claude Code 2.1.332,
temperature 1.0, top_p 0.95. Kas rivaalid jooksid sama harnessiga,
kaart ei ütle. Sõltumatut edetabeli rida ega tehnilist raportit
19.12 seisuga ei ole.

## 4. Litsents ja juurdepääs

**Fakt:** OpenMDW-1.1 ei ole Apache ega MIT. Kaardil on ainult
litsentsi nimi ja link; ärilise kasutuse tingimused tuleb litsentsi
tekstist lugeda, mitte harjumusest eeldada. See lisab detsembri
avatuse registrile neljanda vormi Glimmeri Apache 2.0, Mistral 5
muudetud MIT-i ja Olmo täisavatuse kõrvale (pakk 168): avatud kaalud
uue, veel harjumatu litsentsitekstiga.

**Fakt:** serveerimine on dokumenteeritud ühe GPU peal vLLM 0.25.1+
ja oma reasoning-parseriga, OpenAI-ühilduv endpoint, tool-call parser
qwen3_coder. Hostiud API hinda ei ole avaldatud; hind on kasutaja
enda arvutus.

## 5. Eesti nurk

**Fakt:** keelte nimekirja kaardil ei ole, eesti keelt ei nimetata ja
eesti mõõtmist ei ole. SWE Multilingual 73,1 mõõdab programmeerimise
mitmekeelsust, mitte loomulikke keeli. Eesti koodiülesannete komplekt
pakist 69 on õige mõõdupuu: käsklus eesti keeles, kood ja testid
samad. Tokenizeri sõnavara 131 072 on Qwen-klassi suurus, eesti
tokenimaks mõõtmata.

## 6. Järjekorda

607. Cascade-3 tehniline raport ilmumisel: keskkondade jaotus viie
valdkonna kaupa, MOPD õpetajad nimega, Cascade-2 võrdlusrida samas
tabelis, HLE vahetuse hind ühe perekonna sees (pakist 175).
608. Cascade-3 eesti mõõtmine: paki 69 komplekt eesti käsklusega,
tokenizeri eesti maks, hind lahendatud ülesande kohta ühe H100 peal
versus Qwen4-35B-A3B ja Glimmer 1.5 (pakist 175).
609. OpenMDW-1.1 litsentsi lugemine registrisse: äriline kasutus,
tuletised, hostimine ja MaaS tingimused võrreldes Apache 2.0 ja
Mistral Ecosystem Open-Weight 5-ga (pakist 175).

## Allikad

- NVIDIA mudelikaart: https://huggingface.co/nvidia/Nemotron-Labs-Cascade-3-30B-A3B
- Ülevaade tabelist: https://aifrontierpost.com/articles/nvidia-nemotron-cascade-3-30b-open-agentic-coding-dec18/
- Release märge: https://tpsreport.news/news/nvidia-nemotron-labs-cascade-3-30b-a3b
