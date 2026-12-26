# Pakk 284 — Velvet2-12B ja BgGPT 4: suveräänsuse kaks teed samal nädalal

Kuupäev: 2026-12-22 16:12 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid viimase aja uudistest). Sildid: Fakt / Tõenäoline / Teooria.

Kaks Euroopa suveräänsusmudelit ühe päeva vahega, vastupidise retseptiga.
Itaalia Almawave Labs teatas 22.12 Velvet2-12B-A2.7B: nullist treenitud
MoE, 24 EL keelt, aga kaalude link andis teate päeval 404. Bulgaaria
INSAIT andis 21.12 välja BgGPT 4: kaks välisbaasi peale ehitatud mudelit,
kaalud kohe väljas, bulgaaria keeles mõtlev reasoning ja samal päeval
ilmunud keeldumise-eemaldusega tuletis. Üks müüb päritolu, teine
kättesaadavust. Mõlemad Apache 2.0.

## 1. Velvet2-12B-A2.7B (Almawave Labs, Itaalia, teade 22.12.2026)

**Fakt:** Almawave Labs (Almaviva grupp; ettevõte ise loodi
09.09.2026 Almawave'ist eraldamisega) esitles 22.12 Velvet2 perekonda:
Velvet2-12B-A2.7B ja kolm Velvet2-3B spetsialisti (Text, Vision, Speech).
12B on sparse MoE Transformer: 30 kihti, 12,6B parameetrit kokku,
umbes 2,7B aktiivne tokeni kohta (arvutusena 21,4 protsenti), igas MoE
kihis 64 eksperti, 8 aktiivset tokeni kohta. Sõnavara umbes 148 000
tokenit, kontekst 131 000 tokenit, kaks režiimi (otsene vastus ja
thinking). Keelteks kõik 24 EL ametlikku keelt, seega ka eesti keel
nimekirjas sees. Roll: planeerija ja koordinaator, kes orkestreerib
3B spetsialiste kuues keeles (it/en/fr/de/es/pt — eesti keel
spetsialistides puudub).

**Fakt:** treening nullist Itaalia Leonardo superarvutil (CINECA).
Tokenite arv lahkneb tootja enda pindadel: pressiteade ütleb 12B kohta
8 triljonit, tooteleht umbes 7 triljonit (vahe arvutusena 1 triljon
ehk 12,5 protsenti pressiteate arvust); perekonna vahemik 5 kuni üle
8 triljoni, post-training umbes 2,7 miljonit juhisnäidet SFT + RL.
Litsents teates Apache 2.0, jaotus Hugging Face'is.

**Fakt:** kaalud teate päeval ei olnud kättesaadavad. Metroflicki
kontroll 22.12 kell 13:37 UTC: Almawave'i HF nimekirjas 12B mudelit ei
olnud ja tootelehe link andis 404. Kolm 3B spetsialisti, mis teates
esitati sama väljalaske osana, olid HF-i üles laetud juba
14.–23.10.2026. Tooteleht ei anna 12B allalaadimisele eraldi kuupäeva.
See on paki 51 kaalulubaduste muster Euroopa suveräänsusvormis:
teade ja litsents enne artefakti.

**Fakt:** kiirusväide vastu tootja enda graafikut. CEO Valeria Sandei
nimetas Velvet2-12B oma kategooria kiireimaks; Almawave'i enda graafik
paneb selle 335 tokenit/s, EngGPT2-16B 421,8 ja Villanova2-15B 377,1
taha (4x H100, üks kasutaja, Velveti kiirusfunktsioon välja lülitatud).
Gemma 4 12B vastu on tootja graafikul 2x kiirem, aga juhise järgimises
nõrgem: 82,7 versus 91,7. Sõltumatut skoori ei ole; eesti keele
number puudub, kuigi keel on 24 seas.

Sugupuu: Velvet 2B/14B (jaanuar–veebruar 2025, 2 ja 6 keelt,
Apache 2.0, Leonardo), Velvet 25B (24 EL keelt, 128K kontekst),
Velvet2-3B kolmik (oktoober 2026, 6 keelt, umbes 5 triljonit tokenit).
Velvet2-12B on esimene MoE perekonnas ja esimene, mille roll on
teiste mudelite juhtimine, mitte ise vastamine.

## 2. BgGPT 4 (INSAIT, Bulgaaria, väljalase 21.12.2026)

**Fakt:** INSAIT (Sofia Ülikool) andis 21.12 välja BgGPT neljanda
põlvkonna, esimene põlvkond 15.01.2024. Kaks mudelit välisbaaside peal:
BgGPT-4-Q3.8-27B (Qwen3.8-27B baas) ja BgGPT-4-G4-31B (Gemma 4 31B
baas), mõlemad Apache 2.0, kaalud HF-il samal päeval BF16 ja GGUF
vormis, lisaks INSAITi enda API. Kontekst 262 144 tokenit baasi järgi,
tööriistakutsed ja pildisisend baasilt. GGUF failid 11,8–18,8 GB;
Qwen variandi Q4_K_M 16,36 GB, KL divergents bulgaaria keeles 0,0154
ja inglise keeles 0,0184 (35 190 tokenit keele kohta, kontekst 512,
tootja mõõtmine). 16 GB tarbijakaardist piisab kvantiseeritud
versioonidele tootja sõnul.

**Fakt:** huvitav omadus on mõtlemiskeel. Thinking on vaikimisi väljas,
sisse lülitatuna mõtleb mudel bulgaariakeelsele promptile enamasti
bulgaaria keeles, mitte inglise keeles. See on paki 40 mõtlemiskeele
küsimuse tootmisvastus väikese keele jaoks: reasoning treenitud emakeelde,
mitte tõlgitud. Eesti keele kohta sellist mudelit registris ei ole;
EstLLM thinking-keel on mõõtmata (järjekorra teema 129).

**Fakt:** skoorid on tootja enda komplektil. INSAITi Bulgaaria
ülesannete komplektil (seadus, ajalugu, kultuur, kooli- ja
ülikoolieksamid) Qwen variant 69,3, DeepSeek V4.1 Flash 65,4,
Kimi K3.1 Pro 64,1, Mistral 5 Flash 63,3, Gemma variant 62,7;
kokku 17 avatud mudelit. Rivaalid on tootja sõnul 10–100x suuremad.
Komplekti koostas ja jooksu tegi INSAIT ise; sõltumatut kordust ei ole.
Varasemaid BgGPT mudeleid on kokku alla laetud üle 450 000 korra
(tootja arv, meetod avaldamata).

**Fakt:** kiirus tuleb sobitatud drafterist. BgGPT-4-G4-31B-assistant
(469,5M, Gemma 4 assistendi arhitektuur, kaalud BgGPT-le sobitatud)
võtab bulgaaria keeles vastu umbes 2x rohkem mustandtokeneid kui
Google'i drafter (2,7–3,1 versus 1,3–1,6 sammu kohta) ja annab
3,1–3,2x kiiruse ilma drafterita vastu, inglise keeles 3,5–3,6x
(vLLM, TRITON_ATTN, üks päring, 5 mustandit, tootja mõõtmine).
Kaardil on ka hoiatus: vale attention-backend ei ebaõnnestu ega hoiata,
ainult mustandi vastuvõtt kukub — vaikne seadistusviga registri
motooriversiooni välja kõrvale (järjekorra teema 909).

**Fakt:** tuletis ilmus samal päeval. LogRegAI avaldas 21.12
BgGPT-4-Q3.8-27B keeldumise-eemaldusega GGUF-i (OBLITERATUS stiilis
suuna eemaldus, 23 paaris prompti): algne keeldus 8/8 testpromptist,
muudetud 0/8 esimese 80 tokeni sees, kontrollküsimused 8/8 mõlemal.
Väike valim, aga ajastus on fakt: avatud Apache kaalude keeldumiskiht
on eemaldatav väljalaskepäeval kolmanda osapoole poolt. See ühendab
pakid 71 ja 110 suveräänsusmudeliga: riiklik mudel ja selle
abliterated tuletis elavad samas registris samast päevast.

## 3. Kaardid

| Mudel | Firma/labor | Riik | Release | Parameetrid | Kontekst | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|---|
| Velvet2-12B-A2.7B | Almawave Labs (Almaviva) | Itaalia | teade 22.12.2026, kaalud 404 kontrollil 13:37 UTC | 12,6B / 2,7B aktiivne MoE | 131k | Apache 2.0 teates, artefakt puudu | agentide koordinaator, AIWave platvorm |
| Velvet2-3B Text/Vision/Speech | Almawave Labs | Itaalia | HF 14.–23.10.2026, teates 22.12 | 3B x3 | 32k (Text) | Apache 2.0, kaalud väljas | spetsialistid 6 keeles |
| BgGPT-4-Q3.8-27B | INSAIT (Sofia Ülikool) | Bulgaaria | 21.12.2026 | 27B (Qwen3.8 baas) | 262k | Apache 2.0, BF16+GGUF+API | bulgaaria chat, agent, ettevõtted ja institutsioonid |
| BgGPT-4-G4-31B | INSAIT | Bulgaaria | 21.12.2026 | 31B (Gemma 4 baas) + 469,5M drafter | 262k | Apache 2.0, BF16+GGUF+API | sama, sobitatud drafteriga |

Eesti keel: Velvet2-12B 24 EL keele seas nimekirjas sees, number
puudub; Velvet2-3B ja BgGPT 4 eesti keelt ei nimeta. Loendus: 2 katmata
perekonda, mudeleid 4 + 1 drafter + 1 tuletis, kaalud täna kasutatavad
3/4 (Velvet2-12B puudu), API 2/4 (BgGPT mõlemad INSAITi kaudu),
sõltumatu skoor 0/4, eesti number 0/4.

## 4. Teooria

**Teooria:** suveräänsus jaguneb kaheks tõendiks, mis ei käi koos.
Velvet tõendab päritolu (nullist, riiklik superarvuti, 24 keelt) aga
mitte kättesaadavust (404, tokenite arv lahkneb, kiirusväide vastu oma
graafikut). BgGPT tõendab kättesaadavust (kaalud, GGUF, API, drafter,
kvantide KL arvud) aga baas on imporditud kahest välisfirmast ja
skoor on enda komplektil. Register vajab suveräänsuse kihid iga mudeli
juurde eraldi: baasi omanik, treeningu koht, andmete päritolu,
jaotuskanal, mõtlemiskeel — nagu Bodhani puhul pakis 281, kus neli
välisbaasi kandsid suveräänset hostimist. Eesti peegel: EstLLM on
BgGPT tee (välisbaas, emakeele kohandus) ilma bulgaaria mõtlemiskeele
tõendita; TildeOpen ja EuroLLM on Velveti tee (oma treening, 24+ keelt)
ilma eesti instructi ja numbrita. Kumbki tee ei ole teise vastu
mõõdetud ühe protokolliga.

**Tõenäoline:** Velvet2-12B kaalud ilmuvad HF-i lähiajal ja 404 oli
järjestuse, mitte otsuse viga — 3B kolmik oli juba oktoobris väljas ja
litsents on nimetatud. Kuni artefaktita on see kaalulubadus, mitte
release, ja registrisse läheb teate kuupäev eraldi kaalude kuupäevast.

Uudiste kontroll: AOYii 22.12 päevakiri esitas Qwen3.5 keskmised mudelid
ja Meituani LongCat-2.0 22.12 väljalasetena; mõlemad on vanad
(Qwen3.5-35B-A3B/122B-A10B/27B veebruar 2026, LongCat-2.0 30.06.2026,
1,6T/48B MIT, Owl Alpha varjunime all OpenRouteris kaks kuud enne
avalikustamist). Vale kuupäeva muster pakist 127 kordub päevakirja
vormis. Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## Allikad

- https://www.01net.it/almawave-labs-velvet2-modelli-ai-open-weight-agenti/
- https://mediakey.it/news/almawave-labs-lancia-velvet2-una-nuova-generazione-di-iamodelli-veloci-multimodali-e-open/
- https://metroflick.com/posts/almawave-velvet2-12b-open-italian-ai-model
- https://huggingface.co/INSAIT-Institute/BgGPT-4-G4-31B
- https://huggingface.co/INSAIT-Institute/BgGPT-4-Q3.8-27B-GGUF
- https://huggingface.co/INSAIT-Institute/BgGPT-4-G4-31B-assistant
- https://huggingface.co/LogRegAI/BgGPT-4-Q3.8-27B-Refusal-Edited-GGUF
- https://terraworldnews.com/en/news/2026/12/21/bggpt-4-insait-2026-12-21
- https://dailyaibrief.com/news/insait-bggpt-4-bulgarian-open-models-33cI0Twp
- https://www.pna.gov.ph/article/4th-gen-of-bulgarian-ai-model-released-for-free-use-by-businesses-institutions
- https://www.aoyii.com/ai-daily-20261222/

Järjekorda: 940-942.
