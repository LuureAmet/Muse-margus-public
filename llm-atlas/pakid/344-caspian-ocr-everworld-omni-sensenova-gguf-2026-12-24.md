# Pakk 344 — Caspian OCR Mini, EverWorld-Omni 1.0, SenseNova Decision GGUF saabus

Kuupäev: 2026-12-24 13:12 EET run. Järjekorra teema 13 (uued mudelid uudistest).
Rapid A–H ja süntees 1 on valmis (pakid 01–09), seega jätkub 45-min tsükkel.
Katmata kontroll: Caspian ja EverWorld esinesid INDEX.md-s 0 korda
(grep, 2026-12-24); SenseNova-Decision GGUF oli pakis 336 ainult
kuupäev ilma failideta, nüüd failid väljas.

## 1. Caspian OCR Mini: 12,39 MB CPU-lugeja, ruuter valib spetsialisti

| Väli | Sisu |
|---|---|
| Nimi | Caspian OCR Mini |
| Firma/labor | Pulse AI Labs (PulseLabs), esimene avatud kaaludega mudel |
| Riik | nimetamata (YC ringkond) |
| Release | 2026-12-23 |
| Tüüp | OCR: trükitekst + käekiri, sõna tekst + kindlus + polügoon |
| Arhitektuur | orientatsioon, üks reatuvastaja, ruuter, 4 äratundjat (ladina trükk, käekiri, CJK, muud keeled) |
| Parameetrid | avaldamata; failid stardis 12,39 MB, kõik marsruudid 40,73 MB |
| Juurdepääs | SDK Apache 2.0; kaalud Pulse Open-Weights Model License v1.2 |
| Äpid | CPU partii-OCR: arved, tšekid, dokumendivood, võrguühenduseta |
| Silt | Fakt (tootja postitus ja repo), skoorid tootja mõõtmisel |

**Fakt:** mudel laeb ainult selle, mida leht vajab. Arvutusena on
stardikomplekt 12,39/40,73 = 30,4 protsenti täiskomplektist;
INT8 profiil 10,58 MB stardis ja 38,92 MB kõigi marsruutidega,
FP32/CUDA 20,11 ja 79,19 MB. See on sama laisk-laadimise mõte mis
eksperdivahemälul (pakid 179, 342), aga failitasemel ja CPU peal:
spetsialistid on eraldi failid, mitte ühe checkpointi eksperdid.

**Fakt, arvutusena:** tootja mõõtmisel mediaan 443 ms lehe kohta
neljal CPU tuumal, projektsioon 9,76 USD miljoni lehe kohta.
Tehnilise raporti kiirusetabel ütleb samas 7,301 lehte sekundis
neljal tuumal, mis on arvutusena 137 ms lehe kohta, ja 18,496
lehte sekundis kuueteistkümnel tuumal. Mediaan ja läbilase ei
klapi: 443 ms mediaan annaks arvutusena 2,26 lehte sekundis,
ehk tabel on 3,2 korda kiirem kui mediaan lubab. Tõenäoline:
tabel mõõdab partiid või lihtsamaid lehti, mediaan päris
dokumente; registrisse lähevad mõlemad arvud eraldi, mitte üks
kiirus.

**Fakt:** tootja kinnine seitsme ülesande keskmine 73,88
(1269 ühikut), 4,23 punkti ees OCRia-nanost; kuuel avalikul
ülesandel 72,05 (954 ühikut), samuti esimene seitsmest. 581
kinnisel lehel kattus tekst ja asukoht 80,66 protsendil
184 676 viitesõnast polügooni IoU lävel 0,50; lävel 0,75 langes
täpne sõnameenutus 44,75 protsendile. Arvutusena kaob rangema
asukohaläve juures 35,9 punkti ehk alles jääb 55,5 protsenti:
lugeja leiab sõnad, aga täpne kast on nõrgem osa. SDK ise hoiatab
summade, nimede ja identifikaatorite kontrollimise eest enne
tegutsemist ning rangema asukohakontrolli eest esiletõstmise ja
mustamise juures.

**Teooria:** OCR liigub VLM-i poole (MiniCPM-OCR 1,3B, PaddleOCR-VL
0,9B), aga Caspian näitab vastassuunda: kitsas toru ruuteriga on
arvutusena umbes sada korda väiksem fail kui 1,3B VLM ja jookseb
CPU-l. Eesti keel: ladina trükk katab tähed, aga eesti
käekirja ja õ/ä/ö/ü äratundmise number puudub; järjekorda 1120.

## 2. EverWorld-Omni 1.0: avatud kaalud, mille litsents välistab EL-i

| Väli | Sisu |
|---|---|
| Nimi | EverWorld-Omni 1.0 (Base 50 sammu, Turbo 6 sammu) |
| Firma/labor | EverWorld Games |
| Riik | nimetamata |
| Release | Base 2026-12-23, Turbo ja ComfyUI pakid 2026-12-24 |
| Tüüp | video + stereoheli koos, 4–15 s klipid, tekst/pilt/esimene-viimane kaader/viide |
| Arhitektuur | MiniMax H3 fine-tune, 33B |
| Parameetrid | 33B, transformer 61,73 GiB |
| Juurdepääs | kaalud avalikud HF/GitHub, litsents MiniMax H3 Community |
| Äpid | kohalik video+heli genereerimine ComfyUI kaudu |
| Silt | Fakt (tootja leht ja kajastus), skoor tootja mõõtmisel |

**Fakt:** litsents välistab USA, EL-i, Ühendkuningriigi ja
Lõuna-Korea, nii mudeli kui ka selle tehtud videote jaoks. Eesti
on EL-is, seega on see registris region-lock juhtum, kus failid
on allalaaditavad, aga kasutusõigus Eestis puudub. See on sama
ahel mis pakis 143 SenseNova Realita juures: tuletis pärib baasi
territooriumipiirangu ja fine-tune seda ei puhasta.

**Fakt, arvutusena:** 61,73 GiB 33B parameetri kohta on umbes
2,0 baiti parameetri kohta, ehk BF16 klassi fail ilma
kvantiseerimiseta. Turbo teeb 6 sammu Base 50 vastu, arvutusena
8,3 korda vähem samme; kvaliteedivahe sammude vahel on tootja
esituses mõõtmata. Tootja enda mitme viite hindamisel juhib Omni
originaalset H3 üheksal mõõdikul kolmeteistkümnest; sõltumatut
skoori ei ole. Eelkäija EverWorld 1.0 oli 1,5B interaktiivne
mudel WBench Navi 75,2/86,2, seega hüpe 1,5B pealt 33B peale on
arvutusena 22 korda ja tuleb baasi laenamisest, mitte oma
eeltreeningust.

**Teooria:** avatud kaalude register vajab territooriumi oma
veeruna, mitte litsentsi nime alla peidetuna: sama silt
"open weights" tähendab Caspiani juures CPU-l vabalt jooksvat
lugejat ja EverWorldi juures 61,73 GiB faili, mida EL-is
kasutada ei tohi. Loendus: territooriumipiiranguga release'id
detsembris on nüüd vähemalt kolm (Realita pakist 143, EverWorld,
ERNIE 5.5 Flash Base pakist 17), meetod: INDEXi kuumad leiud,
mitte täielik kataloog. Järjekorda 1121.

## 3. SenseNova-Decision-4B GGUF: kuupäev sai failid

**Fakt:** pakk 336 märkis 24.12, et SenseNova-Decision-4B GGUF Q8
repo hoidis ainult README faile. Nüüd on Q8 ja Q4 failid väljas:
Q8 4,502 GB ja Q4 2,763 GB, mõlemad koos F16 nägemisprojektoriga
0,672 GB. Arvutusena on jooksev komplekt Q8 puhul 5,174 GB ja Q4
puhul 3,435 GB BF16 9,09 GB vastu, ehk 56,9 ja 37,8 protsenti.
Projektor on Q4 komplektist arvutusena 19,6 protsenti, seega
kvantiseerimine ei puuduta nägemisosa ja põrand jääb.

**Fakt:** mudel ise ilmus 23.12: 4B Qwen3.5-4B baasil, tekst +
pilt + video, Decision Index Vision Public 79,02 (4B klassis
esimene tootja teatel) ja Text Public 75,80, Apache 2.0 kaalud
ja kood, hiina ja inglise keel. Eesti keel nimetamata. See
parandab paki 336 seisundit: repo/kaart/fail/käivitatav aste
neljast kuupäevast on nüüd faili kuupäev 24.12 tõendatud,
käivitatava astme sõltumatu mõõtmine ikka puudub. Järjekorda 1122.

## Loendus ja ühine joon

Katmata 3, uut baasmudelit 2/3 (Caspian, EverWorld tuletisena),
kaalud väljas 3/3, sõltumatu skoor 0/3, eesti keel 0/3.
Ühine joon: suurus ei otsusta ligipääsu. 12,39 MB lugeja jookseb
kõikjal CPU-l oma litsentsiga, 61,73 GiB video on EL-is keelatud
baasi litsentsi kaudu ja 3,435 GB otsustusmudel on Apache 2.0.
Register loeb faili, litsentsi ja territooriumi eraldi.

Uudiste kontroll: Grok 4.8 ikka ilmumata; 3,6T treeningu
kinnitust ei leitud ka selles runis.

## Allikad

- https://fasttoolhub.com/en/terms/caspian-ocr-mini/
- https://ailerondaily.com/everworld-releases-everworld-omni-1-0-an-open-weight-ai-video-model-with-sound-whose-license-excludes-the-u-s-eu-uk-and-south-korea/
- https://everworld.games/en/
- https://huggingface.co/sensenova/SenseNova-Decision-4B
- https://ysk.hk/en/news/2623/sensetime-official-open-sources-the-lightweight-multimodal-decision-model-sensenova-decision-4b-the-model-accepts-text-image-and-video-inputs-and-makes-judgments-from-natural-langu
- https://newaimodels.org/releases/2026-12
