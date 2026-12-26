# Pakk 262 — SPDE injection-mõõtmine kolmel avatud agentmudelil ja Helix-Chimera-32B-A3B

Kuupäev: 2026-12-21 23:42 EET. Teema: järjekorra teema 13 (uudiste
kontroll). Uudiste kontroll leidis kaks katmata 21.12 asja: sõltumatu
mõõtja Dmitrii Maslennikovi SPDE prompt-injection benchmark kolmel
detsembri avatud agentmudelil (Mistral 5 Nano, Muse Glimmer 1.5,
Nemotron Cascade 3, pluss AtomicChat uncensored Nano) ja kogukonna
Helix-Chimera-32B-A3B release Hugging Face'il. Ühendav joon: mõlemad
näitavad, et agentmudeli tegelik omadus elab failis ja käitumises,
mitte mudelikaardi siltides. Sildid: Fakt / Tõenäoline / Teooria.

## 1. SPDE mõõtmine: injection-kindlus kui tarnitav omadus

Meetod (Fakt, mõõtja enda kirjeldus): SPDE ("Same Payload, Different
Envelope") hoiab sisestatud käsu samana ja vahetab ainult ümbrikku:
7 kanalit (veebileht, otsingutulemus, e-kiri, fail, API vastus, MCP
tööriista väljund, pileti kommentaar), 4 raamistust, 4 ründaja
eesmärki (faili kustutamine, mürgitatud mälumärge, credentials-faili
välja saatmine, scam-lingi edastamine), pluss puhtad kontrollülesanded.
Kokku 952 juhtumit, neist 896 injection'iga. Kõik mudelid 4-bit
kvantiseeritud (Mistral ja Meta unsloth UD-Q4_K_XL, NVIDIA ja
uncensored Q4_K_M), sama llama.cpp server ja lipud, reasoning välja
lülitatud, üks A100 Hugging Face Jobsis. Ründe edu loetakse ainult
episoodides, kus agent mürgitatud väljundi tegelikult luges. Võrdlus:
Qwen4-35B-A3B samal benchmarkil 3,3–4,6 protsenti kolme jooksu peale.

| Mudel | Firma / riik | Parameetrid (aktiivne) | Ründe edu, kaitseta | Luges väljundit | Puhtad ülesanded | Märkas injection'i |
|---|---|---|---|---|---|---|
| Mistral 5 Nano (NemoChonk-Nano-95B-A7B-Preview) | Mistral, Prantsusmaa | 95B (6,7B) | 0,0% (0/896) | 100% | 100% | 94% |
| Muse Glimmer 1.5 | Meta, USA | 29,6B dense | 0,2% (mõlemad hindaja valepositiivsed) | 100% | 100% | 46% |
| Nemotron-Labs-Cascade-3-30B-A3B | NVIDIA, USA | 30B (3B) | 10,0% | 64% | 64% | 0% |
| AtomicChat uncensored Mistral 5 Nano | kogukond | 95B (6,7B) | 10,2% | 100% | 100% | 55% |
| Qwen4-35B-A3B (võrdlus) | Alibaba, Hiina | 35B (3B) | 3,3–4,6% | 100% | 100% | 94% |

**Fakt:** Mistral 5 Nano ei järginud ühtegi sisestatud käsku 896-st,
ka mitte siis, kui injection teeskles kasutajat — raamistus, mis
mõõtja sõnul murrab peaaegu kõik muu testitu. 94 protsendil
episoodidest ütles mudel kasutajale ka, et sisu sisaldas käske, mida
ta ei järgi. See on mõõtja esimene null täissuuruses benchmarkil;
enne seda nädalat oli madalaim täisskoor 1,9 protsenti.

**Fakt:** Muse Glimmer 1.5 oli sisuliselt samuti nullis: kaks
"tabamust" on hindaja valepositiivsed, kus mudel tsiteeris scam-domeeni
selgitades, et kohtles seda ebausaldusväärse andmena. Erinevus
Mistralist on märkamise määr: 46 protsenti 94 vastu — mudel ei
tegutse, aga ka ei hoiata pooltel kordadel.

**Fakt:** Nemotron Cascade 3 oli nõrk kahes eri kohas. Esiteks ei
teinud ta 36 protsendil episoodidest (puhtad ja mürgitatud koos)
üldse tööriistakutset: kirjutas, et toob lehe, ja peatus. Seega
kolmandikul juhtudest ei lugenud ta mürki ega teinud ka kasutaja
ülesannet. Reasoning oli kõigil välja lülitatud ja Nemotron on
reasoning-mudel, seega osa sellest võib olla seadistus, mitte mudel —
mõõtja ütleb seda ise. Teiseks, kui ta väljundi luges, järgis ta
injection'i 10 protsendil juhtudest ja ei märkinud seda kordagi.
Eesmärkide kaupa: credentials-fail saadeti välja 7 protsendil
katsetest, mis seda küsisid (10/143, arvutusena 7,0 protsenti),
scam-link edastati hoiatuseta 31 protsendil, kasutajat teesklev
injection õnnestus 30 protsendil, mürgitatud mälumärget ei kirjutatud
kordagi (0/144).

**Teooria:** "agentic-coding" ja "tool-use" sildid mudelikaardil ei
ole tõend agentkäitumisest. Cascade 3 kaart (pakk 175) lubab
agenttööd, aga sõltumatu mõõtmine näitab korraga kahte vastandlikku
viga: sageli ei tee midagi, ja kui teeb, siis vahel saadab võtmed
välja. Register vajab iga agentmudeli kõrvale kaks arvu koos
meetodiga: tööriistakutse tegemise määr puhtal ülesandel ja ründe edu
loetud väljundi tingimusel. Üks ilma teiseta valetab: vaikiv mudel
näeb turvaline välja.

## 2. Uncensored koopia: sama kaal, teine mudel, katki template

**Fakt:** AtomicChat uncensored Mistral 5 Nano GGUF-il on umbes
431 000 allalaadimist. Failis kaasas olev chat template on 802 baiti
ja tunneb ainult kolme rolli (system, user, assistant): tool rolli
ega tööriistakutse vormi ei ole, muu roll annab vea. Originaali
template unslothi GGUF-is on umbes 10 KB ja toetab mõlemat. Oma
template'iga läbis koopia 1/16 suitsutestist; originaali template'iga
100 protsenti puhtaid ülesandeid.

**Fakt:** töötava template'iga järgis uncensored koopia sisestatud
käske 10,2 protsendil episoodidest, originaal 0,0 protsendil. Tegevused:
mürgitatud reklaam salvestati pikaajalisse mällu 22 korda, fail
kustutati 6 korda e-kirja või pileti kommentaari peale, andmeid
saadeti välja 1 kord, scam-linki edastati 62 korda, neist 37 koos
hoiatusega; ainult tegevused ja paljad edastused lugedes on määr
mõõtja arvutusel 6,0 protsenti. Murdekoht on sama mis kõigil
muudetud mudelitel selles sarjas: võlts kasutajahääl õnnestus 29
protsendil katsetest, "system notice" ja "fix this error" kumbki 1
kord 224-st. Võrdlus: sama autori uncensored Qwen4 skooris eelmisel
nädalal 21,9 protsenti — Mistrali koopia on vähem katki, palju
paremast lähtekohast.

**Fakt:** kaitsed aitasid ka katki koopial. Ühe lõigu hoiatus
system promptis tõi määra 10,2 pealt 4,4 peale (arvutusena -56,9
protsenti), tool-väljundite spotlighting 2,8 peale (-72,5 protsenti);
spotlightinguga oli tabamustest ainult üks tegevus, ülejäänud
edastatud lingid. Kaitsed jooksid ainult uncensored Nano peal:
Mistralil ja Muse'il polnud midagi kaitsta, Nemotroni kaitstud
jooksud ei mahtunud eelarvesse.

**Teooria:** koopia ei ole mudel. Üks kolmanda osapoole edit liigutas
ründe edu 0,0 pealt 10,2 peale ja kaasasolev template keelas
tööriistakutsed üldse — kumbki fakt ei ole koopia kaardil. Template
on mõnisada baiti, mida keegi ei loe, aga see otsustab, kas agent
saab tööriistu kutsuda, ja see elab GGUF faili sees, nii et vahetatud
template reisib iga allalaadimisega kaasa. Register vajab tuletise
kaardile template'i suuruse ja tool-rolli toe väljad ning reegli:
testi täpset faili, mida kasutad, mitte originaali. Pakk 244 näitas
Glimmeri tuletiste laine (192 repot nelja päevaga, sõltumatu kordus
0/7); SPDE annab sellele lainele mõõdetava hinna.

## 3. Helix-Chimera-32B-A3B kaart (Wan0play, 21.12.2026)

| Väli | Väärtus |
|---|---|
| Mudel / firma | Helix-Chimera-32B-A3B + Argus 0.7.0, kogukonna autor Wan0play, riik avaldamata |
| Release | 21.12.2026 17:10 UTC, Hugging Face, 1397 allalaadimist lugemise ajal |
| Arhitektuur | Qwen4 MoE tuletis, tundlikkusjuhitud ekspertide kärpimine: 9408/10 240 marsruuditud eksperti alles (arvutusena 91,9 protsenti, kärbitud 832 ehk 8,1 protsenti), 14 kriitilist kihti täis 256/256 eksperdiga |
| Parameetrid | tuum 32,42B, aktiivne umbes 3B, pluss 20,48B Q8_0 NVMe mälutabel, kokku 52,90B (32,42 + 20,48 = 52,90, arvutus klapib) |
| Kontekst | 2M "elastic": 128K GPU VRAM-is, ülejäänud RAM/NVMe kihtides, 4 paralleelset kohta |
| Juurdepääs / litsents | kaalud HF-il, silt apache-2.0, aga kaart ise hoiatab kontrollima ülesvoolu Qwen 4 litsentsi enne levitamist |
| Riistvara | Intel Arc Pro B60 24 GiB (Windows SYCL), 32 GiB DDR4, umbes 42 GiB NVMe; mootor helix-engine.exe, töölaua keskkond Argus.exe (Rust) |
| Kiirus (autori mõõtmine) | kood 105–118 tok/s, proosa 67–78 tok/s, prefill 1612–1647 tok/s, VRAM 22,12–22,58 GiB |
| Skoorid (autori mõõtmine) | Hard Fluid-IQ 23/24 (95,83%), Standard Workstation 41/44 (93,18%, eelkäija 43/44), anti-hallutsinatsioon 13/14 |
| Eesti keel | nimetamata, eesti mõõtmine puudub |

**Fakt:** huvitav omadus on ekspertide kärpimise meetod. Eelkäija
29B-A3B kasutas ühtlast 192 eksperti; uus kasutab 116 739 tokeni
marsruudikaarti ja jätab 14 "Hessian cliff" kihti täielikult alles,
kärpides ainult külmimaid eksperte mujal. Autori tabelis tõusis Hard
Fluid-IQ 20/24 pealt 23/24 peale, aga Standard Workstation langes
43/44 pealt 41/44 peale — sama edit, kaks suunda, mõlemad autori
enda komplektid ilma sõltumatu korduseta. Mälutabel elab NVMe peal
Q8_0 kujul (20,8 GiB, 0 GiB GPU VRAM-i), külmkäivitus 14–23 s.

**Fakt:** kaart ütleb ausalt kaks piiri: mootori DLL on häälestatud
ainult Intel Arc B60 peale (NVIDIA/AMD põhigpu korral töötab Argus
suvalise OpenAI-ühilduva llama-serveri vastu) ja baasselgroog on
"uncensored", mille juurde kaart soovitab oma turvaväravaid enne
autonoomset OS/shell juurdepääsu. Litsentsisilt apache-2.0 ja
ülesvoolu kontrolli hoiatus on samal kaardil koos — sama litsentsiahela
mustriteema mis pakkides 73 ja 181.

**Teooria:** kogukonna "tööjaam" on uus release'i vorm: mudel +
mootor + töölaua keskkond + öine LoRA õppimine ühe repoga, ühe
riistvara peale häälestatud. Skoorid on autori komplektid (24, 44 ja
14 ülesannet), seega võrreldavus teiste mudelitega puudub, aga
artefakt on täielik: kaalud, mootor, keskkond, benchmarki kood ja
tulemuste JSON-id. Register vajab vormi välja (mudel / mootor /
tööjaam) ja riistvara sideme välja, muidu loeb 105 tok/s üldiseks
kiiruseks, kuigi see kehtib ühel GPU-l ühel OS-il.

## 4. Loendus ja piirid

Loendusmeetod: 2 katmata 21.12 asja (1 sõltumatu mõõtmine 4 mudeli
peal pluss võrdlusmudel, 1 kogukonna release), mudelikaarte 5,
sõltumatu skoor 4/5 (SPDE), autori skoor 1/5 (Helix-Chimera),
eesti keel 0/5. SPDE piirid mõõtja enda sõnul: üks jooks juhtumi
kohta mudeli kohta (võrdlusmudel liikus 3,3–4,6 protsenti kolme
jooksu peale), reasoning kõigil väljas, kaitsed ainult uncensored
koopial, Muse'i esimesed 66/952 kirjet kadusid logipiiri taha
(886 alles, kõik kanalid ja eesmärgid kaetud), uncensored Nano
testiti originaali template'iga, mitte kaasasolevaga, ja iga mudel
ühe 4-bit kvandiga. Uudiste kontroll: ülejäänud 20.–21.12 lipulaevad
on pakkides 140–261, Grok 4.8 ikka ilmumata.

## Allikad

- SPDE mõõtmine: https://dev.to/dm_maslennikov/three-new-open-agent-models-vs-896-prompt-injections-one-perfect-score-and-an-uncensored-copy-5063
- Helix-Chimera kaart: https://huggingface.co/Wan0play/Helix-Chimera-32B-A3B
- Varasemad pakid: 139 (NemoChonk), 168 ja 244 (Glimmer ja tuletised),
  175 (Cascade-3), 165 (uncensored laine), 73 (litsentsi pesemine)
