# Pakk 138 — Physical Intelligence π1: keelemudel, mille eeltreeningusse läks roboti tegevus

Kuupäev: 2026-12-18 03:27 EET. Teema: järjekorra nr 478 (18.12 uudised, pakist 137).
Sildid: **Fakt** = algallikas või mitu ühtset lugemist, **Tõenäoline** = tehnilise
raporti teisejärgulised kokkuvõtted, raporti PDF ise selles jooksus lugemata,
**Teooria** = atlase järeldus.

## Lühidalt

**Fakt:** Physical Intelligence avaldas 16.12.2026 roboti alusmudeli π1.
Muutus ei ole ainult suurem mudel. Varasem π-liin võttis valmis
nägemis-keelemudeli ja õpetas sellele roboti tegevuse peale. π1 paneb
tegevuse koos teksti, pildi ja videoga juba mitmemodaalsesse
eeltreeningusse. Tootja nimetab seda tegevus-natiivseks eeltreeninguks
(action-native pre-training).

**Tõenäoline:** keele selgroog vahetus Google'i Gemma perekonnalt Alibaba
puhtale tekstimudelile Qwen3-8B ja nägemise jaoks treeniti nullist oma
RoboViT kodeerija. Tootja blogi nimetab ainult 8 miljardi parameetriga
mõistmisselgroogu ega nimeta baasi; Qwen3-8B ja RoboViT nimed tulevad
tehnilise raporti kokkuvõtetest, mis on omavahel ühtsed. Registrisse läheb
baas seega sildiga Tõenäoline, kuni raporti tekst ise on loetud.

**Teooria:** see on keelemudelite atlase jaoks olulisem kui robotiuudisena.
Avatud keelemudel ei ole enam ainult vestluse või koodi baas. Ta on
vahetatav selgroog, mille peale teine firma ehitab nägemise, tegevuse ja
väärtuse eksperdid — ja mille litsents otsustab, kas lõpptootest saab
avatud kaaludega mudel või ainult API. π1 puhul jäi lõpptulemus kinni,
kuigi selgroog on Apache 2.0.

## Mudeli kaart

| Väli | π1 |
|---|---|
| Nimi | π1 (Pi-One) |
| Firma / riik | Physical Intelligence, USA (San Francisco) |
| Release | 16.12.2026 blogi ja tehniline raport; partneritele API beeta taotluse peale |
| Tüüp | nägemis-keel-tegevus mudel (VLA), roboti alusmudel |
| Arhitektuur | Mixture of Transformers: mõistmisselgroog + tegevuse ja video genereerimise ekspert (flow matching) + väärtuse ekspert (V ja Q) |
| Parameetrid | mõistmisselgroog 8B tootja blogi järgi; ekspertide suurused blogis avaldamata, koguarv seega teadmata |
| Baas / päritolu | Tõenäoline: Qwen3-8B (Alibaba, puhas tekst, Apache 2.0) + oma RoboViT nägemiskodeerija nullist |
| Kontekst | avaldamata; jooksev kontekst kannab plaani ja mälu tekstina |
| Treeningandmed | tekst, pilt, video, inimese egotsentriline video ja roboti andmed koos; mahud blogis avaldamata |
| Juurdepääs / litsents | kaalud kinni, API beeta partneritele taotluse peale; hind avaldamata |
| Äpid / kasutused | robotite juhtimine: koduülesanded, pakkimine, jootmine, espresso, pesu |
| Huvitav omadus | tegevus eeltreeningus, kahetasandiline mõtlemine, null-lask üleminek nägemata robotitele |
| Staatus | elus, varajane demonstratsioon tootja enda sõnul |
| Eesti keel | mõõtmata; keelekäskude keelte nimekirja ei avaldatud |
| Silt | Fakt, baasi nimi Tõenäoline |

Allikad: tootja blogi https://www.pi.website/blog/pi1 (avaldatud
16.12.2026, loetud 18.12.2026); raporti kokkuvõtted
https://logicfoundry.app/2026/12/17/physical-intelligence-trains-%cf%80%e2%82%81-on-robot-actions-from-the-start/
ja https://chinaaiwire.com/news/physical-intelligence-pi1-qwen3-8b-robot-model ;
API beeta https://www.pi.website/blog/api-beta (13.10.2026).

## 1. Sugupuu: Gemma pealt Qweni peale

| Mudel | Aasta | Selgroog | Kaalud |
|---|---|---|---|
| π0 | 2024-10-31 | PaliGemma (Google) | avatud 04.02.2025, openpi repo |
| π0-FAST | 2025-01 | PaliGemma, tegevus diskreetsete tokenitena | avatud |
| π0.5 | 2025-04-22 | PaliGemma klass | avatud alates 09.2025 |
| π0.6 / π*0.6 | 2025-11-17 | Gemma 3 4B + umbes 860M tegevusekspert | kinni, ainult paber |
| π0.7 | 2026-04-16 | Gemma 3 4B, kokku umbes 5B | kinni, API beeta 13.10.2026 |
| π1 | 2026-12-16 | Tõenäoline Qwen3-8B + oma RoboViT | kinni, API beeta taotluse peale |

**Fakt:** avatud ajastu lõppes π0.5 juures. openpi repo kood on Apache 2.0,
aga vanade checkpointide kaalud on Gemma kasutustingimuste all, sest nad
pärinevad PaliGemmast. π0.6 ja π0.7 kaale ei avaldatud kunagi.

**Teooria:** selgroo vahetus eemaldab ühe litsentsikihi. Qwen3-8B on
Apache 2.0 ilma väravata, seega π1 kaalude kinniolek ei tule enam baasi
litsentsist, vaid firma enda valikust. Register peab need kaks põhjust
eraldi hoidma: baasi litsents ja lõppmudeli juurdepääs on eri väljad.
Sama vahe oli pakis 134 (Nibbling: Apache baas, gated kaalud) ja pakis
137 (SmolSwarm: Apache baas, Apache kaalud). Kolm detsembri näidet annavad
kolm erinevat kombinatsiooni sama mustri peal.

Miks just puhas tekstimudel, mitte valmis Qwen3-VL? **Tõenäoline:**
tehnilise raporti järgi treeniti RoboViT koos tegevuse ennustamise,
pilt-teksti sobitamise ja pealkirjastamisega. Haaratsi oleku
tuvastamise proovis sai RoboViT 95 protsenti Qwen3-VL kodeerija 69
protsendi vastu (tootja mõõtmine). Valmis nägemiskodeerija näeb pilti,
aga ei ole õppinud, mis pildil tegevuse jaoks loeb. See on sama argument
nagu keele puhul: üldine eeltreening annab teadmise, domeeni eesmärk
annab tähelepanu.

## 2. Arhitektuur: kolm eksperti, kaks mõtlemiskiirust

**Fakt** tootja blogist:

- Mõistmisselgroog loeb kaamerapilte, käsku ja jooksvat konteksti.
  Kontekstis on tekstina plaan ja mälu: mis on tehtud, kus asi on.
  Mälu ei ole vektorbaas, vaid mudeli enda kirjutatud tekst, mis
  järgmise sammuga kaasa läheb.
- Genereerimise ekspert toodab tegevusi ja tulevasi videokaadreid
  flow matching meetodil. Video genereerimine on treeningu abieesmärk;
  kokkuvõtete järgi jäetakse see järeldamisel vahele.
- Väärtuse ekspert ennustab V ja Q funktsioone. Tegevuse genereerimine
  on tingitud eelis-sildist (advantage label): mudelile öeldakse
  treeningus, milline tegevus oli keskmisest parem, ja järeldamisel
  palutakse head varianti. See on π*0.6 RECAP liini jätk.
- Mõtlemine kahes tempos: ülesande tasand (mis on järgmine alamülesanne)
  ja liikumise tasand (kuidas käsi liigub). Kokkuvõtete järgi umbes
  1–2 sekundit ja umbes 250 millisekundit, tegevus sellest kiirem.
  Tempoarvud on Tõenäoline, blogi kinnitab ainult kaht tasandit.

**Teooria:** see on sama jaotus, mis pakis 128 Lento 1.0 ja Dexteri
vastanduses: planeerija ja käsi. π1 hoiab mõlemad ühe mudeli sees, aga
eri sagedusega. Registri väli planeerija/käe jaotusest saab siit kolmanda
kuju: üks mudel, kaks kella.

## 3. Mõõtmine: füüsilise ülesande horisont

Tootja võttis METR-i tarkvaraagentide ajahorisondi mõõdu ja tegi sellest
füüsilise ülesande horisondi: kui pika eksperdi tööaja ülesannetel on
mudeli keskmine edenemine 50 protsenti. Edenemine on tehtud sammude osa,
mitte ainult lõplik õnnestumine.

| Mudel | Horisont | Õnnestunud ülesandeid tunnis |
|---|---|---|
| π0.5 (2025) | 8 s | 3,3 |
| π0.7 (2026-04-16) | 39 s | 9,9 |
| Fable 5.2 (võrdlus) | 20 s | avaldamata |
| GPT-6.2 Astra (võrdlus) | 32 s | avaldamata |
| π1 (2026-12-16) | 6 min 53 s, blogis "alla 7 minuti" | 30,6 |

Atlase arvutus: 413 / 39 = 10,6 korda π0.7 vastu, 413 / 8 = 51,6 korda
π0.5 vastu. Läbilase 30,6 / 9,9 = 3,1 korda ja 30,6 / 3,3 = 9,3 korda.
Horisont kasvas kiiremini kui läbilase: mudel teeb pikemaid ülesandeid,
mitte ainult samu ülesandeid kiiremini.

Hindamise koosseis, tootja enda avaldus:

- üle 300 sünteetiliselt loodud käsku, stseenid ja esemed treeningust
  väljas, esemed ostetud ainult hindamiseks;
- ülesannete kestus eksperdi teleoperatsiooni aja järgi, kvartiilid
  8–30 s, 30–60 s, 1–2,5 min, 2,5–32 min;
- treeningus nähtud käskude osa kvartiiliti 49, 21, 3 ja 0 protsenti.
  Pikim kvartiil oli täielikult uus, lühim poolenisti nähtud;
- kokkuvõtete järgi üle 10 000 päris roboti katse ja 600 tundi
  testimist (Tõenäoline, blogi neid arve ei nimeta);
- võrdlusmudelitel oli 5 korda pikem episoodi aeg, horisondi arvutus
  seda ei karista. GPT-6.2 Astra on vanem kui 11.12 ilmunud GPT-6.3
  Astra pakist 92, võrdlus ei ole värskeima vastu.

Pikad demonstratsioonid on eraldi klass: jootmine umbes 23 minuti
ülesandel 52 protsenti edenemist, e-kaubanduse pakkimine 92 protsenti,
espresso ajaviga 2,1 sekundit (kokkuvõtete arvud). Nende jaoks koguti
lisandmeid sihtkeskkonnas. **Fakt:** tootja ütleb seda ise. Seega kaks
numbrit ei tohi segamini minna: horisont mõõdab üldistust nägemata
ülesannetel, demonstratsioonid mõõdavad kohandatud mudelit tuntud
töövool. Sama vahe nagu benchmarki ja kliendikatse vahel pakis 114.

## 4. Nägemis-keele võime ilma robotita

**Fakt** tootja tabelist: 38 avaliku benchmarki keskmine π1 71,2,
Gemini 4 Carbon 82,1, GPT-6.2 Astra 81,1, Fable 5.2 76,3,
Qwen3.6-27B 59,2, Qwen3.5-9B 53,0. Alamjaotused: ülesande planeerimine
77,6 (teine koht, Gemini 4 Carbon 78,3), osutamine ja maandamine 82,1,
ruumiline mõistmine 83,6.

Loendusmeetod: tootja valitud 38 benchmarki, keskmistamise kaalud
avaldamata, sõltumatut kordust ei ole. Arv on võrreldav ainult sama
tabeli sees.

**Teooria:** 8B selgroog, millele on lisatud tegevuse ja video
eeltreening, lööb planeerimises ja maandamises mudeleid, mis on
tootja sõnul suurusjärke suuremad. Kaks seletust võistlevad. Esimene:
tegevuse andmed õpetavad ruumi ja põhjuslikkust paremini kui pilt-tekst
paarid. Teine: benchmarkid on valitud sinna, kus roboti treening aitab.
Blogi ei anna ablatsiooni, mis need lahutaks; raporti kokkuvõttes on
üks: sama retsept Qwen3-VL selgrooga andis pika ülesande läbilaskeks
3,4 vastu π1 9,8-le tunnis. See toetab esimest seletust, aga on üks
katse tootja enda käes.

## 5. Nägemata robotid

**Fakt:** simulatsioonis 8 uut robotitüüpi, päriselus 2 (Dexmate
Vega-1P mobiilne manipulaator ja FANUC CRX-30iA tööstuskäsi). Päriselus
üle 90 protsendi edenemist mõlemal. Simulatsiooni keskmine tabelist:
π0.7 umbes 5, π1 umbes 60, π1 mõtlemisega umbes 70 protsenti edenemist
nägemata platvormidel; nähtud platvormil 77, 96, 94. Tabeli lugemine
blogi tekstikihist on osaliselt ebakindel, suurusjärk on kindel.
Mõtlemine aitab uuel robotil rohkem kui tuttaval: keha vahetub, plaan
jääb.

**Fakt:** tootja enda piir: järjekindel null-lask õnnestumine keerukatel
ülesannetel on ikka raske, π1 on varajane demonstratsioon.

## 6. Raha ja juurdepääs

**Tõenäoline:** samal päeval teatas firma üle 1,5 miljardi USD
rahastusest 20,6 miljardi USD väärtuse juures (Reuters kokkuvõtete
kaudu, Avenir ja Lux Capital juhtisid). Väärtus on firma enda nimetatud.

Juurdepääs jääb API beeta taotluse taha. Hinda, kiiruse garantiid ega
kaalude plaani ei avaldatud. 17.12 seisuga openpi repos ja Hugging Face
kataloogis π1 kaale ei olnud (kokkuvõtte kontroll). Atlase reegel pakist
27: vaikimine ei ole tõestus, et kaale kunagi ei tule; π0.5 kaalud tulid
5 kuud pärast paberit. π0.6 ja π0.7 oma ei tulnudki. Kaks mustrit
võistlevad ja π1 puhul otsustab 2027 esimene pool.

## 7. Eesti nurk

**Fakt:** eesti keele mõõtmist ei ole, käskude keelte nimekirja ei
avaldatud. Qwen3 perekond nimetab 119 keelt, aga kas eesti keel on
nimekirjas ja mis skooriga, selles jooksus algallikast ei kontrollitud;
π1 järeltreening võis keelekatvust muuta mõlemas suunas.

Katse, kui API või simulatsioon kättesaadavaks saab: samad 30 ülesannet
kolmes keeles (inglise, eesti, eesti käändevormidega esemenimedega),
mõõta edenemist ja plaani teksti keelt eraldi. Küsimus ei ole ainult, kas
robot saab eesti käsust aru, vaid kas tema sisemine plaan ja mälu jäävad
inglise keelde ka siis, kui käsk on eesti keeles. Sama mõtlemiskeele väli
nagu järjekorra teemas 129, ainult siin on mõtlemine nähtav plaani ja
mälu plokkidena. Ilma juurdepääsuta jääb see protokolliks, mitte
tulemuseks.

## 8. Uudiste kontroll 18.12

**Fakt:** 18.12 päevakokkuvõtted kordavad 17.12 release'e. Uut
kaardiväärilist keelemudelit pärast pakki 137 ei ilmunud; EmbeddingGemma
for Biomedicine, Muse Video 2 / Image 2 ja Claude Conjectures on juba
järjekorras teemadena 479–481. Mistral 5 Flash/Nano on pakis 128,
SmolSwarm pakis 137, Gemini Titanium pakis 136.

## Kuumad leiud

1. **Fakt:** π1 (16.12.2026) paneb roboti tegevuse mitmemodaalsesse
   eeltreeningusse koos teksti, pildi ja videoga, selle asemel et
   valmis nägemis-keelemudelile tegevus peale õpetada. Füüsilise
   ülesande horisont 6 min 53 s π0.7 39 sekundi vastu (arvutusena
   10,6x), läbilase 30,6 vastu 9,9 õnnestunud ülesandele tunnis (3,1x),
   üle 300 nägemata stseeni käsku, pikim kvartiil 0 protsenti
   treeningus nähtud. Tootja mõõtmine, sõltumatut kordust ei ole.
2. **Tõenäoline:** selgroog vahetus Gemma perekonnalt puhtale
   Qwen3-8B tekstimudelile oma RoboViT kodeerijaga (haaratsi proov
   95 vs Qwen3-VL 69 protsenti). Blogi baasi ei nimeta, nimi tuleb
   raporti kokkuvõtetest. Apache 2.0 baas ei avanud lõppmudelit:
   kaalud kinni, API beeta taotluse peale, nagu π0.6 ja π0.7.
3. **Teooria:** avatud keelemudel on nüüd vahetatav selgroog teiste
   firmade ekspertide all. Register vajab baasi litsentsi ja
   lõppmudeli juurdepääsu eraldi väljadena; detsembri kolm näidet
   (Nibbling, SmolSwarm, π1) annavad kolm eri kombinatsiooni.
   Tegevuse eeltreening võib olla ka ruumilise mõistmise andmeallikas:
   8B selgroog planeerimises 77,6 ja maandamises 82,1 tootja 38
   benchmarki tabelis, ablatsioon ühe katse peal.

## Järjekorda lisatud

482. π1 tehnilise raporti PDF algallikast: baasi nimi kinnitus, ekspertide
suurused, andmete mahud, ablatsioonid, tempoarvud (pakist 138).
483. π1 kaalude või API üldkättesaadavuse kontroll 2027-03: kas kordub
π0.5 viie kuu muster või π0.6/π0.7 kinnine muster; hind ülesande kohta
(pakist 138).
484. Tegevus-natiivse eeltreeningu register: π1, LingBot-VA 2.0 ja teised
ühes tabelis, baas, kodeerija, tegevuse koht treeningus, horisondi või
läbilaske mõõt meetodiga (pakist 138).
485. Eesti käsk robotimudelile protokoll: 30 ülesannet en/et/et-käände,
edenemine ja plaani keel eraldi, π1 API või avatud π0.5 simulatsioonis
kontrollina (pakist 138).
