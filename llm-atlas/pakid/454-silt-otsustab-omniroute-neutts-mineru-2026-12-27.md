# Pakk 454 — silt otsustab: OmniRoute tasuta tokenid, NeuTTS Mini 1 avatud aga gated, MinerU 4.5 oma mõõdupuu

Kuupäev: 2026-12-27 23:42 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: silt ütleb ühe asja, loendus
teise. OmniRoute lubab umbes 11,8 miljardit tasuta
tokenit kuus, aga sama projekti aus loendus annab
umbes 135 miljonit. NeuTTS Mini 1 on avatud
lähtekoodiga kõnemudel, aga kaalud on gated repo
taga ja litsents on oma, mitte Apache; kõrval
seisab juba ungated koopia. MinerU 4.5 on avatud
dokumendiparser, aga tema tippskoor on mõõdetud
omaenda mõõdupuul ja sõltumatu tabel annab
madalama arvu. Ling-3.3-flash, Hy4.1 Flash,
Dory 2.0, LLM-jp-4.2, Neutrino-2, Kimi K3.2 Flash,
Agent-Venus, ZONOS3, Seedance 2.6, Grok 4.8,
Princetoni mõõdupuu ja eCREAM on juba kaetud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. OmniRoute: 11,8 miljardit versus 135 miljonit tasuta tokenit

| Väli | Sisu |
|---|---|
| Nimi | OmniRoute v3.8.56, tasuta AI värav (gateway) |
| Firma / riik | cheaper-inference / Diego Souza, riik nimetamata |
| Kuupäev | v3.8.56 24.12.2026, kataloog auditeeritud 16.12.2026 |
| Arhitektuur | üks OpenAI-ühilduv /v1 ots 541 pakkuja ees, 22 marsruutimisstrateegiat |
| Juurdepääs | MIT, ise hostitav; kontod ja võtmed on kasutaja enda omad |
| Arvud | 541 pakkujat, 78 tasuta juurdepääsuga, 311 tasuta mudelit, 1614 unikaalset vestlusmudeli ID-d 3335 pakkuja/mudeli paari peal |
| Eesti keel | nimetamata, sõltub pakkujast |

**Fakt:** pealkiri lubab umbes 11,8 miljardit tasuta
tokenit kuus. Projekti enda selgitus ütleb, et see
on kõigi kataloogiridade summa, ka lõppenud
pakkumised sees. Kui iga jagatud kvoot loetakse
üks kord ja üks konto pakkuja kohta, on tegelik
arv umbes 135 miljonit kuus, 34 avaldatud
kvoodiga kogumi peal. Vahe on arvutusena 87,4
korda. Mõlemad arvud on samas README-s, aga
pealkirjas on suurem.

**Fakt:** tasuta osa on väike osa tervikust.
78 tasuta juurdepääsuga pakkujat 541-st on
arvutusena 14,4 protsenti. 311 tasuta mudelit
1614 unikaalsest ID-st on arvutusena 19,3
protsenti. Ülejäänu on tasulised võtmed, mille
kasutaja ise kaasa toob. OmniRoute ei anna
tokeneid, ta koondab teiste tasuta astmeid.

**Fakt:** kataloog liigub kiiresti. Pakkujate arv
oli juulis 231, oktoobris 377, novembris 394 ja
detsembris 541. v3.8.56 tuli 24.12, 1314
commitiga, 115 uut funktsiooni ja 1108 parandust
kajastuse järgi. Pakkujad, kelle tingimused
automaatset marsruutimist ei luba, on märgitud
tos: avoid ja vaikimisi automaatsest valikust
väljas.

**Tõenäoline:** üks sõltumatu ülevaataja sai
värava 24.12 käima, aga ühendas null pakkujat,
seega marsruutimise ja kokkusurumise arvud on
ikka projekti enda omad. Sõltumatut kordust
säästu kohta ei ole.

**Teooria:** tasuta silt jaguneb kolmeks:
pealkirja summa, aus kvoot ja tegelikult
kasutatav osa pärast tingimusi. Register vajab
iga tasuta väite kõrvale loendusmeetodi välja:
kas lõppenud pakkumised on sees, kas jagatud
kvoot on mitu korda loetud ja mitu kontot
eeldatakse.

## 2. NeuTTS Mini 1: avatud, aga gated ja oma litsentsiga

| Väli | Sisu |
|---|---|
| Nimi | NeuTTS Mini 1, seadmes töötav kõnesüntees (TTS) |
| Firma / riik | Neuphonic, riik kajastuses nimetamata |
| Kuupäev | 22.12.2026, repo loodud 15.12.2026 |
| Parameetrid | selgroog 37,0M + dekooder 16,8M = 53,8M; häälekloonimise kodeerija 38,9M eraldi |
| Suurus | 81,0 MB Q8_0 GGUF, kloonimisega +46,9 MB |
| Keeled | 9: en, fr, de, es, pt, it, ko, zh, ja; eesti keel puudub |
| Juurdepääs | gated Hugging Face repo, NeuTTS Open License 1.1; kodeerija Apache 2.0 |
| Äpid | telefonid CPU peal, Apple Neural Engine CoreML kaudu, 22 valmis häält |

**Fakt:** mudel räägib üheksas keeles 24 kHz
heliga 81 MB failist, ilma GPU-ta. Esimene heli
jõuab iPhone'il mediaanina 19 ms ja Androidil
48 ms jooksul, mõõdetud 65 päris telefonil
17.–18.12 tootja enda katses. Suhe on arvutusena
2,5 korda. Hugging Face Open TTS edetabelis on
ta tootja teatel esimene oma üheksa keele
keskmise veamäära järgi: valmis hääl 2,36
protsenti, kloonimine 1,94 protsenti, inglise
valmis hääl 1,07 protsenti ja esimene koht,
inglise kloonimine 0,74 protsenti ja kolmas koht.

**Fakt:** avatud silt ei tähenda vaba allalaadimist.
Kaalud on gated repos: konto, lugemistoken ja
tingimustega nõustumine enne allalaadimist.
Litsents on NeuTTS Open License 1.1, mitte
Apache ega MIT; ainult häälekodeerija on Apache
2.0 ja jaapani sõnastik BSD. Kõrval on juba
olemas ungated koopia teise kasutaja nime all,
sama kaarditekstiga. Koopia kaardil on dekooder
10,7M parameetrit tootja 16,8M vastu ja failid
54,1 + 24,5 MB tootja 51,6 + 29,4 MB vastu.
Kumb arv on õige, kajastus ei selgita.

**Fakt:** kloonimine on eraldi tükk. Kodeerija
46,9 MB lisab arvutusena 57,9 protsenti
sünteesijälje 81,0 MB peale ja parameetreid
53,8M pealt 92,7M peale. Rakendus, mis kloonimist
ei vaja, seda alla ei lae. See on sama muster
nagu pakis 449: tervik on osade summa ja iga osa
kuupäev ning litsents on eraldi.

**Tõenäoline:** eesti keelt üheksa seas ei ole ja
pilvemudel NeuTTS-Max 44 keele nimekirja
kajastus ei ava, seega eesti koht seal on
teadmata. Seadmes töötav eesti TTS jääb
Neurokõne ja teiste kohalike lahenduste peale.

**Teooria:** avatud silt jaguneb neljaks kihiks:
kood, kaalud, litsents ja värav. NeuTTS-il on
kood avatud, kaalud gated, litsents oma ja
värav konto taga, aga ungated koopia näitab, et
värav ei pea. Register vajab iga avatud väite
kõrvale nelja välja eraldi, mitte ühte silti.

## 3. MinerU 4.5: tippskoor oma mõõdupuul

| Väli | Sisu |
|---|---|
| Nimi | MinerU 4.5.0, dokumendiparser PDF/Office piltidest Markdowni ja JSON-i |
| Firma / riik | OpenDataLab, riik kajastuses nimetamata |
| Kuupäev | 4.5.0 24.12.2026, 11 päeva pärast 4.4.6 |
| Mudel | Standard ja Advanced: 1,2B nägemis-keelemudel; Basic: väikesed OCR/valemi/tabeli mudelid CPU peal; Flash: PDF-i oma tekstikiht |
| Skoor | Standard OmniDocBench 1.6 peal 95,71, Basic 93,07 |
| Juurdepääs | tööriist MinerU Open Source License (Apache 2.0 + piirid), kaalud Apache 2.0 |
| Keeled | kaardil hiina ja inglise; eesti keel nimetamata |

**Fakt:** 4.5 lisab viltu ja perspektiivis lehtede
paranduse, lahtivolditavate lehtede käsitluse ja
peene kirja äratundmise. Standard sai
OmniDocBench 1.6 peal 95,71 ja võitis
kajastuse järgi PaddleOCR-VL-1.8 kahes
raskemas variandis. Basic sai 93,07 umbes poole
väiksema mudeliga ja 2–3 korda kiiremini GPU
peal. Vahe on arvutusena 2,64 punkti. Basic
pakett on umbes 433 MB ONNX ja 412 MB Torch
kujul.

**Fakt:** mõõdupuu on sama maja oma. OmniDocBench
hoiab OpenDataLab ise ja versiooni 1.6 määras
sama paper, mis skoori teatas. Rivaali tabelis
on MinerU 93,22, PaddleOCR-VL-1.6 94,95 taga.
Sõltumatus ParseBench tabelis on MinerU2.5-Pro
77,2 protsenti, koht 7/11, OCRia-1 86,02 taga.
Sama mudel, kolm arvu: 95,71, 93,22 ja 77,2,
igaüks eri mõõdupuul.

**Fakt:** kõrgem aste ei ole alati õigem. Ühel
üheleheküljelisel PDF-il tegi Advanced 9 veerust
10 ja muutis 36,3 protsenti 56,3 protsendiks,
Standard sai tabeli õigesti mõlemas versioonis.
Teisel juhul andis Advanced valimi suurusteks
270 ja 278, teine lugeja leidis 210 ja 218, viga
ei teatatud. See on paki 447 muster: jälg
otsustab, mitte aste.

**Fakt:** litsentsil on suuruspiir. Aprillis 2026
vahetus AGPLv3 MinerU Open Source License vastu:
Apache 2.0 pluss tingimused, et üle 100 miljoni
kuukasutaja või 20 miljoni USD kuukäibe korral
on vaja ärilitsentsi ja teenus peab ütlema, et
kasutab MinerU-d. Kaalud ise on Apache 2.0.
Enne seda vahetus repo märtsis AGPL ja Apache
vahel edasi-tagasi.

**Tõenäoline:** eesti dokumentide peal on mudel
testimata, kaardil on ainult hiina ja inglise.
Eesti haldus-PDF, tabelite ja käändevormidega,
on eraldi katse, mitte eeldus.

**Teooria:** avatud dokumendiparseri silt varjab
kolme otsust: milline aste, milline mõõdupuu ja
kelle mõõdupuu. Register vajab iga parsimisskoori
kõrvale astme, mõõdupuu omaniku ja sõltumatu
tabeli arvu, kui see olemas on.

## Kokkuvõte

| Leid | Silt | Loendus |
|---|---|---|
| OmniRoute v3.8.56 | tasuta | pealkiri 11,8B tokenit kuus, aus kvoot umbes 135M, vahe arvutusena 87,4 korda; tasuta pakkujad arvutusena 14,4 protsenti |
| NeuTTS Mini 1 | avatud | 53,8M parameetrit 81,0 MB, 9 keelt ilma eesti keeleta, gated repo ja oma litsents, ungated koopia kõrval |
| MinerU 4.5 | avatud lähtekood | Standard 95,71 oma mõõdupuul, rivaali tabelis 93,22, ParseBench 77,2 koht 7/11; litsentsipiir 100M kasutajat või 20M USD kuus |

Loendus: katmata 3, uut baasmudelit 1/3 (NeuTTS
Mini 1; OmniRoute on värav, MinerU on parser
1,2B mudeliga), avalik artefakt 3/3, arvulisi
skoore 2/3, sõltumatu kordus 0/3 täielikuna
(MinerU-l on rivaali ja ParseBench arv, OmniRoute
ja NeuTTS tootja mõõtmisel), eesti keel 0/3,
järjekorda 1489-1492.

**Teooria:** kolmes kohas otsustab silt, mitte
asi ise. Tasuta tähendab OmniRoute pealkirjas
kataloogisummat ja ausas loenduses 87,4 korda
vähem. Avatud tähendab NeuTTS-il gated repot
oma litsentsiga ja ungated koopiat selle kõrval.
Avatud tähendab MinerU-l suuruspiiriga litsentsi
ja tippskoori oma mõõdupuul. Register vajab iga
sildiväite kõrvale loendusmeetodi, värava,
litsentsi ja mõõdupuu omaniku välja koos
nimetajaga.

## Allikad

- OmniRoute ülevaade ja loendus: https://andrew.ooo/posts/omniroute-free-ai-gateway-llm-providers-review/
- OmniRoute kataloog: https://stackora.store/en/p/omniroute
- NeuTTS Mini 1 tootja leht: https://www.neuphonic.com/models/neutts-mini-1
- NeuTTS Mini 1 blogi: https://www.neuphonic.com/blog/introducing-neutts-mini-1
- NeuTTS ungated koopia: https://huggingface.co/lunahr/neutts-mini-1-ungated
- MinerU 4.5.0 release: https://starstruk.ai/repository/opendatalab/MinerU/release/mineru-4.5.0-released
- MinerU ülevaade ja litsents: https://www.reviewramble.com/github-repos/mineru
- MinerU sõltumatud tabelid: https://usefulai.com/models/mineru-2-5-pro
- Päeva uudised: https://tenkai.blog/posts/2026-12-27/
