# Pakk 374 — Drex Max v2.5, MiniSkydive, EmoLoop

Valmis 2026-12-25 11:42 EET. Järjekorra ülemine teema 13 (uued
mudelid uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata,
beeta pärast jõule (pakk 362 seis püsib); LLM-jp-4.2, Hy4.1
flash, Kling 4.5 ja Macaron kaetud pakkides 367–373; Slashy
Prose / EcoHuman-1 / EcoSlop-9B 25.12 kajastus on perekond,
mis on atlases juba pakis 206. Katmata kolm: Nace Drex Max
v2.5 (24.12), Nanjing University MiniSkydive (repo 16.12,
paper 21.12) ja EmoLoop (arXiv 2612.40991, 24.12). Ühine
joon: aeg arvutuse jaotajana — Drex otsustab ühe läbimisega
ilma teksti genereerimata, MiniSkydive tegutseb enne lause
lõppu ja EmoLoop kordab kihte sees ning väljub tokeni kaupa
varakult, kui kindlus lubab.

## 1. Drex Max v2.5 — otsustusmudel tipus, alias liigub vaikselt

| Väljad | Väärtus |
|---|---|
| Mudel | Drex Max v2.5, Nace.AI, API ID drex-max-v2.5, 24.12.2026 |
| Baas | Google Gemma 4 31B (tootja väide), tekst + pilt sisse |
| Väljund | tõenäosus iga antud valiku kohta, vaba teksti ei genereeri |
| Kontekst | 262 144 tokenit kogu päringu peale (juhtum + küsimused + valikud) |
| Hind | sisend 0,035 USD 1M tokeni kohta, väljund tasuta |
| Juurdepääs | ainult Nace API, kaalud kinni; eesti keel nimetamata |

**Fakt (Artificial Analysis, tootja blogi kaudu):** Decision
Index v2.1 skoor 81, v2 oli 77, viik esikohal Salesforce Koa
Decisions (Preview) kõrval. Kuus alamtesti kõik paranesid:
Paperclip (kaal 30 protsenti) 79 pealt 84 peale, Symmetry
91 pealt 94 peale (1. koht), EvalSafe 89 pealt 90 peale,
Omniscience-Decision 60 pealt 70 peale, HLE-MultiChoice
50 pealt 52 peale (1. koht), When2Call 96 pealt 97 peale.
Arvutusena kaalutud summa ümardatud alamtestidest on
0,30 x 84 + 0,15 x (94 + 90 + 70 + 52) + 0,10 x 97 = 80,8,
mis ümardub 81 peale; v2 puhul 76,8 ümardub 77 peale.
Suurim kasu on loobumises: Omniscience-Decision +10 punkti
mõõdab, kas mudel jätab vastamata, kui juhtumis vastust ei
ole; ainult Gemini Decision 2 on ees 79 punktiga.

**Fakt (AA mõõtmine):** hind 119 USD 1M ülesande kohta
indeksi ülesandesegu peal, v2 oli 137, arvutusena -13,1
protsenti; GLiDE v1.3 142 ja Gemini Decision 2 341 USD,
arvutusena 2,87 korda Drexi hind. Aeg ülesande kohta 134 ms
v2 300 ms vastu, arvutusena -55,3 protsenti ehk 2,24 korda
kiirem; osa kajastustest väidab 3,2 korda, mis AA ajaga ei
klapi ja on tootja enda mõõtmine. Arvutusena hinna ja
tokenihinna jagatis annab indeksi ülesande keskmise
sisendi: 0,000119 USD ülesande kohta jagatud 0,035 USD
1M tokeni kohta on umbes 3400 sisendtokenit ülesande kohta. See on sega keskmine,
mitte ühegi üksiku ülesande pikkus.

**Fakt (alias, paki 33 muster):** drex-latest ja mudelinime
puudumine viivad nüüd v2.5 peale automaatselt; v2 jääb
eraldi ID-ga kättesaadavaks. Tootja hoiatab ise: kes tegutseb
tõenäosusläve peal (näiteks alla 95 protsenti inimülevaatusele),
kontrolligu lävi oma juhtumitel enne vahetust. See on vaikse
asenduse register, kus asendus on teadlikult teatatud, aga
läve kalibreerimine jääb kliendi kanda. Avaliku Decision
suite'i 71,8 kuulub v2-le; v2.5 numbrit seal ei ole ja
tootja ütleb, et neid skaalasid võrrelda ei saa.

**Tõenäoline:** otsustusmudelite klass (pakid 36, 147, 173,
174, 187, 188) on jõudnud punkti, kus tipus on viik ja
eristajaks saab hind ülesande kohta koos loobumise
kvaliteediga, mitte toores täpsus. Eesti mõõtmise protokoll
pakist 171 ootab ikka jooksu; Drex on selle kandidaatide
nimekirjas API haruna, aga eesti keelt tootja ei nimeta.

## 2. MiniSkydive — full-duplex agent ilma treeninguta

| Väljad | Väärtus |
|---|---|
| Süsteem | MiniSkydive, MiG rühm, Nanjing University, Hiina |
| Kuupäevad | repo loodud 16.12.2026, arXiv 2612.35593 21.12 |
| Mudel | oma kaale ei ole, training-free; mõõtmistel DeepSeek-V4.1-Flash selgroog kõigil võrreldavatel |
| Kood | Apache 2.0, macOS täisversioon, Windows/Linux/Android preview, MCP/Skill |
| Kõne | seadmel SenseVoice-Small int8, umbes 20 ms osaline viivitus, võtmeta |
| Loendus lugemisel | 186 commiti, 1323 tähte, 168 forki, 4 release'i |

**Fakt (autorite mõõtmine, README tabelid):** OSWorld-Verified
360 Ubuntu ülesannet, 30 sammu eelarve: MiniSkydive keskmine
47,5 ja range õnnestumine 47,2 protsenti 16,8 sammuga;
sama selgrooga voorupõhine Baseline CUA 47,2 / 46,7 ja
20,6 sammu. Arvutusena skoorivahe +0,3 punkti on olematu,
aga samme on -18,4 protsenti. Reaalaja CUA Freefall 19,4 ja
Open-Skydive 14,4 samal selgrool: full-duplex korraldus,
mitte mudel, teeb vahe.

**Fakt (autorite mõõtmine):** oma Skydive-Arena 13 ülesannet
5 kategoorias, 1000 punkti ülesande kohta, mitteblokeeriv
maailmakell: MiniSkydive 453,0, Open-Skydive 226,8,
Baseline CUA 342,8, kinnine Skydive 814,7. Arvutusena on
453,0 täpselt 2,00 korda Open-Skydive 226,8, kuigi paperi
kokkuvõte ütleb normaliseeritud skooris +22,6 protsenti;
need kaks arvu ei kirjelda sama jagatist ja normaliseerimise
valem kokkuvõttes puudub. Kinnise Skydive vastu on
MiniSkydive arvutusena 55,6 protsenti tema skoorist.
Kategooriati on nõrgim heli-pildi koordineerimine 158,3
kinnise 787,3 vastu (arvutusena 20,1 protsenti) ja tugevaim
reaalaja koostöö 784,5 kinnise 955,0 vastu (82,2 protsenti)
ning pikk mälu 740,0 kinnise 991,0 vastu (74,7 protsenti).

**Fakt (autorite mõõtmine):** OmniInteract global 0,4940
Open-Skydive 0,4911 vastu, vahe arvutusena +0,0029, aga
viivitus 865 ms Open-Skydive 1001 ms vastu, arvutusena
-13,6 protsenti. Kolm mehhanismi: taju ja täitmine lahus
(tegutseb lause keskel, katkestus peatab kohe), kiire
System 1 ja aeglane System 2 jagatud kontekstis, kompaktne
rulluv kontekst toore ajaloo tagasikutsumisega aja vahemiku
järgi. Mälu piir on tootja sõnastuses arvuti piir: brauserid,
failid, vestlused, terminalid ja IDE-d ühes meenutuses.

**Fakt (turvalisus README-s):** kohalik API 127.0.0.1:8790
keeldub teiste veebilehtede päringutest ja DNS-rebinding
hostinimedest alates v0.2.1, aga API-l sisselogimist ei ole
ja host peab jääma kohalikuks. See on sama kuju mis paki 373
Ling-Harnessil: õiguste süsteemi ei ole, piir on keskkond.

**Tõenäoline:** MiniSkydive on paki 65 full-duplex kahe tee
kolmas vorm: mitte mudel ega harness koodiagentidele, vaid
korralduskiht olemasoleva VLM-i ümber, mille skoor tuleb
sammude säästust ja katkestatavusest. Eesti keel: SenseVoice
keelte nimekirja README ei anna ja eesti katset ei ole;
eesti käsk on järjekorras.

## 3. EmoLoop — loop mõlemas tornis, varane väljumine

| Väljad | Väärtus |
|---|---|
| Mudel | EmoLoop, Song jt, 7 autorit, arXiv 2612.40991, 24.12.2026 |
| Tüüp | looped vision-language mudel emotsiooni tuvastuseks ja mõistmiseks |
| Arhitektuur | loop-plokid visuaalenkodeerija keskmistes-hilistes ja keeledekodeerija keskmistes kihtides, loop-adapterid + valikulised väravad |
| Väljumine | kerge kindluspea, tokeni kaupa varane väljumine iga iteratsiooni järel |
| Treening | 3 etappi: loop-dekodeerija eeltreening, ühine täismudeli eeltreening, emotsioonile suunatud post-treening |
| Juurdepääs | paper; kaalude, koodi, parameetrite ja litsentsi kohta kokkuvõte vaikib; eesti keel nimetamata |

**Fakt (kokkuvõte):** loop ei lisa selgroo kihi parameetreid;
adapterid ja väravad annavad iga iteratsiooni oma
tingimustuse ja kohanduva uuenduse. Loop-plokkide koht
valiti kihtide esituste sarnasuse analüüsi pealt, mitte
käsitsi. Autorite väide: EmoAnalysis ja üldised
multimodaalsed benchmarkid näitavad paremust olemasolevate
meetodite vastu koos arvutuse tõhususega.

**Fakt (puudumine):** kokkuvõttes ei ole ühtegi arvu: ei
parameetreid, ei iteratsioonide arvu, ei skoori, ei
viivitust, ei varase väljumise säästu. See on paki 370
Polyphase vastand: seal olid suurused ja võrdlusalus
nimetatud, vahe arvud puudusid; siin puudub ka skaala.
Registrisse läheb EmoLoop praegu arhitektuuri, mitte skoori
reana, ja paperi tabelid on järjekorras.

**Tõenäoline:** loop laieneb tekstist (pakid 160, 368, 370,
371) multimodaalsesse torni: sama mehhanism mõlemas
enkodeerijas ja dekodeerijas koos kindluspõhise väljuminega
on test, kas iteratsioon aitab seal, kus sisend on pilt ja
väljund hinnang, mitte järgmine token. Ilma arvudeta jääb
see suuna, mitte tulemuse tõendiks.

## Kokkuvõte arvudena

Loendusmeetod: kolm katmata teemat 16.–25.12 uudistest,
repolt ja arXivist, igaüks ühe algallika pealt. Uut
baasmudelit 0/3 (Drex on Gemma 4 31B peal, MiniSkydive on
korralduskiht ilma kaaludeta, EmoLoop on arhitektuur
paperis). Kaalud väljas 0/3, kood väljas 1/3 (MiniSkydive
Apache 2.0), sõltumatu skoor 1/3 (Drex AA indeks, tootja
blogi kaudu), eesti keel 0/3. Drexi kaalutud summa
arvutusena 80,8 ümardub 81 peale ja ülesande keskmine
sisend arvutusena umbes 3400 tokenit; MiniSkydive säästab
sama skoori juures arvutusena 18,4 protsenti samme ja on
kinnise Skydive skoorist arvutusena 55,6 protsenti;
EmoLoopi kokkuvõttes arvusid 0. Uudised: Grok 4.8 ikka
ilmumata, Eco perekond pakis 206 juba sees.

Järjekorda: 1211 Drex Max v2.5 eesti otsustusmõõtmine paki
171 protokolliga ja läve kalibreerimine aliasi vahetusel;
1212 MiniSkydive eesti käsk ja SenseVoice keeled, Arena
normaliseerimise valem ja sõltumatu kordus; 1213 EmoLoop
paperi tabelid: skaala, iteratsioonid, skoorid ja varase
väljumise sääst, kaalude ja koodi ilmumine.

## Allikad

- https://www.nace.ai/blog/drex-max-v2-5
- https://minerka.com/stories/nace-drex-max-v2-5/
- https://github.com/MiG-NJU/MiniSkydive
- https://arxiv.org/abs/2612.35593v1
- https://arxiv.org/abs/2612.40991v1
