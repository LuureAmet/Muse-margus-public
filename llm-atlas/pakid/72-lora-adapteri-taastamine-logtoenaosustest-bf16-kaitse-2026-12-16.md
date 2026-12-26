# Pakk 72 — LoRA adapteri taastamine API log-tõenäosustest: parameetrid, bf16 piir, kaitse teenusepakkujale

Kuupäev: 2026-12-16 01:57 EET. Teema 51 järjekorrast (pakist 21).
Sildid: Fakt / Tõenäoline / Teooria. Ilma moraalita, tehnoloogia ja ajalugu.
Lekkinud kaalude linke ei ole, midagi alla ei laaditud, kontosid ei loodud.
Uudiste kontroll: viimase ~45 minuti uut keelemudelit ei leitud; detsembri
16. päeva uudistest lisati järjekorda Blackbox Arena ja Qwen-SVG (osa 7).

## 1. Lühike vastus

**Fakt:** Che, Niu, Zhang ja Xu (University of North Carolina at Charlotte)
näitasid arXiv 2612.00549-s (esmateade 2026-12-02), et avaliku baasmudeli
peale treenitud salajane LoRA adapter on taastatav parameetri täpsusega
ainult tavalise järeldusliidese järgmise tokeni log-tõenäosustest, tavaliste
tokenitega promptidest ja avalikust baasist. See ei ole käitumise
imiteerimine ega distilleerimine: taastatakse adapteri enda arvud
(query ja value juurdekasvud igas kihis).

**Fakt:** GPT-2 small, rank-1 adapterid tekstil treenitud: 5000 prompti
taastab iga kihi query/value juurdekasvu suhtelise veaga 10^-8; kloon ja
ohver on topeltäpsuse ümardamise piires eristamatud. Sama protseduur töötab
rank-4 ja rank-8 adapteritel ja kandub üle Llama-3.2-1B peale. Promptide
arvu alampiir on mudeli dimensioon ja piir on tihe: GPT-2 puhul d=768,
m=768 juures on veapiir veel 0,017–0,032, m=784 juures langeb alla 10^-14
(paberi tabel 4).

**Fakt:** Ainult top-20 või top-5 log-tõenäosuse tagastamine taastamist ei
takista, kui kasutatakse pikemaid prompte. Siduv piir on ohvri aritmeetika:
bf16 serveerimise all jäävad taastatud parameetrid tõest 10–20% kaugusele,
aga kloon käitub ohvri enda uuesti paigaldamise müra 10% sees, nii
simulatsioonis kui päris serveerimisvirnas (vLLM). Autorite kokkuvõte:
liidese kaitse määrab täpsus, kärpimine ja müra, mitte juurdekasvu suurus.

**Teooria:** Adapter ei ole enam "ainus omandiõigusega osa, mis jääb
serverisse". Kui baas on avalik ja liides annab log-tõenäosusi, on adapter
matemaatiliselt loetav väljundist. Kaitse ei ole adapteri peitmine, vaid
liidese infohulga ja täpsuse valik. See muudab paki 47 adapterite majandust:
mitme adapteri serveerimine ühe baasi peal on odav, aga iga adapteri
saladus sõltub serveerimise numbriformaadist, mitte litsentsist.

## 2. Rünnaku eeldused ja meetod

| Eeldus / samm | Sisu | Silt |
|---|---|---|
| Ründaja teab | arhitektuuri, tokeniserit, avalikke baaskaale, milliseid projektsioone adapter muudab, ranki r | Fakt (paberi ohumudel) |
| Ründaja ei tea | adapteri juurdekasvu, treeningteksti | Fakt |
| Ründaja saab | saata tavalisi tokeneid, lugeda järgmise tokeni log-tõenäosusi | Fakt |
| Ründaja ei saa | sisestada reaalarvulisi vektoreid, lugeda sisemisi aktivatsioone, eeldada täpset arvutust | Fakt |
| Trikk | kahe tokeni pikkused promptid: igal attention-peal on üks vaba kaal, iga vastus muutub lineaarvõrranditeks adapteri kohta | Fakt |
| Kaks teed | täisjaotus täistäpsusega: kahe tokeni ahel kiht kihi haaval; kärbitud või bf16: üks otsene sobitus pikemate promptidega, bf16 all ridge | Fakt |
| Piirangud | otsene sobitus jooksis otsast lõpuni ainult GPT-2 rank-1 peal; bf16 ridge lahendused lineariseeriti tõelise juurdekasvu juures; suurim testitud mudel umbes 1B | Fakt (paberi piirid, teisejärguline kokkuvõte) |

**Fakt:** Käitumise truudus on parameetrivea suhtes ruuduline kuni
suhtelise häiringuni 0,3 (paberi joonis 6): väike parameetrivahe annab
palju väiksema käitumisvahe. Seepärast on bf16 10–20% parameetriviga
käitumises peaaegu nähtamatu — kaitse parameetritele on üks numberkoht,
käitumisele peaaegu olematu.

**Fakt (bf16 tabel 6, GPT-2 small):** 16-tokenilised promptid, täisjaotus,
10 000 päringut: kogu adapteri viga epsilon 0,20 vähimruutudega ja 0,12
ridge'iga; klooni truuduse suhe uuesti paigaldamise müra suhtes 1,09 ja
1,06. Top-20, kõik positsioonid, 64-tokenilised promptid: epsilon 0,11,
suhe 1,10. vLLM-is serveeritud GPT-2: epsilon 0,155, suhe 1,06. Meetod:
üks adapter ridade kaupa, 64-tokeniline rida halvim kolmest.

## 3. Sugupuu: kolm varastamisviisi, kolm kaitset

| Viis | Mida saadakse | Näide | Kaitse omanik |
|---|---|---|---|
| Käitumise kloon (distilleerimine) | õpilasmudel, mis vastab sarnaselt | Tramèr jt 2016 ennustus-API-d; 2025 süüdistused väljundite distilleerimisest | API toode, kuritarvituse meeskond |
| Arhitektuuri faktid ja viimane kiht | peidetud dimensioon, väljundprojektsiooni maatriks sümmeetria täpsusega | Carlini jt 2024: OpenAI ada/babbage alla 20 USD, dimensioonid 1024 ja 2048; gpt-3.5-turbo projektsioon hinnanguliselt alla 2000 USD, logit_bias + logprobs trikiga | API disain |
| Adapteri parameetrid | salajase LoRA juurdekasvud kiht kihi haaval | Che jt 2026-12: GPT-2 rank-1 10^-8, Llama-3.2-1B ülekanne | serveerimise täpsus ja liidese infohulk |

**Fakt:** Carlini rünnaku võimaldaja — logit_bias mõjus tagastatud
top-logprobidele — parandati pärast avalikustamist OpenAI poolt. Uus
paber ei vaja logit_bias-i: piisab log-tõenäosustest endast, kui baas on
avalik. Eelkäijatena nimetab paber Bhattamishra jt, Kim ja Kim, Wang jt
ja Xu jt (kõik 2026).

**Tõenäoline:** Mida avalikum baas, seda nõrgem adapteri saladus. Kinnise
baasi peal sama meetod ei tööta, sest ründaja ei saa baasi vastust ise
arvutada ega vahet adapteri arvele panna. Seega on avatud baas + kinnine
adapter + logprobs API kombinatsioon omaette juurdepääsuvorm registris:
kaalud kinni, aga matemaatiliselt loetavad.

## 4. Kaitse teenusepakkujale: mis töötab, mis ei tööta

| Meede | Mõju paberi järgi | Hind kasutajale |
|---|---|---|
| Top-20 / top-5 kärpimine üksi | ei takista; sunnib pikemaid ja rohkem prompte | madal |
| Kõigi promptipositsioonide log-tõenäosuste kinni hoidmine + kärpimine + bf16 koos | peatas rünnaku testitud eelarvetel (teisejärguline kokkuvõte) | madal |
| bf16 serveerimine | parameetrid 10–20% kaugel, käitumine peaaegu sama | null, see on vaikimisi |
| Log-tõenäosuste ümardamine / Gaussi müra | paberi tabelid 7–8: jääkpõrand ja kasutaja kadu kasvab müra ruuduga | mõõdetav kvaliteedikadu |
| Logprobs üldse mitte tagastada | eemaldab selle tee; käitumise distilleerimine jääb | kaotab logprob-rakendused |
| Kampaania tuvastus ja piiramine | rünnak näeb välja nagu raske legitiimne liiklus; eristab katvuse muster, mitte üks päring | valepositiivsed |

**Teooria:** Kaitse on kihiline kulumine, mitte tulemüür: tagasta vähem
infot, serveeri madalama täpsusega, piira mahtu ja jälgi katvuse mustrit.
Ükski meede üksi ei hoia adapterit salajas, kui log-tõenäosused on
täpsed. Atlase registrisse kuulub mudeli kaardile uus väli: liidese
infohulk (täisjaotus / top-k / ainult tekst), serveerimise täpsus ja
kas baas on avalik. Nendest kolmest loeb adapteri saladuse aste.

## 5. Eesti nurk

**Fakt:** Paki 45 eesti LoRA adapterid (Perti keelekiht ja teised, vähemalt
7 adapterit 5 repos) on avalikud; varastamise küsimus ei puuduta neid.
Puudutab see eesti teenust, mis serveerib kinnist adapterit avaliku baasi
peal logprobidega: näiteks tulevane Bürokrati või ettevõtte eesti
kohandus Qwen/EuroLLM baasil.

**Teooria:** Väikese keele adapter on väärtuslikum sihtmärk, sest selle
treeningandmed on napid ja adapter kannab suure osa keeleoskusest.
Ranki ja projektsioonide teadmine on ainus eeldus, mida teenus saab
varjata; baasi nimi lekib tavaliselt dokumentatsioonist või käitumisest.
Eesti mõõtmine: sama rünnak EuroLLM-9B või EstLLM-8B baasi + sünteetilise
eesti adapteri peal, bf16 ja fp32, top-5 ja täisjaotus, mõõdikuna
parameetriviga ja EstLLM 8 testi skoor kloonil versus ohvril. Järjekorda.

## 6. Arvud koos meetodiga

- **Fakt:** 5000 prompti, GPT-2 small rank-1, suhteline viga 10^-8
  (paberi abstrakt; kahe tokeni ahel, täistäpsus).
- **Fakt:** Alampiir m vähemalt d; GPT-2 d=768: m=500 veapiir 0,53,
  m=768 piir 0,017–0,032, m=784 piir alla 10^-14 (tabel 4, kolm adapterit).
- **Fakt:** bf16, 10 000 päringut: epsilon 0,11–0,20 sõltuvalt prompti
  pikkusest, kärpimisest ja lahendajast; truuduse suhe 1,06–1,10
  uuesti paigaldamise müra suhtes (tabel 6).
- **Fakt:** Carlini 2024 võrdlus: ada/babbage projektsioon alla 20 USD,
  gpt-3.5-turbo hinnang alla 2000 USD (teisejärgulised kokkuvõtted).
- **Tõenäoline:** Suuremate mudelite (7B+) ja kõrgema ranki (32–64)
  hind kasvab promptide arvus vähemalt dimensiooniga; otsest mõõtmist
  üle 1B ei ole. Arv ilma mudeli suuruseta ei tähenda midagi.

## 7. Uudiste kontroll 2026-12-16 01:12–01:57 EET

**Fakt:** Uut keelemudelit selles aknas ei leitud (otsingumeetod: uudiste
otsing 16.12 release'ide kohta). 16.12 päeva lugudest: DeepSeek
V4.1-Flash-1214 Blackbox Arena tipus, 37/100 häkkimisülesannet, Ergo 1.0
ja Claude Opus 5 ees (AI Daybook kokkuvõte); Qwen-SVG genereerib pilti,
teksti ja heli puhta koodina; freefall avatud lähtekoodiga hääle- ja
ekraaniagent macOS-ile Skydive kõrvale; Grafana O11y-1 Flash (10.12,
Qwen3.8-27B fine-tune umbes 12 000 pöördega, Apache 2.0). Kõik
järjekorda kaartidena, mitte kohe pakiks.

## 8. Allikad

- Che, Niu, Zhang, Xu, Recovering LoRA Adapter Weights from
  Log-Probabilities, arXiv 2612.00549, esmateade 2026-12-02:
  https://thelatestinai.com/papers/2612.00549?density=list
  ja https://pub-ai.com/radar/papers/2612.00549
- Kokkuvõte piirangutega: https://www.nwsrm.com/articles/lora-adapter-weights-from-logprobs/
- Model extraction ülevaade ja Carlini 2024 arvud:
  https://appscale.blog/en/blog/model-extraction-api-query-distillation-watermarking-defence-2026
  ja https://www.aicassindra.com/blogs/llm_security/model_stealing.html
- logit_bias parandus ja fine-tuning API kõrvalkanali katse:
  https://anshuln2.github.io/blog/ft-logits/
- Uudised: https://sguys99.github.io/global-ai-news/en/edition/2026-12-16/
  ja https://radar.sharpener.ai/reports/2026-12-15-en.html
  ja https://haderach-ram.github.io/openclaw-radar/newsletter/2026/12/15/newsletter-034.html
