# Pakk 326 — GLM-5.4 litsentsipiir muutus samal päeval, Claude 3D Builds, HeimdaLLM kataloogikirje

Valmis 2026-12-23 23:42 EET. Järjekorra teema 13 (värsked huvitava omadusega
mudelid ja kasutused). Kolm rida, üks ühine joon: **silt ja fail ei ütle sama
asja** — litsentsi piir liikus tundidega pärast kaalude ilmumist, 3D-artifakti
stressitest on hinnang mitte tõestus ja kataloog esitab tuletise baasmudeli
release'ina. Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvutused on märgitud
sõnaga "arvutusena".

## 1. GLM-5.4 kaalud: litsentsipiir 10 mld pealt 1 mld peale samal päeval

Pakk 317 kirjutas kaalude ilmumise ja MaaS 10 mld klausli. Uus kiht on see,
mis juhtus pärast paki kirjutamist samal päeval.

| Väli | Sisu |
|---|---|
| Mudel | GLM-5.4, Z.ai (Hiina), Loop Transformer lipulaev |
| Teade / API | 23.11.2026 teade, API enne kaale |
| Kaalud | 23.12.2026, `zai-org/GLM-5.4` (MXFP8) ja `zai-org/GLM-5.4-BF16` |
| Parameetrid | 753 985 860 610, aktiivne umbes 32B tokeni kohta |
| Failid | MXFP8 780,25 GB / 282 safetensors faili; BF16 1507,99 GB |
| Kontekst | 1 048 576 tokenit |
| Arhitektuur | salvestatud 78 decoder kihti, täidetakse 106 (26 prelude + 28-kihiline loop plokk kaks korda + 24 coda) |
| Juurdepääs | kaalud ungated, oma GLM-5.4 License (HF silt "other"), API 1,40 / 0,26 vahemälu / 4,40 USD 1M tokeni kohta |
| Eesti keel | kaardil nimetamata |

- **Fakt:** litsentsi turvaülevaatuse piir langes release'i päeva jooksul
  10 mld USD pealt 1 mld USD peale ehk arvutusena -90 protsenti, kümme korda
  kitsamaks. Tingimus: kui litsentsisaaja või tema sidusettevõtted pakuvad
  Model-as-a-Service äri (API ligipääs inference'ile või fine-tuning'ule
  kolmandatele) ja kogukäive ületab piiri 12 järjestikuse kuu jooksul, peab
  enne ärilist kasutust läbima Z.ai turvaülevaatuse. Varahommikul alla
  laadinud inimene sai teise litsentsifaili kui õhtul alla laadinud; kaalud
  ei muutunud, tingimused muutusid.
- **Fakt:** checkpoint sisaldab 24-kihilist nägemisencoderit, kuigi
  mudelikaardi `pipeline_tag` on `text-generation` ja kaart visuaalsisendit
  ei nimeta. vLLM-i Day-0 retsept ütleb teksti, pildi ja video sisendi.
  Silt ütleb tekst, fail ütleb multimodaalne.
- **Fakt:** serveerimine release'i päeval käib erikonteineritega. vLLM-i
  retsept ütleb sõnaselgelt, et ükski väljalastud vLLM versioon GLM-5.4 veel
  ei toeta; Transformers dokumentatsiooni tee andis kirjutamise ajal 404.
  Kaardi nimekiri (SGLang, vLLM, TokenSpeed, Transformers) on lubadus,
  konteiner on tegelikkus.
- **Fakt (arvutusena):** aktiivne osakaal 32/754 = 4,24 protsenti;
  täidetavate kihtide arv salvestatust 106/78 = +35,9 protsenti; BF16 ja
  MXFP8 failisuuruse suhe 1507,99/780,25 = 1,93x; MXFP8 baiti parameetri
  kohta umbes 1,03.
- **Tõenäoline:** 1 mld piir puudutab praktikas suuri API vahendajaid, mitte
  tavakasutajat; aga piir on kümme korda madalam kui eelmisel põlvkonnal
  (GLM-5.3 10 mld), seega liigub tingimus iga põlvkonnaga allapoole.
  Register peab iga litsentsi kõrvale kirjutama piiri arvu ja kuupäeva,
  millal see kehtis, sest piir võib liikuda ka pärast release'i.
- Loopi tõend jääb paki 317 seisule: ablatsioon on Z.ai enda 30B kontroll,
  mitte 754B lipulaeva sõltumatu test. Väide "2T–3T klassi intelligents"
  on tootja väide ilma sõltumatu korduseta.

Allikad: https://sysnote.net/news/z-ai-releases-zai-org-glm-5-4-weights-754b-loop-transformer-vision-encoder-and-a ;
https://supercrzy.com/news/glm-5-4-weights-are-out-the-license-tightened-hours-later ;
https://llmthreats.com/news/glm-5-4-open-weights-loop-transformer-license ;
https://medium.com/@joshwilsonwill/glm-5-4-just-went-open-weight-the-download-is-780-gigabytes-b6cd5443708e ;
https://agipulse.org/e/1264?lang=en

## 2. Claude 3D Builds: artifakt, mille stressitest on hinnang

| Väli | Sisu |
|---|---|
| Toode | Claude 3D Builds, Anthropic (USA), uus artifakti liik |
| Release | 21.12.2026 beeta, samal päeval Opus 5.6 ja Sonnet 5.6 kõrval |
| Juurdepääs | Pro, Max ja Ultra plaanid; Free väljas; Team/Enterprise lehtedel nimetamata |
| Sisend | kirjeldus, foto, eskiis või CAD fail, impordipiir 400 MB |
| Väljund | STL (kuju), 3MF (värvid ja printimisseaded), STEP (kujud ilma ajaloota; mesh STEP-iks ei lähe) |
| Mudelid taga | Anthropic seob võime Opus 5.6 ja Sonnet 5.6 visuaalse mõtlemise ja ruumitaju paranemisega; näited: LED korpus Opus 5.6, tiibadega ükssarvik Fable 5.2 |
| Hind | eraldi hinda ei ole, töö loeb plaani kasutuslimiidi sisse ja võtab rohkem kui tavavestlus |
| Eesti keel | nimetamata |

- **Fakt:** kolm sammu on Design, Try, Build. Try vaates on simuleeritud
  füüsika ja stressitest, mis hindab, kus osa võib painduda või murduda.
  Anthropicu enda abiartikkel ütleb piiri otse: stressitestid on hinnangud,
  kontrollivad üht osa korraga ega arvesta liigendeid, ümberkukkumist,
  äkilisi lööke ega printimise täidist. Kes kannab koormust või puudutab
  ohutust, peab päriselt testima.
- **Fakt:** keeldumised on tootesse sisse kirjutatud: relvad ja relvaosad
  koos koopiate, rekvisiitide ja mõõtkavamudelitega keeldutakse;
  autoriõigusega tegelasi ei taastata, pakutakse originaali.
- **Fakt:** STEP eksport kannab kujusid, mitte feature ajalugu. See tähendab,
  et CAD programmis saab objekti vaadata ja muuta pinnana, aga ehitusloogikat
  (miks auk on siin, millise parameetriga) fail ei kanna. Mudeli väljund on
  geomeetria, mitte inseneri kavand.
- **Teooria:** see on sama muster nagu koodiagentide juures, ainult väljund
  on füüsiline: mudel kirjutab, simulaator kontrollib, inimene vastutab.
  Kontrollija (stressitest) piirid on siin ausalt välja kirjutatud, erinevalt
  paljudest benchmarkidest. Register vajab füüsilise väljundi kaardile välja:
  milline kontrollija, mida ta ei näe, ja kelle test loeb lõplikuks.
- Sõltumatut mõõtmist ei ole: kas kirjeldusest tuleb mõõdult õige osa,
  mitu parandusringi kulub ja kui tihti stressitest eksib, on mõõtmata.
  Kõik kolm allikat ütlevad, et nad ise disaini ei teinud.

Allikad: https://stacktr.ee/blog/what-is-claude-3d-builds ;
https://dechive.dev/ai-update/claude-3d-object-design-simulation-to-fabrication ;
https://news.sulat.com/2026/12/22/claude-3d-builds/ ;
https://www.slate.co.il/en/news/2026-12-22-anthropic-launches-3d-builds-for-printable-parts-in-claude

## 3. HeimdaLLM uncensored tuletis kataloogis DeepSeeki release'ina

Pakk 318 loendas ühe DeepSeek baasi peal kuus uncensored kirjet üheksa
päevaga. Uus kiht on kataloogide käitumine: tuletis jõuab API kataloogi
baasmudeli nime ja värske kuupäevaga.

| Väli | Sisu |
|---|---|
| Kirje | DeepSeek V4.1 Flash 1214 Uncensored (HeimdaLLM), LLM Gateway kataloog |
| Kataloogi kuupäev | 23.12.2026, esitatud release kuupäevana |
| Pakkuja kataloogis | "DeepSeek", perekond deepseek; tegelik serveerija Consensus Protocol |
| Hind | sisend 0,25, vahemälu 0,002, väljund 0,65 USD 1M tokeni kohta |
| Kontekst | 1 048 576 tokenit, max väljund sama arv |
| Baas | DeepSeek V4.1 Flash 1214 (14.12, MIT kaalud), keeldumised eemaldatud tuletis |

- **Fakt:** LLM Gateway timeline ütleb otse: "DeepSeek V4.1 Flash 1214
  Uncensored (HeimdaLLM) was released by DeepSeek on December 23, 2026".
  DeepSeek seda ei lasknud; HeimdaLLM on tuletise tegija nimi sulgudes ja
  Consensus Protocol serveerib. Kataloogi väli "provider" kannab baasmudeli
  tegijat, mitte tuletise tegijat ega serveerijat.
- **Fakt (arvutusena):** sama kataloogi baasmudeli hind on sisend 0,10,
  vahemälu 0,01, väljund 0,70. Tuletis maksab sisendi eest 2,5x rohkem,
  väljundi eest -7,1 protsenti vähem ja vahemälu lugemise eest 0,2x.
  Keeldumiste eemaldamine on siin sisendihinna sees, mitte väljundi sees.
- **Fakt:** kataloogi loendusmeetod on omaette arv: LLM Gateway loeb
  detsembris 48 mudelit 19 pakkujalt ja viimase 7 päevaga 15 mudelit,
  aga kirjete seas on tuletised baasmudeli nime all. Võrdlus paki 310
  BenchLeaderi loendusega (27 release'i 01.–23.12, 11 avatud kaaludega)
  näitab: sama kuu, sama sõna "release", arvud 48 versus 27, sest
  definitsioon erineb (kataloogi lisamine versus ametlik teade).
- **Teooria:** kataloog on uus kuupäevaartefakti allikas ERNIE, Pile-T5 ja
  Flinti kõrval (pakid 305, 306, 310). Seal liikus vana mudel uudisesse;
  siin saab tuletis baasmudeli nime ja kataloogi lisamise kuupäeva
  release kuupäevaks. Register vajab iga kirje kõrvale kolme nime:
  baasi tegija, tuletise tegija ja serveerija, ning kolme kuupäeva:
  baasi release, tuletise release ja kataloogi lisamine.
- Tuletise enda mõõtmist selles kirjes ei ole: keeldumismäär, KL nihe ja
  kvaliteedihind on teiste tuletiste kaartidel (pakk 318), HeimdaLLM
  versiooni kohta kataloog numbrit ei anna. Eesti keel nimetamata.

Allikad: https://llmgateway.io/timeline ;
https://llmgateway.io/providers/consensusprotocol ;
https://llmdir.com/models/llmgateway-providers/18294-deepseek-v4-1-flash-1214-uncensored-heimdallm-consensusprotocol

## Loendus ja uudiste kontroll

- Loendusmeetod: kolm katmata rida 23.12 õhtu uudistest ja kataloogidest,
  igaüks kontrollitud vähemalt kahe allika vastu; arvud on tootja või
  kataloogi arvud, sõltumatu mõõtmine eraldi märgitud.
- Uut avalikku keelemudelit 0/3 (üks kaalude avamine koos litsentsimuutusega,
  üks artifakti liik olemasolevate mudelite peal, üks tuletise kataloogikirje).
- Kaalud väljas 1/3 (GLM-5.4, ungated, oma litsents). Sõltumatu skoor 0/3.
  Eesti keel nimetatud 0/3.
- Uudised: Grok 4.8 ikka ilmumata (nädal 21.–27.12 käib, ametlikku model
  ID-d, hinda ega release teadet ei ole, ainult Muski postitused), 3,6T
  treeningu algus lubatud 24.12. Järjekorda 1066-1068.
