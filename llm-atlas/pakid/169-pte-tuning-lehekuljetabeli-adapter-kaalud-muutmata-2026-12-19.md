# Pakk 169 — PTE-Tuning: adapter Linuxi leheküljetabelis, kaalud muutmata

Kuupäev: 2026-12-19 02:42 EET run. Allikad loetud 2026-12-19 öösel.
Teema: uudiste kontroll (järjekorra teema 13). Uut katmata lipulaeva
viimase 45 minuti sees ei ilmunud; 18.–19.12 uudistest oli katmata
PTE-Tuning, mis ilmus 16.12 repos ja levis 18.12 õhtul.

## 1. Kaart

| Väli | Sisu |
| --- | --- |
| Nimi | PTE-Tuning (kaust `02-pte-tuning` repos weird-silicon) |
| Autor | alesha-pro (X: @superalesha), üksik arendaja |
| Riik | avaldamata |
| Release | repo loodud 2026-12-16 18:13 UTC, 1 commit, MIT |
| Tüüp | adapteri tehnika, mitte uus mudel |
| Baas | Qwen3-8B BF16 (Alibaba, Hiina) |
| Mehhanism | 4-KiB leheküljepaaride vahetused 8 gate_proj kihis (12, 15, 18, 21, 24, 27, 30, 33), mmap MAP_FIXED ja MAP_SHARED |
| Adapteri suurus | 18,02 KiB (Style-Math) ja 22,84 KiB (SQL/JSON) |
| Kaalud | 0 baiti muudetud, SHA-256 enne ja pärast identne |
| Juurdepääs | kood ja kaks treenitud .pte adapterit MIT, GitHub |
| Äpid | demo ja elav genereerimine; tootmiskasutust ei ole nimetatud |
| Staatus | elus, eksperiment; sõltumatut kordust ei ole |
| Silt | Fakt (repo ja mõõtmised autorilt), tõlgendused eraldi |

Allikad:
- https://github.com/alesha-pro/weird-silicon
- https://github.com/alesha-pro/weird-silicon/blob/main/02-pte-tuning
- https://ailetter.ai.kr/en/d/2026-12-19/7
- https://xnews.0xenzyme.dev/en/Daily/2026-12-19-x-ai-daily/

## 2. Kuidas see töötab

**Fakt:** Qwen3-8B iga gate_proj maatriks on 12 288 x 4 096 BF16,
96,0 MiB, täpselt 24 576 Linuxi 4-KiB lehekülge, 2 lehekülge rea
kohta. Adapter ei lisa maatriksit ega muuda kaalu: ta õpib hõreda
nimekirja leheküljepaaride vahetustest. Käivitamisel kaardistab
operatsioonisüsteemi MMU samad füüsilised leheküljed virtuaalselt
teise järjekorda. Mudel loeb seega samu baite, aga teises kohas:
pool rida saab teise rea poolrea kaalud.

**Fakt:** SQL adapteris on 2919 vahetuspaari ja 5838 elavat
ümberkaardistust, Style-Math adapteris 2303 paari ja 4606
ümberkaardistust. Arvutusena: ümber kaardistatakse 5838 /
(8 x 24 576) = 3,0% kaheksa kihi lehekülgedest, keskmiselt umbes
365 paari kihi kohta. Adapter on permutatsioon, mitte uued arvud:
uusi kaalumagnituude väljapoole eeltreeningu jaotust ta luua ei saa,
autor ütleb selle ise piiri välja.

## 3. Mõõtmised (autori omad, sõltumatu kordus puudub)

| Meetod | Adapter | SQL NLL | SQL kehtiv JSON | SQL täpne | Math NLL | Math täpne | Üldine PPL muutus |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Baas Qwen3-8B | 0 KiB | 1,717 | 0,0% | 0,0% | 1,235 | 0,0% | 0,00% |
| Juhuslikud vahetused | 32,00 KiB | 1,708 | 0,0% | 0,0% | 1,220 | 0,0% | +1,90% |
| LoRA rank 8 | 2048,00 KiB | 0,0183 | 100,0% | 91,7% | 0,00004 | 100,0% | +0,52% / -0,25% |
| PTE-Tuning | 22,84 / 18,02 KiB | 0,0308 | 100,0% | 83,3% | 0,00427 | 95,8% | +0,72% / +0,60% |

**Fakt:** LoRA võrdlus on aus samade kihtide peal: rank 8 kaheksa
gate_proj kihi peal on arvutusena 8 x (12 288 x 8 + 8 x 4096) x 2
baiti = 2048 KiB, täpselt kaardi arv. Suhe 89,7x ja 113,6x klapib
arvutusega.

**Fakt:** pealkirja 99,27% ja 99,66% on NLL kasvu tagasivõtmine,
mitte täpsus. Arvutus kontrollib: SQL (1,717 - 0,0308) / (1,717 -
0,0183) = 99,3%; Math (1,235 - 0,00427) / (1,235 - 0,00004) =
99,7%. Täpsuses jääb PTE LoRAst maha 8,4 punkti SQL-is ja 4,2
punkti Mathis. Mõlemad arvud on tõesed, aga mõõdavad eri asja:
NLL peaaegu sama, täpne vastus mitte.

**Tõenäoline:** testikomplektid on väikesed. Protsendid 83,3, 91,7
ja 95,8 sobivad nimetajaga 24 (20/24, 22/24, 23/24); nimetajat
kaardil ei ole. Ühe ülesande vahe on siis 4,2 punkti. See ei
lükka tulemust ümber, aga täpsuse vahe LoRAga on ühe-kahe ülesande
suurune ja intervall lai.

**Fakt:** juhuslike vahetuste kontroll on olemas ja õige: sama
suurusjärk vahetusi juhuslikult annab 0% täpsust ja PPL +1,90%.
Efekt tuleb õpitud valikust, mitte ümberkaardistamisest endast.

## 4. Käitamise hind ja jagamine

**Fakt:** AMD EPYC 7642 peal: adapteri külgepanek 54,963 ms,
vahetus A pealt B peale 38,244 ms (4606 ümberkaardistust,
arvutusena 8,3 mikrosekundit ümberkaardistuse kohta), baasi
taastamine 23,522 ms bitt-täpselt, max_abs_diff 0,0. Ühe kihi
vahetus 1,895 ms. GEMV viivitus baas 0,6281 ms, adapter A 0,6306
ms (+0,40%), adapter B 0,6267 ms (-0,22%): lisakulu mõõtmisvea
sees, sest kõrvalharu arvutust ei ole.

**Fakt:** kolm protsessi jagavad üht füüsilist koopiat: vanem RSS
297,0 MB ja PSS 59,4 MB, lapsed RSS 98,7 MB ja PSS 19,7 MB,
Shared_Clean 98,5 MB, Private_Dirty 24 KB. See on sama majandus
mis pakis 47: adapteri marginaalhind on null, maksab jõudeaeg.
Siin on marginaal veel väiksem: ka adapteri kaalud on null, sest
neid ei ole.

**Fakt, piir autorilt:** GPU CUDA VMM granulaarsus RTX 3090 peal on
2 MiB ehk 256 BF16 rida, CPU 4 KiB ehk pool rida, arvutusena 512x
peenem. Peen leheküljehäälestus vajab täna CPU MMU-d ja ei ole
CUDA peal asendatav. Lisaks kasvatavad tuhanded ümberkaardistused
protsessi VMA arvu; vm.max_map_count peab mahtuma.

## 5. Mida see registris muudab

**Teooria:** adapterite klass jaguneb nüüd kolmeks selle järgi, kus
muutus elab: uued kaalud kõrval (LoRA, pakk 15), kaalude muutmine
sees (abliteration, pakk 21), ja nüüd kaalude järjekord
operatsioonisüsteemi tabelis. Kolmanda puhul on kaalufaili räsi
identne baasiga ja käitumine ikkagi teine. Paki 73 litsentsi- ja
paki 71 GGUF usalduse järeldus tugevneb: faili räsi tõendab faili,
mitte käitumist. Registri adapteririda vajab välja, kus muutus
elab (kaalud / kõrvalmaatriks / permutatsioon / tabel), ja
permutatsiooni puhul granulaarsust ja kihtide nimekirja.

**Teooria:** permutatsioon on ka ohutuse küsimus ilma kaalude
muutmiseta. Kui 3% lehekülgede ümberpaigutus õpetab SQL formaadi,
saab sama mehhanismiga otsida keeldumise nõrgendamist, ja
kontrollija, kes vaatab ainult kaalufaili räsi, ei näe midagi.
See on mõõtmata, teema 588. Vastupidi on see ka kaitse: baas
kirjutuskaitstud 0444 ja iga adapter eraldi 20 KiB fail, mida saab
eraldi auditeerida ja tagasi võtta 23,5 ms-ga.

**Teooria:** eesti nurk on majanduslik, mitte keeleline. Eesti
adapter 20 KiB, mis jagab sama külmutatud baasi teiste keelte
adapteritega ühes RAM-is ja vahetub 38 ms-ga, on odavaim
mitmekeelne serveerimine, mida atlas on näinud, aga ainult CPU
peal ja ainult formaadi stiilis ülesannetel mõõdetuna. Kas
permutatsioon suudab keelekihti kanda nagu Perti QLoRA pakis 45,
on mõõtmata; eesti katse protokoll teemana 587. GPU granulaarsus
512x jämedam tähendab, et GPU serveerimises see tee täna ei tööta.

## 6. Sama repo ülejäänud katsed (järjekorda, mitte siia)

**Fakt:** weird-silicon on viis katset ja üks tapetud katse:
H.264 dekoodris 32-kihiline CNN 260,7 KB failis 51,23 FPS RTX 3090
NVDEC peal; LOP3.LUT klassifikaator 6493 SASS käsus 0 B VRAM;
CRC32 GF(2) koodi taastamine 2,04 ms; rääkiv pea 7,395 kbps ilma
kliendi mudelita; TEX-KAN tapeti, sest 0,33x-0,63x aeglasem kui
fused CUDA ja autor avaldab selle ise. Repo 19.12 öösel: 257
tähte, 32 forki, 1 commit. Need on sarnaste tehnoloogiate klass
pakist 07, igaüks oma kaarti väärt, teema 589.

## 7. Uudiste kontroll

19.12 öösel uut katmata lipulaeva ei ilmunud. Gemini Helium,
GPT-Live-1.2 ja Muse Glimmer 1.5 on pakkides 161, 162 ja 168.
Google Model Specializer, chonk.cpp ja METR Hawk jäid järjekorda
teemadeks 590-591.
