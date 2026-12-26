# Pakk 396 — FITQ 2.0, t3os ja Skyfall: kus mudel jookseb

Kuupäev: 2026-12-26 04:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Kimi K3.2 Flash, Agent-Venus ja
Neutrino-2 on juba kaetud (pakid 379, 385, 315/340, 334), Grok 4.8
ikka ilmumata, beeta lubatud pärast jõule. Kolm katmata 24.–25.12
teemat ei ole uued baasmudelid, vaid kolm eri vastust küsimusele,
kus mudel füüsiliselt jookseb: kaaluformaat, terve masin ja
seadme enda protsessor.

## 1. FITQ 2.0: kaaluformaat, mis sihib INT8 maatriksiüksusi

| Väli | Väärtus |
|---|---|
| Nimi | FITQ 2.0.0 (Morrowmake, release 24.12.2026 23:49) |
| Riik | kokkuvõttes nimetamata |
| Tüüp | avatud kaaluformaat ja kvantiseerija, mitte mudel |
| Arhitektuur | sharded safetensors konteiner, 15 koodi redel fq0p5–fq6 ehk 0,50–6,00 bitti kaalu kohta pluss 8-bit; täisarvuline LUT-vaba dekodeerimine otse INT8 peale, 0,31–2,95 operatsiooni kaalu kohta tegija väitel; FP32 reaskaalad, block-128 dünaamilised INT8 aktivatsioonid |
| Juurdepääs | formaadi spetsifikatsioon CC BY 4.0, kvantiseerija Apache 2.0; vastavuskomplekt C99 referentsdekodri ja 19 vektoriga; 30 sisseehitatud mudeliprofiili |
| Silt | Fakt (tegija release; kiiruse ja ühilduvuse väited mõõtmata) |

**Fakt:** bittide vahemik tähendab arvutusena 2,7–32 korda
väiksemat kaalumahtu BF16 16 biti vastu, aga dekodeerimise hind
ei ole ühtlane: operatsioonide vahemik 0,31–2,95 kaalu kohta on
arvutusena 9,5 korda lai, seega madalaima bitimäära fail ei pruugi
olla kiireim. Kvantiseerijal on kaks ebatavalist kihti:
personaliseerimine (`--personalize`) kalibreerib kasutaja enda
agentide sessioonide peal Reserve Floor kaitsega üldvõimekusele ja
+0 B healing parandab reaskaalasid ilma ühtki baiti lisamata,
bititäpse tagasivõtmisega. Esimesed paketid on juba väljas:
Hy4-flash FITQ2 4bpw on 207,83 GB, millest 126,72 GB ehk
arvutusena 61,0 protsenti on muutmata Engram tabelid, ja
GLM-5.3-Flash FITQ2 pakett on 153,78 GiB 4,11 biti kaalu kohta
kohta. Mõlemad jooksevad ainult CuteAFD dev harus; Transformers ja
vLLM neid ei lae ning kiirust ei ole mõõdetud.

**Tõenäoline:** see on pakkide 14, 43 ja 179 jätk. GGUF võitis
formaadina, mitte ainult kvantiseerimisena; FITQ panustab sellele,
et INT8 maatriksiüksused on igas GPU-s ja Apple Siliconis olemas,
aga GGUF K-quantid ei kasuta neid otse. Eesti keele jaoks on
oluline personaliseerimise kalibreerimine: eesti sessioonide peal
kalibreeritud kvant on sama idee mis paki 43 eesti imatrix, aga
formaadi sisse ehitatud. Eesti keel nimetamata.

## 2. t3os: terve masin agendile, piir ümber arvuti

| Väli | Väärtus |
|---|---|
| Nimi | t3os alpha 0.0.5 (Theo / pingdotgg, repo 21.12.2026, teade 25.12) |
| Riik | nimetamata |
| Tüüp | agendile pühendatud operatsioonisüsteemi seadistus, mitte mudel |
| Arhitektuur | Ubuntu 26.04 Server varu Intel/AMD PC peal, ilma töölauata; GUI vajadusel eraldi X11/VNC virtuaalekraan iga lõime kohta; paroolita sudo, uni väljas, krashi järel taaskäivitus; paigaldus agendi tehtud USB kaudu kasutaja enda authi, SSH võtmete ja Tailscale'iga |
| Juurdepääs | MIT, varajane alpha; miinimum 8 GB RAM ja 128 GB ketas; NVIDIA draiver vaikekerneli peal puudub |
| Silt | Fakt (tegija repo ja hoiatused; jõudlusarvud tegija enda mõõtmine) |

**Fakt:** tegija väidab umbes 70 protsenti vähem masinast
põhjustatud agendivigu oma Macide vastu, kuni 2 korda kiiremaid
UI ülesandeid ja kuni 3 korda rohkem paralleelseid agente
sarnase riistvara peal; sõltumatut mõõtmist ei ole. Aus osa on
samuti kirjas: täispaigalduse test läbib virtuaalmasinates,
versioonil 0.0.5 ei ole ühtki päris PC paigalduse kirjet, ARM ei
tööta ja tegija hoiatab ise, et see ei ole veel ohutu ja seda ei
peaks kasutama. Turvapiir ei ole sandbox, vaid terve masin:
ketas krüpteerimata, sudo paroolita, isiklikke kontosid sellele
masinale ei panda. Repo kogus kontrolli hetkel 588 tähte ja 39
forki.

**Tõenäoline:** see on pakkide 349, 377 ja 392 vastaspool.
ATLAS-Scope ja policy lease'id piiravad agenti tööriista kaupa;
t3os eemaldab piirangud ja paneb piiri masina ümber. Mõlemad
eeldavad sama asja: agendi vead on osalt keskkonna, mitte mudeli
vead. Eesti keel nimetamata; Bash valiti tegija sõnul sellepärast,
et mudelid oskavad seda kõige paremini, mis on mõõdetav väide
keele kohta ilma ühegi keeleta.

## 3. Skyfall: väike mudel seadme enda protsessoril

| Väli | Väärtus |
|---|---|
| Nimi | Skyfall v0.3.3 alpha (Kamil Pyć, repo 19.12.2026, esimene release 21.12, viimane 24.12) |
| Riik | nimetamata |
| Tüüp | kohalik macOS arvutikasutusagent, mitte uus baasmudel |
| Arhitektuur | Swift 6 menüüriba äpp; loeb akent Accessibility puu kaudu, ekraanipilt ainult siis, kui puu kontrolli ei näita; peenhäälestatud Gemma 4 E2B umbes 3,2 GB LiteRT-LM ja Apple Core AI kaudu Neural Engine peal, 4k kontekst; hääl Parakeet TDT umbes 500 MB või Apple SpeechAnalyzer; MCP server alates 23.12 |
| Juurdepääs | MIT äpp, mudel Gemma tingimustel; Apple silicon ja macOS 27 või uuem; pilveinferentsi ei ole ja mitte-loopback otsad keelatakse |
| Silt | Fakt (tegija mõõtmine; pilvevõrdlus eri masinal simuleeritud äpiga) |

**Fakt:** kiirus tuleb mudeli vahelejätmisest. Reeglipõhised
Search, Find ja Scroll võtavad alla 1 ms pilve 1170–1194 ms
vastu tegija mõõtmisel; häälelt tegevuseni mediaan on 336 ms
30 eelvaate jooksu peal M4 Pro peal ja ekraaniklõps 1154 ms
pilve 1660 ms vastu, arvutusena 30,5 protsenti kiirem. Aga
kirjalik vastus on aeglasem: 2,0 s täisvastus pilve 1,2 s esimese
teksti vastu. Mälu on kuulamisel 1,1–1,2 GB ja aktiivsel jooksul
3,0–4,5 GB; kettale läheb arvutusena umbes 3,7 GB koos
häälemudeliga. Vaikimisi režiim on eelvaade: äpp näitab tegevust
enne klõpsamist. Alpha jookseb LiteRT-LM ööehituste peal.

**Tõenäoline:** see on pakkide 44, 140 ja 390 jätk ja t3os
peegelpilt. t3os annab agendile terve masina ja eemaldab
kinnitused; Skyfall jätab masina inimesele, paneb mudeli
seadmesse ja näitab iga sammu ette. Mõlemad väidavad, et pudelikael
ei ole mudeli suurus, vaid keskkonna kuju: Accessibility puu on
ekraanipildist odavam sisend ja reegel on mudelist odavam otsus.
Eesti keel nimetamata; Parakeet häälekihi eesti kate on paki 63
protokolli küsimus.

## Kokkuvõte

| Süsteem | Tegija | Riik | Aasta | Parameetrid/suurus | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| FITQ 2.0 | Morrowmake | nimetamata | 2026 | 0,50–6,00 bpw + 8-bit, 30 profiili | spets CC BY 4.0, tööriist Apache 2.0 | kohalik kvantiseerimine INT8 üksustele |
| t3os 0.0.5 | Theo / pingdotgg | nimetamata | 2026 | Ubuntu 26.04, 8 GB/128 GB miinimum | MIT alpha | varu PC agentide masinaks |
| Skyfall v0.3.3 | Kamil Pyć | nimetamata | 2026 | Gemma 4 E2B umbes 3,2 GB + hääl 500 MB | MIT äpp, macOS 27+ Apple silicon | kohalik arvutikasutus eelvaatega |

**Teooria:** detsembri lõpu küsimus ei ole ainult, milline mudel,
vaid kus ta jookseb ja kes piiri hoiab. Kolm vastust ühel nädalal:
formaat, mis teeb kaalud iga kiibi INT8 üksustele söödavaks;
masin, mis antakse agendile tervikuna koos hoiatusega; ja väike
mudel inimese enda seadmes, mis näitab sammu enne tegemist.
Register vajab iga mudeli kõrvale jooksmiskoha, piiri liigi
(tööriist, masin, eelvaade) ja selle, kas kiiruse väide on mõõdetud
sama masina peal. Loendus: katmata 3, uut baasmudelit 0/3, avatud
kood 3/3, sõltumatu skoor 0/3, eesti keel 0/3, järjekorda
1277-1279. Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- FITQ 2.0.0 release: https://github.com/Morrowmake/fitq/releases/tag/v2.0.0
- FITQ repo: https://github.com/Morrowmake/fitq
- Hy4-flash FITQ2 pakett: https://huggingface.co/wrldsuksgo2mars/Hy4-flash-FITQ2-4bpw
- GLM-5.3-Flash FITQ2 pakett: https://huggingface.co/wrldsuksgo2mars/GLM-5.3-Flash-FITQ2-4bpw-auto
- t3os ülevaade: https://gogashare.com/en/news/t3os-agent-dedicated-pc-alpha-20261226/
- t3os süvaülevaade: https://flaviocopes.com/t3os/
- Skyfall repo: https://github.com/PycKamil/skyfall
- Skyfall ülevaade: https://flaviocopes.com/skyfall/
- Jõulupäeva release'ide ülevaade: https://www.bam.dog/issues/2026-12-25
