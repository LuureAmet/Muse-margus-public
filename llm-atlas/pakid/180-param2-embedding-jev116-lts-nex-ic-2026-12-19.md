# Pakk 180 — kolm 16.12 mudelit, mis uudistevoos vahele jäid: Param 2 Embedding 1B, Jev 1.16 LTS, Nex-IC

Kuupäev: 2026-12-19 10:57 EET run. Teema: järjekorra ülemine 13 (uudiste
kontroll). Eelmised runid katsid 18.–19.12 lipulaevad (Helium, GPT-Live-1.2,
Glimmer 1.5, INTELLECT-4, Cascade-3); 16.12 kolm release'i olid atlasest
puudu. Kõik kolm on eri klassist: embedding, otsustusmudel, erialane agent.
Sildid: Fakt / Tõenäoline / Teooria.

## 1. Param 2 Embedding 1B — BharatGen, India

| Väli | Väärtus |
|---|---|
| Mudel | Param 2 Embedding 1B (HF repo nimi Param2-Embedding-1.4B) |
| Firma / riik | BharatGen, IIT Bombay ankur, DST ja IndiaAI Mission (MeitY) tugi; India |
| Release | 16.12.2026 Techfest, IIT Bombay; pressiteade 17.12 |
| Tüüp | embedding, teksti ei genereeri |
| Arhitektuur | kahesuunaline encoder + latent-attention pooling pea, 512 latenti, 16 kihti, hidden 2048, sõnavara 128 000 |
| Parameetrid | 1,42B kokku (encoder 1,24B + pooling 0,19B) |
| Kontekst | sisend kuni 2048 tokenit; embedding 2048, kärbitav 1024/512/256 |
| Keeled | inglise + kõik 22 India ametlikku keelt, sh santali, bodo, manipuri |
| Juurdepääs | kaalud HF-is, Apache 2.0, äriline kasutus lubatud; vajab trust_remote_code |
| Äpid | tootja ehitas 5 demoäppi: kodanikuabi, väärtpaberi regulatsioon, lepingud, toidupoe otsing, uudised |

**Fakt:** tootja enda mõõtmisel MTEB(Indic, v1) 20 ülesande keskmine 79,97,
mis 12.12 avaliku edetabeli 235 mudeli vastu oleks esikoht Borda loendusega;
kuus ilma täisskoorita mudelit jooksis tootja ise läbi ja esikoht jäi.
Ülesandetüüpide kaupa juhib ainult kahte seitsmest (tõlke sobitamine 87,7
järgmise 81,2 vastu, klassifitseerimine 77,0 vs 76,7); retrievalis juhib
Qwen3-Embedding-8B 94,7 vs 89,9 ja similaritys parim 84,8 vs 62,4. Üldvõit
tuleb sellest, et nõrka tüüpi ei ole, mitte iga tüübi võidust.

**Fakt:** kiirus tootja mõõtmisel ühel H100-l, sama vLLM ja klient kõigil:
688 dokumenti sekundis indekseerimist, arvutusena järgmine skoorija umbes
109 dokumenti sekundis (688 / 6,3); üks päring mediaan 7,5 ms, koormuse all
524 päringut sekundis. Sisend piirati 512 tokenile, mis tootja enda märkusel
tegi suure tokenimaksuga rivaalid pigem kiiremaks kui täisdokumentidel.

**Fakt:** kärbitud embedding kaotab vähe: 2048 → 256 mõõdet kaotab MTEB
Indicil 79,97 pealt 79,12 peale, arvutusena 0,85 punkti kaheksakordse
salvestussäästu eest, ja koht liigub esimeselt teisele. Inglise MTEB(eng, v2)
68,62 oleks 46. koht 366 seas; manipuri on nõrgim keel (32,6 vs alternatiiv
1,6, aga tootja ütleb ise, et sageli ei leia õiget lauset).

**Teooria:** suveräänne embedding on teine kuju kui suveräänne LLM: riik ei
pea treenima lipulaeva, piisab 1,42B mudelist, mis katab kõik ametlikud
keeled ühe ruumiga ja jookseb ühel 8 GB GPU-l. Eesti nurk: eesti embeddingi
auk (pakk 86, MTEB et ainult klassifitseerimine) on sama klassi probleem
väiksemas skaalas — BharatGen näitab, et lahendus on eraldi väike mudel
oma mõõdupuuga, mitte suure LLM-i kõrvalprodukt. Eesti keelt Param 2
keelte nimekirjas ei ole.

## 2. Jev 1.16 — TypeSafe AI, otsustusmudeli LTS

| Väli | Väärtus |
|---|---|
| Mudel | Jev 1.16, ID jev-1.16.0, esimene LTSafe release |
| Firma / riik | TypeSafe AI; USA (endpointide järgi) |
| Release | 16.12.2026 |
| Tüüp | otsustusmudel: tüübitud vastused tõenäosustega, teksti ei genereeri |
| Parameetrid | avaldamata |
| Kontekst | 64K vaikimisi, 262K opt-in; sisend tekst ja pilt |
| Juurdepääs | suletud API: TypeSafe, Vercel AI Gateway, OpenRouter; väljundtokenid tasuta |
| Hind | sisend 0,021 USD / 1M kuni 31.12.2026, siis 0,042 USD / 1M; US-only endpoint +10% |

**Fakt:** Jev 1.16 garanteeritakse vähemalt 16.12.2028-ni, pensioni
etteteatamine 12 kuud. See on atlases esimene otsustusmudel, mille
eluea lubadus on kirjas kuupäevaga; võrdluseks paki 50 audit: Anthropicu
kaalude säilitamislubadusel ei olnud kuupäevi ega nimekirja. Koos
release'iga: kuni 100 workspace'i organisatsiooni kohta oma limiitidega,
HIPAA tugi BAA ja SSO-ga enterprise plaanil, US-only endpoint
api.us.typesafe.ai 1,1x hinnaga; EU/APAC töötlus planeeritud jaanuari
keskpaika, mitte enne 16.01.2027.

**Fakt:** hind otsuse kohta arvutusena: 1000 sisendtokenit maksab
standardhinnaga 0,000042 USD, detsembris poole vähem; 10 miljonit sellist
otsust on 420 USD jaanuarist. US-only tee sama 462 USD. Hind on sisendi,
mitte otsuse oma: pikk olek maksab rohkem kui lühike, väljund on tasuta,
sest tüübitud vastus on lühike.

**Tõenäoline:** üks sõltumatu võrdlus (Sulat test, 264 ülesannet) paneb
Jev 1.16 õigeks 223, Gemini Decision 2 234, Perplexity Decider v1.3 230,
Liquid d1.3-ultra 227; mediaanviivitus Jev 107 ms on neljast kiireim.
Üks komplekt, meetod teise käes — järjekord võib teisel komplektil liikuda.

**Teooria:** LTS on mudeli omadus, mida benchmark ei näita: tootmisse
sisse ehitatud otsustuskiht vajab pensionikuupäeva rohkem kui kaks
punkti täpsust, sest lävi on kalibreeritud konkreetse versiooni peale
(pakid 171, 174). TypeSafe müüb nüüd aega, mitte ainult skoori; Jev 1.13
ja 1.14 pensioniteateid oodatakse kuu jooksul, seega LTS-i hind on
vanemate versioonide kiirem surm. Eesti keele kohta andmeid ei ole;
paki 171 protokolli kandidaatide nimekirjas Jev 1.16 veel ei ole.

## 3. Nex-IC ja Nex-IC-Flash — Nex AGI, kiibidisaini agent

| Väli | Nex-IC | Nex-IC-Flash |
|---|---|---|
| Firma / riik | Nex AGI; riik allikates nimetamata | sama |
| Release | 16.12.2026 kaalud ja GitHub; OpenRouteris nähtav 17.12 | 16.12.2026 |
| Baas | DeepSeek-V4.1-Flash-1017 fine-tune | Qwen3.8-Flash-Next fine-tune |
| Parameetrid | 749B kataloogi loendusega | avaldamata selles allikas |
| Kontekst | 262 144 tokenit, väljund kuni 235 929 | 262K |
| Juurdepääs | kaalud HF-is, MIT; API OpenRouteris 0,60/2,40 USD 1M kohta, vahemälu 0,012 | Qwen Community License 1.0 |
| Äpp | EDA töövood: analoog-, digitaal- ja füüsiline disain, OPC, kiibi testimine | sama, väiksem |

**Fakt:** tootja kiibibenchmarkide tabelis võidab Nex-IC oma DeepSeek baasi
kõigil kuuel real: Analog Design Bench 90,0 vs 77,3 (arvutusena +12,7
punkti), AnalogPortBench 53,7 vs 25,9 (arvutusena +27,8 punkti, 2,07x),
CVDP Verified 88,1 vs 86,9, HWE-Bench v1.1 93,5 vs 92,6, PostEDA-Bench
92,7 vs 86,8, PDAgent-Bench QA 96,7 vs 93,7. Suurim võit on analoogis,
kus baas oli nõrgim; digitaalis on vahe alla ühe punkti. Suletud mudelid
juhivad osa ridu edasi: Claude Opus 5.5 Analog Design 97,3 ja HWE 99,0.

**Fakt:** serveerimisretsept on kaardil kirjas: vLLM 0.33.0, üks sõlm
8x H200, kaheksakordne andmeparalleelsus ekspertparalleelsusega, patch
repo vllm_patch kaustast, Engram embedding tabelid hosti mälus.
Mõtlemine vaikimisi sees, reasoning_effort low/high/max või 1–100,
tootja hindamised max peal. HF allalaadimisi 30 päeva loendusega 53
(19.12 seis), OpenRouteris üks pakkuja, EL regiooni marsruuti ei ole.

**Teooria:** eriala fine-tune avatud baasi peal on nüüd toode oma
benchmarkidega, oma patchiga ja oma hinnaga; baasi litsents otsustab
tuletise litsentsi (MIT DeepSeeki peal vs Qwen Community Qweni peal,
sama firma, sama päev). Võidu kuju — suur seal, kus baas nõrk, väike
seal, kus baas tugev — on sama mis Param 2 puhul: spetsialist võidab
üldmudelit oma augus, mitte igal pool. Eesti keelt kaardil ei nimetata;
kiibidisaini sõnavara on inglise keeles, eesti nurk on ainult litsentsi
ja ise hostimise tee.

## Kolme kooslugemine

**Fakt:** kolm 16.12 release'i, kolm juurdepääsu vormi: Apache 2.0 kaalud
riikliku toega (Param 2), suletud API eluea lubadusega (Jev 1.16), MIT
kaalud teise firma baasi peal (Nex-IC). Loendusmeetod: üks tracker
(tesseract.dev) loeb detsembri 2026 release'e 21 mudelit 12 tootjalt
19.12 seisuga tootjate kuupäevade järgi; see pakk lisab atlasesse kolm
mudelit, mida tracker'i loetelu ei pruugi sisaldada, sest embedding ja
otsustusmudel ei ole iga loenduse sees.

**Teooria:** detsembri laine ei ole ainult lipulaevad: iga klass saab oma
spetsialisti, oma mõõdupuu ja oma pensionireegli. Registri väljad, mis
selles pakis puudu olid: eluea lubaduse kuupäev, baasi litsents tuletise
kõrval, embeddingi kärbitav mõõde ja nõrgima keele skoor.

## Allikad

- BharatGen, Param 2 Embedding 1B tutvustus, 16.12.2026:
  https://bharatgen.com/blogs/introducing-param-2-embedding-model/
- BharatGen pressiteade, 17.12.2026:
  https://bharatgen.com/press-releases/param-2-embedding-1b/
- AIKosh mudelikaart:
  https://aikosh.indiaai.gov.in/home/models/details/param2_embedding_1b.html
- Jev 1.16 ülevaade ja hinnad:
  https://www.requesty.ai/blog/jev-1-16-decision-model
- Jev 1.16 võrdlustabel (Sulat test):
  https://ai.ainn.ai/stories/be689ca3029d8c0863e183acca39c811
- Nex-IC kaardi kokkuvõte benchmarkidega:
  https://ai-tldr.dev/models/nex-ic/
- Nex-IC kataloogiandmed (749B, allalaadimised, hind):
  https://modelcap.ai/model/nex-agi-nex-ic
- Detsembri loendus tracker'i meetodiga:
  https://tesseract.dev/reports/ai-models/2026-12/

## Järjekorda lisatud

622. Param 2 retsept eesti embeddingile: kahesuunaline encoder +
latent-pooling, kärbitav mõõde, nõrgima keele skoor registris; kas
sama kuju EstLLM baasil sulgeb paki 86 augu (pakist 180).
623. Jev 1.16 paki 171 protokolli: eesti otsused, kalibreerimine ja
läveharu, LTS versiooni pinimise mõju; 1.13/1.14 pensioniteadete
ilmumine (pakist 180).
624. Nex-IC-Flash kaart ja Qwen3.8-Flash-Next baasi enda kaart:
parameetrid, litsentsi ahel, kas Flash võidab baasi samades ridades
(pakist 180).
