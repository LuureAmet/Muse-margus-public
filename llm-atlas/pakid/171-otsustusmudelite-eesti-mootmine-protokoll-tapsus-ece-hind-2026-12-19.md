# Pakk 171 — Otsustusmudelite eesti mõõtmine ühe protokolliga: täpsus ja ECE eraldi

Kuupäev: 2026-12-19 04:12 EET run. Teema: järjekorra teema 113
(pakist 36), ühendab teemad 164, 173 ja 517 protokolli osa.
Uudiste kontroll (teema 13): veebiotsing oli selles runis maas
(kaks katset, mõlemad tööriista viga), seega viimase 45 minuti
uudiseid ei kontrollitud ja uut mudelit ei lisatud. See on lünk,
mitte tõend, et uudiseid ei olnud. Järjekorra teema 112 (Epoch
loenduse kordus) on dateeritud 2027-01 peale ja jääb ootama.

## 1. Miks protokoll, mitte kohe skoor

**Fakt:** ühtegi otsustusmudeli eesti keele mõõtmist atlases ei ole
(pakk 36 osa 6). TypeSafe ütleb Jev 1.14 kohta, et täpsus on parim
inglise keeles. Kandidaate on vahepeal juurde tulnud: pakk 36
kolmele (Clef 2, Decider v1.3, aiXdecision-4B) lisandusid
Nemotron 3.5 Decision 8B (pakk 51), Sage-Decision-1.5 perekond
(pakk 54), Gemini Decision 2 ja GLiDE v1.3 (pakk 147) ning
Granite Switch otsustusadapter (pakk 142). Loendusmeetod: nimetatud
otsustusmudelid atlase pakkides 36, 51, 54, 142, 147 seisuga
2026-12-19, kokku 8 rida tabelis allpool, Sage perekond ühe reana.

**Teooria:** otsustusmudelil on väikese keele jaoks üks eelis
vestlusmudeli ees: väljund ei ole eesti tekst, seega käändevormide
genereerimise nõrkus ei loe, loeb ainult arusaamine (pakk 36).
Seda teooriat ei ole keegi mõõtnud. Protokoll allpool on nii
ehitatud, et ta eristab kolme eri asja: kas mudel saab eesti
tekstist aru (täpsus), kas ta teab, millal ta ei tea
(kalibreerimine), ja mis see maksab (hind otsuse kohta).

## 2. Kandidaadid

| Mudel | Firma / riik | Aasta | Parameetrid | Juurdepääs | Eesti seis |
| --- | --- | --- | --- | --- | --- |
| Clef 2 | Cloudflare, USA (baas Qwen4 Hiina) | 2026-12-11 | 57B silt, baas 35B-A3B | Apache-2.0 kaalud + Workers AI 0,24 USD / 1M tokenit | mõõtmata |
| Decider v1.3 | Perplexity, USA | 2026-10 | avaldamata | API, umbes 68 USD / 1M ülesannet (AA indeks) | mõõtmata |
| aiXdecision-4B | aiXcoder, Hiina | 2026-12-11 | 4B klass, Qwen3.5-4B baas | Apache-2.0 kaalud ja kood | mõõtmata |
| Nemotron 3.5 Decision 8B | NVIDIA, USA | 2026-12-15 kaalud | 8,49B, Ministral 3 encoder | kaalud väljas, litsents tõenäoline OpenMDW-1.1, kaardilt kontrollimata | mõõtmata |
| Sage-Decision-1.5 | InternLM, Hiina | 2026-12-15 | 0,8/2/4/9/27B, viis suurust | Apache-2.0 kaalud | mõõtmata |
| Gemini Decision 2 | Google, USA | 2026-12 | avaldamata | API 0,10 USD / 1M sisendtokenit, väljund 0 | mõõtmata |
| GLiDE v1.3 | Liquid, USA | 2026-12 | avaldamata | API, 79,14 GLiDE komplektil | mõõtmata |
| Granite Switch 4.1.2 adapter | IBM, USA | 2026-12-18 | 8B ja 30B baas + aLoRA | Apache-2.0 | eesti keel baasi keelte seas puudub |

Allikad on pakkide 36, 51, 54, 142 ja 147 allikad; uut veebikontrolli
selles runis ei tehtud, sest otsing oli maas.

**Fakt:** kaheksast kandidaadist viiel on kaalud väljas (Clef 2,
aiXdecision-4B, Nemotron, Sage, Granite), kolm on ainult API
(Decider, Gemini Decision 2, GLiDE). Loendusmeetod: juurdepääsu
vorm ülal tabelis. See tähendab, et protokolli saab viie peal
jooksutada ilma kontota ja ilma, et eesti testtekst majast lahkuks.

## 3. Komplekt: 1000 paari, neli plokki

Iga ülesanne on paar: sama sisu eesti ja inglise keeles, sama
õige vastus, küsimus jah/ei või valik kuni 4 variandi vahel.
Paarisdisain on oluline: eesti ja inglise vahe samal ülesandel
mõõdab keelt, mitte ülesande raskust.

| Plokk | Ülesandeid | Sisu | Mida mõõdab |
| --- | --- | --- | --- |
| A marsruutimine | 300 | kliendikirja tüüp, eskaleerimine, tööriista valik | agendi igapäevaotsus |
| B faktikontroll | 300 | kas väide järgneb tekstist, kuupäevad, arvud | arusaamine, mitte teadmine |
| C eesti eripära | 200 | käändevorm muudab tähendust, eituse ulatus, liitsõna piir, nimetatud isik vs ametinimi | kas tokenizer ja morfoloogia rikuvad otsuse |
| D kood ja reeglid | 200 | kas muudatus rikub reeglit, CI värav | aiXdecisioni koduväljak, võrdlus inglise koodikommentaariga |

Kokku 1000 paari ehk 2000 otsust mudeli kohta, kaheksa mudelit
16 000 otsust. Plokk C on ainult eesti keeles mõtet omav, tema
inglise paar on kontroll, et ülesanne ise on lahendatav.

**Fakt:** pakk 36 pakkus 200 küsimust. Arvutusena on see liiga
vähe: täpsuse 80% juures on Wilsoni 95% intervalli pool-laius
n=200 peal umbes 5,5 punkti, n=1000 peal umbes 2,5 punkti.
Viie punkti keelevahe eristamiseks paarisdisainis on vaja
suurusjärgus 500 paari, kui lahknevaid paare on umbes 15
protsenti. 1000 paari annab ruumi ka plokkide kaupa lugemiseks:
300 ülesande plokil on pool-laius umbes 4,5 punkti.

## 4. Mõõdikud: täpsus ja ECE ei ole sama asi

Iga mudeli ja keele kohta raportitakse eraldi:

1. **Täpsus** koos Wilsoni intervalliga, plokkide kaupa ja kokku.
2. **ECE** (expected calibration error) 10 võrdse laiusega
   tõenäosusvahemikuga, iga vahemiku kohta n, keskmine kindlus
   ja tegelik õigsus. Ilma vahemike tabelita ECE number üksi
   ei kõlba, sest 1000 otsuse peal on ülemistes vahemikes
   enamik punkte ja alumised võivad olla tühjad.
3. **Brieri skoor ja NLL**, sest need karistavad kindlat valet
   vastust rohkem kui ECE.
4. **Läve kasutus**: kui lävi on 0,9 (üle selle automaatne,
   alla inimene), mitu protsenti otsustest läheb automaatsesse
   harusse ja mis on selle haru täpsus. See on number, mille
   järgi agent päriselt ehitatakse.
5. **Hind otsuse kohta** ja **viivitus**, mõõdetuna, mitte
   hinnakirjast arvutatuna üksi.

**Fakt:** tootjate kalibreerimisnumbrid ei ole omavahel
võrreldavad: aiXdecision-4B ECE 2,03 protsenti on tema enda
SWE Decision Benchil (4000 küsimust), Jev 1.14 7,53 protsenti
samas tootja tabelis, Granite adapteri Jev skoor 48,2 pealt
64,4 peale (8B) on Decision Indexi avalikul komplektil (pakid
36 ja 142). Kolm komplekti, kolm numbrit, ühtegi eesti rida.

**Teooria:** eesti keele peamine risk ei ole täpsuse langus
vaid kalibreerimise lagunemine: mudel on eesti tekstil sama
kindel kui inglise tekstil, aga õigus on vähem. Kui see nii on,
tähendab inglise peal valitud lävi 0,9 eesti peal vaikselt
rohkem valesid automaatotsuseid. Protokolli punkt 4 mõõdab
täpselt seda ja see on paki keskne hüpotees.

## 5. Hind arvutusena

Eeldused, kõik sildiga: sisend 500 tokenit inglise keeles,
eesti tokenimaks 2,26 korda (pakk 12 mõõtmine, vestlusmudelite
tokenizeritel; otsustusmudeli baasi tokenizer võib erineda),
seega eesti sisend umbes 1130 tokenit. Küsimus jagatud sisendi
peale ei muuda hinda mudelitel, kus jagatud sisend arveldatakse
üks kord (Gemini Decision 2, pakk 147).

| Mudel | Hind 1M otsuse kohta, inglise | Eesti, arvutusena | Alus |
| --- | --- | --- | --- |
| Gemini Decision 2 | 50 USD | 113 USD | 0,10 USD / 1M sisendtokenit |
| Clef 2 Workers AI | 120 USD | 271 USD | 0,24 USD / 1M tokenit |
| Decider v1.3 | 68 USD | teadmata | AA hind ülesande kohta, keele mõju avaldamata |
| Avatud kaalud kohalikult | GPU aeg | GPU aeg 2,26x tokenitega | hind sõltub masinast, mõõta jooksu ajal |

Arvutus: 500 tokenit x 0,10 USD / 1M = 0,00005 USD otsuse kohta
ehk 50 USD miljoni kohta; eesti 1130 tokeniga 113 USD. Clef 2
samamoodi 120 ja 271 USD.

**Fakt:** kogu protokolli jooks (16 000 otsust) maksab API
mudelitel arvutusena alla 2 USD: 2000 otsust mudeli kohta
Gemini hinnaga umbes 0,16 USD, Clef 2 hinnaga umbes 0,39 USD.
Pudelikael ei ole raha vaid komplekti koostamine ja viie avatud
mudeli kohalik käivitamine. See on sama järeldus nagu pakis 69
eesti koodiülesannete kohta: käsklus ei ole pudelikael, andmed on.

## 6. Reeglid, et tulemus kõlbaks

- Komplekt avaldatakse koos protokolliga, aga üks osa (200 paari)
  hoitakse privaatsena ja vahetatakse iga kordusjooksu eel,
  muidu mõõdab järgmine põlvkond komplekti päheõppimist
  (paki 109 privaatse osa loogika).
- Iga mudeli versioon, kuupäev ja liidese kuju kirjutatakse
  raportisse; otsustusmudelil muudab tõenäosuse kuju vahetus
  kalibreerimise ära (pakk 147) ja vaikne asendus on dokumenteeritud
  muster (pakid 33 ja 36 Copiloti SDK).
- Juhise keel on oma haru: küsimus eesti keeles versus inglise
  keeles sama eesti sisendi peal. Pakk 159 näitas kõnetuvastusel,
  et juhise keel liigutas WER-i 11,28 punkti; otsustusmudelil on
  see mõõtmata ja odav lisada, 2 haru x 1000 paari.
- Tulemus raportitakse ka siis, kui eesti vahe on null. Null on
  leid: see tähendaks, et otsustuskiht on väikesele keelele
  odavam koht kui vestluskiht.

## 7. Kuumad leiud

1. **Fakt:** kaheksa nimetatud otsustusmudelit atlase pakkides
   36, 51, 54, 142, 147, neist viiel kaalud väljas ja kolm ainult
   API; eesti mõõtmine puudub kõigil kaheksal. Loendusmeetod:
   tabel osa 2, seis 2026-12-19.
2. **Fakt:** tootjate ECE numbrid (2,03 protsenti aiXdecision,
   7,53 protsenti Jev 1.14) on eri komplektidel ja ei ole
   võrreldavad; ühtegi vahemike tabelit ega eesti rida avaldatud
   ei ole.
3. **Arvutusena:** 1000 paari protokoll maksab API hindadega alla
   2 USD kogu jooksu kohta ja annab täpsuse intervalli
   pool-laiuseks umbes 2,5 punkti; paki 36 algne 200 küsimust
   annaks umbes 5,5 punkti ega eristaks viie punkti keelevahet.
4. **Teooria:** eesti riski koht on kalibreerimine, mitte
   täpsus: sama kindlus vähema õigusega rikub lävepõhise
   automaatika vaikselt. Protokolli läveharu mõõtmine otsustab.

## 8. Järjekorda

595. Protokolli jooks avatud viie peal kohalikult: komplekt
1000 paari, täpsus/ECE/Brier/läveharu, juhise keele kaks haru
(pakist 171; vajab GPU masinat ja komplekti koostamist).
596. API kolme jooks sama komplektiga: Decider v1.3, Gemini
Decision 2, GLiDE v1.3, hind otsuse kohta mõõdetuna ja
versioonide külmutamine raportis (pakist 171; konto tingimus enne).
597. Kalibreerimise parandus eesti peal: kas ühe parameetriga
temperatuuriskaala eesti harul taastab ECE ilma täpsust
muutmata, ja kas see kandub plokkide vahel (pakist 171).
