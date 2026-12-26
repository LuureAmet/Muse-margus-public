# Pakk 364 — Letta FrontierMemory v1.2, Naive-RAG kriitika ja Picsart Firegoat 1.0

Kuupäev: 2026-12-25 04:12 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 23.–24.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Skoorid mõõtja järgi märgitud.

Ühine joon: **väärtus kolib kaaludest selle juurde, kes kirjutab
märkmed, milline tekst jõuab kontrollijani ja kelle oma on mudel
renditud mudeli asemel.**

## 1. Letta FrontierMemory v1.2: märkmete autor otsustab, lahendaja sama

| Väli | Sisu |
|---|---|
| Nimi | FrontierMemory v1.2 (mõõdupuu, uus mudel ei ole) |
| Firma/labor | Letta (agentmälu tööriistade tegija) |
| Riik | USA |
| Release | v1 oktoober 2026, v1.2 uuendus 23.12.2026 |
| Tüüp | 15 koodi- ja teadmistöö ülesannet, igaüks 3 korda, 800 varasema agendisessiooni transkriptid koos pass/fail märgetega |
| Lahendaja | Kimi K3.1 Pro (Moonshot, avatud kaalud), reasoning effort low ametlikus järjestuses |
| Märkmete kirjutajad | 28 mudelit, igaüks kuni 6 tundi Letta Dream protsessis, internetita |
| Juurdepääs | edetabel avalik, Fireworks Specialized Intelligence Index peegeldab |
| Silt | Fakt (Letta enda mõõdupuu, The New Stack kajastus 24.12) |

**Fakt:** lahendaja ei muutunud, muutus ainult märkmete autor.
Kimi üksi läbis 3/45 katset (6,7 protsenti) ja sama arv jäi ka
siis, kui talle anti 800 sessiooni toored transkriptid. Kui Kimi
kirjutas märkmed ise, langes tulemus 2/45 peale (4,4 protsenti),
ehk halvem kui mälu puudumine. Claude Opus 5.6 märkmetega läbis
Kimi 35/45 (77,8 protsenti), Gemini 4 Neon märkmetega 26/45
(57,8 protsenti). Arvutusena on Opuse märkmete kasu 35/3 = 11,7
korda läbitud katseid ja +71,1 protsendipunkti; oma märkmed
maksavad -2,2 punkti mälu puudumise vastu.

**Fakt:** raha läheb märkmete, mitte lahendamise peale. Letta
hinnang: märkmete genereerimine keskmiselt 249,25 USD jooksu
kohta Opus 5.6-ga ja 28,70 USD Gemini 4 Neoniga; Kimi enda töö
umbes 0,50 USD ülesande kohta mõlemal juhul. Arvutusena maksab
Opuse iga lisaläbimine Gemini vastu (249,25 - 28,70) / (35 - 26)
= 24,5 USD, ja märkmete hind on umbes 500 korda lahendaja
ülesandehind. Edetabelis on Opus 5.6 esimene 77,8 protsendiga,
Fable 5.2 teine 75,6, Opus 5.5 viies 53,3 ja Kimi ise
kirjutajana viimane, 28. kohal 4,4 protsendiga.

**Fakt (piirangud):** mõõdupuu on Letta enda oma, firma müüb
agentmälu; ülesandeid on 15 ja igaüks kolm katset, seega üks
katse on 2,2 punkti. Lahendaja effort on low, mis teeb skoori
tahtlikult märkmete kvaliteedist sõltuvaks. Sõltumatut kordust
ei ole. Ülesanded on kohandatud DeepSWE, BigCodeBench,
AutomationBench, APEX-Agents, EnterpriseOps-Gym ja SkillsBench
komplektidest nii, et igaüks vajab midagi, mida näitavad ainult
varasemad jooksud: ütlemata leping, kasutaja eelistus või koha
asukoht keskkonnas.

**Teooria:** mälu kvaliteet on kirjutaja amet, mitte salvestuse
suurus: toores ajalugu ei andnud midagi, oma kokkuvõte kahjustas,
võõras tugev kirjutaja andis peaaegu kogu tulemuse. See on sama
suund mis pakkides 350–351 (MemoraX kirjutaja, AdaMem valija) ja
paki 363 harness'i kasu: kaal jääb, kiht kaalu ümber otsustab.
Register vajab märkmete autori, kirjutamise hinna ja lahendaja
efforti välju iga agentiskoori kõrvale. Eesti keel nimetamata:
eesti sessioonide märkmete katse puudub, järjekorda 1181.

Allikad: https://gazewire.com/technology-innovation/ai-and-automation/letta-benchmark-claude-written-memory-lifts-kimi-k3-1-pro-to-77-8-pass-rate ;
https://fireworks.ai/specialized-intelligence-index/benchmarks/rsi/frontiermemory ;
https://diffvibe.com/articles/claude-written-memories-lift-kimi-agent-s-pass-rate-11x-on-frontiermemory

## 2. Naive-RAG kriitika: baasjoone võit ei ole struktuuri kohtuotsus

| Väli | Sisu |
|---|---|
| Nimi | "A Baseline Win Is Not a Verdict on Structure" (analüüs, uus mudel ei ole) |
| Autor | Pranay Mahendrakar, Bengaluru, India |
| Release | 24.12.2026, CC BY 4.0, DOI 10.5281/zenodo.25584174 |
| Tüüp | avaldatud tulemuste süntees: 26 tulemust ühes tabelis |
| Silt | Fakt (autori analüüs avaldatud arvude peal) |

**Fakt:** 2026. aasta uuringu lihtne baasjoon, tihe otsing ja
cross-encoder ümberjärjestamine toore ajaloo 256-tokeniste
akende peal, oli võrreldud mälusüsteemide seas esimene kuues
seitsmest benchmarki ja lugeja seadistusest, vahe 0,13 kuni 5,53
punkti, ja neelas pika ajaloo minutite, mitte tundidega. Kriitika
eristab kaks väidet: kindel on see, et varasemate mälupaberite
võidetud RAG baasjooned olid nõrgad, sest avaldatud "RAG" skoorid
ühel benchmarkil ühe lugejaga ulatuvad 30,2 pealt 85,8 peale
kohtunikupunkti, arvutusena 55,6 punkti ulatus tükelduse,
sügavuse, ümberjärjestamise, kohtuniku ja prompti järgi.

**Fakt:** nõrgem väide on "struktuuri pole vaja". LoCoMo ja
LongMemEval vahed on väiksemad kui üks standardviga ja kaks
kolmest on mõõdetud teistest harness'idest imporditud skooride
vastu. LongMemEval 0,13 punkti üldedu on autori arvutuses 17
küsimuse edu ühesessiooni meenutuses, millest on maha arvatud
16 küsimuse puudujääk teadmiste uuendamise, ajaliste ja
mitmesessiooni küsimustes. Arenevate faktide benchmarkil ja
kaudsete eelistuste lisabenchmarkil kordub sama muster, viimasel
on baasjoon kolmas. Kaskaadküsimustes jäävad kõik
otsingusüsteemid alla 10 protsendi, täiskontekst saab tugeva
lugejaga 48 ja GPT-4o-miniga 3,7 protsenti.

**Teooria:** struktuuril on kolm eri ametit, mida üks skoor
segab: indeksina, tõendi asendajana ja hooldatava olekuna.
Baasjoon võidab seal, kus struktuur asendab tõendit ja kaotab
info; kaotab seal, kus vaja on kehtivust ja mitme sessiooni
sidumist, mis on täpselt paki 359 versiooniahela ja paki 362
konfliktiotsustaja töö. Register vajab iga mäluskoori kõrvale
baasjoone tükelduse, sügavuse, ümberjärjestaja ja kohtuniku
välju, muidu võrreldakse harness'i, mitte mälu. Eesti keel
nimetamata, järjekorda 1182.

Allikad: https://research.pranaymahendrakar.com/p/a-baseline-win-is-not-a-verdict-on-structure

## 3. Picsart Firegoat 1.0: renditud mudelite kõrvale oma mudel

| Väli | Sisu |
|---|---|
| Nimi | Firegoat 1.0 ja Firegoat 1.0 Turbo |
| Firma/labor | Picsart |
| Riik | USA / Armeenia juured |
| Release | 23.12.2026 |
| Tüüp | videomudel: 5–15 s klipp, heli samas läbimises, 480p–1080p, kuni 15 viidet (9 pilti, 3 videot, 3 heli) |
| Parameetrid | avaldamata; arhitektuur, treeningandmed ja baas avaldamata |
| Juurdepääs | ainult Picsarti sees ja API Platform kaudu, kaale ei ole |
| Äpid | AI Playground, AI Video Generator, AI Video Editor, Flow, Canvas, Agents |
| Silt | Fakt (tootja blogi ja hinnakiri; kvaliteet sõltumatult mõõtmata) |

**Fakt:** kaks versiooni jagavad sisendeid ja piire, vahe on
renderdusastmete arv: 1.0 võtab rohkem astmeid detaili ja puhta
liikumise jaoks, Turbo vähem kiiruse jaoks. Krediidihind
sekundi kohta: 1.0 on 1 / 2 / 4 krediiti 480p / 768p / 1080p
juures, Turbo 1 / 1 / 2. API hind tekstist või pildist: 1.0 on
0,025 USD/s 480p, 0,099 USD/s 1080p ja 0,12 USD/s 2K juures;
Turbo 0,01 / 0,038 / 0,06 USD/s. Arvutusena on 15 s 1080p klipp
API kaudu 1,485 USD versioonil 1.0 ja 0,57 USD Turbol, suhe 2,6
korda, kuigi krediiditabelis on suhe samal resolutsioonil 2
korda. Picsarti enda võrdlustabelis on kõrval PixVerse V7 2–8,
Veo 3.1 Fast 3–9, Seedance 2.6 Flash 4–7, Kling 4.0 5–21
krediiti sekundis, seega müüakse Firegoati ühikuhinnaga, mitte
resolutsiooni ega klipi pikkusega.

**Fakt:** käivitamispakkumine ei ütle kahes kohas sama asja.
Blogi ütleb, et uued Pro ja Ultra veebitellijad ja sobivad
uuendajad saavad 30 päeva piiramata Firegoati; pühadetingimused
kirjeldavad krediidivaba akent olemasolevatele tasulistele
telljatele 23.–28.12. Pro on 15 USD kuus või 7,35 USD kuus
aastamaksega. Sõltumatut benchmarki, mudelikaarti ega kaale ei
ole avaldatud; kvaliteeti näitavad ainult tootja näidised.

**Teooria:** aastaid teiste videomudeleid rentinud platvorm
paneb oma mudeli renditud mudelite kõrvale sama leti peale ja
võidab hinnaga, sest oma mudeli marginaal jääb majja. See on
paki 363 Nvidia koalitsiooni peegelpilt väiksemas mõõdus: baasi
omanik teenib, rentnik maksab. Register vajab oma versus
renditud mudeli, krediidi dollarihinna ja pakkumise tingimuste
allika välju. Eesti keel nimetamata: eesti käsu ja eesti kõnega
klipi katse puudub, järjekorda 1183.

Allikad: https://picsart.com/blog/introducing-firegoat-ai-video-model/ ;
https://aicoreupdates.com/article/firegoat-1-0-vs-turbo-credits-api-price-offer-catch ;
https://www.jiazhuangai.com/articles/picsart-firegoat-15s-video-model-credit-2026-en

## Loendus ja uudiste kontroll

Loendusmeetod: kolm katmata rida 23.–24.12 uudistest, iga rida
üks release või analüüs. Uut baasmudelit 1/3 (Firegoat 1.0,
kaalud kinni), mõõdupuu või analüüs 2/3, kaalud väljas 0/3,
sõltumatu skoor 0/3 (FrontierMemory on Letta enda mõõdupuu,
Naive-RAG kriitika sünteesib teiste arve, Firegoat kvaliteet
mõõtmata), eesti keel 0/3. Järjekorda 1181–1183.

Uudiste kontroll 25.12 04:12 EET: Grok 4.8 ikka ilmumata,
beeta pärast jõule kuupäevata (pakk 362). Hy4.1 flash kaalud ja
GLM-5.4 kaalud on juba pakkides 336 ja 317, uuesti ei loeta.
