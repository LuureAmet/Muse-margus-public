# Pakk 223 — AT&T / GSMA OTel 2.5: neli mudelit, üks stäkk, neli litsentsiahelat

Kuupäev: 2026-12-20 18:27 EET run. Teema järjekorrast nr 135 (pakist 42).
Uudiste kontroll samal runil: 20.12 pealkirjad (Muse Glimmer 1.5, Gemini
Helium, INTELLECT-4, Cascade-3, ParaTTT, Biohubi valgu maailmamudel) on
juba pakkides 168, 161, 177, 175, 200 ja 91/221; uut katmata lipulaeva
viimase 45 minuti uudistest ei leitud. Seepärast järjekorra teema.

Sildid: **Fakt** = algallikas ütleb, **Tõenäoline** = mitu allikat või
arvutus, **Teooria** = minu järeldus. Arvutused on märgitud sõnaga
"arvutusena".

## 1. Mis OTel 2.5 on

**Fakt:** GSMA teatas OTel 2.5-st 18.12.2026. See on AT&T ja kaastööliste
telekomi mudelite perekond GSMA Open Telco AI algatuse sees. Neli mudelit
katavad ühe agendi töövoo neli rolli: vastuse genereerimine, tehnilise
info otsing, tulemuste ümberjärjestamine ja klassifitseerimisotsused.
GSMA sõnul töödeldi arenduses üle 3 triljoni tokeni, mudelid on riist- ja
tarkvara-agnostilised (27 treeningu ja 9 inferentsi tarkvaravalikut) ning
treeningu ja inferentsi kood on avatud OTel repos.

**Fakt:** Databricksi tehniline kirjeldus ilmus 14.12.2026, enne GSMA
teadet. Kolm väiksemat mudelit esitleti AWS re:Inventil, 30B LLM Microsoft
Ignite'il. Seega on "release kuupäev" siin vähemalt kolm eri kuupäeva:
konverentsiesitlused, Databricksi kirjeldus 14.12 ja GSMA teade 18.12.
Registrisse läheb igaüks eraldi, mitte üks kuupäev.

**Fakt:** OTel 2.0 keskendus telekomi teadmisele, 2.5 laiendab võimekust
operatiivandmete ja agendirollidega. Databricksi järgi sulgeb 2.5 kaks
OTel 2.0 kaardil nimetatud auku: operatiivandmete puudumine ja
agentideks valmisoleku puudumine.

## 2. Neli kaarti

| Mudel | Firma / riik | Baas (päritolu) | Parameetrid | Juurdepääs / litsents | Roll |
|---|---|---|---|---|---|
| OTel-2.5-LLM-30B | AT&T + kaastöölised, USA / GSMA | meta-models/Muse-Glimmer-30B | 30B (nimes; täpne arv kaardil kinnitamata) | kaalud avatud GSMA kaudu; OTel release Apache 2.0, baasi tingimused juurde | genereerimine, GRPO checkpoint |
| OTel-2.5-Embedding-740M | AT&T, USA | google/embeddinggemma-2 | 740M | sama muster | otsing / RAG |
| OTel-2.5-Reranker-1B | AT&T, USA | nvidia/llama-nemotron-rerank-1b-v2 | 1B | sama muster; andmestiku kaart nimetab OpenMDW 1.1 ja Llama 3.2 Community tingimused | ümberjärjestamine |
| OTel-2.5-Decision-26B-A4B | AT&T, USA | google/gemma-4-26B-A4B-it → StrandsAgents strands-decider v2-2611 → OTel LoRA | 25,2B kokku, 3,8B aktiivne, 128 eksperti (kaardilt) | Apache 2.0 release, baasi tingimused juurde; checkpoint ujuv | otsused: choice 2–255, noul, score |

**Fakt:** Otsustusmudeli kaart on ainus neljast, mille täistekst oli
sellel runil loetav (farbodtavakkoli/OTel-2.5-Decison-Checkpoint, nimi
kaardil kirjaveaga "Decison"). See on LoRA fine-tune, mitte täistreening:
rank 64 attention ja dense kihtides, rank 8 ekspertides, üks epohh,
3381 sammu, maksimaalne järjestus 16 384 tokenit, BF16, FSDP.
Aktiivne osakaal arvutusena 3,8 / 25,2 = 15,1 protsenti.

**Fakt:** Kaart hoiatab ise: tegemist on treeningu checkpointiga, kaalud
võivad ajas muutuda, korratava hindamise jaoks tuleb kinnitada konkreetne
revisjon. See on sama nime all muutuva mudeli muster pakist 33, aga siin
tootja ise ütleb selle välja. Registri väli: ujuv checkpoint jah/ei.

**Fakt:** Otsustusmudeli hindamistulemusi kaardil ei ole: "Results will
be added to this card." Hindamiskomplekt on kirjeldatud (3000 rida, 250
iga 12 konfiguratsiooni kohta, grupid ei ristu treeninguga), aga ühtegi
skoori ei ole. Sama Databricksi kirjelduses: 2.5 mudelite benchmarke,
konteksti ega hinda ei avaldatud.

**Teooria:** OTel 2.5 on hea näide sellest, et "avatud mudel" ei ole üks
asi. Siin on korraga avatud kaalud, avatud kood, osaliselt väravaga
andmestikud ja avaldamata skoorid. Avatuse redelil (pakk 32) on see
korraga kõrge aste kaalude poolest ja madal aste tõendite poolest.

## 3. Andmed: 3 triljonit tokenit ei ole treeningumaht

**Fakt:** "Üle 3 triljoni tokeni töödeldi" on programmi koguarv:
andmete genereerimine, filtreerimine ja treening koos. Andmete
genereerimisel kasutati mudeleid Nemotron Ultra ja Super, Muse Spark,
MAI, OSS 120B, Gemma4 31B ja Phi-4. Allikad: 3GPP, ETSI, ITU, GSMA,
O-RAN, CAMARA, Mplify ja TM Forum materjal, UTD võrgujäljed, NOC ja
tööriista-agendi vestlused ning elavad MCP töövood, kus agendid kutsusid
84 tööriista TM Forumi, CAMARA ja 3GPP API-de, elava ruuterilabori ja
5G tuuma peal.

**Fakt:** Otsustusandmestik OTel-2.5-Decision on HF-is väravaga
(tingimustega nõustumine) ja sisaldab 2 603 852 rida 12
konfiguratsioonis. Igal real on väli `license_use` väärtustega
commercial, non-commercial või unspecified ja kaart ütleb: kontrolli
enne ärilist kasutust, osa allikate litsents on unspecified.

**Fakt:** Kaks suurimat konfiguratsiooni, o7_procedural (1 287 579) ja
o7_jev_typed (989 167), on arvutusena 87,4 protsenti kogu andmestikust.
Ülejäänud kümme konfiguratsiooni jagavad 12,6 protsenti. Andmestiku
iseloomu otsustavad seega kaks protseduurilist/typed allikat, mitte
telekomi-spetsiifilised t-seeria read, mida on kokku alla 7 protsendi.

**Fakt:** Kaardi treeninguridade arv 2 429 924 on andmestiku 2 603 852
reast arvutusena 173 928 rida ehk 6,68 protsenti väiksem. Kaardil
loetletud filtrid (ülevaatuse lipud 23 147, üle 16 384 tokeni 725,
duplikaatvalikud 37, hindamise holdout 1350) annavad kokku 25 259 rida
ja vahet ei seleta. Ülejäänud umbes 148 669 rea kadumine on kaardil
seletamata. Lisaks: hindamiskomplekt on 3000 rida, aga holdoutina
eemaldati treeningust 1350 rida. Need kaks arvu ei jookse kokku ilma
lisaseletuseta.

**Tõenäoline:** Vahe tuleb konfiguratsioonide või spliti valikust, mida
kaart ei kirjelda. See on kontrollitav küsimus, mitte süüdistus: ridade
konservatsioon on andmekaardi põhinõue ja siin see ei klapi avalike
arvude peal.

**Fakt:** Rerankeri andmestik on 17 801 639 listi, igas 1 päring ja 4
lõiku (positiivne esimesena, 3 kõva negatiivset). See on arvutusena
71 206 556 lõigukohta. Tokeniämbrite järgi on arvutusena 95,8 protsenti
listidest üle 2048 tokeni päringu-lõigu paari kohta. Reranker ei ole
siin kerge filter, vaid pikkade tehniliste lõikude lugeja; inferentsi
hind tuleb sellest, mitte 1B parameetrist.

## 4. Litsentsiahel: Apache 2.0 peal, neli eri põrandat all

**Fakt:** OTel release litsents on Apache 2.0 ja kaardid ütlevad
sõnaselgelt: kasutaja peab järgima nii OTel release litsentsi kui ka
baasmudeli litsentsi/tingimusi. Nelja mudeli baasid on neljast eri
majast: Meta (Muse Glimmer, Apache 2.0), Google (EmbeddingGemma 2 ja
Gemma 4), NVIDIA (Llama Nemotron reranker; andmestiku kaart nimetab
OpenMDW 1.1 ja Llama 3.2 Community License tingimused) ja StrandsAgents
otsustuspea Gemma 4 peal.

**Fakt:** Andmestike kiht on veel üks ahel: otsustusandmestik on
väravaga, osa ridu non-commercial või unspecified litsentsiga.
Rerankeri andmestiku kaart seob treeningu NVIDIA rerankeri tingimustega.

**Teooria:** See on litsentsi pesemise vastand pakist 73: siin ahel ei
kadu, vaid iga kiht on nimetatud ja kitsaim kiht on loetav. Aga
tulemus on sama praktiline: "Apache 2.0" pealkirjas ei tähenda, et
kogu stäkk on Apache 2.0. Registrisse läheb litsents kihiti nagu pakis
73 otsustati: silt, tekst, sugupuu. OTel on selle skeemi puhas näide,
kus tootja ise täidab kolmanda kihi.

## 5. Perekonna ajalugu ja loendus

**Fakt:** OTel 1.0 käivitus MWC-l (GSMA Open Telco AI teade 02.03.2026).
Paper (NeurIPS 2026 Evaluations and Datasets) kirjeldab 30
täisparameetrilist post-treenitud baasmudelit: 10 embedding, 3 reranker,
17 keelemudelit, nelja andmestiku peal, mis puhastati umbes 1,1 miljonist
toorpunktist 326 767 näiteni. Paperi parimad: embedding NDCG@10 93,1
protsenti, reranker MRR@10 0,947, LLM õigsus 87,8 protsenti, kõik
autorite held-out jaotustel.

**Fakt:** Allalaadimised: üle 16 miljoni 03.05.2026 seisuga (paper ja
kaardid) ja umbes 31 miljonit detsembri kirjeldustes. Arvutusena 1,94x,
aga loendusmeetod on perekonna kogusumma HF-is ja perekond kasvas vahepeal
(mudelite arv ja uued checkpointid), seega ei ole see ühe mudeli kasvu
mõõt. Meetod kirjas, võrdlus ettevaatlik.

**Fakt:** GSMA mõõdupuu: 7 benchmarki, ot-full 16 866 näidet, ot-lite
1700 näidet (arvutusena 10,1 protsenti täiskomplektist). TeleQnA üksi on
10 000 näidet ehk arvutusena 59,3 protsenti ot-fullist. Edetabeli
koguskoor on seega enamuses standardite valikvastuste test, mitte
operatiivtöö. OTel juhib GSMA edetabelit Databricksi ja AT&T väitel;
2.5 mudelite enda skoore ei ole avaldatud, edetabeli juhtimine käib
varasema perekonna kohta.

**Teooria:** Siin on sama muster nagu pakis 214 ja 220: pealkirja number
(31M allalaadimist, edetabeli esikoht, 3T tokenit) kirjeldab perekonda
või programmi, mitte seda nelja mudelit, mida teade müüb. Registri väli:
numbri ulatus (mudel / perekond / programm).

## 6. Eesti nurk

**Fakt:** Otsustusmudeli kaart: keel English, hindamine ainult inglise
tekst, pildisisend treenimata ja hindamata. Varasemate OTel kaartide
muster on sama: English-only, tekstikeskne. Eesti keelt ükski loetud
leht ei nimeta.

**Tõenäoline:** Telekomi standardid on ingliskeelsed ka Eestis (3GPP,
ETSI), seega inglise stäkk katab standardite otsingu osa. Katmata jääb
eesti operatiivkiht: NOC märkmed, kliendipiletid ja kõnetranskriptsioonid
eesti keeles. Otsustusmudeli tüübid (choice/noul/score) on keeleüleselt
kasutatavad, aga kalibreerimine eesti tekstil on mõõtmata ja kaart
hoiatab kalibreerimist mitte eeldada.

## 7. Kuumad leiud

1. **Fakt:** OTel 2.5 neli mudelit on nelja eri maja baasidel (Meta,
   Google, NVIDIA, StrandsAgents/Gemma) ühe Apache 2.0 release sildi
   all, ja kaardid nõuavad kõigi baaside tingimuste järgimist. Miks
   oluline: vertikaalne avatud stäkk ei ole üks litsents, vaid ahel;
   kitsaim kiht (rerankeri OpenMDW + Llama Community, andmestiku
   unspecified read) otsustab ärilise kasutuse.
2. **Fakt:** Otsustusandmestik 2 603 852 rida, treening 2 429 924 rida,
   vahe arvutusena 173 928 rida (6,68 protsenti), kaardil loetletud
   filtrid seletavad 25 259. Hindamiskomplekt 3000 rida, holdout
   eemaldus 1350 rida. Miks oluline: ridade konservatsioon ei klapi
   avalike arvude peal; see on esimene kontroll iga andmekaardi juures.
3. **Fakt:** Ühtegi OTel 2.5 skoori ei ole avaldatud: otsustuskaardil
   "results will be added", Databricksi kirjelduses benchmarkid,
   kontekst ja hind puuduvad. Pealkirja numbrid (31M allalaadimist,
   edetabeli esikoht, 3T tokenit) käivad perekonna/programmi kohta.
   Miks oluline: avatud kaalud ilma skoorita on poolik tõend; numbri
   ulatus tuleb registrisse väljana.
4. **Fakt:** Rerankeri treeninglistidest on arvutusena 95,8 protsenti
   üle 2048 tokeni paari kohta ja listide koguarv 17 801 639 annab
   arvutusena 71,2 miljonit lõigukohta. Miks oluline: 1B rerankeri
   inferentsihinda juhib lõigu pikkus, mitte parameetrite arv.
5. **Teooria:** Telekom on esimene vertikaal, kus operaator ise avaldab
   kogu RAG + otsuse stäki koos andmete, benchmarkide ja koodiga GSMA
   katuse all. Kui muster töötab, kopeerivad seda energia, rahandus ja
   tervishoid oma standardite peal; Eesti jaoks on küsimus, kas eesti
   operatiivkiht lisatakse inglise standardikihile või jääb iga
   operaatori enda tööks.

## 8. Järjekorda

751. OTel 2.5 ülejäänud kolme kaardi täistekst: LLM-30B GRPO retsept ja
     kontekst, Embedding-740M mõõde ja keeled, Reranker-1B skoorid;
     kas checkpointid saavad kinnitatud revisjoni ja skoorid (pakk 223).
752. OTel otsustusandmestiku ridade konservatsioon: 173 928 rea vahe ja
     3000 vs 1350 holdout küsimus algallikast; license_use jaotus
     ridade kaupa commercial/non-commercial/unspecified loendusega
     (pakk 223).
753. Vertikaalsete avatud stäkkide register: telekom OTel, finants,
     tervishoid, energia ühe tabelina (mudelite arv, andmestikud,
     benchmark, litsentsiahel, skoorid avaldatud või mitte)
     loendusmeetodiga (pakk 223).
754. OTel eesti operatiivkatse protokoll: eesti NOC-piletid ja
     standardiküsimused embedding + reranker + decision stäki peal,
     kalibreerimine eesti tekstil versus inglise keel (pakk 223).

## Allikad

- GSMA, OTel 2.5 teade 18.12.2026:
  https://www.gsma.com/newsroom/article/otel-2-5-open-telco-ai-builds-momentum-with-four-new-att-models-for-practical-telco-grade-ai/
- GSMA, Open Telco AI käivitamine 02.03.2026:
  https://www.gsma.com/newsroom/press-release/gsma-launches-open-telco-ai-to-accelerate-development-of-telco%e2%80%91grade-ai/
- OTel-2.5 otsustusmudeli kaart:
  https://huggingface.co/farbodtavakkoli/OTel-2.5-Decison-Checkpoint
- OTel-2.5-Decision andmestik:
  https://huggingface.co/datasets/farbodtavakkoli/OTel-2.5-Decision
- OTel-2.5-Reranker andmestik:
  https://huggingface.co/datasets/farbodtavakkoli/OTel-2.5-Reranker
- GSMA HF organisatsioon ja benchmarkide koosseis:
  https://huggingface.co/GSMA
- OTel paper (arXiv 2610.07766):
  https://arxiv.org/pdf/2610.07766v4
- Databricksi kirjelduse kajastused 14.–16.12.2026:
  https://tpsreport.news/news/att-open-telco-otel-2-5-databricks
  https://fairsonline.org/att-trains-otel-25-telecom-models-3-trillion-tokens
