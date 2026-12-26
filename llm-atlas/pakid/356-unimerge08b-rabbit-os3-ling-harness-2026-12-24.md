# Pakk 356 — Uni-Merge 0.8B ja v1.1 tööriist, Rabbit OS3, Ling-Harness

Kuupäev: 2026-12-24 22:12 EET. Järjekorra teema 13 (uudiste kontroll).
Kõik arvud tootja/autorite mõõtmisel, kui ei ole märgitud teisiti.
Eesti keel: 0/3 nimetamata.

## 1. Uni-Merge-Qwen3.5-0.8B-General-10in1 ja Uni-merge v1.1 (inclusionAI, 22.–24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Uni-Merge-Qwen3.5-0.8B-General-10in1; tööriist Uni-merge v1.1 |
| Firma/labor, riik | inclusionAI (Ant Group), Hiina |
| Release | 0.8B checkpoint 24.12.2026; repo loodud 22.12, v1.1 teade 22.–23.12 |
| Tüüp | merge-checkpoint (5 LLM + 5 MLLM spetsialisti ühes), treeninguta |
| Arhitektuur | Qwen3.5-0.8B baas, CalibFlow (lambda_gen = 1,0, 2-pass smooth-tanh IRLS) |
| Parameetrid | umbes 0,9B dense, fail 1,75 GB bf16 |
| Kontekst | serveerimisnäites max-model-len 20480 |
| Juurdepääs/litsents | kaalud Apache 2.0, kõik 10 spetsialisti Apache 2.0; tööriist Apache 2.0 |
| Äpid | transformers ja vLLM serveerimine |
| Päritolu | 10 sama baasi spetsialisti, arXiv 2612.38977 (CalibFlow) |
| Staatus | elus |
| Silt | Fakt (kaardi arvud), sõltumatu kordus puudub |

**Fakt:** baasi vastu tootja kaardil GSM8K 0,0 pealt 46,1 peale,
MMLU 3,9 pealt 37,5 peale, ARC-Challenge 43,4 pealt 72,3 peale,
Jev-Decisions 35,0 pealt 60,0 peale, GPQA-Diamond 0,0 pealt 20,2
peale, MMBench-EN 62,7 pealt 81,5 peale ja MMMU 22,3 pealt 38,7
peale. Common-8 säilimine 123,87 protsenti (46,36 pealt 54,61
peale, arvutusena +8,25 punkti ehk +17,8 protsenti baasi suhtes).
Baas on siin treenimata eeltreeningu checkpoint, seega suur osa
kasust on spetsialistide juhisoskuse tagasitoomine, mitte uus
võimekus baasi enda treeningust; võrdlus parima üksiku
spetsialistiga on kaardi ohverridade lugemiseks vajalik.

**Fakt:** Uni-merge v1.1 on treeninguta merge'i tööriist: 17
meetodit (oma CADS-Flow ja CalibFlow, lisaks ModuleFit, WUDI,
RegMean++, OptMerge, Expert Merging++ jt), 9 domeeni vastuseta
kalibreerimispaki ehitaja, Auto-Merge CLI planeerija
litsentsiauditiga ja kaasaskantav Agent Skill. Projekti leht loeb
327 avalikku spetsialisti 15 ülesandedomeenis (loendusmeetod:
HF metaandmete hetktõmmis). Checkpointide perekond 2B/4B/9B
Domain-Mix 16-in-1 ja General-10in1 oli pakis 349 juba osaliselt
kaetud (9B DomainMix); uus on 0.8B aste ja tööriista v1.1 kiht.

**Fakt:** litsentsiahel on tööriista sees nähtav: 4B checkpointid
kannavad license: other, sest ülemine OCRia-1 on Modified
OpenRAIL-M piiriga (mitteuurimuslik äriline kasutus üle 2M USD
käibe/rahastuse korral piiratud, konkureerivad teenused keelatud,
piirang pärib tuletistele), ja AfriqueQwen3.5 on CC-BY-4.0.
0.8B rida on puhas Apache 2.0, sest kõik 10 vanemat on Apache 2.0.
See on paki 73 litsentsipesemise vastand: ahel on kaardil lahti
kirjutatud enne allalaadimist.

**Teooria:** merge muutub tootest taristuks: planeerija valib
spetsialistid, auditeerib litsentsid ja ehitab kalibreerimisandmed
vastusteta. Registrisse kuulub merge'i kõrvale planeerija väli:
kes valis vanemad, millise litsentsikontrolliga ja millise
kalibreerimiskomplektiga. Eesti keel nimetamata; eesti
spetsialisti samal baasil ei ole, seega eesti merge katse vajab
esmalt eesti fine-tune'i samale baasile.

Allikad:
- https://sota.borgcloud.ai/p/inclusionAI/Uni-Merge-Qwen3.5-0.8B-General-10in1
- https://aitopnews.wiki/items/rggmbz3c78qrrlwd56eeahjgx
- https://www.inclusion-ai.org/Uni-merge/
- https://arxiv.org/abs/2612.38977v1

## 2. Rabbit OS3 R1 peal (Rabbit, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | OS3 (agentic operating system), seade R1 |
| Firma/labor, riik | Rabbit, USA; juht Jesse Lyu |
| Release | OS3 macOS/Windows/Linux septembris 2026, R1 peal 24.12.2026 |
| Tüüp | agentide käituskeskkond, mitte uus mudel |
| Mudel | oma hostitud mudelid alates 20 USD/kuu, või oma API võti, või kohalik mudel; mudelite nimed teates nimetamata |
| Juurdepääs | kuni 20 seadet konto kohta; R1 199 USD, uusi ei toodeta, laoseis piiratud |
| Äpid | agent igal ühendatud arvutil failide ja äppide ligipääsuga, R1 häälepult, vibe-coding äpid/mängud R1 peale |
| Staatus | elus, mobiiliäpp tööversioonis teadlikult väljalaskmata |
| Silt | Fakt (teade ja kajastus), akuväide tootja oma |

**Fakt:** R1 roll pöördub: 2024 iseseisev assistent (The Verge
3/10) muutub häälepuldiks agentidele, mis jooksevad kuni 20
ühendatud arvutil ja pääsevad ligi iga masina failidele ja
äppidele. Rabbiti enda FAQ järgi on R1 valikuline: OS3 jookseb
brauseris ja töölauaäpis ka ilma selleta. Ooterežiimi aku väide
30–40 tundi käivituse umbes 6 tunni vastu, arvutusena 5,0–6,7
korda, sõltumatult mõõtmata. Uusi R1 ühikuid ei toodeta;
riistvaratiim on liikunud 40 protsendi klaviatuuriga cyberdecki
peale. Mobiiliäpp on olemas tööversioonina, aga väljalaskmine on
teadlikult peatatud, sest äpikasutaja ootaks pilveagenti ega
ühendaks arvuteid.

**Fakt:** privaatsusväite piir on teates endas näha: agent ja
faililigipääs on kohalikud, mudel jookseb tavaliselt pilves
(Rabbiti hostitud, oma API võti või kohalik mudel valikuna).
Seega liigub piir mudeli asukohalt tööriistade asukohale.
Eesti keel nimetamata.

**Teooria:** see on paki 353 ligipääsu laienemise teine vorm:
seal laienes ligipääs töö keskel repo kaupa, siin konto kaupa
kuni 20 masinani ühe häälekäsuga. Registrisse kuulub agendi
ligipääsu ulatus masinate arvuna ja mudeli asukoht eraldi
väljana; "kohalik agent" ei tähenda kohalikku mudelit.

Allikad:
- https://huelv.com/newsroom/116967-rabbit-r1-gets-a-rebirth-with-os3-software-overhaul
- https://supercrzy.com/news/rabbit-s-r1-stops-assisting-it-now-commands-20-machines
- https://timesofinnovation.com/articles/os3-turns-the-199-rabbit-r1-into-a-remote-for-agents-on-20-machines

## 3. Ling-Harness (inclusionAI, 24.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | Ling-Harness, käsk lingcode |
| Firma/labor, riik | inclusionAI (Ant Group), Hiina |
| Release | 24.12.2026 GitHubis, MIT |
| Tüüp | terminali koodiagent tundide pikkustele töödele, mitte mudel |
| Päritolu | pi (Mario Zechner) tuletis, seotus ja heakskiit eitatud |
| Juurdepääs | 4 režiimi: interaktiivne terminal, headless, RPC server, SDK; eelkompileeritud macOS/Linux/Windows x64 ja arm64, arvutusena 6 arhiivi, runtime kaasas, SHA256SUMS |
| Piir | sisseehitatud õigustesüsteemi ei ole: jookseb käivitaja õigustega, soovitus konteiner/sandbox |
| Silt | Fakt (repo ja kajastus), benchmark puudub |

**Fakt:** siht on töö, mis ei mahu ühte kontekstiaknasse: tunnid,
kümned failid, palju tööriistakõnesid, mitu konteksti tihendamist.
Distsipliin on deterministlikus harness-koodis, mitte promptis:
ülesande tekst ankurdatakse, kokkuvõtetes säilitatakse sõnasõnalised
lõigud, tööriista väljundist hoitakse mõlemad otsad, tihenduslävi
seotakse väljundeelarvega, katkine tööriistakõne raam ehitatakse
enne kordust uuesti, paralleelsed alamagendid raporteerivad
sessiooni kaudu. Shelli käskude vaike-timeout 600 sekundit.
Õigustesüsteemi ei ole: failid, protsessid, võrk ja mandaadid
käivitaja õigustega. Repo oli kajastuse ajal 17 commitiga.
Eesti keel nimetamata, mudelivalik ja benchmark teates puuduvad.

**Teooria:** kolm tänast rida panevad kontrolli eri kohta:
Uni-merge planeerijasse enne merge'i, Rabbit konto masinate
võrku, Ling-Harness tihendamise ja taastamise koodi ilma
õigusteväravata. Harness muutub omaette release'i üksuseks
mudeli kõrval; registrisse kuuluvad harness, õigustevärav
(olemas/puudub) ja tihendamise säilitusreegel eraldi väljadena.

Allikad:
- https://diffvibe.com/articles/ant-group-open-sources-ling-harness-for-hours-long-coding-jobs
- https://blocknewsasia.com/article/6fd99b5f7d1d816f762937d7-ant-groups-inclusionai-open-sources-ling-harness-a-terminal-coding
- https://www.helloaihub.tech/news/ant-group-ling-harness-terminal-coding-agent-mit

## Loendus

Katmata 3, uut baasmudelit 0/3, kaalud väljas 1/3 (Uni-Merge
0.8B), litsents nimetatud 2/3 (Apache 2.0, MIT; Rabbiti mudelite
litsents nimetamata), sõltumatu skoor 0/3, eesti keel 0/3.
Uudised: Grok 4.8 ikka ilmumata, 3,6T treening kinnituseta.
Järjekorda 1157–1159.
