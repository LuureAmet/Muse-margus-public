# Pakk 105 — Cerebras OpenAI 750 MW ja Groq LPX NVIDIA all: kiiruse kihi majandus, kataloogi laius, hind õige vastuse kohta

Kuupäev: 2026-12-17 02:42 EET. Järjekorra teema 85 (pakist 29).
Lugemiskuupäevad allikate juures; hinnad USD 1M tokeni kohta, kui ei ole
öeldud teisiti. Sildid: Fakt / Tõenäoline / Teooria. Arvutused on märgitud
arvutusena, mitte mõõtmisena.

## 1. Lühike vastus

**Fakt:** Mõlemad kiiruse firmad müüvad detsembris 2026 peamiselt
kellegi teise platvormi sees, mitte oma kataloogi kaudu. Cerebrase
jääkohustused (RPO) olid 30.09.2026 26,1 mld USD ja suurem osa sellest
on OpenAI take-or-pay leping 750 MW peale; oma avalik iseteeninduslik
kataloog on 2 mudelit (+1 hindamispreview). Groqi tehnoloogia elab
NVIDIA Groq 3 LPX räkkides (256 LPU), GroqCloudi tootmiskataloog
iseteeninduses on samuti 2 vestlusmudelit ja Groq ostab sama riistvara
NVIDIA käest tagasi oma pilve jaoks.

**Teooria:** Kiiruse kiht ei võitnud mudeli kihti ega GPU kihti. Ta
sai kolm kuju: (1) lipulaeva hinnaastme sees peidetud riistvara
(OpenAI Ultrafast, mille riistvara identiteet mudeliversiooni kaupa
muutub), (2) GPU räki kõrval decode-kiirendi (LPX Vera Rubini kõrval),
(3) kitsas avalik kataloog kahe avatud mudeliga, kus kiirus on ainus
põhjus osta. Kataloogi laius jäi GPU pilvede kätte: Nebius Token
Factory hinnastab 23 tekstimudelit, Cerebras 3 ja Groq iseteeninduses
umbes 6 (loendusmeetod osas 4).

## 2. Cerebras: 750 MW leping on firma, kataloog on aken

| Väli | Sisu | Silt |
|---|---|---|
| Firma / riik | Cerebras Systems, USA, Nasdaq CBRS alates 05.2026 | Fakt (pakk 29) |
| Leping | OpenAI take-or-pay 750 MW inferentsivõimsust, allkirjastatud 12.2025, teatatud 14.01.2026; optsioon veel 1,25 GW 2030. aastaks | Fakt |
| Lepingu väärtus | juunis 2026 hindas Cerebras üle 20 mld USD; algne teade üle 10 mld | Fakt (tootja hinnang) |
| RPO 30.09.2026 | 26,1 mld USD, OpenAI leping sellest suurem osa; umbes 33% (arvutusena umbes 8,6 mld) tunnistatakse tuluks 24 kuu jooksul | Fakt |
| Q3 2026 käive | 211M USD, sellest OpenAI 72,4M ehk 34% | Fakt |
| Rahastus | OpenAI laenas 05.01.2026 1 004 571 259 USD, 6% aastas, tagasimakse arvutuses; 30.09.2026 põhiosa 829,1M; warrant umbes 14% aktsiatest | Fakt |
| Tarneseis | algtranšid graafikust maas (maa, elekter, andmekeskused); olulisem võimsuse kasv 2027 keskpaigast; 700 MW lepingutega 2027 lõpuks, üle 75% väljaspool USA-d | Fakt |
| Väljapääs | hilinemine annab kliendile krediiti; 90+ päeva hilinemine annab mõlemale poolele õiguse see osa tühistada; 2026 tühistamiskõlblik alla 5% 750 MW-st (tootja hinnang 11.2026) | Fakt |
| Riistvara | CS-4 (teatatud 18.08.2026) kahekordistab CS-3 jõudluse tootja väitel; CS-5 WSE-5-ga tootmisse 2027 suve alguses, üle 2x CS-4 kiirus | Fakt (tootja väide) |
| Hyperscalerid | lepingud AWS-i, Microsofti ja Oracle'iga kuue kuu jooksul | Fakt |

**Fakt:** Aastatasemele viidud Q3 OpenAI müük on arvutusena umbes
290M USD aastas (72,4M x 4), lepingu koguväärtus üle 20 mld kolme kuni
nelja aasta peale. Vahe ei ole vastuolu, vaid graafik: raha on
tagantlaetud ja võimsus hilineb. Cerebrase enda sõnul takistas
võimsuse puudus ka OpenAI Ultrafasti laiemat kasutuselevõttu.

**Teooria:** See on ühe ostja firma koos börsilistingu ja avaliku
kataloogiga. Kui OpenAI kasutab tühistamisõigust või aeglustab
tranše, ei asenda kahe mudeli iseteeninduslik kataloog seda käivet
mitme suurusjärgu võrra. Vastupidine risk on sama suur: kui tranšid
2027 keskel kohale jõuavad, muutub Cerebras ühe lepingu kaudu üheks
suurimaks inferentsi tarnijaks ilma ühtegi oma mudelit omamata.

## 3. Ultrafast: kiirus hinnaastmena, riistvara identiteet liigub

| Mudel + aste | Hind sisend/väljund | Kiirusväide | Riistvara |
|---|---|---|---|
| GPT-5.6 Sol Ultrafast (08.2026 preview) | avalik hind puudus | kuni 750 tok/s, kuni 14x Standard | Cerebras, OpenAI enda teade |
| GPT-5.6 Sol Ultrafast lõpp | — | — | API-s suleti 07.12.2026, päringud kukuvad Standardi peale |
| GPT-6.1 Sol Ultrafast (08.10.2026) | 12 / 60 (6x Standard 2/10) | kuni 8x Standard | OpenAI ei öelnud; SemiAnalysisi väitel mitte Cerebras, vaid madala batchiga NVIDIA GPU-d |
| GPT-6 Astra Ultrafast (29.09.2026) | 60 / 300 (6x Standard) | kuni 8x API-s, umbes 300 tok/s Codexis | avaldamata |
| GPT-6.2 Sol Ultrafast (11.2026) | 6 / 30 kuni 28.02.2027 (3x), alates 01.03.2027 12 / 60 (6x, arvutus) | kuni 4,5x Standard | avaldamata |

**Fakt:** Artificial Analysis mõõtis 16.12.2026 lugemisel GPT-6.2 Sol
Standardit 64–69 väljundtok/s pingutustaseme järgi ja Ultrafasti kohta
mõõtmist ei ole. 4,5x väide elab ChatGPT/Codexi kiiruse
dokumentatsioonis, mitte API juhendis.

**Fakt:** Sama aste, kolm riistvara lugu: 5.6 Sol puhul Cerebras
nimetatud, 6.1 Sol puhul väidetavalt GPU, 6.2 Sol puhul vaikimine.
Aste jäi, tarnija identiteet kadus avalikust pinnast.

**Teooria:** Register vajab hinnaastme juurde välja "riistvara
identiteet ja selle avalikustamise aste" (nimetatud / väidetud /
vaikitud), sest muidu loeb atlas Cerebrase 750 MW lepingut tõendiks,
et Ultrafast jookseb Cerebrasel, kuigi tõend katab ainult ühe
mudeliversiooni ühe preview. Sama muster nagu sama nimi teine mudel
pakis 33, ainult üks kiht allpool: sama aste, teine riistvara.

## 4. Kataloogi laius: loendusmeetodiga

Loendusmeetod: iseteeninduslikult hinnastatud tekstimudelid avalikul
hinnalehel või mudelite lehel, lugemiskuupäev detsember 2026;
dedicated/enterprise "contact sales" mudelid loetakse eraldi, sest
neil ei ole avalikku hinda ega iseteeninduslikku juurdepääsu.

| Host | Iseteeninduslikke hinnastatud tekstimudeleid | Tootmisstaatusega vestlusmudeleid | Dedicated/enterprise |
|---|---|---|---|
| Cerebras | 3 (gpt-oss-120b, qwen-3.8-27b, Inkling 2 Small hindamispreview kuni 13.01.2027) | 2 | Kimi K3/K3.1 Pro, GLM 5.3 Flash jt kokkuleppel |
| GroqCloud | umbes 6 (gpt-oss-120b/20b, safeguard-20b preview, qwen3.8-27b preview, 2 Prompt Guard) + Whisper/Orpheus heli | 2 (gpt-oss-120b/20b) | Llama 3.1 8B, 3.3 70B, MiniMax M2.7, Muse Spark Open |
| Nebius Token Factory | 23 (BenchLM lugemine 14.12.2026); tootja väidab 60+ mudelit kokku | — | dedicated endpointid ja toored GPU-d |

**Fakt:** Cerebras on alates 01.2025 maha võtnud 13 mudelit
iseteenindusest; Gemma 4 31B lahkus shared inference'ist 03.09.2026
ja jäi dedicated poolele. Groq sulges Llama mudelid free/developer
astmetel 16.08.2026 ja tõstis need contact sales alla; Qwen3-32B ja
Llama 4 Scout suleti 17.07.2026, Compound süsteem 09.2026.

**Fakt:** Groq tõstis 01.12.2026 gpt-oss hindu: 120B sisend 0,15 pealt
0,33 peale (arvutusena 2,2x) ja väljund 0,60 pealt 0,71 peale;
20B sisend 0,075 pealt 0,17 peale, väljund 0,30 pealt 0,36 peale.
Novembri lõpu koondused ja detsembri koondused näitavad seega eri
hindu ja mõlemad on oma lugemiskuupäeval õiged.

**Teooria:** Kitsas kataloog ei ole juhuslik mahajäämus, vaid
SRAM-i majandus: iga mudel peab mahtuma kiibi mällu või mitme kiibi
peale laiali, ja iga lisamudel seob kalli võimsuse. GPU pilv lisab
mudeli tarkvaraga, kiiruse firma lisab mudeli riistvara
planeerimisega. Seepärast on mõlema kiiruse firma avalik kataloog
kaks tootmismudelit ja ülejäänu müüakse võimsusena, mitte tokenina.

## 5. Groq LPX NVIDIA all: leiutaja ostab oma kiibi tagasi

| Väli | Sisu | Silt |
|---|---|---|
| Tehing 24.12.2025 | mitte-eksklusiivne litsents Groqi inferentsitehnoloogiale + juhtkonna üleminek NVIDIA-sse (Jonathan Ross, Sunny Madra jt, väidetavalt 150–200 inseneri); hind umbes 20 mld USD pressi järgi, kumbki firma ei kinnitanud; Groq jäi iseseisvaks | Fakt / Tõenäoline (hind) |
| Toode | NVIDIA Groq 3 LPU kiip, Groq 3 LPX räkk 256 kiibiga, Vera Rubin NVL72 kõrval decode-mootorina; Rubin teeb prefilli, LPX decode'i | Fakt |
| Kiip | 500–512 MB SRAM kiibi kohta (allikad erinevad), 150 TB/s ribalaius, räkk kokku umbes 128 GB SRAM; Samsung 4 nm | Fakt (tootja spetsifikatsioon) |
| Ajakava | teatatud GTC-l 16.03.2026, täistootmine 24.08.2026; esimene pilvekasutaja Nebius Token Factory kaudu osa mudelite peal, Groq ise varajaste kasutajate seas | Fakt |
| Hind | räki ega kiibi hinda ei ole avaldatud; NVIDIA ootus pressi järgi: pakkujad võivad küsida kuni 45 USD 1M tokeni eest | Fakt (ootus, mitte hind) |
| Kiirusväited | 35x läbilaskevõime megavati kohta Blackwell NVL72 vastu triljoni parameetriga mudelitel; turvamudelite testides kuni 30x H100 vastu; kõik NVIDIA enda mõõtmised, sõltumatult kinnitamata | Fakt (tootja väide) |
| Testijad 01.12.2026 | kuus turvafirmat (CrowdStrike, Cisco, Cloudflare, Fortinet, Palo Alto Networks, TrendAI) jooksutavad LPX-i agentide valvemuudelite all | Fakt |
| Groq jääk | GroqCloud jätkab, umbes 54 MW elavat võimsust; eesmärk 200 MW 2027 lõpuks; rahastus umbes 8 mld USD hindamisega ring ei olnud 06.11.2026 seisuga suletud; uus CEO Sachin Gupta 02.12.2026; laienemine 2027 Groq 3 LPX + Vera Rubin peal NVIDIA pilvepartnerina | Fakt |
| Järelevalve | litsents on DOJ/FTC uurimise all kui võimalik varjatud omandamine | Fakt |

**Fakt:** Groqi esimene kasutus LPX-ile ei ole vestlus, vaid agentide
sisendi skaneerimine turvafirmade juures ja kvantvigade dekodeerimine
(01.12.2026 teated). Kiiruse esimene ostja on valvur, mitte kasutaja:
otsustusmudelite klass pakist 36 ja kaitsekiht pakist 34 saavad oma
riistvara.

**Teooria:** LPX muudab Groqi litsentsi tooteks, mida konkurent ei
saa enam ainult lepingu vormi kallal rünnata: regulaator näeb nüüd
tootmisliini, nimetatud kliente ja pilve, kus leiutaja ostab oma
leiutise tagasi. Kui uurimine tehingu ümber pöörab, ei ole tagasi
pöörata enam paberit, vaid paigaldatud rääkke.

## 6. Hind õige vastuse kohta reasoning eelarvega

Meetod: üks ülesanne, 20 000 sisendtokenit, väljund kolmel
eelarvel (2 000 / 13 700 / 40 000 tokenit; 13 700 on AA Medium
ülesande väljund GPT-6.2 Sol peal, siin ainult eelarve suurusena).
Hinnad detsembri lugemistest, kiirus tootja loetletud arv; Nebius
gpt-oss kiirus 179 tok/s on OpenRouteri P50 26.11.2026, mitte tootja
arv, seepärast ajaveerg ei ole hostide vahel täpselt võrreldav.
Õige vastuse hind = ülesande hind jagatud õnnestumise tõenäosusega;
sama checkpointi puhul on õnnestumine sama ja suhe taandub hinna
suhtele. Erineva mudeli puhul peab täpsuse vahe hinna vahe kinni
maksma, muidu on odavam host õige vastuse kohta odavam.

| Host + mudel | Hind sis/välj | 2k väljund: hind / decode aeg | 13,7k: hind / aeg | 40k: hind / aeg |
|---|---|---|---|---|
| Cerebras gpt-oss-120b (~3000 tok/s) | 0,35 / 0,75 | 0,0085 USD / 0,7 s | 0,0173 / 4,6 s | 0,0370 / 13,3 s |
| Groq gpt-oss-120b (~500 tok/s) | 0,33 / 0,71 | 0,0080 / 4,0 s | 0,0163 / 27,4 s | 0,0350 / 80 s |
| Nebius gpt-oss-120b (179 tok/s P50) | 0,15 / 0,60 | 0,0042 / 11,2 s | 0,0112 / 76,5 s | 0,0270 / 223,5 s |
| Cerebras Qwen3.8-27B (~1850 tok/s) | 0,99 / 1,49 | 0,0228 / 1,1 s | 0,0402 / 7,4 s | 0,0794 / 21,6 s |
| Groq Qwen3.8-27B preview (~450 tok/s) | 0,80 / 4,00 | 0,0240 / 4,4 s | 0,0708 / 30,4 s | 0,1760 / 88,9 s |
| Nebius Qwen3.8-27B (218 tok/s loetletud) | 0,45 / 3,00 | 0,0150 / 9,2 s | 0,0501 / 62,8 s | 0,1290 / 183,5 s |

Kõik hinnad ja ajad on arvutused loetletud hindadest ja kiirustest,
mitte mõõtmised. Vahemälu ei ole sees: Cerebras arvestab cached
sisendi täishinnaga, Groq umbes poole hinnaga, Nebius 0,10 USD
Qwen3.8 puhul; pika korduva süsteemiprompti puhul järjestus muutub.

**Fakt:** Sama checkpoint gpt-oss-120b: Cerebras on 13,7k eelarvel
arvutusena 1,55x Nebiuse hinnast (0,0173 vs 0,0112 USD) ja Groq
1,46x; decode aeg loetletud kiirustel 4,6 s vs 76,5 s. Sõltumatu
mõõtmine pakist 29 (AA 29.09.2026) andis Cerebrasele 1782,6 ja
Groqile 476,2 tok/s; teine koondus annab AA 1347 tok/s Cerebrasele
gpt-oss-120b peal. Tootja 3000 on seega umbes 1,7–2,2x sõltumatust
mediaanist, Groqi 500 on sõltumatu lähedal.

**Fakt:** Qwen3.8-27B puhul pöörab väljundhind järjestuse:
Cerebrase väljund 1,49 on odavam kui Nebiuse 3,00 ja Groqi 4,00,
seega suurel reasoning eelarvel on Cerebras korraga kiireim ja
odavaim (40k: 0,0794 vs 0,1290 vs 0,1760 USD arvutusena). Väikesel
eelarvel võidab Nebius sisendhinna pealt.

**Teooria:** Õige vastuse hind reasoning eelarvega ei ole üks arv,
vaid kaks kõverat: hind kasvab eelarvega lineaarselt, täpsus
küllastub ja võib ülemõtlemisel langeda (pakk 13). Kiiruse riistvara
ei muuda kumbagi kõverat, ta muudab ainult aega, mis kulub kõvera
ühe punkti ära ootamisele. Seepärast ostetakse kiirust seal, kus
ootamine on kallim kui tokenid: interaktiivne kood, hääleagent,
turvavalvur iga agentide sammu vahel. Batch töö puhul on õige
vastuse hind GPU pilve hind ja kiiruse aste on puhas lisakulu,
nagu Ultrafasti 3x kuni 6x kordaja näitab.

**Eesti nurk, Teooria:** Kiirus ei paranda tokenimaksu (2,26x,
pakk 12): eesti reasoning ahel on tokenites pikem ja kiiruse host
genereerib ka vale käändevormi kiiremini. Kumbki kataloog ei nimeta
eesti keelt eraldi; Qwen3.8-27B eesti number on mõõtmata (pakk 59
protokoll). Eesti kasutus, kus kiirus loeb, on kõne ja NPC
(pakid 63, 84), aga seal on pudelikael endpointing ja esimene lause,
mitte decode tok/s.

## 7. Uudiste kontroll 17.12.2026

**Fakt:** Uued mudelid, mis ei olnud veel järjekorras: Cohere Parse
5.1 dokumendimudel (keeled 9 pealt 80 peale), LangChain raven-1
trajektoorimudel agentide jooksude hindamiseks, Physical
Intelligence pi1 robotmudel (ülesande horisont peaaegu 7 minutit
pi0.7 39 sekundi vastu, tootja väide). Gemini Titanium, Gemini Live
1 / Live Duplex 1, Viettel VAI-1.3 ja Replit/Cline olid juba
järjekorras teemadena 335, 342, 345, 350. Uued kolm lähevad
järjekorda teemadena 355–357.

## 8. Allikad

- Cerebras RPO, OpenAI leping, viivitus, CS-4/CS-5: https://www.tikr.com/blog/cerebras-is-the-real-winner-of-openais-ipo-plans-its-backlog-rides-on-one-buyer ja https://www.zacks.com/stock/news/3046539/cerebras-drops-44-in-3-months-should-you-buy-the-stock-on-the-dip ja https://www.ainvest.com/news/cerebras-beat-its-own-guidance-three-times-the-stock-fell-two-thirds-anyway-2612/
- OpenAI laen Cerebrasele, warrant, tühistamine: https://l0g.fr/en/analysis/how-openai-gets-paid-back-on-cerebras-invoices/
- Cerebrase kataloog ja hinnad (lugemised 05.–14.12.2026): https://benchlm.ai/hosts/cerebras ja https://www.katonic.ai/blog/cerebras-alternatives-for-fast-inference ja https://www.withorb.com/pricing-atlas/cerebras ja https://vynaris.com/blog/cerebras-pricing
- GroqCloud kataloog, hinnad, 01.12 hinnatõus: https://weneedai.net/groq-cloud-pricing/ ja https://www.maximem.ai/blog/groq-api-pricing-2026 ja https://www.subconscious.dev/compare/groq-vs-nebius
- LPX spetsifikatsioon, tootmine, Nebius, 45 USD ootus: https://www.katonic.ai/blog/nvidia-groq-3-lpu-lpx-explained ja https://aiwiki.ai/wiki/nvidia_groq_lpx_rack
- LPX turvatestijad, Groqi jääk, uurimine: https://theinference.org/article/six-security-firms-test-nvidia-s-groq-3-lpx-rack-built-from-groq-s-silicon
- Ultrafast astmed ja riistvara: https://www.openlux.ai/ai-news/879 ja https://fourweekmba.com/ai-openai-brings-ultrafast-to-gpt-6-1-sol-at-12-in-60-out/ ja https://www.orcarouter.ai/blog/gpt-5-6-sol-ultrafast
- Nebius Token Factory kataloog ja hinnad: https://benchlm.ai/hosts/nebius ja https://www.macrostack.net/compute/ai-api-prices
- Uudised 17.12.2026: https://aipick.news/en/daily/2026-12-17 ja https://nhip.verai.vn/en/2026-12-17
- Eelmine pakk samal teemal: `29-pikk-kontekst-malu-kiirusriistvara-synteetilised-andmed-selfplay-2026-12-14.md` osa 3.
