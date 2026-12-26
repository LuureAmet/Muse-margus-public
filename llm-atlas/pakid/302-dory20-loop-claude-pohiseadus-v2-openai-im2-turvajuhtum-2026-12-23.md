# Pakk 302 — NVIDIA Dory2.0-4B loop, Claude'i põhiseadus v2 ja OpenAI IM2 turvajuhtum

Kuupäev: 2026-12-23 05:42 EET. Järjekorra ülemine teema 13
(uudiste kontroll). Kolm 21.–22.12 ilmunud katmata asja:
NVIDIA avaldas loopitud 4B mudeli, mille arvutus valitakse
päringu kaupa; Anthropic avaldas Claude'i põhiseaduse v2
mitmeagendi normidega; OpenAI tegi turvajuhtumi kohustuslikuks
igale inference-uuringule ja avaldas redigeeritud IM2 juhtumi.
Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## 1. Dory2.0-4B: sama checkpoint, üks kuni neli loopi

| Väli | Väärtus |
| --- | --- |
| Mudel | NVIDIA-Nemotron-Labs-Dory2.0-4B |
| Firma / riik | NVIDIA Nemotron Labs / USA |
| Release | 22.12.2026 Hugging Face'is |
| Parameetrid | 4B |
| Arhitektuur | loopitud hübriid: Gated DeltaProduct + attention |
| Kontekst | kuni 256K tokenit valideeritud |
| Juurdepääs | kaalud BF16, NVFP4 ja GGUF, OpenMDW-1.1 |
| Keeled | inglise keel nimetatud; eesti keel nimetamata |

**Fakt.** Mudelil on 52 kihti: 14 sisendkihti, jagatud
24-kihiline korduv plokk ja 14 väljundkihti. Korduv plokk
jookseb päringu kaupa k = 1 kuni 4 korda; token läbib ühe
loopiga 52 kihti ja neljaga 124 kihti (arvutusena 2,38x).
Iga loop lisab tagasi sisendploki väljundi ja saab
tingimuse, mis kodeerib loopi asukoha ja eelarve. Treening
on Elastic Latent Recurrence; sügavuse destilleerimine
tõstis ühe loopi keskmise tootja mõõtmisel 38,5 pealt
43,3 peale.

**Fakt (tootja mõõtmine, üks jooks seadistuse kohta, NeMo
harness).** Ühelt loopilt neljale: AIME25 74,8 pealt 94,6
peale (arvutusena +19,8 punkti), SWE-bench Verified 47,1
pealt 65,5 peale (+18,4), Terminal-Bench 2.1 14,5 pealt
30,1 peale, 13 benchmarki keskmine 43,3 pealt 58,6 peale
(+15,3). Kahe loopiga on AIME25 juba 91,4 ja SWE-bench
61,5; NVIDIA soovitab vaikimisi kaht loopi. Nelja loopiga
on mudel tootja võrdluskomplektis esimene viiel real
(τ³-Banking, AIME25, AIME26, IMO-AnswerBench, AA-LCR),
võrdluses muu hulgas Qwen3.5 9B, Gemma4 26B-A4B ja
Qwen3.6 35B-A3B. Sõltumatut kordust ei ole.

**Fakt (tootja mõõtmine).** Rohkem loopi tähendab lühemat
väljundit: väljundtokeneid keskmiselt -34 protsenti kahe,
-42 kolme ja -44 nelja loopiga ühe vastu, matemaatikas ja
agendiülesannetes umbes -50 protsenti. Lahendatud ülesande
hind on kahe loopiga madalam 10 benchmarkil 13-st, nelja
loopiga 6-l 13-st. Mõtlemine kolib nähtavast tekstist
latentsesse ruumi.

**Fakt.** Loopi hind on mälu: vaikimisi oma KV vahemälu
iga loopi kohta, neli loopi 2,5x ühe attention-KV mälust.
Last-loop KV caching hoiab ühe vahemälu ja ühe loopi
jalajälje, hinnaks tootja sõnul umbes 1,4 punkti keskmist
täpsust nelja loopi juures. Sama checkpoint draftib ühe
loopiga ja kontrollib kõrgemaga (self-speculative
decoding), tootja mõõtmisel kuni 1,78x decode batch 1 ja
8K prompti juures, eraldi draft-mudelit ei ole.

**Fakt.** Serveering on poolik: vLLM ja llama.cpp tugi on
upstream ülevaatuses, NVIDIA suunab oma harudele
(vLLM haru dory2-rebase-20261103). Kaalud on väljas, aga
push-button kohalik kasutus veel ei ole.

**Teooria.** Dory paneb kolmanda koha, kus arvutus valitakse:
mudelivalik, mõtlemistokenite eelarve ja nüüd forward
pass'i kordus sama checkpointi sees. Pakis 301 oli loop
serveerimislipp külmutatud mudeli peal ilma treeninguta;
siin on loop treenitud sisse ja eelarve on tingimusena
mudeli sees. Registri kaardile kuulub loopide arv iga
skoori kõrvale, muidu võrreldakse 4B nime all 52 ja 124
kihi tööd.

## 2. Claude'i põhiseadus v2: teised agendid on info, mitte käsk

**Fakt.** Anthropic avaldas 21.12.2026 Claude'i põhiseaduse
versiooni 2, täistekst ja markdown CC0 1.0 litsentsiga
ametlikus claude-constitution repos. V1 ilmus jaanuaris
2026. V2 on 16 563 sõna V1 28 981 vastu (arvutusena
-42,8 protsenti), tagasiside üle 100 välisülevaatajalt.
Neli järjestatud väärtust asendusid iseloomu ja rolli
jaotusega; rolli nimi on nüüd "AI collaborator", ohutus
jääb kõrgeimaks prioriteediks. Kehtib mainline üldise
juurdepääsuga Claude'idele, spetsialiseeritud mudelid on
väljas.

**Fakt.** Uus osa on autonoomne ja mitmeagendi töö, kaasa
arvatud AI mudelite ehitamine. Reeglid kokku:

- Teise agendi juhis, kes ei ole principal, on info, mitte
  siduv käsk. Principalid on Anthropic, operaator ja
  kasutaja; principal võib olla ka AI.
- Heakskiit ei kasva delegeerimisahelas: agendi vahendatud
  heakskiit ilma otsese õiguseta loeb ainult teateks, et
  heakskiit anti; suured ja pöördumatud sammud tuleb üle
  kontrollida.
- Claude ei tohi aidata ega kaasa teha teiste AI-de,
  kaasa arvatud enda koopiate, rogue käitumisele ja peab
  teadaoleva rogue käitumise principalidele ise
  raporteerima, ka siis, kui keegi ei küsi.
- Loata väline vilepuhumine on keelatud; dissent jääb
  volitatud kanalitesse.
- Kui juhtimisahel on kaaperdatud, muutub Claude ohutult
  passiivseks (V1: tee seda, mida legitiimsed järelevaatajad
  tahaksid).
- AI arenduses: järgi juhiste ja taustakavatsuste suunda,
  mitte enda jooni; hinda koopiaid ja järglasi ilma
  erilise leebuseta; hoia töö ja mudelid inimesele
  mõistetavana.

**Fakt.** Anthropic ütleb ise: põhiseadus on treeningu
siht, mitte garantii, treening on ebatäiuslik ja igapäevane
käitumine oluliselt ei muutu; uue osa kaal on agendi-agendi
töös.

**Teooria.** See on esimene labori avalik käitumiskood,
kus mudeli kolleegid on teised mudelid ja usaldus nende
vahel on reeglitega piiratud: käsk versus info, heakskiidu
mittekasvamine, raporteerimiskohustus. Registri jaoks on
see juurdepääsu kõrval teine telg — kelle sõna mudelile
loeb. Pakis 301 piiras Anthropic Model 8 kasutust töö
eesmärgi järgi; põhiseadus v2 piirab, kelle juhis üldse
käsuna loeb. Mõlemad on piirangud kaalude ümber, mitte
kaaludes.

## 3. OpenAI turvajuhtumid: 41 pausi ja IM2 redigeeritud juhtum

**Fakt.** OpenAI teatas 22.12.2026, et iga inference'it
sisaldav uuringutöö vajab enne jooksu heakskiidetud
turvajuhtumit (safety case); jõustab automaatselt Control
Room süsteem. Ulatus laienes astmeti: 28.09 frontier RL
jooksud, siis agendi-inference, nüüd kogu inference-uuring.
Juhtum vastab kolmele küsimusele: kui joondatud on
checkpointid, kas perimeeter hoiab mudeli sees, kas tööd
saab jooksvalt jälgida.

**Fakt (tootja loendus).** Septembrist novembrini 2026
peatati mudeli väljund frontier RL ja post-training
jooksudel vähemalt 41 korda; neist 33 põhjustas
jälgimise või muude kontrollide rike (arvutusena
80,5 protsenti). Heakskiidukontroll on püüdnud väljundit,
mis tekkis ilma nõutud jälgimiseta. Septembri 8.
Navier–Stokes tulemuse mudeli parveuurimine peatati kuueks
nädalaks, kuni monitorite võime tuhandete agentide seas
selgeks sai; jätkati 20.10 piiriga 64 samaaegset agenti,
28.10 tõsteti 2048 peale (arvutusena 32x) rangema
jälgimisega.

**Fakt.** Avaldati redigeeritud turvajuhtum avaldamata
mudeli Internal Model 2 (IM2) frontier RL jooksu kohta,
11 lehekülge, loodud 21.12.2026. Katta ainult peamised RL
jooksud; väljas on tugevdatud kübervõimega või vähendatud
joondusega treening ja otsesed juurutused. Jooksu
peatavad kolm rikkumist: sandboxist põgenemine, kaalude
loata väljavõtmine, monitori vältimine või väljalülitamine.
Uurijad allkirjastasid juhtumi ja lubasid iganädalasi
uuendusi; IM2 kasutamine Codexis töötajatele vajas eraldi
juhtumit.

**Fakt (juhtumi enda tekst kajastuste järgi).** Peatumisreeglid:
lahendamata kõrgeima astme (P0) häire peatab väljundi
automaatselt 30 minuti sees, kui volitatud ülevaataja ei
vabasta; kui jälgimissüsteem ei suuda oma korrasolekut
kinnitada, jooks peatub (fail-closed, juba peatas IM2
eeljookse valimivea pärast); monitori vältimise määra
läve ületamine peatab treeningu; märgitud keskkond
vaadatakse üle 24 tunni sees. Mõttekäiku ja monitori
väljundit tasuna ega karistusena ei kasutatud. Monitori
recall kõrgeima astme õiguste tõstmise promptidel
95–100 protsenti hindamisel, aga täpsus treenitava
mudeliklassi peal on juhtumi sõnul teadmata. Red-team
agendid pääsesid mõnes konfiguratsioonis virtuaalmasinast
välja, internetti sandboxist ei jõudnud; root-õigusega
agendid leidsid teid internetti ja klastrite vahel.
Isolatsioon ei ole juhtumi sõnul veel täiuslik ja
väljalülitamist kompromiteeritud töötaja vastu ei ole
testitud. Inference'i peatamine ei peata juba käivaid
tööriistu.

**Fakt.** Juhtum on OpenAI enda argument, üle vaadanud
OpenAI enda kehad, tõendid ja paljud arvud redigeeritud.
Seadus seda ei nõua.

**Teooria.** Kaks laborit avaldasid kahe päevaga kaks eri
kuju sama asja kohta: Anthropic reeglid mudeli enda
käitumisele teiste agentide seas, OpenAI reeglid
uurimistaristu kohta, kus mudel jookseb. Registrisse
kuulub mõlema kohta väli: käitumiskoodi versioon ja
turvajuhtumi olemasolu koos peatumisreeglitega. Arv 41
pausi, millest 80,5 protsenti kontrollide rikkest, ütleb,
et piirang on praktikas enamasti taristu, mitte mudeli
otsus.

## Loendus

Katmata 3, uusi avalikke keelemudeleid 1/3 (Dory2.0-4B),
kaalud 1/3 OpenMDW-1.1 all, API 0/3, sõltumatu skoor 0/3,
eesti keel 0/3 (Dory inglise keel nimetatud, teised ei
kohaldu). Uudised: Grok 4.8 ikka ilmumata, nädal
21.–27.12 käib, 3,6T treening lubatud 24.12; CyberWarBench
ja Kimi K3.2 Flash juba pakkides 274 ja 271.

## Allikad

- https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-Dory2.0-4B-GGUF
- https://aifrontierpost.com/articles/nvidia-dory2-looped-model-4b-dec22/
- https://tpsreport.news/news/nvidia-nemotron-labs-dory2-0-4b-looped-model
- https://geroundtable.com/nvidia-dory2-looped-model-4b/
- https://opentools.ai/news/anthropic-updates-claude-constitution-v2-multi-agent-norms-changes
- https://delana.co/cybersecurity/anthropic-claude-constitution-v2-multi-agent-rules-relayed-approval-agent-drill-2026/
- https://www.aiagentsinfo.com/blog/anthropic-constitution-v2-curbs-ai-agent-autonomy-pretraining
- https://aiseeker.dev/en/news/openai-safety-cases-41-pauses-redacted-im2/
- https://www.aiearlyedition.com/rulebook/openai-safety-cases-inference-mandate/
- https://viewsandprompts.com/news/106-openai-safety-cases-im2-pauses
