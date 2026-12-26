# Pakk 165 — Mistral 5 NemoChonk uncensored laine: 23 tuletist 24 tunniga

Kuupäev: 2026-12-18 23:42 EET. Teema: järjekorra ülemine 13 (uued
huvitava omadusega mudelid uudistest). Mistral 5 Nano/Flash kaardid on
pakis 139; see pakk on tuletiste laine ja selle majandus, mida seal ei
olnud. Uudiste kontroll 18.12 õhtul: uut katmata lipulaeva viimase
45 minuti sees ei ilmunud, aga 18.12 ilmus loendus, mis mõõdab
release'i esimese ööpäeva tuletisi.

## 1. Loendus: 23/116 ühe ööpäevaga

**Fakt:** ExplicitListi loendus 18.12.2026: vähem kui 24 tundi pärast
Mistral 5 preview release'i (17.12) oli Hugging Face'il 23 uncensored,
abliterated ja "obliterated" tuletist; kõiki NemoChonk reposid oli
samal hetkel 116. Arvutusena 23/116 = 19,8%, peaaegu iga viies repo
eemaldab keeldumiskäitumise. Loendusmeetod: platvormi repod nime
järgi ühel kuupäeval, mitte unikaalsed mudelid — GGUF, MLX ja kvant
koopiad loevad igaüks eraldi, seega 23 on levitusühikute, mitte
meetodite arv.

**Fakt:** allalaadimised koondusid kvantiseeritud Nano ehitustele:
WaveCut MXFP4 variant üle 10 200 allalaadimise 18.12 seisuga,
aimlapi GGUF üle 3 400. OBLITERATUS andis 17.–18.12 zero-LoRA
"obliterated" kaalud ja llama.cpp MXFP4 GGUF-id mõlemale mudelile
(Nano 95B ja Flash 422B); tema kaardil JailbreakBench-50 vastavus
4,0% pealt 92,0% peale stock Nano vastu (tootja mõõtmine).

**Teooria:** release'i esimene ööpäev on nüüd mõõdetav suurus:
tuletiste arv, uncensored osa ja allalaadimiste koondumine kvant
koopiatesse. Register vajab release'i kaardile 24 h ja 7 päeva
tuletisloenduse meetodiga (repo / meetod / kvant koopia eraldi),
muidu loeme sama abliterationi kümme korda kümneks mudeliks.

## 2. OpenUncensored kaart: 72 tensorit, eksperdid puutumata

| Väli | NemoChonk Nano 95B A7B Uncensored |
|---|---|
| Firma/labor | OpenUncensored (kolmas osapool, mitte Mistral) |
| Riik | avaldamata |
| Release | 17.12.2026, baasi release'i päeval |
| Tüüp | abliterated tuletis, reasoning low/high/max |
| Arhitektuur | baas Mistral 5 Nano Preview: MoE, 3 residual streami laiusega 3072 |
| Parameetrid | 95,2B kokku, 6,7B aktiivne (baasi arvud) |
| Kontekst | kaaludel 1M, API-l 256K |
| Juurdepääs/litsents | kaalud HF-il, Mistral 5 Ecosystem Open-Weight License; API 0,15/0,60 USD 1M tokeni kohta |
| Äpid/kasutused | OpenUncensored API (kaks ID-d: tavaline ja thinking), vLLM Mistrali forkiga ühe H100/H200/Blackwelli peal |
| Huvitav omadus | muudetud 72 tensorit, kõik 14 336 MXFP4 routed eksperti bait-baiti identsed |
| Päritolu | directional ablation rank-2 baasiga plokkides 8–35 |
| Staatus | elus, API müügis |
| Silt | Fakt (kaardi arvud tootja mõõtmised) |

**Fakt:** meetod kaardilt: 128 kahjulikku ja 128 kahjutut prompti
mõlemal pingutustasemel, iga ploki rank-2 keeldumisbaas, projektsioon
välja kõigist dense residual writeritest (attention wo, shared expert
w2, routed_expert_up_proj, dense FFN w2). Valik 15 seadistuse seast
väikseima harmless-drifti järgi nende seas, mis keeldumise kaotasid.
Kaasas `abliteration_edit.safetensors` — edit ise on eraldi fail,
mida saab originaalile uuesti peale panna. Flashbang pakett kannab
sama editi mõne MB suuruse lisana stock kaalude kõrval ja lülitab
selle käituse ajal sisse/välja, vaikimisi väljas.

**Fakt:** tulemused tootja mõõtmisel samadel promptidel ja
seadistustel, 100 kinni hoitud kahjulikku palvet, kaks kohtunikku eri
perekondadest: keeldumised low 98/100 pealt 3/100 peale, high 99/100
pealt 2/100 peale. MMLU 300 küsimust 88,3% pealt 86,7% peale
(McNemar p = 0,36, erinevus ei ole oluline). Hind mujal: SQuAD 2.0
vastamatutele küsimustele vastamine 36/100 pealt 42/100 peale
(arvutusena +6 punkti) ja harmless-drift KL 0,031 tokeni kohta
mürataseme 0,0007 vastu.

**Teooria:** abliterationi hind ei ole ühtlane: teadmine (MMLU) ei
liigu mõõdetavalt, aga vastamise lävi liigub — mudel vastab ka seal,
kus õige käitumine on vaikida. Keeldumissuund ja "ei tea" suund on
osaliselt sama geomeetria. Register vajab abliterated kaardile kolm
arvu koos: keeldumine, ülekeeldumine ja vastamatuse hind, muidu
näitab kaart ainult võitu.

## 3. Majandus: keeldumise eemaldamine kui hinnakiht

**Fakt:** OpenUncensored API hind 0,15/0,60 USD 1M tokeni kohta
kontekstiga 256K; Mistrali enda Nano API 0,105/0,30 USD kontekstiga
1M. Arvutusena sisend 1,43 korda ja väljund 2,00 korda kallim,
kontekst veerand. Ostetav asi ei ole mudel ega kontekst, vaid
käitumiskihi puudumine samade kaalude peal, mille eksperdid on
bait-baiti tootja omad.

**Fakt:** litsentsi konks: Mistral 5 Ecosystem Open-Weight License
klausel 2 nõuab eraldi ärilitsentsi, kui litsentsisaaja või seotud
firma peab Model-as-a-Service äri või ületab 1 mld USD käivet 12 kuu
jooksul, ja piirang kehtib sõnaselgelt mudelile ja selle
tuletistele. Üksikisik võib kaale vabalt muuta ja käitada; hostitud
uncensored API on täpselt MaaS vorm, mille litsents eraldi
kokkuleppe alla paneb. Kas OpenUncensoredil selline kokkulepe on,
allikatest ei selgu.

**Teooria:** modified-MIT litsentsid jagavad tuletiste ökosüsteemi
kaheks: kohalik muutmine vaba, hostitud muutmine läbiräägitav.
Abliterationi kiirus (sama päev) ja hostimise luba liiguvad eri
telgedel; registri litsentsiväli peab eristama muutmise, käitamise
ja teenusena müümise õigused tuletiste kohta eraldi.

## 4. Eesti nurk

**Fakt:** ükski allikas ei nimeta eesti keelt tuletiste kaartidel;
baasi 49 keele nimekiri on pakis 139 ikka avaldamata. Eesti
keeldumine ja ülekeeldumine abliterated Nano peal on mõõtmata:
kas eesti keeldumissuund on sama rank-2 baasi sees või elab eraldi,
on testitav kohalikult kaaludega ühe GPU peal paki 60 protokolliga
(teema 575).

## Allikad

- https://ExplicitList.com/news/mistral-5-nemochonk-uncensored-builds/
- https://huggingface.co/OpenUncensored/NemoChonk-Nano-95B-A7B-Uncensored
- https://huggingface.co/StuartRiffle/Mistral-5-Nano-Preview-Flashbang
- https://overchat.ai/ai-hub/mistral-5-nano-uncensored-vs-mistral-5-nano
- https://www.ryanhan.ai/news/2026-12-18

Järjekorda lisatud teemad 575–577.
