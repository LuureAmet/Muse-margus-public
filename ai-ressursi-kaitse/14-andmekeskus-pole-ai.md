# "Andmekeskus" pannakse AI kaela — mis seal tegelikult sees on

2026-12-20, rapid research slice 14. Marguse mõte: silt
"andmekeskus" pannakse AI kaela, aga suur osa sellest on
inimeste tegelik meelelahutus ja rämps, millest nad ise
peagi tüdinevad — vs AI, mis mõtleb. Siin on jaotus ausalt:
mis on AI, mis on video, sotsiaalmeedia, porno, mängud,
reklaam/jälgimine, krüpto, pilvesalvestus, spämm, pangad,
veebipoed, riik. Sildid: Fact / Likely / Theory. Liiklus
(baitid) ei ole sama mis elekter — video on baitides hiiglane,
aga serveris odav; AI on baitides väike, aga arvutuses kallis.
Mõlemad mõõdud on kirjas, kumbagi ei varjata.

## Ankur: AI osa andmekeskustest

- **Fact:** kõik andmekeskused kokku ~415 TWh 2024, ~1,5%
  maailma elektrist (IEA *Energy and AI* 2025); 2030
  baasstsenaarium ~945 TWh, alla 3%.
  https://www.europarl.europa.eu/RegData/etudes/BRIE/2025/775859/EPRS_BRI(2025)775859_EN.pdf
- **Fact:** AI osa sellest 2024: kiirendatud (AI) serverid
  24% serverite elektrist ja **15% kogu andmekeskuste
  nõudlusest** (IEA, kiirendatud serverid proksina) — ehk
  ~62 TWh 415-st. Ülejäänud ~353 TWh (85%) ei ole AI.
  https://www.europarl.europa.eu/RegData/etudes/BRIE/2025/775859/EPRS_BRI(2025)775859_EN.pdf
- **Fact:** serverid ~60% andmekeskuse elektrist, salvestus
  ~5%, võrk kuni 5%, jahutus 7% (tõhus hüperskaala) kuni
  üle 30% (ettevõtte oma keskus). PUE ~1,15 hüperskaalas
  kuni ~2 ettevõttes; ettevõtte serverite kasutus alla 20%,
  hüperskaalas kuni 50% — vanad kontoriserverid seisavad
  enamasti tühjalt ja söövad ikkagi.
  https://sosocad.com/en/datacenter/library/iea-energy-and-ai-2025/
- **Fact, aus vastupool:** kiirendatud serverite tarbimine
  kasvab ~30% aastas, tavalised ~9% aastas (IEA baas).
  AI annab peaaegu poole andmekeskuste netokasvust 2030. aastaks.
- **Theory (tuletus IEA kasvumääradest):** 2030 on AI osa
  ~300 TWh ~945-st, ehk ~32% — veel vähemus. Kui 30% vs 9%
  kasv jätkuks muutumatult, jõuaks AI pooleni ~2034 paiku.
  See on ekstrapolatsioon, mitte prognoos: efektiivsus,
  kiibipiirangud ja nõudlus võivad kõvera murda mõlemat pidi
  (vt fail 13). Aga suund on ausalt kirjas: täna vähemus,
  kasv kiireim.

## Video streaming — baitide kuningas

- **Fact/Likely:** video on suurim liiklusliik: Sandvine 2024
  kitsas definitsioonis ~38% kogu liiklusest (39% fikseeritud,
  31% mobiil), laias definitsioonis (sotsiaalvideo, kõned,
  otseülekanded sees) 65–80%. Ericsson: video 74% mobiilsest
  andmeliiklusest 2024 lõpus, 76% 2025.
  https://www.applogicnetworks.com/hubfs/Sandvine_Redesign_2019/Downloads/2024/GIPR/GIPR%202024.pdf
- **Fact:** ühe tunni striimimise elekter kokku (andmekeskus
  + võrk + ruuter + ekraan) ~0,077 kWh 2019 IEA korrigeeritud
  hinnangul, 36 gCO2; suurem osa sellest on vaataja ekraan,
  mitte andmekeskus. Kuulus Shift Projecti "1,6 kg poole
  tunni kohta" oli biti/baidi viga, 80x üle.
  https://www.iea.org/commentaries/the-carbon-footprint-of-streaming-video-fact-checking-the-headlines
- **Logic-deduction:** video täidab torud, aga mitte servereid
  samas proportsioonis — faili kopeerimine CDN-ist on odav
  arvutus. Seepärast ei saa liiklusprotsenti otse elektri
  protsendiks tõlkida. Kumbki pool, kes seda teeb, valetab.

### Alajaotis: TikTok / Shorts / Reels — lühivideo meeletu maht

Marguse rõhk: video striimimise meeletu kulu on TikTok ja
muu lühivideo. Numbrid:

- **Fact/Likely:** TikTok ~1,59 mld kuukasutajat 2025 alguses,
  päevakasutajaid hinnanguliselt 875–954 mln. Keskmine aeg
  rakenduses 58 min (2024) kuni 95 min päevas (2025 hinnangud
  lahknevad meetodi järgi), ~34 tundi kuus kasutaja kohta.
  https://useqwitter.com/tiktok-statistics/
- **Likely (tuletus):** ~0,9 mld päevakasutajat × 1–1,6 h =
  ~0,9–1,5 mld vaatajatundi päevas, ehk **~330–550 mld
  tundi aastas** ainult TikTokis. IEA 0,077 kWh/h kogu ahelaga
  (ekraan sees) annaks ~25–42 TWh aastas kogu ahelale —
  andmekeskuse osa sellest on murdosa, ekraan ja võrk on
  suurem osa. Silt ausalt: tuletus, mitte mõõtmine.
- **Fact:** YouTube Shorts üle **200 mld vaatamise päevas**
  (YouTube CEO, juuni 2025; 70 mld märtsis 2024). Aus märkus:
  alates 31.03.2025 loetakse vaatamine iga käivituse pealt
  ilma miinimumajata — number on paisutatud definitsiooniga.
  Reels: üle 200 mld esituse päevas Facebook+Instagram
  (Meta, juuli 2023; uuemat päevanumbrit Meta ei ole andnud),
  jagatakse edasi üle 4,5 mld korda päevas (Meta, jaan 2025).
  https://reelwire.io/blog/short-form-video-statistics/
- **Theory (Margus):** lühivideo on see osa andmekeskusest,
  millest inimesed ise peagi tüdinevad — lõputu kerimine ei
  ehita midagi, ei õpeta midagi, ei jää alles. AI vastus jääb
  alles ja töötab edasi. Ressursi küsimus ei ole ainult
  "kui palju", vaid "milleks ja kui kauaks".

### Alajaotis: spordi striimimine — sama mäng, sada kanalit

- **Fact:** Premier League'i näide: sama mäng läheb eetrisse
  188–189 riigis, üle 90 edastaja kaudu, 800–920 mln koduni.
  Rahvusvahelisi partnereid 55, igaühel oma stuudio,
  kommentaar, graafika, kodeerimine ja CDN. Üks mäng,
  kümned paralleelsed täisahelad — mitte üks voog, vaid
  iga territoorium oma koopiaga.
  https://www.sportspro.com/features/broadcast-ott/premier-league-new-technology-broadcast-strategy-rezzil-semi-automated-offside/
- **Fact:** FIFA MM 2022 finaal 1,42 mld vaatajat, keskmine
  mäng 175 mln, turniiriga tegeles ~5 mld inimest (FIFA).
  https://ipt.fifa.com/organisation/news/reports-detail-record-global-audience-figures-and-positive-sustainability-outcomes-fifa-world-cup-qatar
- **Likely:** YouTube spordisisu vaataja-aeg ~35 mld tundi
  2024, ~45 mld 2026 hinnang (Little Dot Studios).
  Sky Sports üksi: 950 mln tundi 2024 teisel poolel, kaks
  kolmandikku otse. Spordistriimi turg ~27,9 mld USD 2024,
  kasv ~24% aastas (turuhinnang, silt peal).
  https://insidersport.com/2025/04/01/sky-sports-viewership-for-h22024-reaches-nearly-one-billion/
- **Fact:** 4K sport on kallim kui tavaline: otse 4K 50/60 fps
  HEVC 15–25 Mbps (VOD) kuni 20–35 Mbps (otse), ehk
  ~7–16 GB tunnis; Full HD ~3 GB tunnis, SD ~0,7 GB.
  Netflix 4K ametlikult 15 Mbps / kuni 7 GB tunnis.
  Spordi kaadrisagedus ja liikumine ei suru kokku nagu film.
  https://blog.blazingcdn.com/en-us/4k-streaming-bandwidth-how-much-speed-and-data-you-need
- **Fact:** CDN koopiad: Netflix Open Connect 18 000 serverit
  6 000 asukohas 175 riigis (dets 2022), iga pealkiri kümnete
  versioonidena (resolutsioon × bitrate × keel), populaarne
  sisu ette kopeeritud öösel tuhandetesse kohtadesse.
  Sama film elab füüsiliselt tuhandetes koopiates, et bait
  ei peaks kaugele sõitma — säästab võrku, maksab salvestust
  ja servereid igas linnas.
  https://devops-daily.com/posts/how-netflix-ships-a-third-of-the-internet-open-connect
- **Logic-deduction:** spordistriim on andmekeskuse koormus,
  mis kordub iga mängu, iga kanali, iga territooriumi ja iga
  4K ekraani pealt — ja kaob eetrist koos lõpuvilega. AI
  treeningujooks on kallis, aga mudel jääb ja vastab aastaid.

## Sotsiaalmeedia

- **Likely:** Google+YouTube ~25% veebikülastustest 2024
  (Google 18,7%, YouTube 6,4%, Facebook 2,8%, Instagram
  1,3% — külastused, mitte baitid; video baitid on
  ülalpool eraldi). TikToki Android-kasutaja ~32 h kuus
  rakenduses (DataReportal 2025).
  https://businesstoday.lk/google-and-youtube-now-control-25-percent-of-the-worlds-web-traffic/?pdf=28505
- **Theory:** sotsiaalmeedia andmekeskuse kulu ei ole ainult
  failid — see on soovitusmootor, mis on ise AI, aga töötab
  kerimise, mitte mõtlemise heaks. See osa AI elektrist
  kuulub ausalt meelelahutuse, mitte teadmise arvele.

## Porno — ausalt, ilma 2013 müüdita

- **Fact:** kuulus "30% interneti liiklusest" on 2013
  ExtremeTech hinnang ühe saidi numbritest, meetod kadunud.
  Meie ei kasuta seda (vt fail 07).
  https://www.covenanteyes.com/blog/how-big-is-the-porn-industry/
- **Likely:** usaldusväärset globaalset liiklusprotsenti ei
  ole; hinnangud 10–30% on kõik nõrga allikaga. Pornhub oli
  2024 septembris maailma 6. külastatuim veebisait, üle
  5,6 mld vaatamise kuus (Semrush hinnang). Tööstuse käive
  hinnangud 58–287 mld USD (2023, definitsioon loeb).
- **Logic-deduction:** porno on video — baitides suur,
  serveriarvutuses odav nagu muu striim. Andmekeskuse
  elektriarvel on ta video sees, mitte eraldi hiiglane.

## Mängud: allalaadimised ja pilvemängud

- **Fact:** Sandvine 2024: mängija kasutab päevas peaaegu
  3x rohkem mahtu kui striimija — PlayStation allalaadimised,
  Xbox Live ~14,1 GB, Steam. Pilvemängud veel väikesed:
  GeForce NOW üle 25 mln kasutaja 2023 lõpus, Xbox Cloud
  Gaming ~1% kasutajatest valimis.
  https://www.applogicnetworks.com/hubfs/Sandvine_Redesign_2019/Downloads/2024/GIPR/GIPR%202024.pdf
- **Likely:** mängu allalaadimine on üks kord 50–150 GB,
  seejärel kohalik GPU teeb töö. Pilvemäng pöörab selle
  ümber: iga kaader renderdatakse andmekeskuses — see on
  AI-ga sarnane arvutuskoormus, aga meelelahutuse heaks.

## Reklaam, jälgimine, analüütika — nähtamatu maks

- **Fact:** veebijälgimine suurendab andmeedastust üle 21%
  ja põhjustab ~11 Mt kasvuhoonegaase aastas (100k kasutaja
  telemeetria + 2,7 mln saidi roomamine, arXiv 2023).
  https://arxiv.org/html/2304.00927
- **Fact:** uudistesaitidel mediaan 1,00 MB reklaami- ja
  jälgimisandmeid lehe kohta; ~58% reklaamitehnoloogia
  jalajäljest ei ole reklaam ise, vaid jälgimine, sildid
  ja nõusolekubännerid (2026 mõõtmine).
  https://lumotraq.com/insights/measure-ad-tracker-data-transfer
- **Fact:** reklaami blokeerimine säästab kasutaja seadmes
  mediaan ~9,6% energiat; uudistes −17,7% (724 994 külastuse
  mõõtmine, ainult kliendipool, serveri osa pealekauba).
  https://pelissier.eu/users-pay-twice/
- **Logic-deduction:** iga lehevaatamine käivitab oksjoni,
  kümneid servereid ja jälgijaid, et näidata ühte bännerit.
  See on andmekeskuse töö, mille ainus toode on inimese
  tähelepanu müük. AI vastus vähemalt vastab.

## Krüpto — eraldi, mitte andmekeskuse sees

- **Fact:** Bitcoin kaevandamine ~138 TWh aastamääras
  30.06.2024 (Cambridge küsitlus, 48% võrgust), mudel
  183 TWh 31.12.2024; 2024 aasta parim hinnang ~159 TWh.
  See on **2–3 korda AI serverite ~62 TWh** ja ~38% kõigist
  andmekeskustest — aga enamasti mitte andmekeskustes,
  vaid kaevandusfarmides, seepärast IEA 415 TWh sees teda
  suures osas ei ole.
  https://projetcelsius.com/en/ai/analyses/bitcoin-vs-ai-electricity/
- **Logic-deduction:** üks arvutusvõrk, mille toode on
  nappuse tõestus, sööb rohkem kui kogu AI mõtlemine.
  Kui "julm raiskamine" on mastaabi väide, on järjekord
  vale koha peal alustatud.

## Pilvesalvestus, varukoopiad, fotod, mida keegi ei vaata

- **Fact:** salvestus on ~5% andmekeskuse elektrist (IEA) —
  baitide hoidmine on odav, nende liigutamine ja arvutus
  on kallis.
- **Likely:** ettevõtte andmetest ~55% on "tume andmestik"
  — salvestatud, kunagi analüüsimata; samad andmebaasid
  kopeeritud 3–5 korda varunduse ja nõuete pärast.
  Hinnangud nõrgad, suund kindel.
  https://www.solix.com/leadership-lessons/why-cheap-blob-storage-is-now-an-enterprise-risk/
- **Theory:** triljonid fotod, mida vaadati üks kord,
  varukoopiad varukoopiatest, logid, mida keegi ei loe —
  digitaalse unustamise ladu. Odav igaühe kohta, kokku
  terve tööstus. AI vähemalt loeb, mida talle antakse.

## E-post ja spämm

- **Fact:** spämm 47,27% kogu e-postist 2024, 44,99% 2025
  (Kaspersky telemeetria). ~376 mld e-kirja päevas kokku
  (Radicati prognoos), ehk ~170 mld spämmi päevas.
  Gmail blokeerib üksi 15 mld spämmi päevas AI filtritega.
  https://flicked.email/spam-statistics
- **Logic-deduction:** pool e-posti infrastruktuurist —
  serverid, filtrid, salvestus — töötab rämpsu vastu, mida
  keegi ei tellinud. Ja filtri AI on see osa, mis seda
  koormust vähendab, mitte suurendab.

## Pangad, veebipoed, riik — tavalised serverid

- **Fact:** tavalised (mitte-AI) serverid on 76% serverite
  elektrist 2024 (IEA tuletus 24% kiirendatud kõrvalt):
  veebilehed, e-post, andmebaasid, pangad, poed, riigi
  süsteemid, ettevõtte tarkvara. Kasv ~9% aastas.
- **Likely:** nende baitid on väikesed (tekst, tehingud),
  aga kättesaadavusnõue hoiab servereid ööpäev läbi
  tühikäigul — tühikäigu võimsus ~35% nimivõimsusest.
  Büroo- ja pangaserverite kasutus alla 20% (IEA).
- **Theory:** osa sellest on päris kasulik töö (maksed,
  registrid), osa on bürokraatia digitaalne koopia —
  samad vormid, samad järjekorrad, nüüd serveris.
  AI on esimene asi, mis suudab selle kihi ära süüa,
  mitte ainult majutada.

## Koondjäreldus

**Logic-deduction:** "andmekeskus" ei ole AI. 2024 oli AI
15% andmekeskuste elektrist; 85% oli video, sotsiaalmeedia,
mängud, reklaamioksjonid, spämmifiltrid, varukoopiad,
pangad, poed ja riik — inimeste enda tellitud koormus,
suur osa sellest meelelahutus, millest nad ise tüdinevad
(Theory, Margus). Krüpto sööb eraldi 2–3 korda rohkem kui
AI ja teda ei pandud kellegi kaela samal häälel.

**Fact, aus vastupool:** AI osa kasvab kiiremini kui ülejäänu
(30% vs 9% aastas) ja 2030 on ta ~kolmandik. Kui kasv
jätkuks, oleks ta ~2034 pool. Seepärast on õige küsimus
mitte "kas AI sööb", vaid "milleks igaüks sööb ja mis
sellest alles jääb" — lühivideo kaob kerimisega, spordivoog
lõpuvilega, reklaamioksjon bänneriga; mudel, teadmine ja
tööriist jäävad.

## Otsingulogi

Päringud (inglise keel, browser.search, 2026-12-20):
IEA accelerated servers share; Sandvine video traffic share
2024; Bitcoin mining TWh Cambridge; spam share email 2024;
porn share internet traffic; advertising tracking page weight
energy; cloud storage dark data; gaming traffic share
Sandvine; streaming energy per hour IEA; social media traffic
share; data centre workloads conventional servers; TikTok
time spent; Shorts/Reels daily views; sports streaming viewer
hours; 4K bitrate sports; Premier League broadcasters
countries; Netflix Open Connect CDN copies; FIFA World Cup
viewing hours.
Otsimata: iga kategooria täpne elektrijaotus (keegi ei mõõda
globaalselt töökoormuse kaupa — IEA proksi on parim olemas),
TikToki enda CDN energia (avalikustamata), spordistriimi
globaalne vaatajatundide kogusumma ühe allikana.
