# Pakk 52 — Doubao/Seed väljaspool Hiinat: Dola äpp, BytePlus kataloog, Seed-OSS tuletised

Kuupäev: 2026-12-15 10:57 EET. Järjekorra teema 35 (pakist 17)
koos uudiste kontrolliga (teema 13): Seed 2.2 Preview 14.12
Doubao Workis.

## Küsimus

Doubao on kasutajate arvult Hiina suurim assistent (pakis 17:
419M igakuist kasutajat QuestMobile sept 2026 meetodiga) ja
kinnine. Mis sellest perekonnast väljaspool Hiinat tegelikult
kätte saab: Dola äpp, BytePlus ModelArk kataloog, Seed-OSS
tuletised? Ja kas eilne Seed 2.2 Preview muudab pilti?

## Loendusmeetod

Kontroll 2026-12-15: BytePlusi ametlik hinnaleht, äpipoodide
kirjed ja riiginimekirjad kolmandate osapoolte loendustena,
Hugging Face tuletiste loendus (repo, mis nimetab baasmudeli)
novembri seisuga, uudised 14.–15.12. Iga arv koos meetodiga;
äpilaadimised ei ole kasutajad ja tootja väide ei ole mõõtmine.

## Tabel: üks perekond, kolm ust, lipulaev ühe ukse taga

| Uks | Mis seal on | Mudel | Juurdepääs | Piir |
|---|---|---|---|---|
| Doubao äpp + Volcengine Ark (Hiina) | Doubao-Seed-2.1 Pro/Turbo/Lite, 14.12 alates Seed 2.2 Preview | kinnine, parameetrid avaldamata | Hiina konto, jüaan | äpp ainult Hiina/Hongkong/Macau poodides |
| Dola äpp (väljaspool Hiinat) | tarbijaassistent, endine Cici (2023-08), ümber nimetatud 2025-11 | Tõenäoline: Seed liin, täpne mudel avaldamata | tasuta + Plus/Pro/Max | USA, Kanada, India, Mandri-Hiina puuduvad; liidese 19 keele seas eesti keelt ei ole |
| BytePlus ModelArk API | dola-seed-2-1-turbo-260628, seed-2-0 pro/lite/mini/code | kinnine, 256K kontekst | USD, Johor ja osaliselt Dublin | Pro ja Lite puuduvad, 2.2 puudub |
| Seed-OSS-36B kaalud | Base, Base-woSyn, Instruct (2025-08-20) | 36B tihe, 512K kontekst, 12T tokenit | Apache 2.0, HF | üks põlvkond vanem kui lipulaev, hiljem avatud lipulaeva ei tulnud |

## Uudis: Seed 2.2 Preview, ainult Hiina ukse taga

**Fakt:** 14.12.2026 pani ByteDance Seed 2.2 Preview oma
kontoritöö agendi Doubao Worki ja Doubao kliendi mudelivalikusse
2.1 Lite ja 2.1 Pro kõrvale. Uus omadus: audio sisend, tugevam
multimodaalne mõistmine, tootja väitel agentvõime mängude
arenduses, Code to Video ja 3D modelleerimises. Piiratud aja
kvooditarve 0,05x ehk 95 protsenti alla tavahinna. Parameetreid,
konteksti, benchmarke, Volcengine API kirjet ega täisrelease'i
kuupäeva 15.12 avaldatud ei ole.

**Fakt:** 2.2 pidi tulema augustis 2026; Hiina meedia järgi
lükati edasi, sest juhtkond keelas välismudelite destilleerimise
otsetee ja Seed tiim pidi koodi, tööriistakutsed ja agentvõime
ise järele tegema. 08.12 võttis CEO Liang Rubo Seed Model
üksuse juhtimise enda kätte. Väljaspool Hiinat ei ole 2.2-st
jälge: BytePlus kataloogis ega Dola teadetes seda 15.12 ei ole.

**Teooria:** Kvoodi 0,05x hind on katseandmete ostmine
kasutajatelt enne täisrelease'i, nagu preview-vorm mujalgi.
Viivitus ja destilleerimiskeeld on sama lugu kahest küljest:
kinnise lipulaeva hind on see, et iga põlvkond tuleb oma
treeninguga valmis teha.

## Dola: suur äpp, väike raha, mudel nimetamata

**Fakt:** Dola (endine Cici, käivitus 2023-08-13 Malaisias,
Mehhikos, Indoneesias ja Filipiinidel, üksteist päeva enne
Doubao Hiina release'i) on ByteDance'i Singapuri firma SPRING
(SG) Pte. Ltd. äpp. Google Play märk 100M+ installi. Ühe
trackeri meetodiga novembris 2026 umbes 10,0M laadimist 30
päevaga (tipp aprill–mai 21,3M kuus), top-riigid Brasiilia
27,0%, Vietnam 17,9%, Tai 17,4%, Indoneesia 14,1%; äpipoe
sisemised ostud samal ajal umbes 39,1 tuhat USD 30 päevaga.
Laadimised ja raha lahknevad kolm suurusjärku: äpp on
levitamise, mitte müügi masin.

**Fakt:** Riigipiir on valik, mitte juhus. 07.12.2026 kontroll
36 App Store'i riigis: Dola 32-s, puudub USA-s, Kanadas,
Indias ja Mandri-Hiinas. Eesti on toetatud riikide nimekirjas
(FoxData poekirje), aga liidese 19 keele seas (inglise, araabia,
filipino, prantsuse, saksa, indoneesia, itaalia, jaapani, korea,
malai, portugali, vene, lihtsustatud ja traditsiooniline hiina,
hispaania, tai, türgi, usbeki, vietnami) eesti keelt ei ole.
Mudeli eesti oskust ei ole keegi avalikult mõõtnud.

**Fakt:** Dola ja Doubao liiguvad samas rütmis: versioon 15.8.0
mõlemal 16.11.2026 üheteistkümne minuti vahega poekirjete
järgi. Wikipedia/Wired järgi läks Dola veebruar–aprill 2026
Seed mudelitele üle; täpne mudel ja versioon äpis on
avaldamata.

**Teooria:** Dola on Doubao varjukülg geograafiliselt: sama
koodibaas ja rütm, teine nimi, teine firma, väiksemad turud
eespool ja USA/India teadlikult väljas. Atlasesse kuulub ta
varjatud mudeli näitena: sajad miljonid installid, mudeli nimi
puudub.

## BytePlus kataloog: Turbo jah, Pro ei

**Fakt:** BytePlus ModelArk ametlik hinnaleht (kontrollitud
14.12.2026) loetleb viis Seed LLM ID-d, kõik 256K kontekstiga:
dola-seed-2-1-turbo-260628 0,50/2,50 USD 1M tokenit (vahemälu
0,10, Flex pool), seed-2-0-pro ja code-preview 0,50/3,00 kuni
128K ja 1,00/6,00 üle selle, lite 0,25/2,00, mini 0,10/0,40.
Seed 2.1 Pro ja Lite BytePlusil ei ole; Volcengine'il on Pro
6/30 jüaani. Regioonid: Johor kõigi mudelitega, Dublin ainult
seed-2-0-lite; USA ei ole ModelArki riiginimekirjas
(21.04.2026 seisuga). Pension tuleb pakkidena: Seed 1.6, 1.8
ja varased 2.0 snapshotid lülitati 11.11.2026 välja, vähemalt
30 päeva etteteatamisega.

**Fakt:** Hindade vahe uste vahel on ebaühtlane: 2.1 Turbo
BytePlusil umbes 11 protsenti kallim kui Volcengine'i jüaanihind
dollarites, Lite ja Mini umbes 3–4x kallimad, pika prompti
astmed kohati odavamad (19.11.2026 võrdlus ametlike lehtede
järgi). Nimi "Doubao" rahvusvahelises kataloogis puudub
täielikult.

**Teooria:** Kataloog on astmeline avatus: välismaa saab
tööriista (Turbo ja vana põlvkond), Hiina saab lipulaeva
(Pro, Lite, nüüd 2.2 Preview). See on region-lock ilma
litsentsita: piir ei ole paberil, vaid menüüs.

## Seed-OSS tuletised: üks avatud mudel, üks suur laps

**Fakt:** Seed-OSS-36B (2025-08-20, Apache 2.0) on perekonna
ainus avatud tekstimudel: 36B tihe, GQA, 512K kontekst,
mõtlemiseelarve nupp, Base ka ilma sünteetiliste
instruktsiooniandmeteta (-woSyn) puhta järel treeningu
katseteks. HF loendus novembris 2026: Instruct 44 136
laadimist 30 päevaga / 460 823 kokku, 66 tuletist baasmudeli
nimetamise meetodiga; 14.12 lugemine näitas Instructil 60 904
ja Base'il 4 005 laadimist (teine meetod/aken, arvud ei ole
otse võrreldavad). Võrdluseks pakist 15: Qwen4-35B-A3B sai
1942 tuletist kaheksa päevaga.

**Fakt:** Suurim tuletis on Nous Researchi Hermes 4.3-36B
(2025-12-01, Apache 2.0), Seed-OSS-36B-Base peal, post-treenitud
Psyche hajusvõrgus 24 sõlme peal üle interneti, umbes 144k
tokenit sekundis, 5M näidet / umbes 60B tokenit. Nous väidab,
et hajustreenitud versioon võitis keskset oma testikogumil ja
et mudel on RefusalBench tipus; sõltumatut kinnitust siin ei
kontrollitud. Ülejäänud tuletised on peamiselt GGUF
kvantiseerimised (bartowski, mradermacher, second-state) ja
vähemalt üks abliterated versioon (Heretic v1.2.0).

**Teooria:** Seed-OSS on uurimisväljund, mitte ökosüsteemi
baas: üks põlvkond, üks suur laps (Hermes), ülejäänu
kvantiseerimine. ByteDance'i avatus on spetsialistide peal
(UI-TARS GUI-agent, Seed-Coder-8B MIT, BAGEL, SeedVR2),
lipulaev jääb kinniseks. Qweni ja DeepSeeki kõrval on see
kolmas Hiina tee: toode kinni, tööriistad lahti.

## Eesti nurk

**Fakt:** Eestist saab Dola äpi installida (toetatud riikide
nimekiri), liides eesti keeles puudub ja mudeli eesti number
puudub. BytePlus API on EL-i regioonis ainult seed-2-0-lite
Dublinis; Turbo jookseb Johoris. Seed-OSS-36B ja Hermes 4.3
on Apache 2.0 kaaludega ise majutatavad, eesti mõõtmist
kummalgi ei leitud.

**Teooria:** Eesti jaoks on Doubao perekond mõõtmata
võimalus, mitte valik: ainus aus samm on Dola/Seed eesti test
ühe protokolliga (EstLLM 8 testi API kaudu, kui konto saab)
ja Seed-OSS/Hermes kohalik mõõtmine. Ilma numbrita ei kuulu
ta eesti edetabelisse.

## Allikad

- BytePlus ModelArk hinnaleht (ametlik):
  https://ai.byteplus.com/ark/region:ap-southeast-1/docs/model-pricing
- Seed 2.2 Preview uudised 14.–15.12.2026:
  https://eastfrontier.com/2026/12/15/bytedance-previews-seed-2-2-ai-model-in-doubao-work-adding-audio-input/
  https://modelbrief.app/seed-2-2/
- Doubao/Seed perekonna kaart ja kataloogid:
  https://nhimg.org/bytedance-doubao-seed-llm-models-guide
  https://www.quidproquo.cc/posts/tech/2026-11-23-ai-model-family-bytedance-seed-en/
  https://www.mofcloud.com/blog/2026-11-19-byteplus-vs-volcengine
  https://limitdigest.com/guides/bytedance-seed-api-pricing/
- Dola riigid, laadimised, keeled:
  https://madrobot.blog/2026/11/03/dola-ai-bytedance-free-safe-countries/
  https://www.alphamoat.ai/en/app/dola-14452655
  https://doubao-english.com/can-you-use-doubao-outside-china/
  https://foxdata.com/en/app-marketing-analytics/com.larus.wolf/gp/UZ/
- Seed-OSS ja Hermes 4.3:
  https://huggingface.co/NousResearch/Hermes-4.3-36B/blob/main/README.md
  https://nousresearch.com/introducing-hermes-4-3
  https://zglg.work/en/ai/news/2026-12-14-bytedance-seed-updates-seed-oss-36b-open-models-on-hugging-face-with-instruct

## Järjekorda lisatud

165. Seed 2.2 täisrelease: Volcengine API kirje, hind, benchmarkid,
     kas BytePlus/Dola saavad 2.2 ja millal (pakist 52).
166. Dola/Seed eesti mõõtmine: EstLLM 8 testi BytePlus API kaudu
     (Turbo/Lite) ja Dola äpi eesti vestluskatse, konto tingimus
     enne (pakist 52).
167. Hermes 4.3 eesti mõõtmine ja Psyche hajustreeningu kordus:
     kas hajustreening võidab keskset sõltumatul testil
     (pakist 52).
