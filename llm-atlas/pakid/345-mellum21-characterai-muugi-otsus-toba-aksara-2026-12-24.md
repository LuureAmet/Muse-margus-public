# Pakk 345 — Mellum2.1 GGUF detsembri uudisena, Character.AI müügi otsus, TOBA Aksara

Kuupäev: 2026-12-24 13:57 EET run. Järjekorra teema 13 (uued mudelid
uudistest) ja teema 153 (Character.AI müügi lõpptulemus).
Rapid A–H ja süntees 1 on valmis (pakid 01–09), seega jätkub 45-min tsükkel.
Katmata kontroll: Mellum, TOBA ja Aksara esinesid INDEX.md-s 0 korda
(grep, 2026-12-24).

## 1. Mellum2.1-12B-A2.5B-Thinking: oktoobri mudel, detsembri GGUF

| Väli | Sisu |
|---|---|
| Nimi | Mellum2.1-12B-A2.5B-Thinking (+ MTP variant, GGUF teisendused) |
| Firma/labor | JetBrains |
| Riik | nimetamata kaardil |
| Release | mudel 2026-10-08; ggufvault Q6_K/Q8_0 teisendused 2026-12-24 |
| Tüüp | thinking, kood ja agendi töö repositooriumis |
| Arhitektuur | MoE 28 kihti, 64 eksperti, 8 aktiivset tokeni kohta; 3/4 kihtidest libisev aken 1024, ülejäänud täisattention; MTP pea 1 kiht |
| Parameetrid | 12,15B kokku, 2,5B aktiivne; kontekst 131 072 |
| Juurdepääs | Apache 2.0, BF16 kaalud ja tootja GGUF |
| Äpid | koodiagent, tööriistakutsed, kohalik serveerimine |
| Silt | Fakt (tootja kaart), skoorid tootja mõõtmisel |

**Fakt, kuupäevaaudit:** 24.12 uudis on kolmanda osapoole GGUF
teisendus, mitte uus mudel. Mudel ise ilmus 08.10.2026, arvutusena
77 päeva varem. See on sama muster mis pakkides 310, 311 ja 339:
agregaatori kuupäev on faili, mitte mudeli sünd. Register vajab
kolme kella (repo, kaalufail, kajastus) ka siin.

**Fakt:** arhitektuur on Mellum2-ga identne, kogu töö läks
järelkoolitusse, peamiselt RL-i päris repositooriumi keskkondades.
Tootja mõõtmisel SWE-bench Verified 2,0 pealt 47,0 peale, arvutusena
+45,0 punkti ehk 23,5x, sama suuruse ja riistvara juures. LiveCodeBench
v6 82,0, AIME 2025+2026 83,3, BFCL v4 62,3, GPQA Diamond 64,6.
Samal tootja tabelil võidab Qwen3.5-9B tihe mudel SWE-bench Verified,
Terminal-Bench ja GPQA read: MoE sääst ei ole tasuta võit.
Sõltumatut kordust ei leitud.

**Fakt, arvutusena:** aktiivne osa 2,5/12,15 = 20,6 protsenti
parameetritest tokeni kohta. KV-vahemälu on teisendaja arvutuse
järgi 14 KiB tokeni kohta, sest täisattention on ainult 7 kihis
28-st ja libisev aken on piiratud; täiskontekst 131 072 tokenit
annab arvutusena umbes 1,75 GiB KV-d enne puhvreid. Q6_K fail
10 997 547 168 baiti (10,24 GiB, arvutusena 7,24 bitti parameetri
kohta) ja Q8_0 12 925 423 776 baiti (12,04 GiB, 8,51 bitti);
tootja soovitatud Q4_K_M on umbes 8,1 GB. MTP variant on
bait-identne kaaludega, lisandub üks shard ja üks config võti,
vajab vLLM 0,33 või uuemat: sama mudel kahe repo nime all,
versioonilukk serveerijas, mitte kaaludes.

**Teooria:** Mellum liin näitab järelkoolituse osakaalu piiri:
2,0 pealt 47,0 peale ilma ühtegi parameetrit lisamata tähendab, et
baasmudeli skoor agentülesandel mõõdab peamiselt keskkonda, milles
teda treeniti, mitte võimekust üksi. Eesti keel: kaardil nimetamata,
koodimudeli eesti käskluse number puudub; järjekorda 1123.

## 2. Character.AI müük: kohtu heakskiit olemas, sulgemine 31.12

| Väli | Sisu |
|---|---|
| Nimi | Character.ai platvorm, Kaiju/PipSqueak mudelid |
| Firma/labor | Character Technologies, Inc. (Chapter 11 alates 2026-10-12) |
| Riik | USA, Delaware pankrotikohus, kohtunik Brendan Shannon |
| Otsus | platvormi müük heaks kiidetud 2026-12-16, Disney litsents 2026-12-17, müügiorder allkirjastatud 2026-12-22 |
| Hind | 24,7M USD sularaha pluss ülevõetud kohustused; firma esitus üle 32M koos muu vastutasuga; Disney 20M |
| Ostja | Smirks and Pangs Acquisition LLC (Octave Fund I) |
| Staatus | heaks kiidetud, sulgemine oodatud umbes 2026-12-31, tähtaeg 31.12 kell 17.00 ET |
| Silt | Fakt (firma teade 17.12 ja kohtuorderi kajastus 22.12) |

**Fakt:** see sulgeb järjekorra teema 153 osaliselt. Pakis 48 oli
istung 14.–16.12 otsuseta; nüüd on otsus olemas kolmes astmes:
16.12 platvormi müük, 17.12 Disney mitteeksklusiivne igavene
litsents osa intellektuaalomandi ja nõuete peale, 22.12
allkirjastatud order (Docket 405, asi 26-11603), mis jõustus kohe
ilma 14-päevase ooteta. Justin Suni / Blackrandi 40M pakkumine
jäeti kõrvale. Sulgemist ennast ei ole veel toimunud: kumbki pool
võib üldjuhul taganeda, kui sulgemist 31.12 ei tule.

**Fakt, arvutusena:** sularaha 24,7M ja firma esitatud üle 32M
vahe on vähemalt 7,3M mitterahalist vastutasu ja kohustusi.
Disney 20M juurde annab kahe tehingu kogusumma üle 52M, aga
need on eri asjad: platvorm koos mudelitega ühele, litsents ilma
valmis mudelite ja kasutajaandmeteta teisele (pakk 48).
190M kasutajat üle 200 riigi on firma arv; ombudsmani hoiatuse
järgi võib üle 100M kontost olla alaealiste omad, arvutusena üle
52,6 protsendi kontodest.

**Fakt:** alla 18-aastaste kontod ja andmed ostjale üle ei lähe,
alaealiste kogemus lõpetatakse. Täiskasvanute vestlused lähevad
platvormiga kaasa 48 osariigi peaprokuröride opt-in tingimusel
(pakk 48 kuus tingimust). Seega ei ole küsimus enam kas müük
toimub, vaid mitu täiskasvanut nõustub ja mis saab mudelitest
pärast sulgemist: Kaiju kaalude omanik on ostja, aga kas mudel
jääb samaks või vahetatakse, on avaldamata.

**Teooria:** kaaslaseplatvormi väärtus pankrotis jagunes kolmeks:
bränd ja kasutajad 24,7M sularaha, intellektuaalomandi litsents
20M, ja andmed tingimuslikuna opt-in värava taga. Mudel ise ei
olnud eraldi hinnaga rida üheski tehingus. Järjekorda 1124
(sulgemise kinnitus ja opt-in arv, ühendab teema 154).

## 3. TOBA Aksara: külmutatud regionaalne keelemudel loeb Bataki kirja

| Väli | Sisu |
|---|---|
| Nimi | TOBA Aksara (TOBA LM 3,5B + visuaalencoder) |
| Firma/labor | Siringoringo, Lumbantobing, Situngkir; BFI Working Paper WP-10-2026 |
| Riik | Indoneesia |
| Release | arXiv 2612.35766, 2026-12-21 |
| Tüüp | traditsioonilise kirja lugeja: pilt sisse, tekst välja |
| Arhitektuur | visuaalencoder ühendatud külmutatud 3,5B regionaalse keelemudeliga |
| Parameetrid | keelemudel 3,5B külmutatud; encoderi suurus abstraktis nimetamata |
| Juurdepääs | paper avalik; kaalude litsents abstraktis nimetamata |
| Äpid | Bataki pustaha käsikirjade lugemine, Nusantara kirjad |
| Silt | Fakt (paperi abstrakt), skoor autorite mõõtmisel |

**Fakt:** keelemudel õppis regionaalkeeli ladina kirjas tekstidest
ja tema kaalud külmutati; õppis ainult visuaalencoderi ühendus.
Treeningandmed on Bataki pustaha tekstid renderdatud piltidena
Bataki kirjas, mitte päris käsikirjade fotod. Treeningus
kasutamata raamatute renderdatud piltidel on märgivea määr CER
4,87 protsenti autorite mõõtmisel.

**Fakt:** kaks kontrollkatset on töö tuum. Pildivahetuse katse
näitab, et lugemine sõltub loetavast pildist, mitte keelemudeli
mälust. Pseudisõna katse näitab, et keeleteadmine töötab
sõnatasandil: mudelile tuntud sõnu loetakse palju täpsemalt kui
pseudisõnu. Arvulist vahet abstrakt ei anna, seega on suund fakt
ja suurus teadmata.

**Teooria:** see on OCR-i kolmas tee pakkide 344 kahe kõrvale:
kitsas CPU toru (Caspian 12,39 MB), VLM (MiniCPM-OCR 1,3B) ja
siin külmutatud keelemudel koos encoderiga. Eesti nurk: sama
retsept sobib vanadele eesti tekstidele fraktuuris ja käsikirjas,
kus keelemudel teab eesti keelt ja encoder õpib kirja; aga
renderdatud treening ja päris käsikiri on eri jaotused, CER
4,87 ei ütle päris pildi kohta midagi. Järjekorda 1125.

## Loendus ja ühine joon

Katmata 3, uut baasmudelit 0/3 (üks oktoobri mudeli teisendus,
üks müügiotsus, üks paperi arhitektuur), kaalud väljas 1/3
(Mellum Apache 2.0), sõltumatu skoor 0/3, eesti keel 0/3.
Ühine joon: väärtus ei ole kaaludes üksi. Mellum võitis 45 punkti
järelkoolitusega samade kaalude peal, Character.AI mudelid müüdi
platvormi sees eraldi hinnata ja TOBA külmutatud kaalud loevad
kirja, mida nad kunagi näinud ei ole, encoderi kaudu.

Uudiste kontroll: Grok 4.8 ilmumist ei leitud ka selles runis;
24.12 värskeimad read olid juba pakkides 336–344 kaetud
(Hy4.1 flash, SenseNova GGUF, Sage-NCP-Agent, GLM-5.4 kaalud).

## Allikad

- https://ginigen-ai-edge-ai-news.static.hf.space/a/mellum2-1-12b-a2-5b-thinking-gguf-on-your-own-device-14-kib-per-token-cache-and-two-builds-2026-12-24.html
- https://huggingface.co/JetBrains/Mellum2.1-12B-A2.5B-Thinking-MTP
- https://blog.character.ai/character-ai-receives-court-approval-for-sales-to-smirks-and-pangs-and-disney/
- https://ppc.land/judge-clears-character-ais-24-7m-sale-with-51-chaperones-for-the-chats/
- https://arxiv.org/abs/2612.35766
