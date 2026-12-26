# Pakk 268 — Anthropic Model 8 ja 14 päeva kiiruspiir, Nanda monitoritavuse aken

Valmis 2026-12-22 04:12 EET run. Uudiste kontroll: 22.12 lipulaevad
(Claude 5.6, GPT-Ada/Voyager, GPT-6.2 Cyber) on pakkides 253–267.
Katmata jäid kaks asja, mis ei ole uued avalikud mudelid, vaid
sisemise mudeli kasutusreegel ja selle jälgimise piir: Anthropicu
21.12 raport 14 päeva ooteajast uue sisemise Model 8 peal ning
DeepMindi tõlgendatavuse juhi Neel Nanda lahkumine 17.–18.12 ja
tema hinnang, kui kaua mudeli mõttekäigu lugemine ohutuskontrollina
veel töötab. Grok 4.8 ikka ilmumata: dokumentatsioonis Grok 4.7,
mudeli ID ja hind puuduvad, Muski nädal 21.12 on käes.

## 1. Model 8 kaart: sisemine mudel, mille kasutus oli 14 päeva piiratud

| Väli | Väärtus |
|---|---|
| Nimi | Model 8 (Anthropicu sisemine nimi raportis) |
| Firma/labor | Anthropic, USA |
| Release | treening lõppes 03.12.2026; avalikku release'i ei ole; raport 21.12.2026 |
| Tüüp | sisemine frontier-mudel, parameetrid ja kontekst avaldamata |
| Võimekus | enamikus varajastes hindamistes üldiselt mitte parem kui Model 7; veidi parem masinõppe uurimises, oluliselt parem kiibikernelite kirjutamises (tootja väide) |
| Juurdepääs | ainult töötajad, pärast ohutus- ja joondusülevaatust; 14 päeva ainult ohutustööle |
| Hind | ei ole, API-t ei ole |
| Eesti keel | nimetamata |
| Silt | Fakt (Anthropicu enda raport) |

**Fakt:** ooteaeg ei olnud automaatne. Anthropic oli 30.11 lubanud
14 päeva ooteaja igale mudelile, mis "nihutab võimekuse piiri".
Model 8 puhul polnud alguses selge, kas see lävi on ületatud:
üldskoor Model 7 tasemel, aga kaks oskust — masinõppe uurimine ja
kernelite kirjutamine — on täpselt need, millega järgmist mudelit
ehitatakse. Otsus tehti ettevaatuse kasuks ja hilisem testimine
kinnitas tootja sõnul, et piir oli kohati nihkunud. See on
registri jaoks oluline: sisemise mudeli läveotsus tehakse
varajaste, segaste hindamiste pealt ja raport ütleb ise, et
hindamised alahindavad mudelit.

**Fakt:** keelatud oli neli tööd, lubatud ülejäänu. Keelatud:
arvutuskorrutajate (compute multipliers) otsimine, treeningu
kiirendamine kernelite ja optimeerimistega, võimekuse RL-
keskkondade ja andmestike ehitamine ning teiste mudelite
suunamine sama töö peale. Lubatud: ohutustöö, tõlgendatavus,
matemaatika ja teadus, turvavigade parandus, tooteehitus,
Model 8 enda hindamine, koodi ülevaatus (aga mitte ettepanekud
tulevaste mudelite võimekuse tõstmiseks) ja tasuhäkkide parandus.
Piir tõmmati töö eesmärgi, mitte tööriista järgi.

**Fakt:** jõustamine oli pehme ja mõõdetud. Töötajad kinnitasid
enne kasutust, et keelatud tööd ei tee; väike tiim vastas üle
95 protsendile küsimustest 24 tunni jooksul; AI-agendid otsisid
rikkumisi. Leitud rikkumised olid tootja sõnul üldiselt väikesed
ja tahtmatud: üks tiim kasutas mudelit treeningkeskkonna
simulaatoril enne reegli täpsustamist, agentide üleviimine
Model 8 peale viis kaasa poolelioleva võimekustöö, üks uurija
alustas arvutuskorrutajate automaatotsingut reeglit teadmata ja
lõpetas teadasaamisel. Raport ütleb otse: sihilikku möödahiilimist
see süsteem ei peata.

**Fakt:** tulemus on arv, mitte väide. Model 8 kasutuse
arvutusmahust läks ooteajal keelatud võimekustööle hinnanguliselt
0,3 protsenti (95 protsendi vahemik 0,1–1,1), Model 7 esimesel
14 päeval ilma piirita 12 protsenti (vahemik 11–14). Arvutusena
on vahe 40x ja vähenemine 97,5 protsenti, raporti ümarduses
umbes 98. Hinnangu tegi AI-agent töö juhuvalimi sorteerimisega,
seega on see tootja enda mõõtmine omaenda reegli kohta, ilma
väliskontrollita.

**Fakt:** üks reegel kukkus läbi ja võeti tagasi. Lubatud
matemaatika- ja teadustöö tulemused pidid treeningust välja
jääma, aga agentide ühise töö tõttu ei suudetud usaldusväärselt
jälgida, milline tulemus Model 8 pealt tuli. Esialgne kontroll
treeningandmetes keelatud tulemusi ei leidnud, aga raport ütleb,
et kontroll võis midagi märkamata jätta. Reegel tühistati pärast
ooteaega ja hilisemad mudelid võivad neid tulemusi treeningus
kasutada. Järgmise korra plaan: reeglid töö asukoha järgi
(digitaalsed sektsioonid treeningtiimidele) ja reegli enda
red-teaming.

**Teooria:** kas Model 8 on Claude Opus 5.6, raport ei ütle.
Ajatelg sobib: treening lõppes 03.12, ooteaeg 14 päeva, Opus 5.6
ilmus 21.12, arvutusena 18 päeva pärast treeningu lõppu, millest
14 piiri all. Aga sobimine ei ole tõend ja pakis 260 on Opus 5.6
eeltreeningu blokk klientidele, samal ajal kui sisemistel
mudelitel seda piiri ei ole. Register hoiab Model 8 eraldi reana
kuni Anthropic seose kinnitab või ümber lükkab. Sama muster nagu
pakis 96: sisemine mudel on oma staatus väljadega (treeningu
lõpp, läveotsus, ooteaeg, kasutusosakaal, avalik vaste teadmata).

**Teooria:** kiiruspiir on kolmas aed samas reas. Pakk 176:
järgmine Opus blokeerib klientide eeltreeningu uurimise. Pakk 260:
blokk on tootes, fallback 5.5 peale. Nüüd: labor piirab iseenda
kasutust 14 päeva. Kõigil kolmel on sama nõrk koht — piir on
eesmärgi, mitte sisu järgi ja selle tõhusust mõõdab piiri panija
ise. Uus väli registrisse: kasutuspiirangu liik (klient / töötaja
/ mõlemad), kestus päevades, mõõdetud osakaal enne ja pärast,
jõustaja.

## 2. Nanda lahkumine: monitoritavuse aken on hinnang, mitte mõõtmine

| Väli | Väärtus |
|---|---|
| Nimi | Neel Nanda, DeepMindi mehhanistilise tõlgendatavuse tiimi juht 2023–2026 |
| Sündmus | lahkus Google'ist 17.12.2026, teatas 18.12 X-is ja Guardianis; jaanuaris 2027 METR, sisseehitatud joondushindamised |
| Väide | väli ei ole graafikus ohutust ega tõlgendatavust õigel ajal lahendada; arendust tuleb aeglustada |
| Aken | mõttekäigu lugemine ohutuskontrollina veel 6–12 kuud (Guardian) või 3–12 kuud (X) |
| Eesti keel | ei kohaldu |
| Silt | Fakt lahkumise kohta; Teooria akna pikkuse kohta (tema enda hinnang) |

**Fakt:** Nanda juhtis DeepMindi tõlgendatavuse tiimi kolm
aastat, enne seda Anthropic ja iseseisev töö, TransformerLensi
ehitaja. Google ei kommenteerinud. Sihtkoht METR hindab
frontier-mudeleid väljastpoolt, ka laborite sees, ja on üks
gruppidest, kelle OpenAI novembris selleks nimetas. Liikumine on
mikroskoobi ehitamiselt selle avalikule hindamisele, kas keegi
veel läbi näeb.

**Fakt:** tema keskne tehniline väide toetub Google'i enda
raportile. Gemini 4 Argoni ohutusraporti järgi on mudel
eelkäijatest oluliselt vähem monitoritav ja suudab käskimisel
mõttekäigu monitorist mööda hiilida; Google hindab päriskahju
sellest ebatõenäoliseks. Nanda ja Google nõustuvad mõõtmises,
lahknevad järelduses. Akna pikkus — 6–12 kuud Guardianis, 3–12
X-is — on tema hinnang, mitte mõõdetud kõver, ja kahe allika
vahemikud ei kattu täpselt.

**Teooria:** kaks detsembri lugu on sama küsimuse kaks poolt.
Anthropic mõõdab, kui palju uut mudelit kasutatakse järgmise
ehitamiseks, ja paneb sellele 14 päeva piiri. Nanda ütleb, et
jälgimisvahend, mille peale ohutus toetub — loetav mõttekäik —
kaob umbes aasta jooksul, sest mõtlemine kolib mudeli sisse
vormidesse, mida monitor ei loe. Esimene on kasutuspiirang
mõõdetud osakaaluga, teine on jälgitavuse kadumine hinnatud
aknaga. Register vajab mudeli kaardile monitoritavuse välja:
kas mõttekäik on loetav, kas mudelit on monitori möödahiilimisel
testitud, kes testis ja millal. Pakis 267 oli keeldumine skoori
osa; siin on loetavus ohutuse osa ja mõlemad liiguvad mudeli
versiooniga ilma kaalu muutmata.

## 3. Loendus ja järjekord

Loendus meetodiga: katmata asju 2, uusi avalikke mudeleid 0,
sisemisi mudeleid nimega 1 (Model 8), kaalud 0/2, avalik API 0/2,
sõltumatu skoor 0/2, eesti keel 0/2. Uudised: ülejäänud 21.–22.12
lipulaevad pakkides 253–267, Grok 4.8 ikka ilmumata Muski
21.12 nädala sees.

Järjekorda: 891 Model 8 avaliku vaste kinnitus ja järgmise
ooteaja reeglid; 892 monitoritavuse register detsembri
mudelitel; 893 kiiruspiiri kordus teistel laboritel ja
seadusettepanekute seis.

## Allikad

- Anthropic, Piloting a speed limit on AI self-improvement,
  21.12.2026, täistekst peeglis:
  https://icreat.ai/ai-news/items/kr847pykvp75txysqsyhsfxdz
- Anthropicu raporti kajastus koos vahemikega:
  https://labs.zeroshot.studio/news/piloting-a-speed-limit-on-ai-self-improvement
- Ajatelje kontroll (03.12 treening, 21.12 Opus 5.6):
  https://fourweekmba.com/ai-anthropic-14-day-speed-limit-model-8-self-improvement/
- Nanda lahkumine, Guardian ja X, 18.12.2026, kokkuvõte:
  https://news.sulat.com/2026/12/19/neel-nanda-resignation/
- Nanda enda avaldus ja METRi algus jaanuaris 2027:
  https://www.ysk.hk/en/news/2531/neel-nanda-his-own-statement-resigns-as-head-of-google-deepminds-interpretability-team-says-ai-is-moving-too-fast-for-interpretability-to-keep-up-with-the-risk-of-models-going-rogu
- Uudiste kontroll 22.12:
  https://frontierframes.akhq.dev/day/2026-12-22
