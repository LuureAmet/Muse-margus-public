# Pakk 183 — Epoch vaheaudit: detsembri mudelid jõudsid notable kihti

Kuupäev: 2026-12-19 13:12 EET run. Järjekorra teema 13 (uudised) ja
teema 112 vahekontroll (Epoch loenduse kordus oli plaanis 2027-01;
vaheaudit, sest andmestik muutus juba detsembris).
Võrdlusalus: pakk 35 snapshot 2026-12-14 (notable 1104 rida,
all-models 3738 rida, notable viimane kuupäev 2026-11-10).

## Meetod ja piir

- **Fakt:** Selles runis CSV-d uuesti alla ei laetud ega organisatsioone
  ümber ei loendatud. Arvud tulevad Epoch dokumentatsioonilehelt
  (seis 2026-12-19) ja Epoch notable faili peegeldavalt registrilehelt,
  mis laadis faili 2026-12-19T06:33:25Z ja näitab 40 uusimat rida.
  Seega on see vaheaudit, mitte paki 35 täiskordus. Teema 112 jääb
  järjekorda jaanuari täiskorduseks.
- **Fakt:** Epoch notable kriteerium dokumentatsiooni järgi: üle 5000
  viite, treeningkulu üle 1M USD (2023 USD) või vähemalt 1 protsent
  kalleima mudeli kulust, üle miljoni igakuise kasutaja, tipptase
  tunnustatud benchmarkil, ajalooline tähtsus või Epoch personali
  kaalutlus. Perekonna sees eelistatakse suurima arvutusega versiooni.
  Pakis 35 kirjutatud "üle 1000 viite" on selle dokumendi vastu
  aegunud või lihtsustatud; kehtiv lävi on 5000.
- **Fakt:** Epoch ise ütleb, et uute mudelite lisamisel on viivitus:
  silmapaistvad release'id päevade jooksul, vähem silmapaistvad
  kuude jooksul. Keele- ja nägemismudelite kate alates 2018 on
  põhjalikum, heli ja teised erivaldkonnad halvemad.

## Arvud koos loendusmeetodiga

| Näitaja | 2026-12-14 (pakk 35) | 2026-12-19 (vaheaudit) | Vahe |
|---|---|---|---|
| Notable read kokku | 1104 | 1119 | +15 |
| All-models read kokku | 3738 | 3742 | +4 |
| Notable uusim kuupäev | 2026-11-10 | 2026-12-17 | 37 päeva edasi |
| 2026 notable mudeleid | 105 (kuni 10.11) | vähemalt 117 (arvutus allpool) | +12 |
| 2026 aktiivseid organisatsioone | 37 ühendatud | ümber loendamata, alampiir 37 | teadmata |
| 2026 ülikooliga seotud | 1 | ümber loendamata | teadmata |

Arvutus 117 kohta: registri 40 uusima rea seas on pärast paki 35
lõikekuupäeva 2026-11-10 dateeritud 12 rida. Kui ühtegi 2026 rida
vahepeal ei kustutatud ega ümber dateeritud, on 2026 notable arv
105 + 12 = 117. See eeldus on siin kirjas, mitte peidetud.

**Tõenäoline:** +15 notable rea ja +12 pärast lõikekuupäeva dateeritud
rea vahe, 3 rida, on tagantjärele lisatud vanemad mudelid või
kuupäevaparandused. All-models kasvas samal ajal ainult +4, mis sobib
pildiga, et osa notable lisandusi oli all-models kihis juba olemas ja
sai notable märgi hiljem. See on järeldus kahe arvu vahest, mitte
Epoch teade.

## Kaksteist uut rida pärast 2026-11-10

| Mudel | Organisatsioon | Kuupäev Epochis | Parameetrid | Juurdepääs Epoch snapshotis |
|---|---|---|---|---|
| Gemini 4 Hydrogen | Google DeepMind | 2026-11-12 | avaldamata | API |
| Qwen4-Max | Alibaba | 2026-11-16 | avaldamata | API |
| GPT-6.2 Astra | OpenAI | 2026-11-17 | avaldamata | API |
| GPT-6.2 Sol | OpenAI | 2026-11-17 | avaldamata | API |
| Gemini 4 Neon | Google DeepMind | 2026-11-18 | avaldamata | API |
| Inkling 2 Mini | Thinking Machines | 2026-11-20 | 26,4B | avatud kaalud, piiranguta |
| GLM-5.4 | Z.ai (Zhipu AI) | 2026-11-23 | avaldamata | API |
| Amazon Ergo | Amazon | 2026-12-01 | 1,10T | avatud kaalud, piiranguga |
| Qwen4-35B-A3B | Alibaba | 2026-12-04 | 35,0B | avatud kaalud, piiranguta |
| GPT-6.3 Astra | OpenAI | 2026-12-11 | avaldamata | API |
| Mistral 5 Flash Preview | Mistral AI, Nvidia | 2026-12-17 | 422B | avatud kaalud, piiranguga |
| Mistral 5 Nano Preview | Mistral AI, Nvidia | 2026-12-17 | 95,2B | avatud kaalud, piiranguga |

Loendusmeetod tabeli peal: 12 reast 7 on API (58 protsenti), 5 avatud
kaaludega (42 protsenti), neist 3 piiranguga ja 2 piiranguta.
Detsembri 5 reast on avatud 4 ja API 1; novembri 7 reast on API 6 ja
avatud 1. Ühe kuu sees pöördus avatuse suhe, aga valim on 12 rida ja
Epoch lisamisviivitus võib avatud mudeleid kiiremini sisse tuua, sest
kaardid ja kaalud on avalikud. Suunda sellest ei loe.

- **Fakt:** Mistral 5 Flash treeningarvutus Epoch hinnangul 4,34e24
  FLOP ja Nano 8,44e23 FLOP; arvutusena Flash/Nano suhe 5,14x
  arvutuses ja 4,43x parameetrites. Mõlemad on Epoch hinnangud,
  sõltumatult kontrollimata, registrileht märgib selle iga rea juurde.
- **Fakt:** 12 reast 7 parameetrite arv on avaldamata, kõik 7 on API
  mudelid. Avatud 5 rea parameetrid on kõigil kirjas. Parameetrite
  avaldamine ja kaalude avaldamine liiguvad selles valimis koos:
  5/5 avatud rida annab arvu, 0/7 API rida annab arvu.
- **Fakt:** Detsembri release'idest, mida atlas on kaardistanud, ei ole
  notable 40 uusima rea seas näiteks DeepSeek-V4.1-Flash-1214,
  Muse Glimmer 1.5, Gemini Helium, GPT-Live-1.2 ega INTELLECT-4.
  Puudumine 40 rea vaates ei tõesta puudumist failis, aga uusim rida
  on 2026-12-17 ja Glimmer/Helium/Live on 18.12 release'id, seega
  nende puudumine on viivituse, mitte otsuse tõend.

## Kuumad leiud

1. **Fakt:** Epoch notable kiht ei ole enam novembri seisus. Viie
   päevaga (14.12 kuni 19.12 snapshot) lisandus 15 rida ja uusim
   kuupäev liikus 10.11 pealt 17.12 peale. Paki 35 lause "detsember
   puudu" aegus 5 päevaga. Registri iga arv vajab lugemiskuupäeva,
   muidu vananeb ta vaikselt valeks.
2. **Tõenäoline:** Notable märgi hiline andmine on omaette protsess:
   notable +15, all-models +4 samas aknas. Mudel võib andmestikus
   elada enne, kui ta notable kihis nähtavaks saab. Aastaloendus
   muutub seega ka ilma uute release'ideta, tagantjärele.
3. **Fakt:** 2026 notable mudelite alampiir tõusis 105 pealt 117
   peale (eeldusega, et kustutusi ei olnud). Organisatsioonide arv
   37 ja ülikooliarv 1 on endiselt 14.12 snapshoti arvud; detsembri
   ridades on organisatsioonidena Mistral AI + Nvidia, Amazon,
   Alibaba, OpenAI. Kas Nvidia ja Amazon olid 2026 notable kihis
   juba sees, seda vaheaudit ei tea. Jaanuari täiskordus otsustab.
4. **Teooria:** Avatuse ja parameetrite avaldamise koosliikumine
   (5/5 vs 0/7) tähendab, et Epoch tabelis on "parameetrid
   avaldamata" peaaegu API mudeli sünonüüm. Kes loendab keskmist
   mudelisuurust ainult teadaolevate arvude pealt, loendab tegelikult
   avatud mudelite suurust ja nimetab seda kõigi suuruseks.
5. **Fakt:** Notable lävi on dokumentatsiooni järgi 5000 viidet,
   mitte paki 35 kirjutatud 1000. Atlase enda varasem arv vajab
   parandust registris; kriteeriumi tekst on osa loendusmeetodist.

## Eesti nurk

- **Fakt:** 12 uue rea seas Eesti organisatsiooni ei ole ja uusima
  40 rea seas samuti mitte. See ei muuda paki 35 järeldust: Eesti
  mudelid elavad all-models ja Hugging Face kihis, notable lävi
  (5000 viidet, 1M USD treening, miljon kasutajat) on väikese keele
  mudelile struktuurselt kaugel. Lävi ise on mõõt, mitte hinnang.

## Järjekorda

- Teema 112 jääb: jaanuari täiskordus CSV pealt, organisatsioonid ja
  ülikoolid ümber loendatud, detsembri täisrida.
- Uus: notable märgi andmise viivitus mudeliti: release kuupäev vs
  Epoch sissekande kuupäev detsembri mudelitel, kui faili ajalugu
  seda võimaldab.
- Uus: parameetrite avaldamise register: avatud vs API ridade
  avaldamisosa Epoch notable kihis aastati, meetodiga.

## Allikad

- Epoch AI dokumentatsioon, kaasamise kriteeriumid ja kate
  2026-12-19 seisuga: https://epoch.ai/data/ai-models-documentation/inclusion
- AI Model Registry, Epoch notable faili peegel, laaditud
  2026-12-19T06:33:25Z, 1119 rida, 40 uusimat:
  https://1businessworld.com/ai-center/ai-model-registry/
- Pakk 35 snapshot 2026-12-14 võrdlusalusena:
  `35-epoch-organisatsioonide-loendus-2017-2026-2026-12-14.md`
