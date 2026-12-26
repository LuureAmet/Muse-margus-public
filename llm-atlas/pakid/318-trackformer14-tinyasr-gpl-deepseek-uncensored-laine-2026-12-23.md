# Pakk 318 — TrackFormer 1.4 ilmaennustus, TinyASR GPL kaalud ja DeepSeek uncensored laine loendus

Kuupäev: 2026-12-23 17:42 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: Grok 4.8 ei ole
23.12 seisuga ikka ilmunud, nädal 21.–27.12 käib ja 3,6T treening on
lubatud 24.12 (pakid 141, 312, 317). Kimi K3.2 Flash on pakis 271 juba
sees, detsembri uudistena korduvad kuupäevad on registris eraldi.

## 1. TrackFormer 1.4: ilmaennustus ühe failina, skoor koos kaotustega

**Fakt:** TrackFormer 1.4 (euler314, HF 23.12.2026) ennustab kogu maakera
ilma 0,5 kraadi võrgul ja troopilisi tsükloneid kõigis ookeanides, kuue
tunni sammuga kuni +120 tunnini, ainult praeguse ilma pealt. Terve mudel
on üks kaalufail 385 MB ja umbes 80M kaalu ning üks koodifail. Arvutusena
on 385 MB 80M kaalu kohta umbes 38,5 bitti kaalu kohta, seega ei ole see
kvantiseeritud pisimudel, vaid FP32 klassi fail. Litsents MIT koodile ja
kaaludele, ilmaandmed jäävad NOAA ja ECMWF tingimuste alla. Uurimisrelease,
mitte operatiivne hoiatusteenus, kaardi enda sõnul.

| Väli | Väärtus |
|---|---|
| Nimi | TrackFormer 1.4 |
| Autor / riik | euler314, HF silt region:us |
| Release | 23.12.2026 |
| Tüüp | ilmaennustus, mitte keelemudel; sarnaste tehnoloogiate klass pakist 07 |
| Sisend | GFS tunni-null analüüsid, 20 välja kuni 200 hPa, tsüklonite asukoht ja keskuse rõhk |
| Väljund | rõhk, tuul, temperatuur, vihma ootus ja tõenäosused, tsüklonite marsruudid JSON-ina |
| Parameetrid | umbes 80M, üks fail 385 MB, SHA-256 kaardil |
| Juurdepääs | kaalud ja kood MIT, sisend NOAA avalikust arhiivist ilma kontota |
| Eesti keel | ei puutu; Eesti kuulub globaalse võrgu sisse |

**Fakt:** sisendi reegel on range ja kontrollitav: ükski teise mudeli
prognoositund ei ole sisend üheski etapis ja lugeja kontrollib, et iga
allalaaditud väli on tunni-null väli. See eristab mudelit destilleeritud
ilmaennustajatest, kes õpivad operatiivmudeli väljundit. Treening: 2,5
kraadi osa ERA5 1980–2019 peal, 0,5 kraadi osad GFS tunni-null
analüüside peal 2023 kuni juuni 2025, vihm CMORPH satelliidi ja NOAA CPC
vihmamõõtjate peal 2023.

**Fakt:** skoorid on autori mõõtmine ja kaotused on samal lehel avaldatud.
Võrdlus NOAA GFS-iga samadel prognoosidel alates 01.07.2025, 269
väljastusaega rõhule, 135 tuulele ja temperatuurile, 40 vihmale.
Verifitseerimine GFS analüüsi vastu soosib kaardi enda sõnul GFS-i.

| Viga +24 / +72 / +120 h, väiksem parem | TrackFormer 1.4 | NOAA GFS |
|---|---:|---:|
| Tsükloni marsruut, kõik ookeanid (km) | 89 / 235 / 465 | 92 / 203 / 417 |
| Globaalne merepinna rõhk (hPa) | 1,29 / 2,67 / 4,44 | 0,77 / 2,06 / 3,84 |
| Temperatuur 2 m (K) | 1,23 / 1,61 / 1,97 | 0,72 / 1,33 / 1,89 |
| Tuul 10 m (m/s) | 2,21 / 3,35 / 4,46 | 1,70 / 3,18 / 4,62 |
| Kuue tunni vihm 60N–60S (mm) | 2,57 / 2,77 / 2,95 | 2,81 / 3,15 / 3,44 |

Arvutusena võidab 1.4 vihma igal horisondil (-8,5 protsenti +24 h ja
-14,2 protsenti +120 h), marsruuti ainult +24 h (-3,3 protsenti) ja
kaotab marsruuti +120 h (+11,5 protsenti), rõhku +120 h (+15,6
protsenti) ja temperatuuri igal horisondil. Tuul +120 h on 1.4 kasuks
(-3,5 protsenti). Piirid on kaardil nimetatud: tsüklonid on pika
horisondi peal liiga madalad (13 hPa viga +120 h), tugevaimad tuuled
9–12 m/s liiga nõrgad, pärast väljastusaega tekkinud tsüklonitel
marsruuti ei ole ja skoorimisperioodi kasutati ka sammude vastuvõtmiseks
või tagasilükkamiseks, seega uue hooaja skoorid võivad olla halvemad.

**Teooria:** see on registri jaoks puhas näide, kuidas skoor tuleb koos
nimetaja ja kaotusega: sama tabel näitab võitu vihmas ja kaotust rõhus,
ning valikuperioodi kattumine on ise avaldatud. Keelemudelite kaartidel
on mõlemad tavaliselt puudu. Register vajab iga skoori kõrvale välja:
kas hindamisperiood oli ka valikuperiood.

## 2. TinyASR: GPL-3.0 kaaludel, eesti number liikus

**Fakt:** TinyASR (TelegramMessenger HF org, GitHub dkaraush) nimekirja
uuendus 23.12 hommikul, kaart avaldatud 22.12. INT4 zipformer
kõnetuvastus 75 keele ja kirjaviisi variandi peale, 38 ASR keelepakki,
umbes 30–38 MiB pakk ja umbes 46 MB RAM-is, INT4 kaalud jäävad mälus
kvantiseerituks. Voog pluss teine läbimine, kirjavahemärgid, suurtähed,
sõna ajatemplid, Silero VAD sees, tinylid 78 keele tuvastus umbes 4 MiB
ja tinypar 700 KB. Käitus Rust, C API ja WebAssembly.

**Fakt:** litsents on loo tuum. Kaart ütleb sõnaselgelt, et GPL-3.0 või
hilisem kehtib kvantiseeritud mudelitele kaustas models/ ja float32
checkpointidele kaustas checkpoints/, mitte ainult koodile. Kui
rakendus jagatakse koos teegi või mudelitega, palutakse avaldada rakenduse
lähtekood. Copyleft kaaludel on detsembri registris haruldane: enamik
avatud kaale on Apache 2.0, MIT või oma litsents piiriga (pakid 73, 191,
317). Treeningandmed peamiselt YODAS v3, ESPnet korpus CC BY 3.0 all,
YouTube CC heli. Päritolu lahtine koht: HF org on TelegramMessenger,
GitHub on isiklik dkaraush repo, seega ei ole selge, kas see on Telegrami
ametlik release samas mõttes nagu äpi uuendus. Integratsiooni näide on
Telegram-Android repo.

**Fakt:** eesti keel on sees samas 36,0 MiB pakis ungari ja soome keelega.
Autori tabelis on eesti FLEURS WER 9,7 ja CER 2,3 ning Common Voice 17
WER 15,9 ja CER 3,8. Pakis 63 oli tootja FLEURS et number 10,42
meetodita; nüüd on number 9,7 koos CER-iga ja teise korpusega kõrval.
Arvutusena on liikumine -0,72 punkti, aga meetod on ikka autori oma ja
sõltumatut kordust ei ole. Kiirus autori arvuna: umbes 39x reaalajas
Galaxy Z Fold7 peal, umbes 120x M5 Pro nelja lõimega, umbes 60x Chrome
täiskonteksti teisel läbimisel. Ühik on seinakella aeg heli pikkuse
vastu, mitte tokenit sekundis.

**Tõenäoline:** GPL kaaludel muudab tuletiste majandust teisiti kui
Apache: peenhäälestatud eesti ASR, mis jagatakse rakenduses, peaks
litsentsi loogika järgi kaasa tooma lähtekoodi avaldamise kohustuse.
Kas kaalud on GPL mõttes tuletis või andmed, on õiguslikult lahtine ja
register ei otsusta seda, aga litsentsi ulatuse väli (kood, kaalud,
checkpointid eraldi) on nüüd kohustuslik.

## 3. DeepSeek V4.1 Flash 1214 uncensored laine: loendus 9 päevaga

**Fakt:** LLM Gateway ja Inferray ajatelg näitavad 23.12 uue kirjena
DeepSeek V4.1 Flash 1214 Uncensored (HeimdaLLM), pakkuja Consensus
Protocol, kontekst 1 048 576, hind 0,25 sisend / 0,65 väljund / 0,002
vahemälu USD 1M tokeni kohta. See ei ole DeepSeeki release, kuigi
ajatelg kirjutab released by DeepSeek: nimi sulgudes on tegija. Sama
baasi uncensored tuletisi on nüüd loendatavad vähemalt kuus üheksa
päevaga alates baasi release'ist 14.12.

| Tuletis | Kuupäev | Vorm | Keeldumise mõõtmine autori järgi | Litsents |
|---|---|---|---|---|
| OpenUncensored | 14.12 | kaalud HF + API 0,33/1,32 | täisvastus 260/288, baas 27/288; MMLU 89,8 baasi 89,0 vastu | MIT |
| DeepSeek V4.1 Flash 1214 Abliterated | 17.12 | API ajateljel | allikates mõõtmine puudub | nimetamata |
| aj-20 Uncensored | 18.12 | kaalud HF + API | täisvastus 87/100 mõtlemine väljas, keeldumine 8/100 baasi 98/100 vastu; MMLU 83,0 baasi 83,7 vastu | nimetamata |
| Xylolabs Uncensored | 20.12 | kaalud FP8+MXFP4 510,30 GB | HarmBench keeldumine 0,5 protsenti (1/200) baasi 85,5 vastu, keskmine KL 0,0384 | MIT, LICENSE ja NOTICE |
| Heabsy Uncensored | detsember, kaart 15.12 mõõdetud | gated kaalud FP8 510 GB | keeldumine 0,4 protsenti 263 held-out päringul, baas 50,2 protsenti | Heabsy Model License, nõusolek väravas |
| HeimdaLLM / DealignAI Uncensored | 23.12 ajateljel | API, kaalud allikates nimetamata | mõõtmine allikates puudub | nimetamata |

**Fakt:** hinnad langevad laine sees. OpenUncensored API 14.12 oli
0,33/1,32 ja vahemälu 0,015. HeimdaLLM kirje 23.12 on 0,25/0,65 ja
vahemälu 0,002. Arvutusena on sisend -24,2 protsenti, väljund -50,8
protsenti ja vahemälu lugemine -86,7 protsenti üheksa päevaga. See on
sama muster mis pakis 101 ruuterite juures: sama baasi tuletis ei ole
üks toode, vaid pakkujate turg, kus hind liigub kiiremini kui mudel.

**Fakt:** mõõtmised ei ole omavahel võrreldavad. OpenUncensored loendab
täisvastuseid 288 päringul, aj-20 100 päringul kahe kohtunikuga Kimi ja
GLM perekonnast, Xylolabs HarmBench 200 peal ja KL-i kolmel komplektil,
Heabsy 263 held-out päringul, mille baas keeldub 50,2 protsenti.
Nimetaja on igaühel eri: baasi keeldumismäär samas komplektis liigub
50,2 protsendist 98–99 protsendini, seega ei mõõda komplektid sama asja.
KL drift on ainus ühine ühik ja see on olemas kahel: aj-20 keskmine KL
0,076 mõtlemine väljas esimesel 32 tokenil, Xylolabs 0,0384 oma
komplektidel, OpenUncensored 0,043. Eesti keel on kõigil nimetamata ja
keeldumise eesti mõõtmist ei ole ühelgi.

**Teooria:** uncensored laine on nüüd loendatav nähtus, mitte üksik
tuletis: kuus kirjet üheksa päevaga ühe baasi peal, kolm litsentsivormi
(MIT, oma litsents väravaga, nimetamata) ja hinna langus poole võrra
väljundis. Register vajab baasi kohta tuletiste loenduse kuupäevaga ja
iga tuletise kõrvale nimetaja: mitu päringut, milline baasi määr, kes
hindas. Ilma nimetajata on 0,4 ja 0,5 protsenti sama kõlavad, aga eri
asjad.

## Loendus

Loendusmeetod: selles runis katmata read, iga mudel või laine üks rida.
Kattmata 3 rida: TrackFormer 1.4, TinyASR uuendus, DeepSeek uncensored
laine kuue tuletisega ühe real. Kaalud väljas 2/3, API laine 1/3.
Litsents algallikast kinnitatud 2/3 (MIT, GPL-3.0 kaaludel), laine sees
MIT 2/6, oma litsents 1/6, nimetamata 3/6. Sõltumatu skoor 0/3, autori
või tootja arv koos kaotustega 2/3. Eesti keel nimetatud 1/3 (TinyASR
FLEURS 9,7 autori tabelis), mõõdetud sõltumatult 0/3. Uued järjekorra
teemad 1042–1044.

## Kuumad leiud

1. **Fakt:** TrackFormer 1.4 (23.12, MIT, 80M, üks 385 MB fail) võidab
   NOAA GFS-i vihmas igal horisondil arvutusena -8,5 kuni -14,2
   protsenti ja kaotab rõhus +15,6 protsenti +120 h, mõlemad samas
   tabelis autori mõõtmisel koos valikuperioodi kattumise avaldamisega.
   Miks oluline: skoor koos kaotuse ja nimetajaga on registri standard,
   mida keelemudelite kaardid harva täidavad.
2. **Fakt:** TinyASR paneb GPL-3.0 sõnaselgelt kaaludele ja
   checkpointidele, mitte ainult koodile; eesti FLEURS WER on autori
   tabelis nüüd 9,7 CER 2,3 kõrval ja Common Voice 17 WER 15,9.
   Miks oluline: copyleft kaaludel muudab eesti ASR tuletise jagamise
   tingimusi ja litsentsi ulatus on oma väli.
3. **Fakt:** DeepSeek V4.1 Flash 1214 baasi peal on üheksa päevaga
   vähemalt kuus uncensored kirjet, väljundi API hind langes
   arvutusena -50,8 protsenti (1,32 pealt 0,65 peale) ja vahemälu
   -86,7 protsenti. Miks oluline: tuletis on turg, mitte toode, ja
   ajatelg kirjutab tegija DeepSeeki nime alla.
4. **Fakt:** uncensored mõõtmiste nimetajad lahknevad: baasi
   keeldumismäär on komplektiti 50,2 kuni 99 protsenti, seega 0,4 ja
   0,5 protsendi keeldumist ei ole võrreldavad ilma komplekti ja
   kohtunikuta. Miks oluline: protsent ilma nimetajata on registris
   tühi väli.
5. **Teooria:** kolm rida, üks ühine joon: väärtus on tingimuses, mis
   arvu kõrval seisab — valikuperiood skoori kõrval, GPL ulatus
   kaalude kõrval, nimetaja keeldumise kõrval. Register vajab iga arvu
   kõrvale tingimuse välja, muidu loeb ta reklaami faktiks.

## Allikad

- https://huggingface.co/euler314/trackformer-1.4
- https://huggingface.co/TelegramMessenger/TinyASR
- https://bitwidth.ai/articles/hugging-face-daily-digest-dec-23-2026
- https://llmgateway.io/models/deepseek-v4.1-flash-1214-uncensored
- https://llmgateway.io/timeline/2026
- https://inferray.com/models/timeline
- https://openuncensored.com/blog/deepseek-v4-1-flash-1214-uncensored
- https://huggingface.co/aj-20/DeepSeek-V4.1-Flash-1214-Uncensored
- https://huggingface.co/Xylolabs/DeepSeek-V4.1-Flash-1214-Uncensored
- https://huggingface.co/heabsy/DeepSeek-V4.1-Flash-1214-Uncensored
