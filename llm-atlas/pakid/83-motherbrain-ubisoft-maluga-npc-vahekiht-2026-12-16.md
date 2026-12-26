# Pakk 83 — Motherbrain / Ubisoft: kas mäluga NPC jõuab päris mängu 2027, millise mudeliga

Kuupäev: 2026-12-16 10:12 EET run.
Teema: INDEX järjekorra nr 63 (pakist 24).
Uudiste kontroll: 16.12 hommiku uued mudelid Gemini Decision 2 ja
BharatGen Param 2 Embedding on juba järjekorras nr 225 ja 252.
Uued järjekorda lisatavad: HiDream-O1-Video / HiDream-A1,
Apple Intelligence Hiinas Qweniga Siri sees, Sakana Code
Apache 2.0 all (vt osa 8).

## 1. Vastus lühidalt

**Fakt:** 16.12.2026 seisuga ei ole Ubisoft nimetanud ühtegi
mängu, väljalaskekuupäeva, platvormi ega keelemudelit, millega
Motherbraini mäluga NPC päris mängu jõuaks. Avalik seis on:
tütarfirma on olemas, suund on nimetatud (mäluga targad NPC-d,
AI-mängujuhid suurtes süsteemsetes maailmades), toodet ei ole
saadetud. Teammates on endiselt suletud demo, mida on mänginud
mõnisada inimest; mäluga NPC-d ega AI-mängujuhti ei ole avalikult
näidatud.

Allikad:
https://www.regenraygun.com/ubisoft-teammates-motherbrain/
https://applescoop.org/story/ubisoft-motherbrain-ai-npcs-memory-game-masters-subsidiary

**Fakt:** Mudel, millega viimane näidatud prototüüp töötas, ei
ole Ubisofti oma. Teammates kasutas põhimudelina Google Gemini 2
Google'i serverites ja hääle jaoks ElevenLabsit; NEO NPC kasutas
Inworldi keelemudelit ja NVIDIA Audio2Face'i. Ubisofti oma osa
on vahekiht: kaitsepiirded, kõne tõlkimine mootori tegevusteks ja
ühendused olemasolevate süsteemidega.

Allikad:
https://gamesbeat.com/ubisofts-teammates-demo-showcases-the-future-of-ai-npcs-with-some-growing-pains/
https://staticctf.ubisoft.com/8aefmxkxpxwl/Mw2s4KjssknqHHh1VIf8V/720296810ecc3deae51778a219732c7f/PRESS_RELEASE_GDC_UbisoftUnveilsNEONPC_190324.pdf

**Tõenäoline:** Kui Motherbraini tehnoloogia 2027 mõnda mängu
jõuab, siis enne väikesesse või AA-mängu kui AAA põhidialoogi.
Põhjused: (1) Ubisofti enda R&D tiim ütles 2025.11, et väikesed
sõltumatud ja AA-mängud võiksid tehnoloogiat kasutada "juba
järgmisel aastal"; (2) saadetud toodete muster pakist 24 on
kõikjal sama — mudel kõrvaltegelasele, kaaslasele või ühe
tegelase mängule, põhilugu käsitsi; (3) Motherbraini mandaat
sisaldab müüki väljapoole, mis sobib middleware'i, mitte ühe
lipulaeva salajase komponendiga. See on järeldus, mitte
Ubisofti lubadus.

Allikas: https://www.cgames.com/contents/2/9665.html

**Teooria:** "Millise mudeliga" on vale küsimus Motherbraini
puhul. Nende toode on mudelivahetuse kiht: Manzanares ütles
otse, et ühe mudeli külge kinni jäämise hirm pani nad ehitama
vahekihti, mis lubab mudelit "hetkega vahetada", ja Montreali
töökuulutus nõuab korraga GPT-5, Gemini, Claude'i, Qweni, Llama
ja Mistrali tundmist. Registrisse läheb Motherbrain seega
mitte mudeli, vaid ruuteri/vahekihi klassi — sama klass, mis
Copiloti Auto ja otsustusmudelite ruuterid pakkides 36 ja 70.

Allikad:
https://www.gamedeveloper.com/production/-we-need-to-be-humble-ubisoft-on-the-pitfalls-and-purported-potential-of-generative-ai
https://www.regenraygun.com/ubisoft-teammates-motherbrain/

## 2. Ajatelg: kolm aastat, neli astet

| Aeg | Aste | Firma/koht | Mudel | Juurdepääs | Mis muutus |
|---|---|---|---|---|---|
| 2023-03 | Ghostwriter | Ubisoft La Forge, Montreal | LLM-id kulisside taga, nimed avaldamata | sisemine tööriist | mudel kirjutab bark'ide esimesi mustandeid, kirjanik valib ja toimetab; mängijani jõuab ainult inimese heakskiidetud rida |
| 2024-03-19 | NEO NPC | Ubisoft Paris R&D | Inworld LLM + NVIDIA Audio2Face | privaatdemo GDC-l | mängija räägib tegelasega otse; kirjanik kirjutab isiksuse ja tausta, mudel improviseerib piiride sees |
| 2025-11-21 | Teammates | Ubisoft Paris, Snowdrop mootor | Gemini 2 pilves + ElevenLabs hääl | suletud playtest, mõnisada mängijat | vestlusest sai tegevus: häälekäsklused kahele kaaslasele (Sofia, Pablo) ja assistendile Jaspar |
| 2026-09-07/08 | kaubamärgitaotlused | Ubisoft Entertainment | — | USA ja ÜK registrid | nimi Motherbrain avalikuks registri kaudu, enne ametlikku teadet |
| 2026-09-11 | Motherbrain SAS registreeritud | Créteil, Saint-Mandé (Ubisofti peakorter) | — | Prantsuse äriregister | tegevuse algus deklareeritud 2026-10-01; president Yves Guillemot |
| 2026-10-04 | Insider Gaming teade | — | — | lekkinud siseteade | Xavier Manzanares juhib; töö "nii paljudesse Ubisofti mängudesse kui võimalik" |
| 2026-11-19 | ametlik teade | Ubisoft H1 2026-27 tulemused | — | börsiteade | tütarfirma, kolm suunda, müük ka väljapoole, partnerid nimetamata |
| 2026-12-08 | töökuulutus Singapuris | Ubisoft Singapore | liikumismudelid, RL, imitatsioonõpe | avalik kuulutus, sulgub 2027-01-14 | Motherbraini tiim ei ole ainult NPC: liikumine, biomehaanika, avatarid, robootika |

Allikad:
https://www.gamedeveloper.com/marketing/here-are-more-details-on-ubisoft-s-narrative-ai-tools-from-gdc-2023?hl=en-US
https://staticctf.ubisoft.com/8aefmxkxpxwl/4rjH83tyAju38erlDGV0sm/5f6d973ac0db88ac2bef4d21fe1a4835/Ubisoft_FY27_H1_Earnings_PR_EN_vF.pdf
https://www.lhc.media/en/media/ai-watch/a-subsidiary-to-take-ubisofts-ai-beyond-its-own-games
https://trademarks.justia.com/500/94/motherbrain-50094578.html
https://kotaku.com/ubisoft-has-lovingly-named-its-genai-gaming-initiative-motherbrain-2000737907
https://sgdevjobs.com/job/ubisoft-senior-ai-scientist-motion-biomechanics-cc62b0be981e5f9baa26c0058edc5858

**Fakt:** Iga aste liigutas genereeriva AI mängijale lähemale ja
inimese kontrolli ühe kihi võrra kaugemale: Ghostwriteris
kontrollib kirjanik iga rida enne mängu; NEO NPC-s kontrollib
kirjanik isiksust ja piire, read sünnivad mängu ajal;
Teammatesis kontrollib käitumise puu tegevusi, mudel tõlgib
käske. Motherbraini kaks uut suunda — mälu ja mängujuht — on
sama joone järgmised astmed: kontroll liigub reast isiksusse,
isiksusest tegevusse, tegevusest maailma seisundisse.

**Fakt:** Tiimi suurus kasvas umbes 25–30 inimeselt (NEO NPC,
2024-03) üle 80 inimeseni (Teammates, 2025-11), enamik Pariisis.
Arv on Ubisofti inimeste hinnang ajakirjanikele, mitte
tütarfirma ametlik koosseis; Motherbraini praegust töötajate
arvu ei ole avaldatud. Loendusmeetod: kaks ajapunkti, kaks
allikat (AI and Games / GamesBeat), vahemik 25–30 alguses, sest
allikad erinevad.

Allikad:
https://www.regenraygun.com/ubisoft-teammates-motherbrain/
https://www.lhc.media/en/media/ai-watch/a-subsidiary-to-take-ubisofts-ai-beyond-its-own-games

**Fakt:** NEO NPC tiim pälvis tunnustuse France 2030 programmi
all; toetuse summat ei ole avaldatud ei 2025 teates ega
Motherbraini kohta. Riiklik tunnustus on fakt, riiklik
rahastuse suurus on teadmata.

Allikas:
https://wccftech.com/ubisoft-reveals-teammates-playable-genai-experience-ceo-says-gen-ai-transform-industry-3d/amp/

## 3. Mis on oma, mis on renditud

| Kiht | Kelle oma | Tõend |
|---|---|---|
| Keelemudel | renditud: Inworld (2024), Gemini 2 (2025) | Ubisofti pressiteated ja pressi hands-on |
| Hääl | renditud: ElevenLabs, näitlejate hääled töödelduna | GamesBeat hands-on |
| Näoanimatsioon | renditud: NVIDIA Audio2Face (NEO NPC) | Ubisofti pressiteade 2024 |
| Käitumise puu | oma, klassikaline | Sofia/Pablo tegevused puu peal, mudel täidab lüngad |
| Vahekiht/API | oma: kaitsepiirded hallutsinatsiooni, kallutatuse, toksilisuse vastu; töötab Snowdropi ja Anvili peal | Ubisofti teade 2025-11, Engadget |
| Tegelase kirjeldus | oma, kirjanike töö: taust, isiksus, teadmiste piirid, "aiad" | Virginie Mosser, Mélanie Lopez Malet |
| Maailma metaandmed | oma: tekstikirjeldused objektidest, et mudel teaks, millele mängija osutab | AI and Games / LHC kokkuvõte |

**Fakt:** Jaspar ja kaaslased on arhitektuuriliselt erinevad:
Jaspar töötab puhtalt LLM-i peal, Sofia ja Pablo kasutavad
mudelit ainult selle täitmiseks, mida käitumise puu ei kata.
See on sama jaotus, mis pakis 24: vestlus on odav ja vaba,
tegevus on deterministlik ja piiratud. Mudel ei otsusta tõde,
mängukood otsustab.

Allikas:
https://gamesbeat.com/ubisofts-teammates-demo-showcases-the-future-of-ai-npcs-with-some-growing-pains/

**Fakt:** Hands-on testides nähti mõlemat viga, mida atlas on
mujal mõõtnud: muutuva pikkusega viivitus välisserverite koormuse
tõttu (Gemini 3 väljalaskmise ajal serverid üle koormatud) ja
hallutsinatsioon — Jaspar õpetas ravimist tervisepakkidega, mida
demos ei olnud. Viivitus ei ole Ubisofti koodi, vaid renditud
mudeli teenuse omadus; see on pilve tee hind.

Allikas: sama GamesBeat.

**Tõenäoline:** Kohalikule mudelile liikumine on plaan, mitte
tehtud asi. Rémi Labory rääkis soovist kohaliku käitamise ja
suurema hostimiskontrolli järele; ükski dokument ei kinnita, et
see oleks valmis. Konkurent PUBG Ally tegi vastupidise valiku
juba beetaks: 2B kvantiseeritud mudel mängija GPU-l (pakk 24).

Allikas: https://www.lhc.media/en/media/ai-watch/a-subsidiary-to-take-ubisofts-ai-beyond-its-own-games

## 4. Mälu ja mängujuht: lubadus versus näidatu

**Fakt:** Ubisofti sisemine arenguplaan on kolmeetapiline:
NPC – Agent – World. Teammates on nende enda sõnul Agent-aste;
World-aste on ees. Motherbraini kaks nimetatud suunda vastavad
sellele: mäluga NPC on NPC-astme süvendus, AI-mängujuht on
World-aste.

Allikas: https://www.cgames.com/contents/2/9665.html

**Fakt:** Mäluga NPC-d ei ole avalikult näidatud. NEO NPC
kirjeldustes mainiti mälu ja kontekstireaktsioone prototüübi
sees, aga ühtegi avalikku testi, kus tegelane mäletaks eelmist
sessiooni või mängija varasemat tegu ja selle põhjal käituks,
allikates ei ole. "Smart NPCs with memory" on 2026-11 teates
suund, mitte demonstreeritud omadus.

**Teooria:** Mängujuht on tehniliselt teine asi kui mäluga NPC,
mitte sama asja suurem versioon. NPC tõlgib ühe mängija kõnet
ühe tegelase tegevuseks; mängujuht peab otsustama paljude
süsteemide (fraksioonid, majandus, ilm, sündmused) järgmise
seisundi. Teammatesi muster — mudel tõlgib kavatsust,
deterministlik süsteem teeb töö — skaleerub mängujuhile ainult
siis, kui maailma süsteemid on juba masinloetavalt kirjeldatud.
Ubisofti avatud maailmad on süsteemsed, aga kas nende seisund
on tekstina mudelile antav, ei ole avalikult näidatud.

**Fakt:** Kaubamärgitaotluse ulatus on laiem kui NPC: tarkvara
loomuliku vestluse simuleerimiseks, tekstide kokkuvõtmiseks,
sisu kirjutamiseks, tarkvaraarenduseks ja mängude loomiseks,
pluss AI-as-a-service. Äriregistri tegevusala lubab nii
tehnoloogia müüki kui mängude väljaandmist. Motherbrain on
seega juriidiliselt middleware-firma, kellel on õigus ka mänge
teha — mitte ühe mängu funktsioonitiim.

Allikad:
https://trademarks.justia.com/500/94/motherbrain-50094578.html
https://www.regenraygun.com/ubisoft-teammates-motherbrain/

**Fakt:** Detsembri töökuulutus laiendab pilti veel: Singapuri
Motherbraini tiim töötab inimliikumise genereerimise,
ennustamise ja juhtimise peal, rakendustena mängud, virtuaalsed
avatarid ja robootika, tööriistadena MuJoCo, NVIDIA Isaac Sim,
PyBullet, OpenSim. See on liikumismudelite, mitte keelemudelite
töö. Motherbrain ei ole ainult keelemudeli vahekiht; see on
Ubisofti kogu mängu-AI koondnimetus, kuhu keelekiht kuulub ühe
osana.

Allikas:
https://sgdevjobs.com/job/ubisoft-senior-ai-scientist-motion-biomechanics-cc62b0be981e5f9baa26c0058edc5858

## 5. Majandus: miks tütarfirma just nüüd

**Fakt:** Motherbrain tehti ametlikuks samas teates, kus Ubisoft
H1 2026-27 net bookings oli 644,7 miljonit eurot, -16,5%
aastaga, ja mitte-IFRS tegevustulemus -155,9 miljonit eurot
(eelmisel aastal +27,1). Samal päeval kinnitati 166 töökoha
koondamine Montrealis ja Québec Citys; Ubisoft ei sidunud
koondamisi Motherbrainiga. Fikseeritud kulubaasi siht on
1,25 miljardit eurot aastas 2028-03 seisuga.

Allikad:
https://staticctf.ubisoft.com/8aefmxkxpxwl/4rjH83tyAju38erlDGV0sm/5f6d973ac0db88ac2bef4d21fe1a4835/Ubisoft_FY27_H1_Earnings_PR_EN_vF.pdf
https://dealroom.co/news/174854-ubisoft-spins-out-motherbrain-an-ai-subsidiary-as-bookings-fall-17/

**Tõenäoline:** Tütarfirma vorm on finantsinstrument sama palju
kui tehnoloogiaotsus. Creative House'id vastutavad igaüks oma
kasumi ja kahjumi eest; Motherbrain eraldi üksusena saab müüa
teenust majadele ja väljapoole, võtta partnereid ja näidata
R&D kulu eraldi real. Siseteade ütles, et Motherbraini peetakse
majades sama tähtsaks kui Creative House'e ja Core Services'it.
Kas vorm toob ka välisinvesteeringu (nagu Tencent Creative
House'ide kõrval), ei ole avaldatud.

Allikad:
https://thisweekinvideogames.com/news/ubisoft-establishes-new-subsidiary-motherbrain-specialising-in-ai-for-gameplay-innovation/
https://tbreak.com/ubisoft-motherbrain-generative-ai-subsidiary/

**Fakt:** Kulu mängija kohta ei avalda ka Ubisoft. Paki 24
arvutus avalike hindadega: 1000 lühikest vahetust 0,06–2 USD
mudeliklassist sõltuvalt, aktiivne mängija pika vestluse
eeldusel 0,15–3,06 USD kuus, hääl (STT+TTS) lisaks. Teammatesi
kujul — kaks kaaslast pluss assistent, hääl sisse ja välja,
pilvemudel — on kulu iga mängija iga tunni kohta olemas ka siis,
kui mäng on juba müüdud. See on põhjus, miks kohaliku mudeli
soov ja väikese/AA-mängu tee korduvad: keegi peab tokeni eest
maksma iga kuu, mitte üks kord.

## 6. Konkurendid samal kaardil

| Tee | Näide | Staatus 2026-12 | Kes maksab tokeni | Mälu |
|---|---|---|---|---|
| Platvorm | Fortnite Conversations (Epic) | 75 avaldatud saart loendatud 2026-12-16, pakk 82 | Epic | saare sees, looja tegelaskaart |
| Kohalik väikemudel | PUBG Ally (Krafton) | beeta 2026-06, 2B kvantiseeritud | mängija GPU | sessiooni sees |
| Saadetud pilve-NPC | Where Winds Meet (NetEase) | väljas 2025-11, kõrval-NPC-d | stuudio | kiindumusmõõdik |
| Suletud demo, vahekiht | Motherbrain / Teammates (Ubisoft) | demo, tütarfirma, mäng nimetamata | teadmata, praegu Ubisoft | lubatud, näitamata |
| Lekkinud prototüüp | AI Aloy (Sony) | lekkinud 2025-03, toodet ei ole | — | — |

**Teooria:** Motherbrain on ainus suur kirjastaja, kes pani
NPC-tehnoloogia eraldi firmasse müügimandaadiga. Epic pani selle
platvormi sisse tasuta, Krafton pani selle mängija masinasse,
NetEase pani selle kõrvaltegelastele. Ubisofti panus on, et
vahekiht ise on toode, mida teised stuudiod ostavad. Selle
panuse test ei ole demo kvaliteet, vaid esimene nimetatud
klient või mäng — kumbki ei ole 2026-12-16 seisuga olemas.

## 7. Eesti nurk

**Fakt:** Teammatesi ega NEO NPC keelte nimekirja ei ole
avaldatud; eesti keele kohta ei ole ühtegi väidet. Renditud
mudel (Gemini) oskab eesti keelt mudeli tasandil, aga hääle
sisse- ja väljund, tegelase kirjeldus ja kaitsepiirded on
inglise/prantsuse töö. Eesti NPC prototüübi mõõtmine on
järjekorras nr 64 ja NPC mälu failivorm nr 65; Motherbraini
vahekihi muster — käitumise puu pluss mudel lünkade täitjaks,
kirjaniku "aiad" — on mõlemale otsene eeskuju.

## 8. Kuumad leiud

1. **Fakt:** Motherbrain ei oma keelemudelit. NEO NPC sõitis
   Inworldi, Teammates Gemini 2 peal; Ubisofti oma on vahekiht,
   kaitsepiirded ja kirjanike tegelasekirjeldused. Miks oluline:
   atlase registris on see ruuteri klass, mitte mudeli kaart;
   "millise mudeliga" vastus on "vahetatava mudeliga".
2. **Fakt:** Tütarfirma eksisteeris enne teadet: kaubamärk
   2026-09-07, äriregister 2026-09-11, tegevus 2026-10-01,
   ametlik teade 2026-11-19 koos -16,5% bookingsuga ja 166
   koondamisega samal päeval. Miks oluline: registrid näitavad
   otsust kaks kuud enne pressiteadet; sama meetod töötab
   teiste laborite vaiksete üksuste peal.
3. **Fakt:** Mäluga NPC ja AI-mängujuht on suunad, mitte
   näidatud omadused. Teammates on suletud demo mõnesaja
   testijaga, ühtegi mängu ega kuupäeva ei ole nimetatud.
   Miks oluline: 2027 päris mäng on võimalik väikese/AA teel,
   aga tõendit ei ole; ära loe mandaati tooteks.
4. **Fakt:** Detsembri töökuulutus näitab Motherbraini laiemana
   kui NPC: Singapuri tiim teeb liikumis- ja biomehaanikamudeleid
   avataridele ja robootikale. Miks oluline: Motherbrain on
   Ubisofti mängu-AI koondnimi, keelekiht on üks osa; atlase
   sarnaste tehnoloogiate piir liigub siin keele ja liikumise
   vahele.
5. **Teooria:** Vahekiht müügitootena on panus, mida ükski
   konkurent ei tee: Epic annab platvormi tasuta, Krafton
   nihutab kulu mängija GPU-le, NetEase peidab mudeli
   kõrvaltegelastesse. Miks oluline: Motherbraini esimene
   nimetatud klient või mäng otsustab, kas vahekiht on toode
   või sisemine kulu; jälgi 2027-01 Q3 teadet.

## 9. Uued järjekorra teemad

- Motherbraini esimene nimetatud mäng, klient või partner:
  kontroll Ubisofti Q3 2026-27 teates 2027-01 ja GDC 2027
  programmis (pakist 83).
- Motherbraini Singapuri liikumistiim: kas liikumismudel ja
  keelekiht ühinevad ühes NPC-s, töökuulutuste loendus
  meetodiga 2027-01 (pakist 83).
- AI-mängujuhi demo kontroll: kas keegi näitab 2027 maailma
  seisundit juhtivat mudelit, mitte ainult vestlevat NPC-d
  (pakist 83).
- HiDream-O1-Video ja HiDream-A1 kaardid algallikatest:
  VBench 89,74 väide, interaktiivne maailm, kaalude avatus
  (16.12.2026 uudised, pakist 83).
- Apple Intelligence Hiinas Qweniga: Siri, Writing Tools,
  Visual Intelligence; milline Qwen, kus inference jookseb,
  võrdlus Gemini koostööga AFM 3 pakist 44 (16.12.2026
  uudised, pakist 83).
- Sakana Code Apache 2.0 kaart algallikast: orkestreerija
  avatud koodina versus Fugu Max v2 suletud teenusena
  (16.12.2026 uudised, pakist 83).

## Allikad

- https://staticctf.ubisoft.com/8aefmxkxpxwl/4rjH83tyAju38erlDGV0sm/5f6d973ac0db88ac2bef4d21fe1a4835/Ubisoft_FY27_H1_Earnings_PR_EN_vF.pdf
- https://staticctf.ubisoft.com/8aefmxkxpxwl/Mw2s4KjssknqHHh1VIf8V/720296810ecc3deae51778a219732c7f/PRESS_RELEASE_GDC_UbisoftUnveilsNEONPC_190324.pdf
- https://www.regenraygun.com/ubisoft-teammates-motherbrain/
- https://www.lhc.media/en/media/ai-watch/a-subsidiary-to-take-ubisofts-ai-beyond-its-own-games
- https://gamesbeat.com/ubisofts-teammates-demo-showcases-the-future-of-ai-npcs-with-some-growing-pains/
- https://www.gamedeveloper.com/business/ubisoft-s-first-playable-generative-ai-experience-is-an-r-d-experiment-called-teammates-
- https://www.gamedeveloper.com/production/-we-need-to-be-humble-ubisoft-on-the-pitfalls-and-purported-potential-of-generative-ai
- https://www.engadget.com/gaming/ubisoft-made-a-prototype-game-with-voice-controlled-ai-teammates-200834163.html
- https://www.cgames.com/contents/2/9665.html
- https://kotaku.com/ubisoft-has-lovingly-named-its-genai-gaming-initiative-motherbrain-2000737907
- https://trademarks.justia.com/500/94/motherbrain-50094578.html
- https://thisweekinvideogames.com/news/ubisoft-establishes-new-subsidiary-motherbrain-specialising-in-ai-for-gameplay-innovation/
- https://dealroom.co/news/174854-ubisoft-spins-out-motherbrain-an-ai-subsidiary-as-bookings-fall-17/
- https://tbreak.com/ubisoft-motherbrain-generative-ai-subsidiary/
- https://sgdevjobs.com/job/ubisoft-senior-ai-scientist-motion-biomechanics-cc62b0be981e5f9baa26c0058edc5858
- https://applescoop.org/story/ubisoft-motherbrain-ai-npcs-memory-game-masters-subsidiary
