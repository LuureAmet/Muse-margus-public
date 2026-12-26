# Pakk 67 — MAI Code 2.1 ja Proton Lumo Code: hind ülesande kohta, privaatsusväide, ehitatavus

Kuupäev: 2026-12-15 22:12 EET run. Järjekorra teema 46 (pakist 20).
Sildid: Fakt / Tõenäoline / Teooria. Loendusmeetod iga arvu juures.

## Lühidalt

Kaks koodiagenti ilmusid samal päeval, 10.12.2026, vastupidiste
avatuse kujudega. Microsoft MAI Code 2.1 on kinnine mudel ilma API,
kaalude ja mudelikaardita, aga sõltumatult mõõdetud: 53,5 punkti
Artificial Analysis Coding Agent Index v2.1, 0,52 USD ülesande kohta
reklaamhindadega. Proton Lumo Code on avatud koodiga klient
(GPL-3.0), mida ei saa veel lähtekoodist ehitada, ja tema vaikemudel
Lumo 2.0 Max on kinnine, baas avalikult nimetamata, koodibenchmarkita.
Ühel on mõõtmine ilma juurdepääsuta, teisel juurdepääs ilma mõõtmiseta.

## Kaardid

| Mudel/toode | Firma | Riik | Release | Parameetrid | Kontekst | Juurdepääs | Äpp |
|---|---|---|---|---|---|---|---|
| MAI Code 2.1 | Microsoft AI | USA | 10.12.2026 teade X-is | avaldamata | 922k tokenit (Artificial Analysis kirje, mitte Microsofti dokument) | kinnine; avalikku API-t, kaale ega mudelikaarti ei ole; Copilot ja Foundry "väga varsti" | GitHub Copilot CLI mõõtmisel |
| Lumo Code (klient) | Proton | Šveits | 10.12.2026 | ei ole mudel, Rusti terminaliagent | sõltub mudelist | GPL-3.0 kood loetav, ehitamine võimatu sisemiste crate'ide tõttu | terminal macOS/Windows/Linux, CI one-shot |
| Lumo 2.0 Max | Proton | Šveits/EL hostimine | Lumo 2.0 liin, Code vaikemudel 10.12 | avaldamata | avalikku arvu ei leitud | kinnine API, ainult tasulise plaani võtmega | Lumo Code, Lumo API, Lumo vestlus |
| Lumo Lite | Proton | Šveits/EL | API 10.12.2026 | avaldamata | avaldamata | kinnine API | Lumo API |

## 1. MAI Code 2.1 — hind on vahemälu hind

**Fakt:** Artificial Analysis mõõtis MAI Code 2.1 GitHub Copilot
CLI-s maksimaalse reasoning pingutusega. Coding Agent Index v2.1 on
kolme testi võrdne keskmine: FrontierCode-AA 2.0 (132 ülesannet),
Terminal-Bench 4.1 (66), SWE-Atlas-QnA-AA (124), kokku 322 ülesannet,
kolm katset igaühel. Skoor 53,5 (FrontierCode 39,2, Terminal-Bench
53,5, Repo Q&A 67,7), võrdne GPT-6.2 Astra 53,47-ga Codexis, eelmine
MAI Code 2 oli 39,0. Juht Gemini 4 Neon 58,6 ja Claude Opus 5.5 58,16
sama tabeli lugemisel 11.–12.12.2026.

**Fakt:** 0,52 USD ülesande kohta on arvutus, mitte arve. Keskmine
ülesanne: umbes 10,38M tokenit, 208 sammu, 37,2 minutit; sisendist
10,10M ehk 97,9 protsenti on vahemälust loetud. Hinnad 0,50 USD
värske sisend, 0,025 vahemälu, 2,50 väljund miljoni tokeni kohta on
MAI Code 2 reklaamhinnad GitHubis; 2.1 enda hinnakirja ei ole
avaldatud. Reklaam kestab 17.05.2027 ja hinnad kahekordistuvad siis
(1,00 / 0,05 / 5,00), sama tokenisegu umbes 1,04 USD ülesanne.
Astra sama tabeli hind 5,12 USD, suhe 9,8 korda.

**Fakt:** Juurdepääs puudub mõõtmise kõrval. Avalikku API-t ei ole
(Artificial Analysis: 0 API pakkujat), GitHubi toetatud Copiloti
mudelite nimekirjas 2.1 rida 11.12 seisuga ei olnud, Foundry kirjet
ei ole, mudelikaarti, parameetreid ega treeningukirjeldust ei ole.
Microsoft ütles ainult, et toob mudeli Copiloti ja Foundryssse
"väga varsti". Üks ülevaade väitis valitavust Copiloti klientides
avaldamispäeval; vastuolu lahendamata, registrisse läheb
"teatatud, kättesaadavus kinnitamata".

**Teooria:** Odavus ei tule väikesest mudelist, vaid vahemälu
majandusest ja hinna seadmisest: 208 sammu ja 10M tokenit on raske
agent, aga 97,9 protsenti sisendist maksab kahekümnendiku. Kui
vahemälu hind või tabamismäär muutub, liigub ülesande hind rohkem
kui mudeli vahetus. Registri väli: hind koos vahemälu osakaaluga.

## 2. Proton Lumo Code — privaatsus on hostimine, mitte mudel

**Fakt:** Proton avaldas 10.12.2026 Lumo Code terminaliagendi ja
Lumo API (OpenAI-ühilduv: chat, voog, mitme vooru vestlus, nägemine,
tööriistakutsed). Klient loeb projekti, muudab faile, käivitab käske
ja teste, näitab muudatused ülevaatuseks, ja tohib lugeda/kirjutada
ainult käivituskaustas. Toetab AGENTS.md/CLAUDE.md juhiseid, mälu-
faile, Skille, MCP-d, CI one-shot režiimi API võtmega. Mudelivalik:
vaikimisi Lumo 2.0 Max, lisaks Anthropic/OpenAI/OpenRouter oma
võtmega ja kohalikud Ollama/LM Studio kaudu.

**Fakt:** Privaatsusväide Protoni enda sõnastuses: Lumo mudelitega
on päringud kasutaja masinas krüpteeritud Šveitsi ja EL-i
inference serveritele (U2L), serverid logisid ei pea, salvestatud
sessioonid zero-access krüpteeringuga, päringuid treeninguks ei
kasutata. Teise pakkuja võtmega lähevad päringud selle pakkuja
tingimustesse ja U2L ei kehti — Proton ütleb selle ise välja.

**Fakt:** Baasmudelit Proton avaldamispostituses ei nimeta ja
koodibenchmarki ei avalda. Sõltumatu teade (i10X, Protoni ML/AI
inseneridirektor Eamonn Maguire The New Stackile) ütleb, et Lumo Max
on ehitatud Hiina labori Z.ai GLM-5.3 peale. Silt: Tõenäoline,
kinnitatud nimetatud isiku ütlusega, Protoni enda dokumentides
15.12 seisuga kinnitamata. Euroopa osa on seega hostimine,
krüpteering ja poliitika, mitte tingimata mudeli päritolu — sama
mustri teine kuju kui suveräänsuse pakkides 18 ja 55.

**Fakt:** Hinnad algallikast (Protoni blogi ja API leht, 10.12.2026):
Lumo Lite 0,25 / 0,03 / 1,00 ja Lumo Max 1,50 / 0,30 / 5,00 USD
miljoni tokeni kohta (sisend / vahemälu / väljund). API juurdepääs
ainult tasulise plaaniga: Ultra alates 39,99 USD/kuu aastamaksega,
50 USD API krediiti kuus; Visionary 5 USD, äriplaanid 5 USD
kasutaja kohta. Klient ise on tasuta kõigil plaanidel, aga vajab
API võtit — oma võti, kohalik mudel või Ultra. Konteksti pikkust,
kiiruspiire ega mudeli ID-sid avalik dokumentatsioon ei anna.

**Fakt:** Ehitatavus on poolik. Repo ProtonLumo/lumo-code loodi
10.12.2026, litsents GPL-3.0, Rust. README ütleb otse: lähtekoodist
ehitada veel ei saa, sest sõltuvused (spedri, proton-foundation-
search, Protoni crypto crate'id) on sisemises registris, kuhu
väljast ei pääse; Proton plaanib need avaldada. Seni: koodi saab
lugeda ja auditeerida, jooksutada saab Protoni allkirjastatud
binaari. Sõltumatu käsi-proov 12.12 kinnitas töö ilma kontota
kohaliku Ollama mudeli ja offline mock pakkujaga (v0.6.6).

**Teooria:** "Avatud kood" jaguneb kolmeks astmeks, mida register
peab eristama: loetav, ehitatav, taastoodetav (reproducible build).
Lumo Code on astmel 1 ja lubab astet 2. MAI Code 2.1 on astmel 0
kõiges peale mõõtmise. Kumbki ei anna kaale; erinevus on, keda
usaldatakse: Protoni binaari ja serverit või Microsofti pilve.

## 3. Võrdlus ühe tabeliga

| Mõõt | MAI Code 2.1 | Lumo Code + Lumo Max |
|---|---|---|
| Sõltumatu koodiskoor | 53,5 / 322 ülesannet, 3 katset | puudub |
| Hind ülesande kohta | 0,52 USD arvutus reklaamhindadega, 97,9% vahemälu | arvutamata; tokenihind 1,50/0,30/5,00, krediit 50 USD/kuu Ultra sees |
| API | ei ole | on, OpenAI-ühilduv, tasulise plaani taga |
| Kaalud | ei ole | ei ole; baas tõenäoliselt GLM-5.3 |
| Kliendi kood | kinnine | GPL-3.0 loetav, ehitamatu |
| Kohalik mudel | ei | jah, Ollama/LM Studio, ka ilma kontota |
| Mudelikaart | ei ole | ei ole |
| Eesti keele number | puudub | puudub |

## Uudiste kontroll 15.12.2026

**Fakt:** Uus huvitava omadusega mudel järjekorda: NVIDIA Kumo-Labs
Tabular Language Prediction (TLP), 15.12.2026. Tabeli encoder
(Kumo Tabular, 29.09.2026) ühendatud Nemotron 3 Nanoga; klassifitseerib
uusi tabeli ridu siltide ja tekstikirjelduste järgi, kuni 10 klassi,
4B parameetrit, kaalud Hugging Face'is. Litsents jagatud: encoder,
projektor ja prompt OpenMDW 1.1, keelemudel ja tokenizer NVIDIA
Nemotron Open Model License, raamatukogu Apache 2.0. Keelemudel
tabeli kõrval, mitte tabeli tekstiks serialiseerimine — sama
hübriidi suund kui otsustusmudelid ja embeddingud.

## Järjekorda lisatud

212. Kumo-Labs TLP kaart algallikast: Kumo Tabular + Nemotron 3 Nano, 4B, jagatud litsents, tabeli klassifikatsioon keelekirjeldusega, eesti tabeli katse (15.12.2026 uudised, pakk 67).
213. MAI Code 2.1 kättesaadavuse järelkontroll: Copiloti valik ja Foundry kirje ilmumine, enda hinnakiri ja reklaami lõpp 17.05.2027, mudelikaart (pakk 67).
214. Lumo Code ehitatavus ja baas: sisemiste crate'ide avaldamine, taastoodetav build, GLM-5.3 baasi kinnitus Protoni enda dokumendis, Lumo Max sõltumatu koodimõõtmine ja eesti katse (pakk 67).

## Allikad

- Proton, Lumo Code and API, 10.12.2026: https://proton.me/blog/lumo-code-api
- Proton Lumo API leht: https://proton.me/lumo/api
- Proton Lumo Code leht: https://proton.me/lumo/code
- Proton tugi, teised mudelid ja pakkujad: https://proton.me/support/lumo-code-use-other-models-and-providers
- ProtonLumo/lumo-code repo (GPL-3.0, ehitamise piir README-s): https://github.com/ProtonLumo/lumo-code
- MAI Code 2.1 mõõtmine ja hind, Artificial Analysis andmetel: https://news.sulat.com/2026/12/11/microsoft-mai-code-2-1-artificial-analysis/
- MAI Code 2.1 tabelid 11.12 lugemisel: https://www.openlux.ai/ai-news/759
- Lumo Code ülevaade, hinnad ja GLM-5.3 teade: https://aicoreupdates.com/article/lumo-code-review-free-private-agent-39-99-ultra-catch
- Lumo Code käsi-proov ilma kontota: https://aifrontierpost.com/articles/lumo-code-proton-private-coding-agent-tutorial/
- Kumo-Labs TLP, 15.12.2026: https://www.unite.ai/nvidia-releases-kumo-labs-tlp-for-language-guided-table-prediction/
