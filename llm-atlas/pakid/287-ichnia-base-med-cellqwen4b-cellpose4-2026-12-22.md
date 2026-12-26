# Pakk 287 — Ichnia-base/med, CellQwen-4B ja Cellpose4: uurimisolek, virtuaalne rakk, vana mudel uue paperiga

Kuupäev: 2026-12-22 18:27 EET. Teema: järjekorra 13 (uudiste kontroll).
Kõik kolm olid atlases katmata (otsing kaustast: Ichnia 0, CellQwen 0,
Cellpose 0 faili). Üks on päris uus release, üks õhukese kajastusega
release, üks vana mudel, mille paper ilmus nüüd.

## 1. Ichnia-base ja Ichnia-med kaart

| Väli | Väärtus |
|---|---|
| Nimi | Ichnia-base (avalik), Ichnia-med (kaalud avaldamata) |
| Firma / riik | Ant Group, AQ-MedAI / Ichnia Project Team, Hiina |
| Release | kaalud HF-il 2026-12-21 õhtul UTC, kaart 2026-12-22, paper arXiv 2612.34550 |
| Tüüp | süvauurimise agent: üldine (base) ja meditsiiniline (med) |
| Arhitektuur | MoE, 8/256 eksperti tokeni kohta, selgroog Qwen3.6-35B-A3B |
| Parameetrid | 35B kokku, umbes 3B aktiivne (arvutusena 8,6 protsenti) |
| Kontekst | 262 144 tokenit, eelarve kuni 300 uurimisvooru ülesande kohta |
| Juurdepääs | Apache 2.0 kaalud (BF16, 44 shard'i, umbes 72 GB), API puudub, med kaalud väljas ei ole |
| Äpid | oma runtime tööriistadega search/visit/find/read, rakendus käivitab tööriistad ise |
| Eesti keel | nimetamata, eesti number puudub |
| Silt | Fakt kaardi kohta, skoorid autorite mõõtmisel |

**Fakt:** huvitav omadus ei ole suurus, vaid uurimisolek
(commit_research_state): mudel kirjutab kandidaatvastused, toetava ja
vasturääkiva tõendi ning lahtised küsimused struktuursesse registrisse
ja runtime kontrollib enne konteksti asendamist, et tsitaadid ja URL-id
oleksid tööriistade väljundis päriselt olemas. See on sama nõue, mida
see atlas oma pakkides käsitsi täidab, siin on see runtime'i sisse
ehitatud kontrollina.

**Fakt:** treening on täis-fine-tune uurimistrajektooridel (arutlus,
tööriistakutsed, olekuuuendused, lõppvastused), seejärel asünkroonne RL
kolme variandina ühest algpunktist ja kaalutud keskmine ehk soup
(pakk 46) üheks checkpointiks. Avaldatud treeningalamhulk: 6309
trajektoori, 9572 kontekstisegmenti (arvutusena 1,52 segmenti
trajektoori kohta), umbes 2,4 GB, oma tingimustega, mitte Apache 2.0.

**Fakt:** autorite skoorid täisagendina 300 vooru eelarvega:
BrowseComp 88,1, BrowseComp-ZH 84,8, HLE tekst koos tööriistadega
63,5, DeepSearchQA macro-F1 94,3, LiveBrowseComp 57,6, WideSearch
Item F1 Max@4 84,0 protsenti. Kaart ütleb ise, et skoor mõõdab tervet
agenti ja sõltub otsingutulemustest, lehtede saadavusest ja
tööriistade seadistusest. Sõltumatut kordust ei ole, hind ülesande
kohta avaldamata.

**Fakt:** BrowseComp 88,1 ja LiveBrowseComp 57,6 vahe on arvutusena
30,5 punkti sama mudeli ja sama eelarve juures. Live-variant on
värskete küsimustega, seega vahe mõõdab osalt saastumist ja osalt
ülesande raskust; kumbki osa eraldi avaldatud ei ole.

**Fakt:** Ichnia-med on paperis ja benchmarkides (MedProbeBench
52,4/100, GuideEvo-Bench 20,8/100, HLE bioloogia/meditsiin 52,7
protsenti), aga kaalud release'ist sõnaselgelt väljas. Üldine mudel
avatakse, spetsialiseeritud jääb majja: sama muster nagu MiniMax MIM
(pakk 125) ja Fable/Mythos vorm (pakk 34), siin meditsiinilise
suunise kirjutamise peal. Factual consistency 91,7 versus häälestamata
Qwen selgroo 36,0 on autorite arv.

**Teooria:** uurimisoleku kontroll (tsitaat peab tööriista väljundis
olemas olema) on odavaim hallutsinatsiooni tõke, mis ei vaja teist
mudelit kohtunikuks. Register vajab agendikaardile välja: kas olek on
struktureeritud ja kas runtime kontrollib tsitaate mehaaniliselt, või
on see ainult prompti juhis.

## 2. CellQwen-4B kaart (õhuke kajastus)

| Väli | Väärtus |
|---|---|
| Nimi | CellQwen-4B |
| Firma / riik | Bio Protocol (bio.xyz), riik kajastuses nimetamata |
| Release | 2026-12-22 kajastuse järgi |
| Tüüp | virtuaalse raku mudel, ennustab geeniaktiivsuse muutusi |
| Arhitektuur | nimi viitab Qwen 4B baasile, kaart kajastuses puudub |
| Parameetrid | 4B nime järgi |
| Juurdepääs | kaalud akadeemiliseks ja mitteäriliseks uurimistööks, kohalik käivitus Apple silicon ja NVIDIA peal |
| Eesti keel | ei kohaldu, sisend on rakuandmed |
| Silt | Tõenäoline: ainult agregaatorite kajastus, algallika kaarti ei leitud |

**Fakt:** otsing 2026-12-22 leidis CellQwen-4B kohta ainult
agregaatorid (TradingView/CoinMarketCal, NewsSignalsAI), mis kordavad
sama kolme lauset: virtuaalne rakk, geeniaktiivsus, kohalik käivitus,
mitteärilised kaalud. Mudelikaarti, benchmarki, litsentsi teksti ega
baasi versiooni neis ei ole. See ei tõesta, et kaarti ei ole, ainult
et otsing seda ei leidnud; järjekorda 950.

**Tõenäoline:** sugulane on CellQ (Guangzhou National Laboratory jt,
bioRxiv august 2026): RVQ autoencoder surub üksikraku transkriptoomi
kaheksaks diskreetseks koodiks, koodiraamatud lisatakse
Qwen3-4B-Thinking-2507 sõnavarasse. Kas CellQwen-4B on selle
pakendatud release või eraldi mudel, kajastus ei ütle. Nime sarnasus
ei ole tõend.

**Teooria:** rakk kaheksa tokenina on sama idee nagu käitumise
Semantic ID (pakk 77) ja koodoni token (pakk 91): domeeni objekt
surutakse keelemudeli sõnavarasse, et arutlus käiks keele peal.
Register vajab sisendi liigi välja (tekst / heli / pilt / tabel /
neuraalsignaal / raku koodid), nagu pakk 281 juba nõudis.

## 3. Cellpose4: paper detsember, mudelid juuni ja mai

**Fakt:** Nature Methods paper ilmus 2026-12-22 kajastuses, aga
Cellpose4 mudelid olid väljas varem: Cellpose-SAM (cpsam) mai 2025
Cellpose v4 osana, DINOv3 mudelid cpdino ja cpdino-vitb ning
cpsam_v2 juunis 2026 v4.2 uuendusega, PyPI 4.2.1.1 kuupäev 2026-06-14.
Neljas sama juhtum detsembris pärast Pile-T5 (pakk 127), Bodhani
(pakk 281) ja LongCat/Qwen3.5 (pakk 286): paperi või lehe kuupäev
loetakse release'i kuupäevaks. Vahe juuni kaalude ja detsembri paperi
vahel on arvutusena umbes 191 päeva.

| Väli | Väärtus |
|---|---|
| Nimi | CellposeSAM, CellposeDINO (Cellpose4) |
| Labor / riik | HHMI Janelia, MouseLand, USA |
| Release | kaalud 2025-05 ja 2026-06, paper Nature Methods 2026-12 |
| Tüüp | bioloogilise pildi segmenteerimine, mitte keelemudel |
| Arhitektuur | SAM v1 ViT-L või DINO v3 encoder, decoder eemaldatud, Cellpose vooväljad |
| Parameetrid | encoder 305M (SAM, 312M koguarvust) ja 303M (DINO) |
| Treening | 22 826 pilti, 3 341 254 ROI-d, 21 andmestikku ühendatud |
| Juurdepääs | kood ja kaalud GitHub/HF, kohalik ja veebiruum |
| Silt | Fakt paperi kohta, skoorid autorite mõõtmisel |

**Fakt:** veamäär Cellpose testil: CellposeSAM 0,168, CellposeDINO
0,164, annotaatorite vaheline viga 0,257 ja sellest tuletatud alumine
piir 0,128. Arvutusena on mudelid piirist 1,28–1,31 korda kõrgemal ja
annotaatorite vahest 34,6–36,2 protsenti madalamal. Cellpose3 oli
0,292. Lineaarne readout üksi ei töötanud, selgroog tuli ümber
treenida.

**Fakt:** sisend 1024x1024 ja patch 16x16 asendati 256x256 ja 8x8
vastu, positsioonide embeddingud alamvaliti. Mudel ei vaja enam
eraldi suuruse mudelit ega kahte läbimist nagu Cellpose1/2/3, töötab
eri resolutsioonidel natiivselt ja on autorite mõõtmisel kiireim
vaadeldutest, kuigi parameetreid on Cellpose3 vastu 14–50 korda
rohkem.

**Teooria:** retsept on sama nagu keelemudelitel: võta suur
eeltreenitud selgroog, viska ära selle oma väljundpea ja pane peale
domeeni oma pea (vooväli). SAM-i decoder oli 7M parameetrit 312M-st
(arvutusena 2,2 protsenti), väärtus oli encoderis. Register vajab
välja: milline osa eeltreenitud mudelist alles jäi.

## 4. Loendus

Meetod: 2026-12-22 uudiste kontroll, katmata nimetused otsinguga
atlase kaustast (0 faili iga nime kohta), algallikad kus leiti.
Tulemus: katmata asju 3 (Ichnia pere, CellQwen-4B, Cellpose4),
päris uusi release'e 1/3, kaalud väljas 2/3 (Ichnia-base Apache 2.0,
Cellpose4), mitteärilised kaalud 1/3 (CellQwen-4B kajastuse järgi),
spetsialiseeritud variant kinni 1/3 (Ichnia-med), sõltumatu skoor
0/3, eesti number 0/3, eesti keel nimetatud 0/3. Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib.

Järjekorda: 949 Ichnia-med kaalude ilmumine ja uurimisoleku kontrolli
sõltumatu katse eesti allikatega; 950 CellQwen-4B algallika kaart,
baas ja CellQ seos; 951 selgroo allesjäämise register detsembri
mudelitel (encoder/decoder/pea, loendusmeetodiga).

## Allikad

- Ichnia-base kaart: https://huggingface.co/AQ-MedAI/Ichnia
- Ichnia paper: https://huggingface.co/papers/2612.34550
- HF päevakiri 22.12: https://bitwidth.ai/articles/hugging-face-daily-digest-dec-22-2026
- CellQwen-4B kajastus: https://www.tradingview.com/news/coinmarketcal:8e969a890094b:0-bio-protocol-cellqwen-4b-launches-for-gene-activity-research-22-dec-2026/
- CellQ kaart: https://bio.rodeo/models/cellq
- Cellpose4 paper: https://www.nature.com/articles/s41592-026-03283-8
- Cellpose repo: https://github.com/MouseLand/cellpose
- Cellpose PyPI: https://pypi.org/project/cellpose/
