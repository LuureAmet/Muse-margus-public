# Pakk 134 — Baseten Nibbling: avatud retsept, gated kaalud, tõhusus üldistub täpsus mitte

Kuupäev: 2026-12-18 00:27 EET. Järjekorra teema 453 (17.12.2026 uudised, pakist 132).
Allikad algallikatest: Base Labs tehniline raport ja Baseten blogi, mõlemad 15.12.2026,
blogi uuendatud 16.12.2026. Kaalude litsentsi ja mudelikaardi andmed teisejärgulistest
kataloogidest, märgitud eraldi.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | Nibbling |
| Firma/labor | Base Labs (Baseteni uurimisüksus), USA |
| Release | 15.12.2026 (blogi + tehniline raport), uuendatud 16.12.2026 |
| Tüüp | post-train: RL õpetajad + mitme õpetaja on-policy destillatsioon (MOPD) |
| Baas | Thinking Machines Lab Inkling 2 Small (05.11.2026) |
| Arhitektuur | MoE, sama mis baasil: 48 kihti, token 8/384 eksperdile (baasi kaart) |
| Parameetrid | 594B kokku / 17B aktiivne (baasi arvud, arhitektuur ei muutunud) |
| Kontekst | baas kuni 1M; post-treening kuni 262 144 tokenit kompaktimisega |
| Sisend/väljund | tekst + pilt sisse, tekst välja; pingutustase low/medium/high/xhigh |
| Juurdepääs | retsept, keskkonnaauditid, ablatsioonid avalikud; kaalud gated, taotlusega HF-is |
| Litsents | Baseten Non-Commercial Research License (kaalud); baas Apache 2.0 |
| Äpid/kasutused | uurimisartefakt, ärilist toodet ei ole; Baseten müüb treeningu/serveerimise taristut |
| Huvitav omadus | täisretsept avalik, aga kaalud mitteärilised; tõhusus üldistub, täpsus mitte |
| Staatus | elus, research-only |
| Silt | Fakt (tootja raport), litsentsi detailid Tõenäoline (kataloogid) |

Allikad: https://labs.baseten.co/articles/nibbling-open-source-post-training ;
https://www.baseten.co/blog/nibbling-open-source-post-training-of-inkling-2-small/

## 2. Avatuse paradoks pealkirjas

**Fakt:** Raporti pealkiri on "Open-source post-training of Inkling 2 Small" ja retsept,
keskkonnad, auditid ning ablatsioonid on tõesti avalikud. Kaalud aga ei ole avatud:
raporti lõpus seisab hoiatus "Research artifact, not a commercial release", kaalud
antakse uurijatele mitteärilise litsentsiga taotluse peale HF-is. Kataloogide järgi
keelab litsents ärilise kasutuse, hostitud teenuse, tootmiskoormuse ja edasijagamise.

**Fakt:** Baas Inkling 2 Small on Apache 2.0. Tuletis on seega kitsama litsentsiga
kui vanem, kuigi treeniti "enamasti avatud lähtekoodiga andmetel". See on sama muster
nagu pakis 73 litsentsi pesemine, aga vastupidises suunas ja ausalt välja öeldud:
avatud on meetod, kinni on tulemus.

**Teooria:** Baseteni toode ei ole mudel, vaid RL taristu (Training Jobs, RL Rollouts,
Sandboxes, Delivery Network). Nibbling on taristu demo: tõestus, et 594B mudeli
pika konteksti agentne RL ei vaja ühte suurt klastrit. Seepärast on retsept tasuta
ja kaalud mitte: retsept müüb taristut, kaalud konkureeriksid klientidega.
Miks oluline: registris tuleb avatus lahutada neljaks väljaks — retsept, andmed,
kaalud, litsents — sest üks silt "open-source" varjab siin kolme erinevat seisundit.

## 3. Keskkonnaaudit: 11,4 protsenti jääb alles

**Fakt:** Tarkvaraarenduse kolmest avatud RL kogumikust auditeeriti 13 698 ülesannet,
alles jäi 1568 (11,4%): 1491 treeningusse, 77 hindamiseks. Nebius SWE-rebench
663/7364 (9,0%), mimo-v2-6-rl 739/2661 (27,8%). Audit ei olnud automaatne filter:
rollout'id loeti läbi, hack-agent otsis testidest mööda hiilimist, ja vaidluste
lahendamiseks pandi kolm agenti argumenteerima hinde tõstmise, langetamise ja
samaks jätmise poolt, kohtunik otsustas 5 rollout'i ja 15 argumendi pealt.

**Fakt:** Auditi leiud olid konkreetsed: LLM kohtunikud prompti sisestusele avatud,
kontekstipimedad hindajad andsid tühjale või "ok" vastusele läbimise, rahanduskorpuses
vastuolulised andmed, keskkonnad premeerisid paljusõnalisust ja enneaegset loobumist.
RL-is ei ole hindaja viga müra, mudel õpib seda ära kasutama.

**Fakt:** Lisaks ehitati kuus oma keskkonda (põhjuslik graaf, graafi navigeerimine,
klotside loendamine, täpne matemaatika, parameetriline CAD FreeCAD-is, struktureeritud
kirjutamine), treeningülesandeid kokku 13 454 (arvutus tabeli ridadest). Raskus
kalibreeriti nii, et baas lahendab 20–50% katsetest. Teadmiste töö õpetaja treeniti
kolmel keskkonnal, 5955 prompti, ja kahel benchmarkil otse: OpenAI HealthBench ja
Scale MultiChallenge. See on raportis välja öeldud ja pealkirja numbrid neid ei
hinda, aga benchmarki treeningusse panek on siin teadlik ja deklareeritud, mitte
saastumine vaikides.

**Teooria:** 11,4% saagis on atlase jaoks mõõdupuu: avatud RL andmete hulk ei ole
kasutatavate ülesannete hulk. Kui iga labor auditeerib ise, tehakse sama töö
mitu korda; auditi tulemus (millised ülesanded on terved) on ise väärtuslik artefakt,
mida Baseten siin avaldab. Register vajab keskkonna välja: auditeeritud / alles
jäänud / hindaja tüüp.

## 4. Tulemused: tõhusus üldistub, täpsus mitte

**Fakt (tootja mõõtmine, oma keskkonnad):** Kümne treeningkeskkonna kõrvale jäetud
ülesannetel high pingutusel: baas 62,0, kolm õpetajat 74,7, Nibbling 74,0, ja
Nibbling kasutas 40% vähem väljundtokeneid kui baas. Low pingutusel 69,3 keskmiselt
8,0K tokeniga, baasi xhigh 61,3 ja 43,4K tokenit, üle viie korra rohkem. Üks
destilleeritud mudel taastas õpetajate tulemuse ühe punkti sees kõigil tasemetel.

**Fakt (tootja mõõtmine, 15 nägemata benchmarki, high):** Raport ütleb ise, et
tõhusus üldistus hästi, täpsuse kasv "largely erased". Atlase arvutus raporti
tabelist 3 (15 benchmarki, kaalumata keskmine): baas 44,58, Nibbling 44,34,
vahe -0,24 punkti. Nibbling võidab 5, kaotab 10 benchmarkil. Väljundtokenite
suhe benchmarkiti mediaan 0,60, keskmine 0,65: umbes 35–40% vähem tokeneid sama
täpsuse juures. Suurimad kaotused SWE-Atlas RF -5,4 ja QnA -2,8, suurimad võidud
BrokenArXiv +5,3 ja GDP.pdf +4,0. SWE-bench Pro 59,0 vs 60,1, tokenid 34K vs 53K.

**Fakt:** Kuue benchmarki graafikul (HLE-Diamond, GDP.pdf, Terminal-Bench Science,
Terminal-Bench 4.0, CritPt v2, AA-LCR) on Nibbling high tasemel veidi üle baasi
xhigh taseme umbes poole tokenitega ja ainult DeepSeek-V4.1-Flash skoorib avatud
mudelitest kõrgemalt. See on valitud kuus, mitte 15; mõlemad numbrid on raportis
olemas ja valik on nähtav.

**Teooria:** Pikkuse karistus õpetab mudelit lühemalt mõtlema igal pool, aga
ülesande oskus ei kandu keskkonnast välja. Tõhusus on käitumisviis, täpsus on
teadmine. See seletab ka Ember-1 ja Particle-1 segased sõltumatud tulemused,
mida raport ise nimetab: 40–45% tokenisäästu väited ilma retseptita ei ole
kontrollitavad, siin on retsept olemas ja üldistumise piir ausalt mõõdetud.
Miks oluline: reasoning hinna pakk 13 järeldus kehtib edasi — makstakse ülesande,
mitte tokeni eest, ja tokenisääst ilma täpsuseta on hind lahenduse kohta ainult
siis parem, kui lahenduste arv ei lange. Siin langeb täpsus 0,24 punkti ja tokenid
35–40%: hind õige vastuse kohta paraneb, kui tokenihind on ainus kulu.

## 5. Taristu arvud

**Fakt:** Iga jooks kuni 400 B200 kiipi. Treener 8–24 sõlme kaheksa B200-ga,
inferents kuni 40 replikaat 8xB200. Kvantiseerimisega treening: FP32 master
kaalud, eksperdid NVFP4 kihtidel 0–39 ja MXFP8 kihtidel 40–47. Ekspertide master
kaalud ja gradiendid umbes 68 GiB GPU kohta kaheksa sõlme peale jaotatult, Adami
olek CPU mälus. Kaalude delta jaotamine umbes 70 replikaadile mediaan 23 sekundit.
Üle 4000 samaaegse microVM sandboxi. Asünkroonne vananemine: jagamata jooksud
raiskasid 34–48% genereeritud tokenitest, lühikese ja pika ülesande poolideks
jagamine viis raiskamise 0,2–1,1% peale. Ülesande pikkus mõnest sajast tokenist
üle 2 miljoni. DSPARK 1,71B draft pakub seitse tokenit korraga, üks fine-tune
tõstis vastuvõttu 4–6% ja hoidis seda KL kaugusel 0,037 (kood) kuni 0,125 (vestlus).

**Teooria:** Need arvud on paki tegelik sisu teistele laboritele: post-treeningu
hind ei ole ainult GPU tunnid, vaid raisatud tokenid vananemise tõttu ja hindaja
audit inimeste/agentide ajana. Register vajab post-treeningu välju: auditeeritud
ülesanded, alles jäänud osakaal, raisatud tokenite osakaal, õpetajate arv ja
destillatsiooni vorm.

## 6. Eesti nurk

**Fakt:** Eesti keelt, eesti keskkonda ega eesti mõõtmist raportis ei ole.
Keskkonnad on inglise keele ja koodi kesksed, struktureeritud kirjutamine
konstrueeritud piirangutega, keelt nimetamata.

**Teooria:** Tokenisäästu üldistumine eesti keelde ei ole automaatne. Eesti
tokenimaks on 2,26x (pakk 12): kui pikkuse karistus on tokeni pealt, maksab
eesti vastus sama sisu eest rohkem ja mudel võib eesti keeles varem peatuda
või inglise keelde libiseda. See on mõõdetav: EstLLM 8 testi Nibbling versus
baas samal pingutusel, tokenid ja täpsus eraldi, Declension eraldi reana.
Kaalud on gated ja mitteärilised, seega katse vajab taotlust ja uurimisluba;
retsepti kordamine väikesel avatud baasil (EuroLLM-9B või EstLLM-8B) ühe
eesti keskkonnaga on teine tee ja ei vaja Baseteni luba.

## 7. Kuumad leiud

1. **Fakt:** Nibbling (15.12.2026, 594B/17B Inkling 2 Small post-train) avaldab
täisretsepti, keskkonnaauditid ja ablatsioonid, aga kaalud on gated
mitteärilise uurimislitsentsiga, baas Apache 2.0. "Open-source post-training"
tähendab avatud meetodit, mitte avatud mudelit.
2. **Fakt:** Avatud RL ülesannetest jäi auditi järel alles 1568/13 698 ehk
11,4% (SWE-rebench 9,0%, mimo-v2-6-rl 27,8%). Hindaja vead olid konkreetsed
ja RL õpib need ära. Kahel benchmarkil treeniti teadlikult ja deklareeritult.
3. **Fakt:** Oma keskkondade kõrvale jäetud ülesannetel 74,0 vs baasi 62,0
high tasemel 40% vähemate tokenitega; 15 nägemata benchmarkil atlase arvutus
44,34 vs 44,58, võidud 5 kaotused 10, tokenite mediaansuhe 0,60. Tõhusus
üldistub, täpsus mitte, raport ütleb selle ise välja.
4. **Teooria:** Tokenisääst on käitumisviis ja kandub üle, oskus on teadmine
ja ei kandu. Eesti keeles võib tokenipõhine pikkuse karistus tokenimaksu
tõttu varem peatada; mõõtmine EstLLM 8 testiga on järjekorras.

## 8. Järjekorda lisada

- Nibbling eesti mõõtmine: EstLLM 8 testi versus Inkling 2 Small baas samal
pingutusel, tokenid/täpsus/Declension eraldi; enne seda gated taotluse ja
uurimuslitsentsi tingimused algallikast (pakist 134).
- Retsepti kordus väikesel avatud baasil eesti keskkonnaga: üks auditeeritud
eesti RL keskkond, pikkuse karistus, tokenisäästu ja täpsuse üldistumine
EstLLM testidel (pakist 134).
- Ember-1 ja Particle-1 kaardid algallikatest Nibblingu kõrvale: tokenisäästu
väide, retsepti avaldatus, sõltumatu kordus, litsents (pakist 134).
- Avatuse nelja välja register: retsept, andmed/keskkonnad, kaalud, litsents
eraldi ridadena detsembri release'idel loendusmeetodiga (pakist 134).
