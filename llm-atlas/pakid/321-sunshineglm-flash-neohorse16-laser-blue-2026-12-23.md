# Pakk 321 — SunshineGLM V1.0-Flash (tiibeti), NeoHorse-1.6-Flash ja Laser Blue parvemudel

Kuupäev: 2026-12-23 19:57 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: GLM-5.4 kaalud
(pakk 317), Kimi K3.2 Flash, Claude 5.6 (pakk 319) ja Mistral Max
(pakk 320) on juba sees, neid ei korrata. Grok 4.8 ei ole 23.12 seisuga
ikka ilmunud; nädal 21.–27.12 käib ja 3,6T treening on lubatud 24.12
(pakid 141, 312, 319). Kolm katmata rida 23.12 uudistest: tiibeti
keele mudeli Flash uuendus, RSI järelkoolitusega agentmudel ja
parvemudel, mille baaskaalud jäävad puutumata.

## 1. SunshineGLM V1.0-Flash: tiibeti tokenizer baaskihi sees

**Tõenäoline:** Tiibeti Ülikooli meeskond avaldas 23.12.2026
SunshineGLM V1.0-Flash versiooni, sajamiljardilise parameetrite klassi
tiibeti keele mudeli uuenduse. Ainus leitud kajastus on ajajoon, mis
viitab Xinhuale teise vahendaja kaudu; algallikat (ülikooli teade või
mudelikaart) selles jooksus ei leitud, seega Flashi tehnilised väited
on ühe allika peal. Väide: tiibeti tokeniseerimine ja treening on
kohandatud otsast lõpuni mudeli baaskihis, tiibeti mõistmine ja
genereerimine läks tõhusamaks ning inference arvutuskulu langes.
Arve (kiirus, hind, benchmark) kajastuses ei ole.

**Fakt:** baasmudel SunshineGLM V1.0 (阳光清言, Yangguang Qingyan)
esitleti Lhasas 2025. aasta novembris (Xinhua teade 21.11.2025),
mitte 2026. aastal — kuupäevajuhtum registrisse: 2026. aasta
kajastused esitavad V1.0 kohati uue mudelina. Meeskonna juht on
Nyima Tashi, Tiibeti Ülikooli professor. Mudel treeniti umbes
28,8 miljardi tokeni kõrgekvaliteedilise tiibeti keele andmetega
(uudised, õigus, meditsiin, haridus, tehnoloogia; ükskeelsed andmed,
mitmekeelsed paralleelkorpused, kakskeelsed sõnastikud). 2026. aasta
juuli artikkel kirjeldab ehitust ausalt: tugev välisbaasmudel, selle
peal tiibeti ükskeelsed ja paralleelandmed, jätkuv eeltreening,
üldine instruct häälestus ja hindamisiteratsioonid. Baasmudeli nimi
artiklis ei ole nimetatud.

| Väli | Väärtus |
|---|---|
| Nimi | SunshineGLM V1.0 (2025-11), V1.0-Flash (2026-12-23, üks allikas) |
| Firma / riik | Tiibeti Ülikool (Xizang University), Lhasa / Hiina |
| Tüüp | tiibeti keele üldmudel, baas sektorimudelitele |
| Parameetrid | sajamiljardiline klass, täpne arv avaldamata |
| Treeningandmed | umbes 28,8 mld tokenit tiibeti keelt V1.0 peal |
| Juurdepääs / litsents | kaalud ja litsents leitud allikates nimetamata; V1.0 pidi enne avalikku kasutust regulaatori juures registreeruma |
| Äpid | põllumajandus, turism, haridus, tiibeti meditsiin, kõrgmäestiku tervishoid (plaanina) |
| Eesti keel | ei ole; tiibeti keel on sihtkeel |

**Arvutus:** 28,8 mld tiibeti tokenit sajamiljardilise klassi mudeli
peal on alla 0,29 tokenit parameetri kohta ainult tiibeti osa
loendades. See ei ole kogu treeningu tokeniarv: baasmudeli
eeltreening tuleb väljastpoolt ja selle tokenid ei ole tiibeti omad.
Võrdlus eesti nurgaga: ENC eesti korpus on 8,6 mld tokenit
(pakk 107), tiibeti osa on arvutusena 3,35 korda suurem. Tiibeti
keele kõnelejaid on üle 6 miljoni (arXiv 2503.18288 taust).

**Fakt:** tiibeti mudelite parv on 2026. aastal kasvanud: sama
ülikooli meeskonna Sun-Shine perekond (arXiv 2503.18288, TIB-STC
korpus üle 11 mld tokeni, Llama ja Qwen baasidel), DeepZang
(15.03.2026 Lhasa, umbes 70 miljonit tiibeti-hiina paralleelkirjet ja
üle 30 500 tunni kõnet kolmes murdes, üle 300 000 kasutaja väide) ja
Qinghai Normaalülikooli Zhida koos AI sisestusmeetodiga. Loendus:
vähemalt 3 nimetatud tiibeti mudelit 2026. aasta kajastustes
(DeepZang, SunshineGLM, Zhida), igaühel eri meeskond ja eri
juurdepääsuvorm; sõltumatut ühist mõõdupuud nende vahel ei leitud.

**Teooria:** Flashi väidetav uuendus — tokenizer baaskihi sees
otsast lõpuni — on sama suund, mida eesti nurk on mõõtnud
tokenizeri maksu ja jätkuva BPE kaudu (pakid 38, 54): väikese keele
hind ei ole ainult andmete hulk, vaid see, mitu tokenit üks sõna
maksab. Kui tiibeti tokenizer tõesti baaskihti viidi, on see
suveräänsuse registri (pakk 18) mõttes tugevam kiht kui ainult
jätkuv eeltreening välisbaasi peal. Kinnituseks on vaja mudelikaarti
või tehnilist raportit, mitte ajajoone rida. Järjekorda 1051.

## 2. NeoHorse-1.6-Flash: sama arhitektuur, RSI järelkoolitus, kaalud kinni

**Fakt:** TokenRhythm (Hiina) avaldas 23.12.2026 NeoHorse-1.6-Flash
agentmudeli: 180B parameetrit kokku, 6B aktiivset tokeni kohta
(aktiivne osakaal arvutusena 3,33 protsenti), kontekst 1M tokenit,
arhitektuur sama mis Preview versioonil. Eelkäija
NeoHorse-1.5-Flash Preview ilmus 05.11.2026 piiratud beetana
WeChati taotluse kaudu ja on treenitud Qwen3.8-Flash baasi peale.
1.6 uuendus on järelkoolitus: rekursiivne eneseparandamine (RSI),
kus OpenSquilla ruuteri elusad täitmisjäljed toidetakse tagasi
koolitusse ja mudelit võrreldakse frontier ansambli väljunditega
(multi-model differential diagnosis).

| Väli | Väärtus |
|---|---|
| Nimi | NeoHorse-1.6-Flash (Preview 1.5, 05.11.2026) |
| Firma / riik | TokenRhythm / Hiina |
| Release | 23.12.2026 API, kaaludeta |
| Tüüp | agentmudel: tabelid, rakendusteülene automatiseerimine, arvutikasutus |
| Arhitektuur | MoE 180B / 6B aktiivne, Qwen3.8-Flash baas |
| Kontekst | 1M tokenit |
| Juurdepääs / litsents | ainult hostitud API, OpenAI-ühilduv lõpp-punkt, telefoni kinnitusega konto; HF-is 1.6 repot ei ole |
| Hind | ühikuhinnad teates avaldamata; 23.12–06.01 liiklus 0,4 korda tavahinnast |
| Eesti keel | nimetamata |

**Fakt:** tootja enda mõõtmisel tõusis põhimõõdiku keskmine Preview
37,27 pealt 42,39 peale (+5,12 punkti, arvutusena +13,7 protsenti
suhteliselt) ja JobBench Qwen3.8-Flash-Next vastu 46,80 pealt 56,18
peale (+9,38 punkti, arvutusena +20,0 protsenti). Kolm töökoha
komplekti alla 500B rivaalide vastu: kontoritarkvara 71,77,
rakendusteülene 72,82, arvutikasutus 64,49. Kõik arvud on tootja
sisemine komplekt; sõltumatut kordust ei ole ja kinnised kaalud
takistavad kohalikku kordamist. Varasem põlvkond NeoHorse-1 (4B ja
9B, Qwen3.5 baas, Apache 2.0) on avatud ja selle järelkoolituse
tõus on paperis mõõdetud (4B keskmine 58,94 → 64,87, 9B 65,60 →
69,04 kümnel benchmarkil).

**Teooria:** suund on pööratud: väikesed mudelid avatud kaaludega,
suur mudel ainult API taga. Põhjus on tõenäoliselt andmesilmus, mitte
arhitektuur — RSI väärtus kasvab ainult siis, kui täitmisjäljed
voolavad tootja ruuteri kaudu tagasi, ja avatud kaalud lõikaksid
silmuse läbi. Register vajab välja: kas mudeli parandamine sõltub
hostitud liiklusest. Hind ilma ühikuhinnata ja 0,4 kordaja
soodustus on sama muster mis pakis 320: kordaja ilma nimetajata.
Järjekorda 1052.

## 3. Laser Blue: parvemudel, baaskaalud puutumata, võrdlus eri reeglitega

**Fakt:** Fortytwo MENA Ltd (Mountain View ja Abu Dhabi) avaldas
23.12.2026 Laser Blue, oma esimese üldmudeli. Baas on DeepSeek
V4.1 Flash 1214 avatud kaaludega mudel ja selle kaalud jäävad
muutmata; peal on Swarm Decoder adapter, mis koordineerib mitut
baasmudeli eksemplari: igaüks uurib järgmisi samme paralleelselt ja
hindab teiste ettepanekuid genereerimise ajal, mitte alles valmis
vastuse peal. Juurdepääs: OpenAI-ühilduv API ja ettevõtetele
kohapealne paigaldus. Adapteri kaalude ja litsentsi seis kajastustes
nimetamata. Firma rahastus: 2,3M USD pre-seed märtsis 2025.

| Väli | Väärtus |
|---|---|
| Nimi | Laser Blue |
| Firma / riik | Fortytwo MENA Ltd / USA ja Araabia Ühendemiraadid |
| Release | 23.12.2026, hindamine 21.12 |
| Tüüp | üldmudel parve inference'iga: tarkvara, automatiseerimine, uurimine |
| Arhitektuur | DeepSeek V4.1 Flash 1214 kaalud muutmata + Swarm Decoder adapter |
| Parameetrid | baasi omad; adapteri suurus avaldamata |
| Juurdepääs / litsents | API ja on-prem; adapteri litsents nimetamata |
| Hind | hinnang ülesande kohta, ühikuhind nimetamata |
| Eesti keel | nimetamata |

**Fakt:** tootja 21.12 hindamisel KernelBench CUDA peal: Laser Blue
goal mode skoor 1,00 normaliseeritud skaalal (1,0 on parim teadaolev
tulemus ülesande kohta) hinnangulise kuluga 4,61 USD ülesande
kohta; Claude Sonnet 5.5 0,675 ja 68,16 USD; Gemini 4 Neon goal
mode 0,770 ja 120,50 USD. Standardrežiimi Laser Blue 0,649 ja
0,67 USD, alla standardse Sonneti skoori. KernelBench Mega
Kimi-Linear Decode töökoormusel: Laser Blue goal 36,83 korda
kiirendus baasjoone vastu 4,79 USD eest, Gemini 4 Neon 36,66 korda
65,44 USD eest, standard Laser Blue 29,62 korda 0,94 USD eest.
Üle 100 otsast lõpuni tarkvaraülesande peal väidab tootja kuni
90 protsenti vähem tokeneid eduka ülesande kohta baasmudeli vastu,
sisendtokenid loenduses sees; see on maksimum, mitte keskmine.

**Arvutus:** kulude suhted: Sonneti vastu 68,16 / 4,61 = 14,8 korda
ja Gemini vastu 120,50 / 4,61 = 26,1 korda CUDA peal; Mega peal
65,44 / 4,79 = 13,7 korda, kusjuures kiirenduse vahe on ainult
36,83 vastu 36,66 ehk arvutusena +0,46 protsenti. Goal mode maksab
standardrežiimi vastu 4,61 / 0,67 = 6,9 korda rohkem ja tõstab
skoori 0,649 pealt 1,00 peale. Goal mode eelarve on graafikutel
2 miljonit tokenit.

**Fakt:** võrdlus ei ole samade reeglitega: Laser Blue arvud on
parimad tulemused mitme parandusringi järel, rivaalide arvud on
avaldatud skoorid ilma parandusringideta. See on sama mõõdupuu
lagunemise muster mis pakkides 20 ja 68: hind õige vastuse kohta on
õige ühik, aga ainult siis, kui ringide arv, eelarve ja valikureegel
(best-of mitmest) on iga arvu kõrval. Registri väljad parvemudelile:
eksemplaride arv, adapteri suurus ja litsents, baaskaalude
muutmatus, ringide ja eelarve nimetaja. Järjekorda 1053.

## Loendus ja kokkuvõte

Loendusmeetod: 23.12 uudiste katmata read pärast pakkide 317–320
katvuse mahaarvamist, iga rida ühe mudeli kaart. Katmata 3 rida:
tiibeti keele mudel 1/3, agentmudel RSI silmusega 1/3, parvemudel
muutmata baaskaaludega 1/3. Avatud kaalud 0/3 (SunshineGLM kaalud
nimetamata, NeoHorse API taga, Laser Blue adapteri litsents
nimetamata kuigi baas on avatud). Sõltumatu mõõtmine 0/3, kõik arvud
tootja või ühe allika omad. Eesti keel 0/3 nimetatud. Ühine joon:
väärtus liigub kaaludelt kihile kaalude ümber — tokenizer baaskihis,
jälgede silmus ruuteris, parve koordineerimine adapteris — ja iga
kihi hind või litsents on see osa, mis avaldamata jääb.

## Allikad

- SunshineGLM V1.0-Flash ajajoon (Xinhua vahendus):
  https://whatshot.top/en/ai-timeline?scope=all
- SunshineGLM V1.0 esitlus, Xinhua 21.11.2025:
  http://english.scio.gov.cn/m/chinavoices/2025-11/21/content_118188556.html
- Yangguang Qingyan ehitusartikkel 2026-07:
  https://cccf.hrbeu.edu.cn/cn/article/pdf/preview/10.11991/cccf.202607007.pdf
- Sun-Shine paper, arXiv 2503.18288: https://arxiv.org/abs/2503.18288v1
- Tiibeti mudelite parv 2026:
  https://www.tibettomorrow.com/stories/how-are-young-tibetans-teaching-ai-their-language-70-of-deepzangs-users-are-18-to-40
- NeoHorse-1.6-Flash analüüs:
  https://www.findgoodai.com/neohorse-1-6-flash-agent-release/
- NeoHorse-1.6-Flash seadistus ja piirid: https://www.toolai.io/info/6040
- NeoHorse-1.5-Flash Preview, Pandaily 09.11.2026:
  https://pandaily.com/tokenrhythm-neohorse-1-5-flash-preview-agent-model-limited-beta
- NeoHorse-1 paper: https://arxiv.org/pdf/2609.08183.pdf
- Laser Blue, SiliconANGLE 23.12.2026:
  https://siliconangle.com/2026/12/23/fortytwo-launches-laser-blue-says-it-beats-frontier-models-at-machine-learning-research/
- Laser Blue arvud, Unite.AI:
  https://www.unite.ai/fortytwo-launches-laser-blue-gpu-optimization-token-efficiency/
