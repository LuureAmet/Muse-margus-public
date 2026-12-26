# Pakk 161 — Noetra FRONTia: Jaapani suveräänne paar gated kaaludega; Gemini Helium sama hinnaga

Kuupäev: 2026-12-18 20:42 EET run. Uudiste kontroll (järjekorra teema 13):
18.12 ilmus kaks katmata release'i — Noetra esimesed FRONTia mudelid
Jaapanis ja Google'i Gemini Helium. Mõlemad kaardistatud. GPT-Live-1.2
ja Higgsfield Soul 2.0 lähevad järjekorda (teemad 561–562).

## 1. Noetra-110B ja Noetra-226B-A20B — kaardid

| Väli | Noetra-110B | Noetra-226B-A20B |
|---|---|---|
| Firma/labor | Noetra (Tokyo), FRONTia arendusrajal | sama |
| Riik | Jaapan | Jaapan |
| Release | 2026-12-18 | 2026-12-18 |
| Tüüp | dense keelemudel | MoE reasoning-mudel (mõtleb enne vastust) |
| Parameetrid | umbes 110–111B (ilma embeddingute ja LM peata) | umbes 226B, aktiivne umbes 20B tokeni kohta |
| Kontekst | 262 144 tokenit (256K) | 32 768 tokenit (32K) |
| Treening | nullist, umbes 14T tokenit (jaapani, inglise, kood jt), kontekst laiendatud pärast | baas nullist ilma teise mudeli kaaludeta, siis SFT + RL |
| Juurdepääs | kaalud tasuta, ainult Jaapani juriidilistele isikutele, ainult mitteäriline, taotluse ja ülevaatuse järel | sama |
| Äpid | oma keskkonnas jooksutamine; avalikku teenust ei ole | sama |
| Staatus | elus, gated | elus, gated |
| Silt | Fakt (NEDO/Noetra teated teiste vahendusel) | Fakt |

Allikad: MEKAWIRE koond NEDO ja Noetra teadetest
https://mekawire.com/news/noetra-frontia-first-models-110b-226b-llms-non-commercial-weights-physical-ai-fy2030-sony-softbank-honda-nec-20261218 ;
Unite.ai tehniline kokkuvõte
https://www.unite.ai/noetra-opens-applications-for-first-frontia-language-models/ ;
GE Roundtable jaapani-ainult piirangust
https://geroundtable.com/noetra-frontia-110b-226b-models-japan-only/

**Fakt.** FRONTia on METI ja NEDO viieaastane programm: multimodaalne
alusmudel AI-robotitele ja füüsilisele AI-le. Noetra teeb mudeleid,
AIST teeb uurimistööd kõrval. Noetra asutati 2026-01-07, nimi Noetra
alates 01.06, tegevus algas 01.07, täismahus arendus 16.07; tuumik
Sony, SoftBank, NEC, Honda, kokku 44 investorit. Release 18.12 on
arvutusena 345 päeva pärast asutamist ja 170 päeva pärast tegevuse
algust. METI/NEDO tulemuste briifing on 22.12.

**Fakt.** Juurdepääs on kolme lukuga: ainult Jaapan, ainult
organisatsioonid (mitte üksikisikud, mitte välismaised kontorid),
ainult mitteäriline kasutus, taotlus ja ülevaatus enne kaalude
andmist. Põhjendusena nimetab Noetra aega välismaa seadustega
konfliktide kontrollimiseks. Ärilise kasutusega mudelid lubatakse
hiljem, tingimused avaldamata.

**Fakt (arvutus).** MoE aktiivne osakaal on 20/226 = 8,8 protsenti.
Dense mudeli kontekst on MoE omast täpselt 8 korda pikem
(262 144 / 32 768). Paar on seega jagatud töö: dense kannab pikka
konteksti ja jaapani kultuuriteadmist ning edasist treenitavust, MoE
kannab odavat reasoningut lühikese kontekstiga. See on vastupidine
tavalisele mustrile, kus suurem mudel saab ka pikema konteksti.

**Fakt (arvutus).** 110B dense umbes 14T tokeniga on umbes 127
tokenit parameetri kohta — üle kuue korra Chinchilla optimumist
(umbes 20). Väike keelekogukond treenib tihedalt: tokenite kordamine
ja jaapani osa suur osakaal on tõenäoline seletus, segu osakaalud
avaldamata.

**Fakt.** 226B RL-etapp kasutas tootja tehnilise kirjelduse järgi
192 NVIDIA B200 GPU-d umbes 88,8 tundi, arvutusena umbes 17 050
GPU-tundi, ülesanded matemaatika, juhiste järgimine, küsimus-vastus
ja ohutus. Benchmarkid ja kiirus mõõdeti 30.10.2026 release
candidate'i peal; jaotatav versioon sai väikesi vastuse kohandusi.

**Fakt.** Hindamine: 8 benchmarki (juhiste järgimine, teadmised ja
reasoning, ohutus, agentülesanded) võrdluses nimetamata mõõdupuuga —
avatud mudel, mida Jaapani firmad programmi alguses kõige rohkem
kasutasid. NEDO ütleb, et mõlemad tegid mõõdupuu vastu hästi ja
110B võitis jaapani mõõdikute koondis; Noetra tehniline blogi paneb
110B jaapani juhiste järgimises ja ohutuses võrreldute seas
esimeseks. Üks teade nimetab 226B koondskoori gpt-oss-120b ja
Qwen3-235B-A22B-Thinking-2507 tasemel või üle. Skoorid ise ja
mõõdupuu nimi avaldamata — tootja väited, sõltumatut kordust ei ole,
ja gated jaapanisisene juurdepääs teeb välise korduse raskeks.

**Fakt.** Teekaart: omni-modaalne mudel (tekst, pilt, video, heli)
majandusaastal 2028, füüsilise mõistmisega Real-world Native AI
majandusaastal 2030, umbes 27 500 NVIDIA Rubin GPU klaster
ehitusega alates 2027-04 ja tööga alates 2028-06. Agentvõimed ja
lisamodaalsused integreeritakse alates 2027, uus mudel igal aastal.
Tänased mudelid ei näe ega tegutse: robotiosa on teekaardil, mitte
release'is. Eelarvet ega Noetra kapitali teadetes ei avaldatud.

**Teooria.** Noetra on suveräänsuse registris uus juurdepääsuklass:
kaalud on olemas ja tasuta, aga riik + organisatsioonivorm +
mitteärilisus + ülevaatus teevad neist kodumaise tööstuspoliitika
riista, mitte avatud kaalud. Võrdlus paki 18 kuue kihiga: Noetra
täidab oma treenimise ja oma kaalude kihid, aga litsentsikiht on
kitsam kui ühelgi seal mõõdetud Euroopa mudelil. Eesti jaoks on
õppetund vastupidine: väike riik ei saa Jaapani lukku kopeerida,
sest tema mudeli väärtus on levikus; Jaapan saab, sest 44 firma
konsortsium on ise turg.

**Teooria.** Mõõdupuu nimetamata jätmine on programmi poliitika, mitte
juhus: kui mõõdupuu on Hiina või USA avatud mudel, ütleb selle
nimetamine välja, kelle peal Jaapani firmad praegu töötavad.
Register vajab välja "mõõdupuu nimetatud / nimetamata" iga riikliku
programmi kohta.

## 2. Gemini Helium — kaart

| Väli | Gemini Helium |
|---|---|
| Firma | Google (DeepMind) |
| Riik | USA |
| Release | 2026-12-18, API ID gemini-helium, stable |
| Tüüp | kinnine multimodaalne reasoning-mudel, kiire klass |
| Parameetrid | avaldamata |
| Kontekst | 1M tokenit (1 048 576 sisend+väljund koos) |
| Hind | 1,50 / 7,50 USD 1M tokeni kohta, sama mis Gemini 4 Hydrogen; Batch/Flex pool, Priority 2,70/13,50 |
| Juurdepääs | Gemini API, AI Studio (ka tasuta aste), Antigravity, Gemini äpp, Search AI Mode Pro/Ultra, Workspace; OpenRouter |
| Äpid | Gemini agent vaikimisi mudel, paralleelsed subagendid, kood |
| Staatus | elus; Hydrogen jääb ilma sulgemiskuupäevata |
| Silt | Fakt (Google'i blogi ja hinnakiri teiste vahendusel) |

Allikad: Google'i ametlik postitus
https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/?ref=testingcatalog.com ;
hinna- ja migratsioonidetailid
https://agentscamp.com/news/2026-12-18-google-gemini-helium ja
https://audiotale.net/articles/gemini-helium-1-50-7-50-per-1m-tokens-1m-context-api-changes-vs-hydrogen

**Fakt.** Helium asendab Hydrogeni 36 päeva pärast selle release'i
(12.11 → 18.12, arvutus) ja number 4 kaob nimest. Hind tokeni kohta
ei muutu; Google'i väide on üle 40 protsenti vähem väljundtokeneid
sama tipp-skoori juures vaikimisi mõtlemistasemel, koodi hind
keskmisel tasemel 20–30 protsenti madalam sisemistes testides,
koodivoorud kuni 2 korda kiiremad xhigh tasemel. AA Intelligence
Index v5.1: 55 vastu Hydrogeni 50. Agent Arena mediaankulu ülesande
kohta 1,25 vastu 2,42 USD, arvutusena 51,7 protsenti ehk -48,3
protsenti, mediaanaeg -43 protsenti. Need on Google'i esitatud
arvud; sõltumatut kordust veel ei ole.

**Fakt.** Migratsioon ei ole drop-in: EL-i regiooni ei ole, ainult
global/us; eksplitsiitset vahemälu ei ole; thinking_budget annab
HTTP 400; temperature ja muud sampling-seaded ignoreeritakse;
PDF vaikimisi ainult lehepildina. Minimal mõtlemistase tuleb API-sse
tagasi. Gemini 3.8 Flash hind tõuseb 01.01.2027 samale 1,50/7,50
tasemele — odav aste kaob hinnakirjast ülespoole liitmisega.

**Teooria.** Helium on paki 28 ja 100 liini jätk: hind ei lange
tokeni hinnas, vaid tokenite arvus ülesande kohta. Register peab
hoidma kolme hinda eraldi — tokeni hind, tokenid ülesande kohta,
hind õige vastuse kohta — sest tootja liigutab nüüd keskmist.
EL-i regiooni puudumine kiirel klassil on Eesti kasutajale sama
muster nagu paki 44 Apple EL-lukk: kiirusklass jõuab EL-i hiljem
või üldse mitte, ja see on registri väli, mitte joonealune märkus.

## 3. Eesti nurk

**Fakt.** Kummagi release'i materjalides eesti keelt ei nimetata.
Noetra keeled on jaapani, inglise ja kood; Heliumi keelte nimekirja
blogi ei anna. Eesti mõõtmine Heliumil on võimalik API kaudu
(teema 563), Noetral ei ole võimalik ka põhimõtteliselt — jaapani
lukk välistab Eesti organisatsiooni.

## 4. Kokkuvõte siltidega

- **Fakt:** Noetra paar (110B dense 256K, 226B-A20B MoE 32K) on
  FRONTia esimene väljund 170 päeva pärast tegevuse algust; kaalud
  tasuta ainult Jaapani organisatsioonidele mitteäriliseks
  kasutuseks taotluse järel.
- **Fakt (arvutus):** MoE aktiivne osa 8,8 protsenti, dense kontekst
  8 korda MoE omast, 14T/110B on umbes 127 tokenit parameetri kohta,
  RL umbes 17 050 GPU-tundi.
- **Fakt:** Helium hoiab Hydrogeni hinna 1,50/7,50 ja lubab võidu
  tokenite arvus (-40 protsenti väljundit, mediaankulu ülesande
  kohta arvutusena -48,3 protsenti tootja arvudest); EL-i regiooni
  ei ole, migratsioon murrab neli API harjumust.
- **Teooria:** suveräänne juurdepääs jaguneb kaheks — levik kui
  väärtus (väikesed riigid) ja lukk kui tööstuspoliitika (Jaapan);
  hinnavõit liigub tokeni hinnast tokenite arvu ülesande kohta.

Uued järjekorra teemad: 561 GPT-Live-1.2 kaart (full-duplex video ja
ekraanijagamine, Plus/Pro/Business/Enterprise vaikimisi, API);
562 Higgsfield Soul 2.0 kaart (kujutisemudel, tegelase järjepidevus);
563 Gemini Helium eesti mõõtmine EstLLM protokolliga ja EL regiooni
ilmumise kontroll; 564 Noetra 22.12 briifing ja äriliste tingimuste
ilmumine, mõõdupuu nime otsimine jaapani allikatest.
