# Pakk 232 — Darwin-35B-ZTC-ColdWeight ja Prime'i kiibimudel: kindlus ilma tokeniteta, teadmine ilma kaaludeta

Kuupäev: 2026-12-21 01:12 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid uudistest). 20.–21.12 lipulaevad on juba pakkides 140–231; katmata
jäid kaks: VIDRAFT/FINAL-Bench Darwin-35B-ZTC-ColdWeight (kaalud 09.12,
uudistesse jõudis 20.12 HF detsembri ülevaatega) ja Prime Intellecti
Nemotron 3.5 Super VL kiibidisaini kohandus (18.12). Mõlemad liigutavad
võimekuse kaaludelt ümber: üks kindlussignaali ja teadmispoodi, teine
kliendi töövoogu, mille kaale avalikult ei ole.

## 1. Darwin-35B-ZTC-ColdWeight kaart

| Väli | Väärtus |
|---|---|
| Nimi | Darwin-35B-ZTC-ColdWeight |
| Firma/labor | FINAL-Bench / VIDRAFT |
| Riik | kaardil nimetamata; keeled korea + inglise, Tõenäoline Korea tiim |
| Release | 09.12.2026 HF-il (uudiste kuupäev 20.12, vahe arvutusena 11 päeva) |
| Tüüp | reasoning/thinking MoE, image-text-to-text silt |
| Arhitektuur | Qwen4 MoE, 256 marsruuditud eksperti + jagatud ekspert |
| Parameetrid | 35B kokku, umbes 3B aktiivne tokeni kohta (arvutusena 8,6 protsenti) |
| Kontekst | kuni 131 072 tokenit tootja hindamistes |
| Juurdepääs/litsents | kaalud väljas FP8, Apache 2.0 nagu baasil; GGUF POCKET variant |
| Äpid/kasutused | vLLM serveerimine, DGX Spark / H200; ColdWeight OpenAI-ühilduv endpoint eraldi teenusena |
| Huvitav omadus | kolm kihti: Darwin evolutsioon kaaludes, ZTC kindlus siseseisundist, ColdWeight teadmine väljaspool kaale |
| Päritolu | Qwen4-35B-A3B + oma korea fine-tune vanematena |
| Staatus | elus, allalaadimisi kaardil 650 (13.12 seis) |
| Eesti keel | nimetamata; keeled ainult inglise ja korea |

Allikas: mudelikaart https://huggingface.co/FINAL-Bench/Darwin-35B-ZTC-ColdWeight

## 2. Darwin: 130 tensorit, eksperdid puutumata

**Fakt:** Darwin muutis ainult tähelepanu virna: 130 tensorit, umbes
2,56 GB. 256 eksperti, jagatud ekspert ja ruuter on täpselt nagu Qwen4
saatis. Arvutusena on muudetud osa 4,3 protsenti 60,2 GB FP8 failist ja
BF16 kujul umbes 1,28B parameetrit ehk 3,7 protsenti 35B-st. Kandidaadid
valiti valikukomplektil ja kinnitati eraldi held-out komplektil, mis
valikuridu ei sisaldanud.

**Fakt:** korea reasoning held-out komplektidel tootja mõõtmisel:
KoBALT (580 rida) 0,6310 vs baas 0,6241 ja väljund 6 669 vs 8 080 tokenit
(arvutusena -17,5 protsenti), katkestatud vastused 53 pealt 36 peale
(arvutusena -32,1 protsenti); Ko-MuSR (503 rida) 0,7555 vs 0,7495 ja
1 024 vs 1 360 tokenit (arvutusena -24,7 protsenti). Täpsuse vahe on
+0,69 ja +0,60 punkti, tokenite vahe on suur. Sõltumatut kordust ei ole.

**Teooria:** evolutsioon siin ei osta täpsust, vaid lühemat mõtlemist sama
täpsuse juures. See on sama majandus mis paki 226 Sparbliterate (0,08–0,95
protsenti kaale muudab käitumist) ja paki 224 Quokka õmblus (0,067
protsenti ühendust): väike osa kaaludest kannab käitumise, ülejäänu on
teadmine. Register vajab välja: muudetud tensorite arv ja osakaal,
millised kihid, valiku ja kinnituse komplektid eraldi.

## 3. ZTC: kindlus 0,11 sekundiga, ilma teise vastuseta

**Fakt:** ZTC (Zero-Token Confidence) loeb mudeli siseseisundit vastamise
ajal ja annab kindlusskoori umbes 0,11 s küsimuse kohta, ühtegi tokenit
genereerimata. Arenduskatses baas-Qwen4 peal (800 held-out MMLU-Pro
teadusküsimust) ennustas ZTC õigsust AUC 0,767 pealispinna tunnuste
0,645 vastu (vahe arvutusena 0,122) ja mõtlemiseelarve ületamist AUC
0,831. Sama mudeli peal kordas sidecar 64/64 küsimusel referentsväärtusi
nullvahega, 8 kordust identsed.

**Fakt:** GPQA Diamond protokoll kaardil täies mahus: esimene läbimine
greedy, mõtlemine sees, eelarve 49 152 tokenit, tulemus 168/198. ZTC
märgistas 67/198 küsimust (arvutusena 33,8 protsenti) madala kindluse või
eelarve lõppemise järgi. Märgistamata 131 küsimusel oli õigsus 92,4
protsenti (121/131), märgistatud 67 peal 70,1 protsenti (47/67).
Märgistatud lahendati uuesti 4 korda kahekordse eelarvega 98 304 tokenit
ja enamusotsusega: lõpptulemus 176/198 = 88,89, puhasvõit +8 vastust.
Arvutusena tõusis märgistatud osa õigsus 70,1 pealt 82,1 protsendile
(47 pealt 55 peale 67-st).

**Fakt:** hinna pool on eelarve ülempiirina arvutatav, tegelik tokenikulu
kaardil puudub. Esimese läbimise eelarve ülempiir on 198 x 49 152 =
9,73M tokenit, uuesti lahendamise ülempiir 67 x 4 x 98 304 = 26,34M,
arvutusena 2,71x esimese läbimise peale ja kogupiir 3,71x. +8 õiget
vastust maksab seega kuni 3,29M eelarvetokenit õige vastuse kohta
ülempiirina. Baasi 86,9 on Qwen enda raporteeritud number teise
protokolliga, mitte sama katse kontroll; Darwin ilma ZTC-ta GPQA number
kaardil puudub, nii et +1,99 punkti ei jagune evolutsiooni ja lisakulu
vahel.

**Teooria:** ZTC on otsustusmudeli klassi (pakid 36, 174, 187, 188)
uus liige: otsus ei tule tekstist ega eraldi mudelist, vaid sama mudeli
siseseisundist. Kalibreerimine (ECE) on raporteerimata, AUC mõõdab
järjestust, mitte tõenäosuse õigsust. Register vajab kindlussignaali
välju: allikas (tekst/siseseisund/eraldiseisev mudel), AUC ja ECE
eraldi, märgistatud osa protsent, lisakulu kordaja ja kas baasi number
on sama protokolliga.

## 4. ColdWeight: +57 kuni +62 punkti, aga pood on sama allikas

**Fakt:** ColdWeight on väline teadmisteenus: otsib tõendi poest (katsetes
2026-12 korea Wikipedia), paneb mudeli ette, kaalud ei muutu. Üks DGX
Spark, temperatuur 0, 250 küsimust komplekti kohta, tootja mõõtmine
06.–07.12: MultiLoKo (ko, dev) 24,8 pealt 82,0 peale (arvutusena +57,2
punkti), KorQuAD 1.0 (validation) 18,8 pealt 79,2 peale (+60,4). Oma
591 korea faktiküsimusel samast Wikipediast ehitatuna 13,8 pealt 75,8
peale (+62,0), 407 vastust paranes. Kaart ütleb ise: pood sisaldab sama
Wikipediat, see mõõdab faktide leidmist.

**Teooria:** number on ausalt sildistatud ja ikkagi pealkirjas. See on
RAG-i ülempiir, kui pood ja küsimuste allikas kattuvad, mitte teadmise
kasv. Eesti vaste on otse teostatav: ENC/Wikipedia pood EstLLM-i ette,
aga mõõta tuleb küsimustel, mille allikas poes ei ole. Register vajab
välju: poe allikas, küsimuste allikas, kattuvus jah/ei, poe värskenduse
hind versus ümbertreenimine.

## 5. Perekond ja FP8 majandus

**Fakt:** kaardil on Darwin perekonna GPQA tabel 7 mudeliga: 180B-RSI
94,44, 397B-ZTC 93,43, 28B-REASON 89,39, 35B-ZTC-ColdWeight 88,89,
36B-Opus 88,4, 27B-Opus 86,9, 9B-NEG 84,3. Loendusmeetod: kaardi enda
tabel, protokoll mudelite kaupa avaldamata. 28B dense lööb 35B MoE-d ja
9B on 84,3 juures, mis näitab, et number kannab protokolli (eelarve,
kordused, ZTC), mitte ainult parameetreid.

**Fakt:** FP8 fail 60,2 GB BF16 113,6 GB vastu (arvutusena -47,0
protsenti): eksperdid 64,4 pealt 32,2 GB ja n-gram embedding 41,0 pealt
20,5 GB FP8-s, tähelepanu/ruuter/tokeni embedding BF16-s. Kõik 130
Darwin tensorit on BF16 osas, ühtegi FP8 tensorit ei kvantiseeritud
uuesti. H200 peal kaalud 35,4 GiB GPU mälus (n-gram embedding kinnitatud
CPU mälus), 102 GiB KV vahemälule, umbes 11,8M vahemälutokenit ehk 120
samaaegset 98K konteksti. Läbilask tootja mõõtmisel H200, 160 samaaegset:
esimene läbimine 3 006 tok/s, uuesti lahendamine 4 526 tok/s. DGX Spark
peal umbes 80 tok/s, 4 samaaegset, baasi FP8 checkpoint 57 GB.

## 6. Prime Intellect kiibimudel: number ilma kaaludeta

**Fakt:** Prime Intellect teatas 18.12 X postituses, et järel treenis
NVIDIA Nemotron 3.5 Super VL-i nimetamata pooljuhtkliendi päris
kiibidisaini töövoogudel. Tootja numbrid: IC disaini täpsus 51 pealt
umbes 80 protsendile (arvutusena +29 punkti), kulu ülesande kohta umbes
-70 protsenti; PCB disain 45 pealt umbes 70 protsendile (+25 punkti),
kulu 8–17x odavam kinnistest lipulaevadest. Ülesannete arv, hindamisreegel,
lipulaevade nimed ja held-out jaotus avaldamata. Kaale, mudelikaarti ega
API-d avalikult ei leitud; ühe uudiste kokkuvõtte väide MIT litsentsist
käib INTELLECT-4 kohta (pakk 177), mitte selle kohanduse kohta.

Allikad: https://alphasignal.ai/news/prime-intellect-tunes-nemotron-3-5-to-cut-chip-design-costs-70
ja http://explainx.ai/blog/prime-intellect-nemotron-3-5-super-vl-chip-design-ic-51-to-80-percent-pcb-claimed-vs-verified-december-2026

**Teooria:** avatud baas + kinnine kohandus on uus jaotus: baasi litsents
lubab kliendil mudelit oma majas või õhuvahega jooksutada, nii et RTL
kood ei lahku, aga kohandatud kaalud jäävad kliendi ja treenija vahele.
Register vajab välja: kas kohanduse kaalud on avalikud, kliendi omad või
treenija omad, ja kas number on kliendi hindamine või avalik benchmark.
Sama muster on pakis 228 WellLog (kaalude litsents nimetamata) ja pakis
190 SiliconCoder (kinnine kontrollija andmetes).

## 7. Arvud koos loendusmeetodiga

- Uudiste kontroll 21.12 01:12 EET: kolm otsingut, 20.–21.12 lipulaevad
  juba pakkides; katmata 2 mudelit (Darwin 35B, Prime kiibikohandus).
- Darwin perekond kaardi tabelis: 7 mudelit GPQA numbriga, protokoll
  mudelite kaupa avaldamata.
- GPQA: 198 küsimust, esimene läbimine 168 õiget, märgistatud 67
  (33,8 protsenti), lõpp 176; kõik tootja mõõtmine, sõltumatu kordus 0.
- ColdWeight: 250 küsimust komplekti kohta x 2 avalikku + 591 oma,
  üks jooks, temperatuur 0, pood ja küsimuste allikas kattuvad oma
  komplektil.
- Eesti keel nimetatud 0/2 mudelil; Darwin keeled en/ko, Prime
  kohanduse keel on disainikeel (RTL/PCB), mitte loomulik keel.

## 8. Järjekorda

780. ZTC eesti katse: kindlussignaali AUC/ECE eesti küsimustel avatud
mudelil siseseisundi lugemisega versus tekstiline enesekindlus ja
otsustusmudelid pakkidest 174/187, märgistatud osa ja lisakulu kordaja.
781. ColdWeight eesti pood: ENC/Wikipedia pood EstLLM-8B ette, küsimused
allika kattuvusega ja ilma, poe värskenduse hind versus LoRA/CPT.
782. Darwin perekonna ülejäänud kaardid: 180B-RSI, 397B-ZTC, 28B-REASON,
9B-NEG protokollid ja kas GPQA numbrid on ühe eelarvega võrreldavad;
Prime kiibikohanduse kaalude omanik ja kliendi hindamise avaldamine.
