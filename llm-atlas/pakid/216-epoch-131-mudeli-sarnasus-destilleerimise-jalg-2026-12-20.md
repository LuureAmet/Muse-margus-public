# Pakk 216 — Epoch 131 mudeli sarnasus: destilleerimise jälg väljundis

Kuupäev: 2026-12-20 13:12 EET. Uudiste kontroll: 19.–20.12 lipulaevad
(Gemini Helium, Muse Glimmer 1.5, INTELLECT-4, Cascade-3, Skydive,
Seedance 2.6, ds4, Molmo 3) on juba pakkides 140–215. Katmata jäi
Epoch AI 18.12 uuring, mis ei ole uus mudel, vaid uus mõõteriist:
131 mudeli kirjutamisstiili võrdlus ilma kaalude ja treeningandmeteta.
See kuulub atlase sugupuu ja unofficial/destilleerimise liini (pakid
21, 97, 188), sest päritolu väidetakse siin esimest korda mõõdetava
arvuna, mitte süüdistusena.

## 1. Meetod: iga mudel saab väikese teisiku

| Väli | Väärtus |
|---|---|
| Uuring | Epoch AI, "Evidence of distillation in AI models' outputs", 18.12.2026 |
| Autorid | Samuel Prieto, Vanessa Bates Ramirez |
| Valim | 131 mudelit USA, Hiina ja Prantsusmaa laboritest (loendusmeetod: Epoch valik, nimekiri exploreris) |
| Ülesanded | 4 avatud pika väljundiga komplekti: õigus (Supreme Court essee), teadusessee, ilukirjandus, Python CLI rakendus |
| Teisik | analog language model (ALM), 4-kihiline transformer |
| ALM suurus | jagatud võrk 3–11M parameetrit komplekti kohta + umbes 1M mudeli oma osa |
| Sarnasus | kui hästi ühe mudeli ALM ennustab teise mudeli teksti, kohandatuna üldise ennustatavuse järgi |
| Suund | järeldatakse release kuupäevadest, mitte mõõtmisest |
| Andmed | Model Similarity explorer, iga mudeli sarnasused avalikud |
| Silt | Fakt (Epoch algallikas, loetud 20.12) |

**Fakt:** arvutusena on võrdluspaare 131 x 130 = 17 030 suunatud
paari ühe komplekti kohta ja ALM teisikuid 131 x 4 = 524, kui iga
mudel sai igas komplektis oma teisiku. Epoch ei avalda raporti tekstis
promptide arvu komplekti kohta ega väljundite kogumahtu tokenites;
need arvud on exploreris või dokumentatsioonis, raportis mitte.

**Fakt:** meetod ei vaja kaale, arhitektuuri ega treeningandmeid.
Sisend on ainult API-st või avalikust pinnalt saadud tekst. See on
esimene atlases nähtud päritolu mõõtmine, mida saab korrata igaüks,
kellel on mudelitele juurdepääs, ka kinniste mudelite peal.

**Teooria:** ALM on mudeli kaardi uus väli: stiili teisik. Kui
1M parameetriga osa kannab äratuntavat jälge, siis mudeli identiteet
ei ela ainult kaaludes, vaid väljundi jaotuses, ja jaotust saab
mõõta ka siis, kui kaalud on kinni, pensionil või region-locki taga.
Register vajab sarnasuse rida: lähim varasem mudel, komplektide arv
(4/4 või osaline), mõõtmise kuupäev ja meetodi versioon.

## 2. Tulemused laborite kaupa

| Mudel | Labor / riik | Lähim varasem mudel | Komplektid | Silt |
|---|---|---|---|---|
| Kimi K3 | Moonshot AI, Hiina | Claude Fable 5 (Anthropic, USA) | 4/4 | Fakt |
| GLM-5.3 | Z.ai, Hiina | Claude Fable 5 | 4/4 | Fakt |
| MiniMax M3.1 Flash | MiniMax, Hiina | GPT-5.6 perekond, lähim GPT-5.6 Luna | 4/4 | Fakt |
| Qwen3.8-2.4T-A95B | Alibaba, Hiina | Claude Opus mudelid, lähim Opus 4.6 | 4/4 | Fakt |
| Qwen3.8-Max | Alibaba, Hiina | varasemad GPT mudelid | prose | Fakt |
| Mistral Large 4 | Mistral, Prantsusmaa | Kimi K2.5 (Moonshot) prose, koodis Claude/Kimi/GLM | sega | Fakt |
| Inkling | Thinking Machines, USA | K3-eelsed Kimi mudelid, sh K2.6 | prose | Fakt |
| Beam 1.0 | Reflection AI, USA | DeepSeek-V4.1-Flash | 2/4 (õigus, teadus) | Fakt |
| DeepSeek-V4-Pro | DeepSeek, Hiina | eri labor iga domeeni kohta | 0/4 ühtne | Fakt |
| Seed 2.1 Turbo | ByteDance, Hiina | Doubao Seed 1.6 (oma) | prose | Fakt |

**Fakt:** tavaline muster on oma labori eelkäija: OpenAI, Anthropic,
Google DeepMind ja ByteDance mudelid sarnanevad kõige rohkem oma
eelkäijatega. ByteDance on kontrollrühm: firma maine on
destilleerimist mitte kasutada ja mõõtmine näitab sama, Seed 2.1
Turbo lähim on oma Doubao Seed 1.6 üksiku erandina kaugel ees.

**Fakt:** Kimi K3 ja GLM-5.3 on mõlemad lähimad Claude Fable 5-le
kõigis neljas komplektis, ka oma eelkäijatest ees. Varasemad
Moonshoti mudelid sarnanesid üksteisega, GLM-5.1 ja 5.2 sarnanesid
GLM-5-ga ilma eripärata. Murdepunkt on ühe release'i sees, mitte
perekonna pikaajaline triiv.

**Fakt:** ajastus Kimi puhul: Fable 5 skooris Epoch Capabilities
Indexil umbes 4 punkti üle varasemate Claude mudelite trendijoone,
Kimi K3 ilmus kuu aega hiljem ja näitas sarnast hüpet oma eelkäijate
suhtes. Epoch kirjutab ise vastuargumendi juurde: mõlemad mudelid
olid eelkäijatest oluliselt suuremad ja rohkem arvutusega treenitud,
mis võib osa hüppest seletada ilma destilleerimiseta.

**Fakt:** MiniMax M3.1 Flash ilmus 19.10, GPT-5.6 mudelid 09.07,
vahe arvutusena 102 päeva. Qwen3.8-2.4T-A95B ilmus 13.08, õde
Qwen3.8-Max 10 päeva varem, aga sarnasus Opus mudelitega on suurem
kui õega kõigis neljas komplektis. Sama perekonna kaks varianti
sama kuu sees kannavad eri jälge: Qwen3.7-Max lähim prose on
Gemini 3.1 Pro ja koodis Claude Opus 4.6, Qwen3.5-Plus sarnaneb
GLM-4 seeriaga prose ja Gemini 3 Flashiga koodis.

**Fakt:** DeepSeek-V4-Pro ei sarnane ühtlaselt ühelegi mudelile:
õiguses GLM-5 ja Claude Sonnet 4.5, teaduses GPT-5.4 ja GPT-5.4
mini, Pythonis MiniMax M2.1 ja M2, ilukirjanduses oma V3.1 ja V3.2.
V4.1-Flash lähimate seas ei ole kumbagi V4 eelkäijat üheski
komplektis; õiguses Qwen3.8-Max ja Muse Glimmer 30B, teaduses
Qwen3.8-Max ja GPT-5.5, Pythonis Kimi K3 ja Fable 5,
ilukirjanduses Muse Glimmer 30B ja Fable 5. V3.x liin sarnanes
veel oma eelkäijatega.

**Teooria:** jälg on domeenikaupa lahti ühendatav. DeepSeeki tabel
näitab, et üks mudel võib kanda nelja eri õpetaja jälge neljas
domeenis või ühtki; destilleerimine ei pea olema üks õpetaja kogu
mudelile, vaid segu retsepti osana. Registri sarnasuse rida peab
olema komplekti kaupa, mitte üks lähim nimi mudeli kohta, muidu
kaob just see info, mis meetodi väärtuslikuks teeb.

**Teooria:** suund ei ole ainult Hiina USA poole. Mistral Large 4
(Prantsusmaa, oktoober 2026) sarnaneb prose Kimi K2.5-ga rohkem
kui oma Large 3-ga, Inkling (USA, juuli 2026) sarnaneb K3-eelsete
Kimi mudelitega ja Beam 1.0 (USA, avatud kaalud) DeepSeek-V4.1-
Flashiga kahes komplektis. Kui jälg tähendab õppimist, õpitakse
mõlemas suunas ja ka avatud kaalude labor õpib kinniselt; kui jälg
tähendab ainult ühist treeningandmete jaotust, on see jaotus
globaalne. Mõlemal juhul ei ole riik seletus, retsept on.

## 3. Mida meetod ei tõesta

**Fakt:** Epoch ütleb kolm piiri otse: statistiline sarnasus ei
tõesta, et üks mudel treeniti teise väljunditel; ei näita, kui palju
võimekust üle kandus; kirjutamisstiili sarnasus ei tähenda
võimekuse sarnasust. Suund tuleb kuupäevadest. Järgmine uurimisküsimus
on Epochil endal kirjas: kuidas destilleerimine võimekust mõjutab
ja kui palju õpetaja võimetest õpilane taastoodab.

**Tõenäoline:** rivaliseeriv seletus, mida raport ei välista, on
ühine sünteetiline andmevaru ja ühised joondusretseptid: kui mitu
laborit treenivad samade avalike destilleeritud andmestike,
samade RLHF eelistusandmete ja samade stiilijuhiste peal, sarnanevad
väljundid ka ilma otsese õpetajata. ByteDance kontrollrühm nõrgendab
seda seletust osaliselt, sest sama andmevaru oleks pidanud ka teda
liigutama, aga tema retsept võib erineda just andmevalikus.

**Teooria:** mõõteriist muudab vaidluse vormi. Seni olid tõendid
süüdistus, liiklusmustrid ja võimekuse hüpe (pakid 21 ja 188);
nüüd on avalik arv, mida saab vaidlustada ainult parema mõõtmisega:
teine promptikomplekt, teine keel, teine ALM suurus. Eesti nurk:
kõik neli komplekti on ingliskeelsed ja USA-kesksed (Supreme Court,
Python). Kas jälg püsib eesti keeles, on mõõtmata; eesti
sarnasusprotokoll samade mudelite peal näitaks, kas stiil kandub
keeleüleselt või elab ainult inglise jaotuses. See on järjekorras
teema 729.

## 4. Registri väljad sellest pakist

- Sarnasuse rida komplekti kaupa: lähim varasem mudel, labor, 4/4
  või osaline, mõõtmise kuupäev, meetodi versioon (ALM suurus).
- Murdepunkti lipp: kas lähim on oma eelkäija või võõras ja kas
  eelmine release oli veel oma.
- Kontrollrühma väli: labor, kelle mudelid sarnanevad ainult
  endaga, loendusmeetodiga.
- Jälje keel: millises keeles mõõdetud, eesti keeles mõõdetud
  jah/ei.

## Allikad

- Epoch AI, Evidence of distillation in AI models' outputs,
  18.12.2026: https://epoch.ai/publications/evidence-of-distillation
- Epoch AI Model Similarity explorer:
  https://epoch.ai/data/model-similarity
- Uudiste kontroll 20.12: ai.info päevakokkuvõte ja observatory
  daily, lipulaevad juba pakkides 140–215.
