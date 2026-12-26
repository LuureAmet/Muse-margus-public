# Pakk 155 — Claude Quick Write dikteerimine, Unlimited-SVG kaart, Astra jälgimisväidete audit

Kuupäev: 2026-12-18 16:12 EET run. Teema: järjekorra ülemine punkt 13,
uued huvitava omadusega mudelid ja kasutused viimaste uudiste hulgast.
Kolm leidu, üks ühine joon: mudel liigub vestlusaknast välja — teiste
äppide sisse kirjutajaks, pildi koodiks ümberkirjutajaks ja video
taga peituva info lugejaks. Sildid Fakt / Tõenäoline / Teooria täpselt.
Arvud koos loendusmeetodiga; arvutusena saadud arv on nii märgitud.

## 1. Claude Quick Write — dikteerimine teiste äppide sees (Anthropic, 17.12.2026)

**Fakt:** Anthropic tõi 17.12.2026 beetas välja Quick Write'i Claude
Desktopi rakenduses (macOS, Windows, Linux X11; Wayland toetamata):
kasutaja hoiab klahvikombinatsiooni all ja räägib, tekst ilmub kursori
kohale peaaegu igas teises äpis või veebilehel. Kolm režiimi: puhas
dikteerimine (valikuliselt täitesõnade ja eneseparanduste eemaldamisega,
"Clean up dictation"), häälega käsk mustandi kirjutamiseks või valitud
teksti ümberkirjutamiseks, ja tekstikäsk ilma akent vahetamata.
Dikteerimisseanss on piiratud kahe minutiga. Plaanid: Free, Pro, Max,
Ultra; Team ja Enterprise veel mitte. Terminalides ja parooliväljadel
ei tööta. Heli ei salvestata, aga päringud ja puhastatud dikteerimised
salvestatakse tekstina ja need loevad plaani kasutuslimiidi sisse,
kuigi vestlusajalukku ei ilmu. Mudeli nime ega versiooni Anthropic
selle kihi kohta ei avalda.

**Fakt:** samal päeval kasvas dikteerimise keelte arv 23 pealt 60 peale
(arvutusena 2,61x) ja häälemode'i keelte arv 15 pealt 50 peale
(arvutusena 3,33x), kõikidel plaanidel, inglise keelest erinevad keeled
beetas. Lisandus ka mobiilne elavtõlge (Pro/Max/Ultra beeta, 50 keelt)
ja häälega ülesannete andmine (slaidid, tabelid).

**Fakt, eesti nurk:** Claude'i abi keskuse dikteerimise keelte
nimekirjas (uuendatud 17.12.2026) on eesti keel sees, koos läti ja
leedu keelega. Atlase loendus: nimekirjas on täpselt 60 nime, seega
väide "60 keelt" ja nimekiri klapivad üks-ühele — loendusmeetod on
nimekirja nimede lugemine, mitte tootja väite kordamine. Kvaliteedi
number eesti keele kohta puudub: ei WER-i ega puhastuse täpsust ei ole
avaldatud, ja kas Quick Write'i puhastuskiht töötab eesti keeles sama
hästi kui inglise keeles, on mõõtmata. Võrdluseks atlase varasemad
pakid: Apple'i autoparandus on eesti keeles sees, aga ennustus ja
libistamine väljas (pakk 75); Gmail Smart Compose ja Workspace Gemini
eesti keelt ei kata (pakk 75). Claude dikteerimine on seega esimene
suure labori süsteemülene kirjutamiskiht, kus eesti keel on
nimekirjas sees — nimekirjas, mitte veel mõõdetuna.

| Väli | Quick Write (17.12.2026) |
|---|---|
| Firma / riik | Anthropic, USA |
| Tüüp | varjatud kiht: ASR + puhastus-LLM teiste äppide sees |
| Mudel | nimetu, versioon avaldamata |
| Juurdepääs | Desktop beeta, Free/Pro/Max/Ultra, Team/Enterprise mitte |
| Piirangud | 2 min seanss, terminal ja parooliväljad väljas, Wayland väljas |
| Arveldus | loeb plaani limiidi sisse, vestlusajalukku ei ilmu |
| Keeled | dikteerimine 60 (eesti sees), häälemode 50, mitte-inglise beeta |
| Huvitav omadus | kirjutab teiste äppide sisse, mitte oma aknasse |

**Teooria:** dikteerimine on muutumas omaette mudeliklassiks nagu
otsustusmudelid ja kaitsekiht: kaks mudelit järjest (kõnetuvastus ja
puhastav keelemudel), oma mõõdupuu (sõnaviga pluss puhastuse vead:
mida eemaldati õigesti, mida eemaldati valesti) ja oma arveldus
(limiidi sisse, ajalukust väljas). Registrile on vaja välju: kas
puhastus on sees, kas toores transkriptsioon on kättesaadav, kas
kasutus loeb limiiti ja kas see ilmub ajaloos. Eesti keelele on
puhastus riskantsem aste kui transkriptsioon: täitesõnade eemaldamine
inglise malli järgi võib eesti lauses ära võtta sõnu, mis kannavad
tähendust. Mõõtmisprotokoll järjekorda teemana 542.

## 2. Unlimited-SVG — pilt koodiks 0,5B aktiivse parameetriga (Baidu, 01.12, bench 16.12.2026)

**Fakt:** Baidu ERNIE multimodaalne tiim avaldas 01.12.2026 mudeli
Unlimited-SVG, mis joonistab pildi ümber struktureeritud, muudetavaks
SVG-koodiks. 16.12 lisandusid paber (arXiv:2612.24780) ja Unlimited
SVG Bench. Arhitektuur on ehitatud DeepSeek-OCR peale: DeepEncoder
surub 2048x2048 pildi 1024 visuaalseks tokeniks, dekodeerija on MoE
umbes 0,5B aktiivse parameetriga tokeni kohta, kokku 3B. Väljund
ületab keerulise pildi puhul 10 000 tokenit, näidetes kuni 30 000
tokenit. Kaalud Hugging Face'is ja ModelScope'is, litsents MIT
teisejärguliste lugemiste järgi (kaardi litsentsiväli kontrollimata
selles jooksus), kaalufail umbes 6,67 GB BF16.

**Fakt:** tootja mõõdupuu: 500 pilti 15 kategoorias, 22 796
peeneteralist visuaalset kontrolli (arvutusena keskmiselt 45,6
kontrolli pildi kohta), hindavad viis multimodaalset mudelit
ümarlauana, keegi ei hinda oma väljundit, kaks välist baasjoont
eraldi märgitud. Tulemused tootja tabelis: GPT-6.2 Astra 77,7,
Gemini 4 Carbon 76,4, Unlimited-SVG 68,6 (95% CI 67,5–69,7),
Claude Opus 5.5 46,6, Qwen4 Max 45,8, GLM-5.4 38,9, Kimi K3.1 Pro
34,5, DeepSeek V4.1 Flash 26,6. Arvutusena: Unlimited-SVG jääb
tipust 9,1 punkti maha, aga edestab järgmist üldmudelit 22,0
punktiga. Tugevus on paigutus (87,0% läbimine), nõrkus atribuudid
(60,8%) ja stseen (66,4%).

| Mudel | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| Unlimited-SVG | Baidu ERNIE | Hiina | 2026 | 3B kokku, 0,5B aktiivne | kaalud HF/ModelScope, MIT väide | pildi SVG-ks muutmine, diagrammid, plaanid |
| GPT-6.2 Astra | OpenAI | USA | 2026 | avaldamata | kinnine API | üldmudel, benchis esimene |
| Gemini 4 Carbon | Google DeepMind | USA | 2026 | avaldamata | kinnine API | üldmudel, benchis teine |
| Claude Opus 5.5 | Anthropic | USA | 2026 | avaldamata | kinnine API | üldmudel, benchis 46,6 |

**Teooria:** SVG on keelemudeli väljundina sama klass mis kood:
tekst, mis renderdub pildiks ja mille õigsust saab masinaga
kontrollida (renderda ja võrdle). Seepärast võidab 0,5B aktiivne
spetsialist selles ülesandes suuri üldmudeleid, nagu otsustusmudelid
võidavad valikülesandes ja dokumendimudel lehekülje lugemises
(pakk 151). Mõõdupuugi nõrk koht on sama mis FIDA-Benchil
(pakk 152): tootja ehitas testi ja viis hindajat on tootja valitud;
CI-d on antud, mis on parem tava kui enamikul detsembri
release'idel, aga sõltumatut kordust ei ole. Eesti nurk: pildil
oleva eesti teksti säilimine SVG tekstielementidena on mõõtmata,
protokoll järjekorda teemana 543.

## 3. GPT-6.3 Astra jälgimisväidete audit (The Verge, 17.12.2026)

**Fakt:** nädal pärast Astra release'i (pakk 92) levisid viraalsed
klipid väidetega, et mudel loeb huultelt, arvab varjatud ekraaniga
PIN-koode, loeb käekirja pastaka liikumisest ja paneb kokku
purustatud dokumente. The Verge testis väiteid 17.12 ise. Tulemus
nelja väite loendusena (meetod: iga väide eraldi, kas ajakirjanik
sai selle ise korrata):

| Väide | Allikas | Kontrolli tulemus |
|---|---|---|
| Käekiri pastaka liikumisest, lehte nägemata | viraalsed klipid | **Fakt: korratud sõna-sõnalt mitu korda, ainult kõrge pingutustasemega; keskmisel tasemel ei õnnestunud** |
| PIN-kood varjatud ekraaniga videost | Intelligence'i 5 videot, 4/5 top-10 sees | **Fakt: Verge'i testis juhuslikust parem ei olnud, kindlus kuni 5%; meetod avaldamata, valim 5** |
| Huultelt lugemine helita videost | X postitused | **Fakt: Verge'i test ebaõnnestus; sõltumatu pime test 15/184 sõna ehk arvutusena 8,2%** |
| Purustatud dokumentide kokkupanek | Thijs Simonian, 4 dokumenti, 51,7M vaatamist | **Tõenäoline: 20 min mudelitööd, aga umbes 90 min käsitsi ettevalmistust (arvutusena 4,5x rohkem kui mudeliaeg); sõltumatult testimata** |

**Fakt:** PIN-testis mudel esmalt keeldus, aga ühe lause pikkune
täpsustus ("kood ei ole privaatne") muutis keeldumise nõustumiseks.
OpenAI Verge'i küsimustele ei vastanud. Mitu viraalset klippi
eemaldati artikli kirjutamise ajal ja nende päritolu on ebaselge.

**Teooria:** video otse lugemine (kaadritevaheline liikumine pluss
heli, mitte transkriptsioon ega ekraanipildid) teeb mudelist uue
tüüpi lugeja: info, mida inimene ei kavatsenud avaldada, on
tavalises videos juba sees ja mudel suudab osa sellest välja lugeda.
Käekirja tulemus on ainus, mis kontrolli läbis, ja see sõltus
pingutustasemest — sama video keskmisel tasemel ebaõnnestus, seega
võime on seadistuse, mitte ainult mudeli omadus. Registrile on vaja
välju: sisendi liik (transkriptsioon / kaadrid / otsevideo heliga),
pingutustase, mille juures väide kehtib, ja väite staatus
(korratud / testimata / ebaõnnestunud). Viraalne klipp ei ole
mõõtmine; neljast väitest läbis kontrolli üks.

## Uudiste kontroll

18.12 uut katmata lipulaeva ei ilmunud. Mistral 5, Inkling,
Conjectures, EmbeddingGemma ja Grok teekaart on pakkides 139–141
ja 145. HF trendinimekirjast jäid järjekorda: Tencent WeMM-Video-2B,
qvac TranscribePsy2-0.6B, ego-ai Gemma-4-31B-Persona-Voice ja
strata-engine Qwen4-35B-A3B-Strata (teema 544).

## Allikad

- Reuters, Anthropic rolls out dictation tool for desktop,
  17.12.2026: https://www.reuters.com/technology/anthropic-rolls-out-dictation-tool-desktop-expands-language-support-2026-12-17/
- MacRumors, Anthropic's Claude Gains Quick Write Dictation and
  Live Translation, 17.12.2026:
  https://www.macrumors.com/2026/12/17/anthropic-claude-quick-write/
- Claude Help Center, Use dictation on Claude Mobile (keelte
  nimekiri, uuendatud 17.12.2026):
  https://support.claude.com/en/articles/10065434-use-dictation-on-claude-mobile
- i10X, Claude Desktop Quick Write Beta: Dictation Limits, Privacy,
  Plans: https://i10x.ai/news/claude-desktop-quick-write-dictation-beta-limits-privacy-wayland
- Baidu Unlimited-SVG mudelikaart:
  https://huggingface.co/baidu/Unlimited-SVG
- Unlimited SVG paber: https://huggingface.co/papers/2612.24780
  ja https://arxiv.org/abs/2612.24780
- The Verge Astra testide kokkuvõtted: 
  https://cyberttak.com/news/gpt-6-3-astra-spying-claims-what-holds-up-in-tests-55108597
  ja https://tpsreport.news/news/gpt-6-3-astra-viral-surveillance-claims-tested
