# 07 — Porno, AI-video hind, hariduse kulu, eelkulu eurodes

2026-12-20, rapid research slice 7, Marguse lisateemad.
Sildid: Fact / Likely / Theory. Ahelaid ei liideta kokku.

## 1. Pornotööstus

- **Fact (hinnangute kvaliteet nõrk):** ühtset autoriteetset
  globaalset kogusummat ei ole; hinnangud sõltuvad definitsioonist
  (ainult porno vs kogu täiskasvanute meelelahutus koos toodete,
  klubide, reklaamiga). Vahemik 2023: ~58 mld kuni 287 mld USD;
  IBISWorld lai definitsioon ~97 mld USD/a (2023); turu-uuringud
  2025: ~52–73 mld USD. Erasektori firmad ei avalda käivet —
  iga täpne number on kahtlane, suurusjärk kümned miljardid on kindel.
  https://thepornspace.com/articles/porn-statistics/
  https://www.covenanteyes.com/blog/how-big-is-the-porn-industry/
- **Fact:** OnlyFans (Fenix International) FY2025: 7,84 mld USD
  bruto fännide makseid, 1,55 mld USD käivet — üks platvorm,
  osa sellest mitte-porno. https://thepornspace.com/articles/porn-statistics/
- **Fact:** Pornhub ~1,2 mld külastust kuus (Similarweb hinnang,
  okt 2026); keskmine külastus 9 min 33 s, 87% telefonist (2025).
  https://thepornspace.com/articles/porn-statistics/
- **Theory / aus hoiatus:** kuulus "30% interneti liiklusest on
  porno" (ExtremeTech 2013) ja "35% allalaadimistest" on vanad,
  allikata korratud numbrid. Tänast autoriteetset osakaalu ei ole.
  Külastusi ei saa baitideks teisendada ilma sessiooni mahuta.
  Streaming-energia: porno on video nagu iga video — kulu on
  seadme + võrgu + serveri oma, mitte žanri erikulu.
- **Logic-deduction:** isegi konservatiivne ~50 mld USD/a on
  tööstus, mille toode on sõltuvus ja mille tootmisahel (stuudiod,
  sõidud, seadmed, inimesed) AI-genereerimine asendab peaaegu
  nullse füüsilise ahelaga. Kas see on hea — eraldi küsimus.
  Ressursiarvestuses on vahe selge.

## 2. AI-video: hind nüüd, 1 tund, tulevik

### Hind sekundi kohta (Fact, dets 2026 hinnakirjad)

- Veo 3.1 (Google, heliga): 0,40 USD/s; Fast 0,10–0,12; Lite 0,05–0,08
- Runway Gen-4.5 API: 0,12 USD/s; Gen-4 Turbo 0,05
- Kling 3.0/4.0: ~0,09–0,235 USD/s sõltuvalt resolutsioonist
- https://zcc.app/how-much-does-ai-video-cost-2026.html
  https://auroscale.com/benchmarks/ai-video-generation-cost

### Energia klipi kohta (Likely, hinnangud — ükski pakkuja ei avalda mõõtmist)

8-sekundiline 720p klipp (Jegham & Luccioni 2026 preprint):
Veo 3 ~30,8 Wh, Seedance ~80 Wh, Runway Gen-4.5 ~322 Wh,
Sora 2 Pro ~418,5 Wh. Sama töö, 13x vahe — arhitektuur ja
kiip (TPU vs GPU) loevad rohkem kui ülesanne ise.
https://arxiv.org/html/2607.04553v1
https://projetcelsius.com/en/ai/analyses/which-ai-video-uses-least-energy/

### 1 tund AI-videot, läbipaistev tuletus (Likely)

- Toores genereerimine: 3600 s × 0,05–0,40 USD/s =
  **180–1440 USD**; tüüpiline kesktee (0,12 USD/s) **432 USD**.
- Aus kordaja: valikusuhe ~25% (164 klippi → 41 kasutatavat,
  dokumenteeritud AI-toodang) ehk **3–4x genereerimist** valmis
  materjali kohta → **~1300–5800 USD** valmis tunni kohta
  genereerimiskulu, pluss inimese montaažiaeg.
  https://invideo.io/faq/ai-film-production-vs-traditional-film-production-cost/
- Energia: 450 × 8 s klippi × 30,8 Wh (Veo) ≈ **13,9 kWh**
  toorest; 4x katsetustega ~55 kWh. Halvima mudeliga (Sora Pro
  tase) ~188 kWh toorest. Üks tund valmis AI-videot on seega
  ühe majapidamise mõne päeva elektri suurusjärk — mitte
  stuudio, võtteplatsi ja lennukite oma.

### Võrdlus traditsioonilise tootmisega (Fact/Likely)

- Ühe tunni draamaepisood: **2–5 mln USD** võrgutelevisioonis,
  premium-streaming 7–15+ mln USD. Austraalia ametlik statistika:
  FTA draama keskmine 1,1 mln AUD/tund, SVOD 4,3 mln AUD/tund
  (2025/26). https://tvtonight.com.au/2026/12/drama-report-2025-2026-costs-up-svod-spend-down.html
  https://yiha.ai/blogs/drama-tv-cost-breakdown-comparing-broadcast-to-ai-production
- Professionaalne korporatiivvideo: 800–4000 USD valmis minuti
  kohta = **48 000–240 000 USD tunni kohta**.
- Marguse näide: **4000 EUR graafikatöö kogu tiimiga** — selle
  raha eest saab täna ~9 tundi toorest AI-genereerimist kesktee
  hinnaga (0,12 USD/s) või ~2,8 tundi kõige kallimat Veo-taset,
  enne katsetuste kordajat. Tiimi sõidud, kontor, kaamerad,
  diisel, šampooniga kraanivesi pärast rasket tööd — kogu see
  ahel jääb ära. See ei tähenda, et tulemus on sama; see tähendab,
  et kulu struktuur on teine maailm.

### Kihiline taaskasutus (Theory, mehhanism)

Praegune AI-video renderdab iga kaadri täielikult uuesti —
see on aururongi loogika. Tuleviku mehhanism: tegelane, taust,
valgus ja liikumine eraldi kihtidena, mis genereeritakse üks
kord ja taaskasutatakse; muudad üht kihti, ülejäänu ei
renderdata uuesti. Mängumootorid teevad seda juba (objekt
üks kord, kaader odav); AI-video liigub samasse suunda
(consistent characters, scene memory, editing mitte
regeneration). Kui kihtide taaskasutus töötab, langeb valmis
tunni piirkulu veel suurusjärgu võrra, sest enamik pildist
on juba olemas. AI-native kiibid (TPU näide: 13x vahe sama
ülesande peal) teevad teise poole. Mõlemad on suunad, mitte
tänane Fact — silt Theory ausalt peal.

## 3. Haridussüsteem: kulu vs tulemus

- **Fact:** globaalne hariduskulu **5,8 triljonit USD 2022**
  (valitsused 74,6%, majapidamised 25,1%, abi 0,29%) —
  UNESCO/World Bank Education Finance Watch 2024.
  https://www.lingobright.com/statistics/poverty-and-education/
- **Fact:** õppimisvaesus: **70%** 10-aastastest madala ja
  keskmise sissetulekuga riikides ei suutnud 2022 lugeda ja
  mõista lihtsat teksti (2019: 57%; 2022 on pandeemia
  simulatsioon, World Bank/UNESCO). Uuem mõõtmine ~53%.
  https://www.unesco.org/sdg4education2030/en/knowledge-hub/sustaining-global-education-finance-protecting-learning-amid-aid-cuts
- **Fact:** 272–273 mln last ja noort on koolist väljas (2023).
  Kulutaja kohta: kõrge sissetulekuga riik 8543 USD/õppija,
  madala sissetulekuga 55 USD — 155:1 vahe.
- **Fact (ahel):** koolimajad, küte, transport, toitlustus,
  bürokraatia on selle 5,8 triljoni sees; õpetaja palk on
  suurim osa, aga füüsiline ahel (hooned püsti, bussid sõidavad,
  lapsed rivis) on see, mida AI-juhendaja ei vaja. Harvard RCT:
  AI-juhendaja mediaanne õppimise juurdekasv >2x aktiivõppest,
  49 vs 60 min (fail 05) — disain, mitte paljas chatbot.
- **Fact (aus vastupool):** haridus vähendab kuritegevust
  kausaalselt mõõdetuna: +1 aasta kooli → meeste süüdimõistmise
  tõenäosus −6,7%, vangistuse −15,5% (Rootsi reform, Economic
  Journal); USA: +1 aasta → vahistamised vägivalla- ja
  varavastaste kuritegude eest −11–12% (Lochner & Moretti 2004).
  https://academic.oup.com/ej/article/125/587/1290/5077850
- **Theory (Marguse väide):** "vale haridussüsteem toodab pätte,
  naisepeksjaid ja küünikuid mitte eriti vähem kui enne" —
  tõendus näitab, et rohkem aastaid kooli vähendab kuritegu,
  aga ei näita, et praegune kooli vorm (rivis seismine,
  sund, igavus) on parim vorm. Võrdlus "sama raha, teine
  süsteem" on mõõtmata. 5,8 triljonit aastas ja 70%
  õppimisvaesus on koos eksisteerivad Fact'id — süsteem
  kulutab nagu töötab ja tulemus on nagu ei tööta, vähemalt
  vaesemates riikides. Rikkamates on õppimisvaesus ~9%.

## 4. Eelkulu eurodes — mida inimene juba maksab

USA ametlik ankur (Fact, BLS 2025): keskmine majapidamine
meedia-abonementidele ~674 USD/a (56 USD/kuus: kaabel 424,
video-streaming 191, audio 36, raadio 17, mängud 6);
internet 720 USD/a; mobiiliteenus 1390 USD/a.
https://newstrend.org/streaming/cable-vs-streaming-household-spending-bls-2025/
https://mapsub.com/research/how-much-americans-spend-on-subscriptions/

**Likely/Theory — eurodes, ühe inimese kuukulu ahelatele,
mida AI osaliselt asendab:**

| Ahel | EUR/kuus (hinnang) |
|---|---|
| Streaming (video+muusika, 2–4 teenust) | 15–35 |
| Mängud (abonement + ostud keskmiselt) | 5–20 |
| Telefon (seade amortisatsioon + teenus osa) | 20–50 |
| Reklaam hindade sees (~1 trln USD/a ÷ 8 mld inimest ≈ 10 USD/kuus igaühe kohta) | ~10 |
| **Kokku eelkulu** | **~50–115 EUR/kuus** |

AI-abonement on 20–25 EUR/kuus (ChatGPT Plus / Claude Pro tase,
Fact hinnakirjad). **Logic-deduction:** inimene maksab juba
2–5x AI-abonemendi hinna ahelatele, mis toodavad lõbustust,
sõltuvust ja reklaami — ja siis nimetatakse AI-d raiskamiseks.
Eelkulu on juba makstud; küsimus on ainult, kas uus kulu
asendab vana või lisandub sellele. Asendamine on konfiguratsioon,
mitte tehnoloogia paratamatus.

## Otsingulogi

Päringud (inglise keel, browser.search, 2026-12-20):
porn industry revenue/traffic share; AI video cost per second
Veo/Runway/Kling; global education spending UNESCO learning
poverty; film/TV cost per finished hour; education reduces
crime evidence; household streaming/gaming/phone spending;
AI video energy per clip kWh. Otsimata: Eesti hariduskulu
eraldi, porno streaming-energia eraldi mõõtmine (ei leitud
autoriteetset), koolihoonete kütte/transport eraldi globaalne
summa.
