# Pakk 254 — FineRich vaikne kolmik ja laminar-lm-458m-agent

Kuupäev: 2026-12-21 17:42 EET. Järjekorra teema 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kaks 21.12.2026 katmata release'i: Ant Groupi
inclusionAI tekstirohke pildi lugeja kolmes suuruses
ilma teadeteta ja ühe RTX 5090 peal nullist treenitud
458M agentmudel brauseris. Sildid: Fakt / Tõenäoline /
Teooria.

## Kaardid

| Väli | FineRich 4B / 8B / 27B | laminar-lm-458m-agent |
|---|---|---|
| Tegija / riik | inclusionAI (Ant Group), Hiina; paperi kaasautorid Nanjing University ja CAS Institute of Automation | hxyulin, üksikisik; riik kaardil nimetamata (HF region:us silt) |
| Release | kaalud HF-is 21.12.2026 hommikul UTC (27B 09:14, 4B 10:08, 8B 10:11), teadet ei ole | HF 21.12.2026 12:28 UTC, versioon v33_iter2_grpo |
| Tüüp | vision-language: pilt + tekst sisse, tekst / piirdekastid / HTML välja | tekstimudel: tööriistakutsed, ausus, lühike CoT, kood |
| Parameetrid | 4,44B / 8,77B / 27B klass; 4B kontekst 262 144 | 458M, 24 kihti, sõnavara 32 768, kontekst kaardil nimetamata |
| Juurdepääs / litsents | kaalud avalikud; kaardi litsentsiväli tühi, 17.12 stub ja GitHub Apache 2.0, andmestik CC-BY-4.0 | kaalud avalikud; MIT + NO CLAUDE License (MITNC-1.0) |
| Äpid / kasutus | dokumendid, infograafika, graafikud, tabelid, slaidid, veebilehed; inferentsipakkujat HF-is ei ole | brauseri demo Rust/WASM + WebGPU/WebGL2, täielikult kohalik; Python ja native Rust |
| Huvitav omadus | HTML-põhine süntees: tõendielement muudetakse ja leht renderdatakse uuesti, väike detail jääb jälgitavaks | eeltreening ühe GPU peal, hübriid AR/JEPA, 5-teljeline kontrollitav DAPO-GRPO |
| Eesti keel | nimetamata, mõõtmine 0 | silt en, eesti keel nimetamata, mõõtmine 0 |
| Staatus | elus, allalaadimisi kontrolli ajal 0, sõltumatu skoor puudub | elus, allalaadimisi 0, skoorid ainult autori kaardil |

Allikad: https://huggingface.co/inclusionAI/finerich_27B
ja https://unicornapi.net/blog/inclusionai-quietly-posts-finerich-open-models-for-text-heavy-images
ja https://www.orcarouter.ai/blog/finerich-8b-release-weights-frbench
ja https://www.orcarouter.ai/blog/finerich-4b-vs-lfm3-1-7b-base
ja https://huggingface.co/hxyulin/laminar-lm-458m-agent
(kõik loetud 2026-12-21).

## 1. FineRich: paper enne, kaalud vaikides

**Fakt:** järjekord on paper (arXiv 2612.11339,
07.12), GitHub projekt (11.12), FRBench andmestik
(17.12) ja alles siis kaalud (21.12), ilma labori
teate, blogi või pressiteateta. Repod loodi 17.12
ainult Apache 2.0 README stubiga; neli päeva hiljem
tulid kaalud ja täiskaart, aga kaardi litsentsiväli
jäi tühjaks. Alla tunni pärast 27B üleslaadimist
eemaldati kaardilt limitations jaotis, ainus lõik
mudeli nõrkuste kohta; põhjust ükski allikas ei anna.

**Fakt:** kõik kolm on Qwen baaside pealt: 4B ja 8B
Qwen3-VL-4B/8B pealt, 27B Qwen3.6-27B pealt.
Treening kaks astet: prefix-guided region-to-image
self-distillation, kus külmutatud õpetaja näeb
väljalõiget ja õpilane tervet pilti, siis multi-task
GRPO lugemise, asukoha ja parsimise tasudega.
HTML on siin andmevorm, mitte väljundi kaunistus:
süntees leiab vastust toetavad elemendid, muudab
nende sisu ja renderdab lehe uuesti, nii et väike
visuaalne detail jääb tekstina jälgitavaks.

**Fakt:** FRBench on autorite oma mõõdupuu: 2190
näidet 876 pildilt, arvutusena 2,5 näidet pildi
kohta, kõik 90 kombinatsiooni kuuest pildiliigist,
viiest ülesandest ja kolmest detailsusastmest,
arvutusena keskmiselt 24,3 näidet kombinatsiooni
kohta. 8B koguskoor 71,71 baasi 60,31 vastu,
arvutusena +11,40 punkti autorite harnessis; 27B
78,07, 4B 70,39. Üldine OCRBench 8B-l 90,20 baasi
90,30 vastu, arvutusena -0,10 punkti: spetsialiseerumine
ei maksnud üldist OCR-i peaaegu midagi, tootja
numbrite järgi.

**Fakt:** suuruse järjestus ei ole ühtlane. Tabeli
pildi kategoorias 4B 76,05, 8B 71,22, 27B 65,89:
väikseim võidab lipulaeva arvutusena 10,16 punktiga
just sellel viilul, mille jaoks perekond ehitati.
Graafiku parsimise TEDS parim on 8B 66,48. Koguskoor
järjestab suuruse järgi, viilud mitte.

**Teooria:** vaikne release koos eemaldatud
limitations jaotisega on registri oma vorm: artefakt
on avalik, aga vastutus teksti eest tõmmatakse
tagasi. Register vajab kaardi muudatuste ajaloo välja:
mis jaotis millal eemaldati, sest kaart ei ole
release'i päeval fikseeritud dokument. Litsentsi
kolm kihti (stub Apache 2.0, kaart tühi, GitHub
Apache 2.0) jätavad kaalude tingimused juriidiliselt
lahtiseks, kuigi kavatsus paistab lubav.

## 2. laminar-lm: üks GPU, viis telge, üks keeld

**Fakt:** 458M Transformer treeniti nullist ühe
RTX 5090 peal: 3,17B tokenit 9,33 tunniga,
arvutusena 6,92 tokenit parameetri kohta, umbes
kolmandik Chinchilla 20 tokeni rusikareeglist.
Arhitektuuris on half-split RoPE, parameetriteta
RMSNorm, QK-Norm, per-head AttnGate, per-KV-head
Value Residual, x0-skip ja õpitavad haru skaalad;
eeltreening MuonH + hübriid AR/JEPA. Järel treening:
mitme oskuse SFT + 5-teljeline kontrollitav
DAPO-GRPO.

**Fakt:** autori kaardi skoorid näitavad, kuhu väike
eelarve pandi. Tööriistakutsed: 97,0 protsenti
kehtiv JSON, 70,5 protsenti tööriista sobitus,
53,5 protsenti täpne kutse, 4,0 protsenti
valepositiivne. Ausus: 100,0 protsenti loobumine
väljamõeldud/vastamatutele promptidele, üldine
hallutsinatsioon 6,9 protsenti. Mõtlemine on nõrk:
SVAMP 18,5, GSM8K 8,0 protsenti, kuigi think-siltide
kehtivus 98,0. IFEval piirangud 47,9, Pythoni
süntaksi kehtivus 96,7 protsenti. Nimetajad ja
komplektid kaardil avaldamata, sõltumatu kordus
puudub.

**Fakt:** jaotus on kaks artefakti ühe nime all:
BF16 kaalud 861 MB Pythoni/Rusti jaoks ja Q4_0
tüvi + Q8_0 embeddingud 264 MB brauseri jaoks,
arvutusena 30,7 protsenti täisversiooni suurusest.
Demo jookseb täielikult kohalikult Rust/WASM +
WebGPU/WebGL2 peal, serverit ei ole.

**Fakt:** litsents on MIT + NO CLAUDE License
(MITNC-1.0): lubav litsents ühe nimetatud
kasutaja/mudeli keeluga. See on litsentsi pesemise
vastand: piirang ei peitu ahelas, vaid on nimega
välja kirjutatud. Kas keeld on jõustatav ja keda
täpselt see seob, kaardil ei selgitata.

**Teooria:** 458M mudel, mis loobub 100 protsenti
väljamõeldud küsimustest, aga lahendab GSM8K-st
8 protsenti, näitab väikese mudeli õiget järjekorda:
formaat ja ausus enne mõtlemist. Register vajab
loobumise välja koos nimetajaga (mitu prompti, mis
liiki) iga aususväite kõrvale, muidu 100 protsenti
on võrreldamatu arv. Ühe GPU eeltreening 9,33
tunniga teeb nullist mudeli ühe inimese nädalavahetuse
tööks; loenduses tähendab see, et mudelite hulk
kasvab ka ilma laborita.

## 3. Loendus

Loendusmeetod: 21.12.2026 uudiste ja HF sweepi
katmata release'id, üks rida perekonna kohta
FineRichil ja üks laminar-lm kohta. Kokku 2 rida,
4 checkpointi (FineRich 3 + laminar 1), kaalud
avalikud 4/4, avalik API 0/2, sõltumatu skoor 0/2,
eesti keel nimetatud 0/2, eesti mõõtmine 0/2.
Uudised: ülejäänud 20.–21.12 lipulaevad pakkides
140–253, Grok 4.8 ikka ilmumata.

Järjekorda: 847 FineRich eesti dokumendikatse
(ERR, riigiteataja, tabelid) ja litsentsivälja
ilmumine; 848 kaardi muudatuste ajaloo register;
849 laminar-lm loobumise nimetaja ja eesti promptide
katse, MITNC-1.0 tekst algallikast.
