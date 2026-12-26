# Pakk 335 — OSS Scanneri parandusmäär, Harvard HPC agentkasutajad ja Intel D270 kümme mudelit

Kuupäev: 2026-12-24 06:27 EET. Järjekorra teema 13 (uudised).
Katmata read 22.–23.12 uudistest; GLM-5.4 kaalud, Mistral 5,
Kimi K3.2 Flash, Dory2.0 ja Structured Outputs v2 olid juba
pakkides 139, 165, 271, 302, 317, 319, 326 ja 331. Grok 4.8
ikka ilmumata, 3,6T treening lubatud täna 24.12, kinnitus
puudub.

## 1. Anthropic OSS Scanner: 85 077 raportit, parandus on nimetaja

**Fakt:** Anthropic avaldas 22.12 OSS Scanneri varased
tulemused. Tööriist käivitati oktoobris 2026 tasuta opt-in
teenusena avatud lähtekoodiga projektidele: mudel otsib
haavatavusi, saadab raporti ja pakub parandust. 15.12 seisuga
oli saadetud hinnanguliselt 85 077 raportit, hooldajad olid
parandanud 21 337 ehk arvutusena 25,1 protsenti. Kõrge või
kriitilise raskusega raporteid oli 12 253 ehk 14 protsenti
kõigist ja neist parandati 4378 ehk arvutusena 35,7 protsenti.
Parandamise mediaanaeg oli 6,6 päeva kõigil ja 4,7 päeva
kõrge/kriitilise raskusega leidudel.
Allikas: https://thehackernews.com/2026/12/anthropic-says-open-source-maintainers.html

**Fakt:** sisse astunud projekte oli 15.12 seisuga 594, aga
kirjas või järjekorras üle 1800 projekti, arvutusena üle
3,0 korda rohkem kui juba teenindatud. Raporteid ühe teenindatud
projekti kohta tuleb arvutusena umbes 143. Anthropicu enda
hinnang: API kulu umbes 8,7 miljonit USD, mille kattis
Defender Advantage Fund; keskmine kulu raporti kohta on
kajastustes 79 USD ja ainult kõrge/kriitilise raporti kohta
arvestades 550 USD. Need kaks keskmist ei jagu samast
kogusummast samade nimetajatega, seega registrisse lähevad
mõlemad koos nimetajaga, mitte üks hind.
Allikas: https://www.aiproductmanager.ca/articles/oss-scanner-dec-2026-explained

| Näitaja | Arv | Silt |
|---|---|---|
| Raporteid 15.12 seisuga | 85 077, parandatud 21 337 ehk arvutusena 25,1 protsenti | Fakt + arvutus, tootja loendus |
| Kõrge/kriitiline | 12 253 raportit, parandatud 4378 ehk arvutusena 35,7 protsenti | Fakt + arvutus |
| Projekte | 594 sees, üle 1800 kirjas või järjekorras | Fakt |
| Sama koodi leidude kasv | oktoober 369, november 584, detsember 734 ehk arvutusena 1,99 korda | Fakt, tootja mõõtmine |
| Paranduse kvaliteet | 85 protsenti Claude'i parandustest lahendas vea uut tekitamata, hooldajate omadel 62 protsenti | Fakt, tootja mõõtmine |
| Mudel ja kaalud | nimetamata, kaalud kinni, teenus tasuta opt-in | Fakt |

**Fakt:** sama testkoodi peal leidis detsembri versioon 734
haavatavust oktoobri 369 vastu, arvutusena 1,99 korda rohkem;
sama versiooni kordusjooksud kõiguvad Anthropicu sõnul umbes
11 protsenti. Kasvu põhjuseks nimetab Anthropic uuemaid
mudeleid ja hooldajate tagasisidest parandatud promptimist,
mitte üht nimetatud mudelivahetust. Välisekspertide valimis
läbis kontrolli 99/100 kõrge/kriitilise leiu, 46/49 keskmise
ja 39/51 madala raskusega leiu. Uued funktsioonid 22.12:
privaatsed GitHub Security Advisory raportid, sõltuvuste
hoiatused, minimaalse raskuse lävi ja teade ka siis, kui
leidusid ei ole.
Allikas: https://gazewire.com/technology-innovation/anthropic-says-oss-scanner-reports-led-to-21-337-open-source-fixes

**Teooria:** siin ei ole toode mudel, vaid parandusmäär.
85 077 on tootja väljund, 21 337 on hooldajate töö ja
35,7 protsenti kõrge/kriitilise parandusmäär on ainus arv,
mis mõõdab kokkupuute akna lühenemist. Register vajab
agentteenuse kaardile raporti, paranduse ja aja kolme eraldi
nimetajat ning mudeli versiooni iga mõõtmise kõrvale, muidu
näeb 1,99 korda rohkem leide välja nagu 1,99 korda rohkem
turvalisust. Eesti keel ja Eesti projektide osa nimetamata.

## 2. Harvard HPC: 19,5 protsenti kasutajatest, 55,8 protsenti töödest

**Fakt:** Harvardi FAS Research Computing mõõtis oma
tootmisklastri 07.07.–01.08.2026: üle 1740 arvutusnoodi,
122 000 CPU tuuma ja 2000 GPU-d, 1611 kasutajat esitas üle
seitsme miljoni töö, kokku 35,7 miljonit CPU-tundi. Koodiagente
(Claude Code, Codex, Cursor, Copilot) kasutanud inimesi oli
19,5 protsenti vaadeldud kasutajatest ehk arvutusena umbes
314 inimest, aga nende osa oli 55,8 protsenti esitatud töödest,
29,1 protsenti CPU tuumatundidest ja 42,7 protsenti
GPU-tundidest. Arvutusena on see tööde osas 2,86 korda ja
GPU-tundide osas 2,19 korda nende kasutajaosast suurem.
Allikas: https://sc26.supercomputing.org/proceedings/workshops/workshop_pages/ws_aaihpc124.html

**Fakt:** agendid andsid käske 20,8 korda inimese kiirusega,
ka öösel ja nädalavahetusel, ja olid testpartitsioonil
2,285 korda üleesindatud võrreldes klastri keskmisega, sest
nad suunavad töö kiirema järjekorra poole. VAST Data SC26
paneeli kajastus 23.12 annab sama uuringu ümmarguselt:
umbes 20 protsenti kasutajatest agentidega, umbes 40 protsenti
GPU tsüklitest, umbes 50 korda rohkem failisüsteemi
metaandmete tegevust kui inimestel, Lustre ebastabiilsus
umbes kord nädalas ja kaks agentide põhjustatud failikustutust
snapshotita failisüsteemidel. Paneeli ajaks hindas Harvardi
Raminder Singh agentide kasutuse umbes 25 protsendile
kasutajatest, üle 300 uurija päevas agenttöödega.
Allikas: https://www.vastdata.com/blog/when-ai-agents-become-the-new-users-of-supercomputers

| Näitaja | Arv | Silt |
|---|---|---|
| Agentkasutajad | 19,5 protsenti 1611 kasutajast, arvutusena umbes 314 | Fakt + arvutus, mõõdetud |
| Tööde osa | 55,8 protsenti, arvutusena 2,86 korda kasutajaosast | Fakt + arvutus |
| GPU-tundide osa | 42,7 protsenti, arvutusena 2,19 korda kasutajaosast | Fakt + arvutus |
| Käsukiirus | 20,8 korda inimese kiirus | Fakt, mõõdetud |
| Metaandmed | umbes 50 korda inimese tegevus, paneeli arv | Fakt, paneeli väide |
| Kahju | 2 kustutamisjuhtumit snapshotita süsteemidel | Fakt, paneeli väide |

**Tõenäoline:** 50 korda metaandmeid on paneeli, mitte
paperi arv: paper mõõdab töid, tunde ja käsukiirust, paneel
lisab failisüsteemi ja kustutused. VAST Data müüb salvestust
ja AI taristut, seega tema raamistik (agent vajab oma
salvestuskihti) on huviga seotud; Harvardi mõõdetud osad
seisavad paperis eraldi. Sõltumatut kordust teisel klastril
veel ei ole, kuigi teine ülikooliklastri mõõtmine annab
sarnase suuna: agentkasutajad 30 protsenti, GPU-tundidest
72 protsenti, agentide endi esitatud tööd 41 protsenti
GPU-tundidest juuni 9 protsendi pealt.
Allikas: https://disconfirmai.com/en/reading/harvard-ai-agents-generate-50x-more-filesystem-1wri

**Teooria:** superarvuti kasutaja ei ole enam inimene, vaid
inimene pluss tema agentide parv, ja arvestusühik peab
jagunema: kasutaja, agent, töö, metaandmete tegevus ja
kustutusõigus eraldi. Sama jagunemine kehtib OSS Scanneri
raportite ja iga agentteenuse kohta. Eesti nurk: Tartu HPC
ja ETAIS agentkasutuse osa on mõõtmata, protokoll läheb
järjekorda.

## 3. Intel D270: kümme mudelit nimekirjas, neli demo peal, 160 vs 480 GB

**Fakt:** Intel avaldas 23.12 D270 tarkvara seisu: Xe3P
arhitektuur, kuni 480 GB LPDDR5X mälu, 350 W, serveerimine
vLLM ja SGLang kaudu. Nimekirjas on kümme mudelit:
Mistral-5-Nano, Mistral-5-Flash, Mistral-Large-4,
Inkling-2-Mini, Reflection Beam-1.0, RecursiveSI Flint,
Amazon-FMR Ergo, Qwen4-35B-A3B, DeepSeek V4.1 Flash 1214 ja
Muse Glimmer 1.5. Demo peal näidati nelja mudelit Oh My Pi
terminaliagendi kaudu: Inkling 2 Mini ühel D270-l SGLang ja
DSpark, Ergo kaheksal D270-l vLLM ja DSpark, Qwen4-35B-A3B
ühel D270-l vLLM ja mitme tokeni ennustus, DeepSeek V4.1
Flash 1214 MXFP4 neljal D270-l vLLM. Muse Glimmer 1.5 teksti,
pildi ja video mõistmine kinnitati ühel D270-l.
Allikas: https://ai.info/news/intel-d270-gpu-software-qwen4-inference

**Fakt:** Qwen4-35B-A3B ühe D270 peal, 8K sisend ja 1K
väljund: suure läbilaske režiimis üle 2000 väljundtokeni
sekundis ja keskmine aeg väljundtokeni kohta alla 30 ms,
Inteli mõõtmisel. Arvutusena tähendab 2000 tokenit sekundis
30 ms tokeniaja juures vähemalt umbes 60 samaaegset voogu,
seega pealkirja kiirus on partii läbilase, mitte ühe kasutaja
kiirus. Hind, üldsaadavuse kuupäev ja sõltumatu mõõtmine
puuduvad; kliendinäidised käivad oktoobrist.
Allikas: https://www.Gate.io/news/detail/intel-gpu-d270-supports-mistral-large-4-and-9-ai-models-26462341

| Näitaja | Arv | Silt |
|---|---|---|
| Mälu | Inteli kaart 160 GB, partnerkaardid kuni 480 GB ehk arvutusena 3,0 korda | Fakt + arvutus |
| Ribalaius ja arvutus | 1,5 TB/s, 1,3 PFLOPS FP8, 350 W õhkjahutus | Fakt, tootja spetsifikatsioon |
| Mudelite nimekiri | 10 mudelit, demo peal 4, konfiguratsioonid 1/8/1/4 kaarti | Fakt |
| Qwen4 kiirus | üle 2000 tok/s partii läbilaskena, TPOT alla 30 ms | Fakt, tootja mõõtmine |
| Tihe 300B FP8 lagi | arvutusena umbes 5 tok/s voo kohta 1,5 TB/s juures | Arvutus |
| Hind ja saadavus | avaldamata, näidised käivad | Fakt |

**Fakt:** 480 GB ei ole Inteli enda kaardi spetsifikatsioon:
Inteli kaart on 160 GB, 480 GB on partnerite (ODM) maksimum
samade 20 LPDDR5X paketi tihedama variandiga. Ühe kaardi
300B mudeli väide sõltub seega partnerkaardist või FP4
kaaludest 160 GB peal vähese KV-vahemälu ruumiga. Kaheksa
kaarti annab kuni 3,84 TB mälu, mis mahutab triljoniklassi
MoE, aga ribalaius jääb iga kaardi peal 1,5 TB/s.
Allikas: https://www.jonpeddie.com/news/intels-d270-puts-inference-in-ordinary-racks/

**Teooria:** D270 on mälu-, mitte arvutuskaart: selle
konkurent ei ole HBM kiirus, vaid mitme kaardi asendamine
ühega. Register vajab riistvara kaardile mälu kahes reas
(tootja kaart vs partneri maksimum), nimekirja ja demo
eristust ning läbilaske kõrvale voogude arvu. Kümnest
mudelist on atlases kaardistatud üheksa; RecursiveSI Flint
on katmata ja läheb järjekorda. Eesti keel kõigil nimetamata.

## Kokkuvõte loendusega

Katmata 3 rida 22.–23.12 uudistest. Uut baasmudelit 0/3,
kaalud väljas 0/3 (OSS Scanner ja D270 on teenus ja riistvara,
Harvard on mõõtmine), sõltumatu mõõtmine 1/3 (Harvardi paper),
tootja mõõtmine 2/3, eesti keel 0/3. Ühine joon: agent on
uus kasutaja ja iga arv vajab uut nimetajat — raport versus
parandus, kasutaja versus töö ja metaandmed, mudelite
nimekiri versus demo konfiguratsioon. Järjekorda 1093–1095.
Uudised: Grok 4.8 ikka ilmumata, 3,6T treening lubatud täna
24.12 kinnituseta.

## Allikad

- https://thehackernews.com/2026/12/anthropic-says-open-source-maintainers.html
- https://www.aiproductmanager.ca/articles/oss-scanner-dec-2026-explained
- https://gazewire.com/technology-innovation/anthropic-says-oss-scanner-reports-led-to-21-337-open-source-fixes
- https://sc26.supercomputing.org/proceedings/workshops/workshop_pages/ws_aaihpc124.html
- https://www.vastdata.com/blog/when-ai-agents-become-the-new-users-of-supercomputers
- https://disconfirmai.com/en/reading/harvard-ai-agents-generate-50x-more-filesystem-1wri
- https://ai.info/news/intel-d270-gpu-software-qwen4-inference
- https://www.Gate.io/news/detail/intel-gpu-d270-supports-mistral-large-4-and-9-ai-models-26462341
- https://www.jonpeddie.com/news/intels-d270-puts-inference-in-ordinary-racks/
