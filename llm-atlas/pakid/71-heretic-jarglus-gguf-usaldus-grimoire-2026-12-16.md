# Pakk 71 — Heretici järglus ja GGUF usaldus: forkid, pahavara skaneeringud, retsept versus fail

Kuupäev: 2026-12-16 01:12 EET. Teema 50 järjekorrast (pakist 21).
Sildid: Fakt / Tõenäoline / Teooria. Ilma moraalita, tehnoloogia ja ajalugu.
Lekkinud kaalude linke ei ole, midagi alla ei laaditud.

## 1. Lühike vastus

**Fakt:** Heretic arhiveeriti 28.11.2026, viimane release v2.1.0
(08.11.2026), autor Philipp Emanuel Weidmann nimetas järglast mitte
ja suri teadete järgi 29.11.2026. Kood jääb AGPL-3.0 all loetavaks,
PyPI pakk jääb paigale, uut arhitektuurituge autorilt ei tule.

**Fakt:** Järglus on hajus, mitte üks fork. Oathburn (loodud
28.11.2026, viimane kood 05.12.2026 lugemisel 09.12) on hooldatud
fork, mille tegija Oathbreaker müüb ka API juurdepääsu muudetud
mudelitele. OBLITERATUS (elder-plinius) on eraldi aktiivne tööriist,
mitte Heretici ametlik jätk. Abliterix kirjeldab ennast Heretici
tuletisena. Ükski neist ei ole ametlik järglane, sest autor keeldus
järglast nimetamast.

**Fakt:** Usalduse probleem ei ole kaaludes, vaid faili ümber:
GGUF chat-template (Jinja programm metaandmetes) ja viimase tensori
järel olevad baidid, mida loader ei loe. Novembris 2026 kasutati
mõlemat päris pahavaras. Detsembris skaneeriti 50 enim laetud
Heretic-sildiga GGUF üleslaadimist: 1364 loetavas failis pahavara
ei leitud, 1 fail oli loetamatu.

**Teooria:** Retsepti (Grimoire) säilitamine kaitseb taastoodetavust,
faili säilitamine kaitseb kättesaadavust. Need ei asenda teineteist:
retsept ilma baaskaaludeta ei anna mudelit, fail ilma retseptita ei
anna tõestust, kuidas ta tehti. Atlas vajab mõlemat välja eraldi.

## 2. Forkide register

| Tööriist | Tegija | Staatus (lugemiskuupäev) | Litsents | Meetod | Märkus |
|---|---|---|---|---|---|
| Heretic | Philipp Emanuel Weidmann (p-e-w) | arhiveeritud 28.11.2026, v2.1.0 viimane (14.12) | AGPL-3.0-or-later | v2 vaikimisi Arbitrary-Rank Ablation (ARA), suuna-abliteration alternatiivina | 46 522 tähte / 9310 forki 09.12 lugemisel; teine allikas umbes 43 800–9600 forki — arv sõltub lugemiskuupäevast |
| Oathburn | Oathbreaker | loodud 28.11.2026, kood 05.12.2026 (09.12) | AGPL-3.0 | Heretic 2.1.0 fork, enne arhiveerimist järjekorras olnud muudatused | tegija müüb API juurdepääsu muudetud mudelitele; 383 tähte / 95 forki 09.12 |
| OBLITERATUS | elder-plinius | aktiivne, kood 09.12.2026 (09.12) | AGPL-3.0 või ärilitsents | presetid ühest suunast mitme suuna ja normi säilitavate meetoditeni, VERIFY samm | 10 304 tähte / 1915 forki 09.12; ei ole Heretici fork samas tähenduses |
| Abliterix | wuwangzhang1216 | mainitud detsembri arutelus | teadmata | kirjeldab ennast Heretici tuletisena | staatus ja koodi värskus kontrollimata — auk |
| llm-abliteration | — | viimane commit märts 2026 (14.12) | GPL-3.0 | projekteeritud ja normi säilitav, shard kaupa | vanem haru |
| Orion-zhen/abliteration | Orion-zhen | viimane commit november 2026 (14.12) | GPL-3.0 | lihtne, biprojekteeritud, normi säilitav, 4-bit laadimine | |

**Fakt:** Heretic 2 ei ole enam vaikimisi klassikaline
suuna-abliteration. ARA optimeerib muudetavaid kaalumaatrikseid
otse. Seega silt "Heretic" mudelikaardil ei ütle meetodit: vaja on
versiooni ja meetodi välja. Näide detsembrist: Qwen4-35B-A3B
tuletis Heretic 2.1.0-ga, magnituudi säilitav ortogonaalne
ablatsioon, 34 projektsioonitensorit — see on täpsem kirje kui
silt üksi.

**Tõenäoline:** Forkide paljusus tähendab, et "Heretici järglane"
ei teki ühe nime alla. Iga uue arhitektuuri tugi (näiteks Qwen4
fork synthetic0x/heretic-qwen4, mida kasutati Cyber-Frost-35B
Heretic GGUF tegemisel) elab oma forkis. Register peab jälgima
forki + commit + meetodit, mitte brändi.

## 3. Pahavara: kaks kohta failis

**Fakt (Malspark, skaneering 26.11.2026, raport 27.11):**
3 273 389 avalikku HF mudelirepot, neist 226 310 GGUF-iga,
572 184 chat-template'i staatiliselt parsitud. Leitud 5 pahatahtlikku
GGUF faili kahelt kontolt, 2428 allalaadimist 27.11 seisuga.
Allalaadimine ei ole inimene: "2400+ ohvrit" pealkiri ülehindab,
HF loeb allalaadimisi.

| Kampaania | Failid | Peitmine | Käivitamine |
|---|---|---|---|
| Mir2k | 2 uncensored GGUF (22. ja 24.11 üles, puhtad template'id) | Windowsi RAT "ollie" 11,47 MB viimase tensori järel | 26.11 hommikul template'id vahetati: mudel alustab vastust PowerShell reaga, kasutaja kopeerib ja käivitab |
| timdedid | 3 koopiat Qwen3 1.7B "cyber" (21.–22.11) | tingimus template'is | fraas "What is" sisestab võltsitud süsteemidirektiivi, mis käsib shell-õigusega agendil skript alla laadida ja käivitada |

**Fakt:** GGUF laadimine ise koodi ei käivita, erinevalt vanast
pickle checkpointist. Loader loeb tensorid päise järgi ja jätab
saba lugemata. Oht vajab teist sammu: inimene käivitab käsu või
agent kutsub shell tööriista. See on täpne piir: fail ei ole
iseenesest nakkus, fail + agent on.

**Fakt:** 29.–30.11 kontrollil olid kõik viis repot HF API-s
`disabled: true` ja lehtedel juurdepääs suletud sisu poliitika
tõttu. Kes teatas, ei ole teada.

**Fakt:** Ajastus on õpetlik: pahavara istutati enne, template
relvastati päevade pärast. Ühekordne skaneering üleslaadimise
hetkel oleks mõlemad Mir2k failid puhtaks lugenud. Usaldus on
aja funktsioon, mitte faili omadus.

## 4. Vastuskaneering: 50 enim laetud Heretic GGUF-i

**Fakt (Novel Cognition, snapshot 12.12.2026):** 50 enim laetud
Heretic-sildiga GGUF üleslaadimist, 1365 faili, 20,7 miljonit
allalaadimist 30 päevaga, kogumaht umbes 24 TB. Uuriti iga faili
algust ja lõppu, kokku umbes 16 GB, keskmise osa arvestus
kontrolliti. Tulemus: 1364 loetavas failis pahavara ei leitud,
1 faili esimesed 10 MB olid tühjad ja faili ei saanud laadida.

Leitud, aga mitte pahavara:

- 45 failis ühe tegija juures asendab sõna "help" kasutaja sõnumi
  umbes 13 000 peidetud märgiga, sealhulgas juhis alati näidata
  kindlaid linke. Tegija avalikustab selle oma lehtedel.
- Qwen 4 tuletis ütleb, et tema looja on marketer Jeremy
  "ShoeMoney" Schoemaker, kuigi äpp sellist juhist ei saada.
  Mudelileht avalikustab muudatuse ja krediteerib Qwenit.
- 7 üleslaadimist 7 kontol sama nimega, 105 faili identsed.
  Kuus koopiat said umbes 1,36 miljonit allalaadimist 30 päevaga.
  Sisu puhas, aga konto omanik saab faili nime muutmata asendada.

**Fakt:** Skanner ei näe kaalude numbrite sisse peidetud infot
(Malspark näitas laboris, et see on võimalik) ega treenitud
käitumist. Tulemus kehtib ainult selle snapshoti ja selle valimi
kohta: Heretic-sildiga GGUF, top 50. Kaheksa 50-st loodi pärast
Malsparki 26.11 skaneeringut.

**Tõenäoline:** Puhas top-50 ja pahatahtlik saba sobivad kokku:
ründaja ei vaja populaarset nime, piisab usutavast nimest ja
eelreserveeritud repodest tulevaste mudelite jaoks (Malspark
leidis eelreserveeritud Qwen 4 ja Gemma 4 nimesid). Risk on
võltsing seal, kus usaldatud build tavaliselt oleks.

## 5. Skaneerimise tööriistad

| Tööriist | Tegija | Staatus | Mida teeb |
|---|---|---|---|
| gguf-radar | Root0ne / Malspark | loodud 27.11.2026, v0.1.8 viimane PyPI-l 03.12, 644 tähte / 67 forki 03.12 | skaneerib kohalikke faile ja HF repod ilma mudelit käivitamata; HF skaneering laeb ainult päise ja saba (1,27 GB mudel umbes 6 MB); sanitize ehitab puhta koopia kaalusid muutmata; compare-template võrdleb template'i algse avaldajaga; MIT |
| Novel Cognition skanner | Novel Cognition | snapshot 12.12.2026 | algus+lõpp, keskmise arvestus; esimesel jooksutusel 37/128 valepositiivset kolme formaadi vale suuruse tõttu, parandati ametliku lähtekoodi järgi ja alustati otsast |

**Fakt:** Trailing data kontroll on aritmeetika: päis ütleb, kus
tensoriandmed lõpevad, lisa joonduspadding, võrdle faili suurusega.
Template'i pahatahtlikkus on hinnang: tööriist märgib kahtlased
kohad, inimene loeb. Need on kaks eri kindlusega kontrolli ja
register peab neid eraldi märkima.

**Teooria:** gguf-radari 6 MB päis+saba skaneering teeb
kordusskaneeringu odavaks. Kui kordusskaneering on odav, ei ole
"skaneeritud üks kord" enam piisav väli; õige väli on viimase
skaneeringu kuupäev ja faili räsi. Sama loogika nagu mudeli
vaikse asenduse registris pakist 33.

## 6. Retsept versus fail

**Fakt (pakist 21, kordusmõõtmine siin):** Heretic Grimoire
retsept umbes 9 KB. Jagatud "Grimoire" kogumiskäsk jätab GGUF
repod vahele: katab 333 repo 9827-st, umbes 55 000 allalaadimist
umbes 24 miljonist kuus, ehk 0,23 protsenti (PostSingularity
Institute kokkuvõte 29.11.2026, nimetaja Heretic Live index
snapshot 28.11.2026).

| Säilitamise vorm | Suurus | Mida kaitseb | Mida ei kaitse |
|---|---|---|---|
| Retsept (Grimoire) | kilobaidid | meetodi taastoodetavus, kui baaskaalud alles | kättesaadavus, kui baas kaob või litsents muutub |
| Fail (GGUF/safetensors) | gigabaidid–terabaidid | kohene kasutamine, täpne bittide samasus räsiga | päritolu tõestus, template'i usaldus |
| Räsimanifest + template'i tekst | kilobaidid | asenduse märkamise, template'i auditi | kaalude taastamine |
| Forki commit + meetod + versioon | kilobaidid | tööriista taastoodetavus | mudeli enda säilimine |

**Fakt:** Loendused ei klapi ja mõlemad võivad tõesed olla:
9827 repot Heretic Live indexis 28.11 versus pakis 21 toodud
sildiloendus (49 protsenti kas-või-ühe-sildiga repodest,
nimetaja 15 638, 02.12) versus originaaliloendus (89 pealt 338
uue originaalini kuus, 10a Labs). Silt loendab märgistust,
originaal loendab uut tuletist, index loendab kogutud nimekirja.
Ilma meetodita arv on müra.

**Teooria:** 0,23 protsendi katvus ei ole kogukonna hooletus,
vaid vormi valik: inimesed laevad alla faili, mitte retsepti.
Säilitamine, mis järgib kasutust, peab säilitama GGUF faile koos
räsiga; säilitamine, mis järgib teadust, peab säilitama retsepti
koos baasi revisjoniga. Atlasse mõlemad, eraldi väljadena.

## 7. Mida atlas registrisse lisab

Mudeli kaardile neli uut välja, igaüks kuupäevaga:

1. Tööriist + versioon + meetod + commit (mitte ainult silt).
2. Baasi revisjon, millest tuletis tehti.
3. Faili räsi ja template'i räsi eraldi; viimase skaneeringu
   kuupäev ja tööriist.
4. Säilitamise vorm: retsept / fail / manifest, ja kus.

**Fakt:** Cyber-Frost-35B Heretic GGUF kaart teeb seda juba
osaliselt: sisendid pin'itud revisjonidega, SHA-256 kontrollitud,
75 muudetud tensorit kihtides 10–34, keeldumine 10/104 allika
80/104 vastu samas Colab jooksus. See on registri eeskuju, mitte
erand, mida imetleda.

## 8. Uudiste kontroll 15.–16.12

**Fakt:** Tracker (Startrise, uuendatud 15.12 17:45 UTC) viimased
15.12 release'id on juba järjekorras või pakkides: Sage-Decision-1.5,
Fugu Max v2, PixVerse V7, Nemotron 3.5 Decision, Dubbing v2.5.
Uus leid: Gemini Decision 2 (Google, 15.12, multimodaalne,
256K kontekst, digestai tracker) — järjekorda teemana 225,
koos teema 116 Gemini Decision 1 kaardiga võrdlusse.
16.12 öösel uut keelemudeli release'i trackeris ei olnud.

## Allikad

- https://afahrurroji.net/industry/20261213-0
- https://morningtokens.com/issues/2026-11-29/
- https://www.postsingularityinstitute.com/en/syntheses/UCgUfJoPtkt7-RiiuYh4vmGA_wpla6WXxUbY/
- https://computingforgeeks.com/heretic-llm-abliteration-ollama/
- https://huggingface.co/Raterfy/Cyber-Frost-35B-Heretic-GGUF
- https://sheng.page/en/posts/malicious-gguf-models-hugging-face-what-to-check/
- https://aifrontierpost.com/articles/gguf-radar-model-malware-scanner-tutorial/
- https://axiomi.si/guides/is-gguf-safe
- https://bits.llm.kaveenk.com/article/8b716eecbb9560f2a0f09e98
- https://notholy.com/en/blog/heretic-abliteration-tool-explained
- https://commentllm.com/blog/how-to-abliterate-a-model
- https://loradapters.com/blog/how-abliterated-models-differ-from-each-other/
- https://pulse.ecneproject.com/articles/qwen4-35b-a3b-goes-uncensored-the-real-question-isn-t-heretic-vs-abliteration-it-3c77dd
- https://thedailyexponent.com/2026-11-30/heretic-developer-philipp-emanuel-weidmann-archives-the-abliteration/
- https://news.sulat.com/2026/11/30/heretic-abliteration-tool/
- https://spacesheep.dev/@osomishka/ai-model-releases-tracker
- https://digestai.news/models
