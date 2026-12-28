# Pakk 453 — lävi otsustab: Grok 4.8 skoor enne ilmumist, Princetoni ebamäärane ülesanne ja eCREAM korpus

Kuupäev: 2026-12-27 22:57 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: arv on olemas, aga lävi otsustab,
mida see tähendab. Grok 4.8 sai 27.12 avaliku skoori
enne, kui mudel ise ilmub, ja skoor on tootja enda
varasem jooks. Princetoni mõõdupuu näitab, et töötav
kood ja hea kood on kaks eri läve: 60,7 protsenti
versus 34,6 protsenti samadel ülesannetel. eCREAM
avab 9,3 miljonit päris erakorralise meditsiini
märkust CC BY litsentsiga, aga lävi on
de-identifitseerimine: kas see peab rünnakule vastu,
on veel mõõtmata. Ling-3.3-flash, Hy4.1 Flash,
Dory 2.0, LLM-jp-4.2, Neutrino-2, ETA-RL-27B,
MultiVerse, PoirotBench, KVBits, Superintelligence 1,
Neo-Omni, Opus valgujärjestused, gBench, Dripwriter,
Pangram, Qwen3.8-27B-16x, Kestrel-zero, QunYou v6.6,
Basil, TinyModelMake, MoGe-4D, Netflix, väljamõeldud
viited, meditsiininõu, KV-kristall, hkv_cuda_l4,
Drama 3 GGUF, BYD, DeepSeek Harness ja GitHubi
push-kaitse on juba kaetud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Grok 4.8: skoor avalik, mudel ikka ilmumata

| Väli | Sisu |
|---|---|
| Nimi | Grok 4.8 (1.8T looped frontrunner), väiksem variant d47-500B |
| Firma / riik | xAI, USA |
| Kuupäev | skoorid avaldas Elon Musk 27.12.2026, mudel ilmumata |
| Skoor | AA Intelligence Index v5.1.1: 56,8, koht 6/47; d47-500B 46,7, koht 13/47 |
| Võrdlus | Grok 4.7 34,4 (koht 26), Claude Opus 5.6 max 65,2, GPT-6.3 Astra max 61,5 |
| Juurdepääs | puudub, ei API-d ega kaale; skoorid tootja varasematest jooksudest |
| Eesti keel | nimetamata |

**Fakt:** 27.12 avaldas Musk Grok 4.8 sisemised
benchmarki tulemused enne mudeli ilmumist. Suur
1,8T looped variant sai Artificial Analysis Index
v5.1.1 peal 56,8 punkti ja koha 6 47 mudeli seas,
väiksem d47-500B sai 46,7 ja koha 13. Musk ise
ütles, et arvud on varasematest jooksudest ja
parandusi on pärast seda tehtud, seega avalik arv
on alampiir tootja enda väitel, mitte mõõdetud
toote skoor.

**Fakt:** vahed on suured. Grok 4.7 skoor oli 34,4,
seega hüpe on arvutusena 22,4 punkti ühe
põlvkonnaga. Tipuni jääb arvutusena 8,4 punkti
Opus 5.6 max 65,2 vastu ja 4,7 punkti Astra max
61,5 vastu. Kahe variandi vahe on arvutusena
10,1 punkti, parameetrite suhe arvutusena 3,6
korda (1,8T versus 500B).

**Tõenäoline:** nimi d47-500B viitab destilleeritud
või kärbitud variandile, aga kajastus seda ei
selgita. Loopi korduste arv, kontekst, hind ja
ilmumiskuupäev on avaldamata. Pakist 141 on teada
teekaart: looped 1,8T jaanuaris ja 3,6T treening
alates 24.12, umbes 20 päeva Mint kajastuse järgi.

**Teooria:** skoor enne toodet on omaette lävi.
Register peab eristama kolm olekut: tootja
eel-skoor, sõltumatu mõõtmine ilmumisel ja
tootmismudeli skoor pärast vaikset asendust.
Ilma olekuta läheb 56,8 tabelisse nagu mõõdetud
fakt, kuigi ükski välispool ei saa seda korrata.

## 2. Princetoni mõõdupuu: töötav kood ei ole hea kood

| Väli | Sisu |
|---|---|
| Nimi | Princetoni vanemtaseme koodiülesannete mõõdupuu (nimi kajastuses puudub) |
| Firma / riik | Princeton, USA |
| Kuupäev | kajastus 27.12.2026 19:30, paperi kuupäev nimetamata |
| Ülesanded | 100 ülesannet päris pull requestidest, sõnastus nagu Slacki sõnum tiimikaaslaselt |
| Hindamine | AI tester kirjutab kontrollid, AI kohtunikud hindavad kvaliteeti algse projekti vastu |
| Mudelid | 18 mudelit |
| Tulemus | parim töötav kood 60,7 protsenti, kvaliteediga koos 34,6 protsenti; ükski üle 61 protsendi |
| Eesti keel | nimetamata, ülesanded inglise keeles |

**Fakt:** mõõdupuu erineb tavalisest kahes kohas.
Ülesande sõnastus on lühike ja ebamäärane nagu
päris tööelus, mitte pikk täpne juhis. Ja skoor
jaguneb kaheks: kas kood töötab ja kas see sobib
projekti. Parim 18 mudeli seas sai töötava koodi
60,7 protsenti, aga kvaliteedi läve ületas ainult
34,6 protsenti, vahe arvutusena 26,1 punkti.
Kvaliteedi lävi lõikab ära arvutusena 42,8
protsenti töötavatest lahendustest.

**Fakt:** tugevam mõtlemine tõstis töötavat koodi
keskmiselt 11,6 punkti, aga kvaliteet ei paranenud.
See on sama kuju mis pakis 41: rohkem mõtlemist
ostab õigsust, mitte maitset. Kvaliteedi kohtunik
on AI, seega kohtuniku kallutatus pakist 106 kehtib
ka siin: oma perekonna stiil võib saada kõrgema
kvaliteediskoori.

**Tõenäoline:** ülesannete arv 100 on väike.
60,7 protsendi Wilsoni vahemik 100 ülesande peal
on umbes pluss-miinus 9,5 punkti, seega mudelite
järjestus tabeli tipus ei ole selle valimiga
kindel. Paperi nimi, mudelite nimekiri ja
kohtuniku mudel on kajastuses nimetamata.

## 3. eCREAM-medCorpus-v1.1: päris kliiniline tekst avatud litsentsiga

| Väli | Sisu |
|---|---|
| Nimi | eCREAM-medCorpus-v1.1 |
| Firma / riik | Pietro Ferrazzi ja Bernardo Magnini tiim, Itaalia |
| Kuupäev | arXiv 24.12.2026 |
| Sisu | 9,3 miljonit de-identifitseeritud erakorralise osakonna märkust, umbes 293,6 miljonit sõna, viis Itaalia haiglat |
| Litsents | Creative Commons Attribution (CC BY) |
| Kasutus | kliiniline NLP, infoeraldus, keelemudelite kohandamine ja hindamine päris meditsiinitekstil |
| Eesti keel | puudub, itaalia kliiniline tekst |

**Fakt:** korpus on päris, mitte sünteetiline.
9,3 miljonit märkust viielt haiglalt, keskmine
märkuse pikkus arvutusena 31,6 sõna ja haigla
kohta arvutusena keskmiselt 1,86 miljonit
märkust. Paper dokumenteerib andmete tekitamise
ahela, de-identifitseerimise protseduuri ja selle
valideerimise ning avaldamisvormi. Litsents CC BY
tähendab, et kasutamine ei vaja eraldi
andmelepingut, ainult viidet.

**Fakt:** mitme haigla päritolu on osa
disainist: saab mõõta, kas ühes tervisesüsteemis
treenitud mudel peab teises vastu. See on sama
küsimus mis eesti keele puhul pakis 12: ühe koha
skoor ei ütle teise koha skoori.

**Tõenäoline:** de-identifitseerimise tugevus on
veel tõendamata. Kajastus ise nimetab seda
järgmiseks testiks: kas de-identifitseerimine peab
vastu sihilikule rünnakule. Versiooninumber v1.1
näitab, et korpus on juba kord parandatud, aga
paranduse põhjus on kajastuses nimetamata.

**Teooria:** avatud kliiniline korpus muudab
meditsiinimudelite registri läve. Kui päris tekst
on CC BY all olemas, peab kinnise andmestiku peal
saadud skoor põhjendama, miks seda ei saa avatud
korpusel korrata. Sama surve, mis pakis 450
väljamõeldud viidete puhul: filter ja lävi
otsustavad, mis läbi läheb.

## Kokkuvõte

| Leid | Lävi | Arv |
|---|---|---|
| Grok 4.8 eel-skoor | tootja varasem jooks versus ilmuv toode | 56,8 koht 6/47, hüpe 4.7 vastu arvutusena 22,4 punkti, mudel ilmumata |
| Princetoni mõõdupuu | töötav kood versus kvaliteet | 60,7 versus 34,6 protsenti, vahe arvutusena 26,1 punkti, mõtlemine kvaliteeti ei tõsta |
| eCREAM-medCorpus | de-identifitseerimine ja litsents | 9,3M märkust, 293,6M sõna, CC BY, rünnakukindlus mõõtmata |

Loendus: katmata 3, uut baasmudelit 0/3 (Grok 4.8
ilmumata, kaks ülejäänut mõõdupuu ja korpus),
avalik artefakt või arv 3/3, arvulisi skoore 2/3,
sõltumatu kordus 0/3, eesti keel 0/3, järjekorda
1485-1488.

**Teooria:** kolmes kohas otsustab lävi, mitte
arv. Grok 4.8 arv on avalik, aga toode ei ole, ja
arv ise on vanemast jooksust. Princetoni arv
jaguneb kaheks läveks ja teine lävi lõikab peaaegu
poole töötavatest lahendustest ära. eCREAM arv on
suur ja litsents avatud, aga de-identifitseerimise
lävi on veel ületamata tõendina. Register vajab iga
skoori kõrvale läve välja oleku, kvaliteedi
tingimuse ja tõendi tugevusega koos nimetajaga.

## Allikad

- Grok 4.8 skoorid: https://dailyartifact.ai/story/grok-4-8-artificial-analysis-scores-revealed-before-launch-29jse
- Princetoni mõõdupuu: https://todayforai.com/en/items/art-b64f560c-0bd
- eCREAM ja päeva kokkuvõte: https://pickbits.ai/pickbits-daily/2026-12-27
