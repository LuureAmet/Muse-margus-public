# Pakk 145 — EmbeddingGemma for Biomedicine: üks vektorruum pildile, tekstile ja geenidele

Kuupäev: 2026-12-18 (EET). Teema INDEX järjekorrast nr 479 (18.12.2026 uudised,
pakist 137). Uudiste kontroll samas runis: 18.12 hommiku kokkuvõtted kordavad
17.12 release'e (Mistral 5 pakis 139, Conjectures pakis 139, Inkling pakis 140,
Grok teekaart pakis 141); uut katmata lipulaeva ei ilmunud. Muse Video 2 /
Image 2 ja Muse Realtime Voice jäävad järjekorda teemana 480.

Allikad on tootja blogi ja mudelikaart Hugging Face'il, HAI-DEF tingimuste
algtekst ning MedSigLIP repo teade. Kõik benchmarkiarvud on tootja enda
mõõtmised, sõltumatut kordust 18.12 seisuga ei leitud. Sildid: Fakt =
algallikast loetud, Tõenäoline = järeldus mitmest algallikast, Teooria =
atlase tõlgendus. Arvutused on märgitud sõnaga "arvutusena".

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | EmbeddingGemma for Biomedicine (HF: google/embeddinggemma-biomed) |
| Firma / riik | Google DeepMind, USA |
| Release | 2026-12-17, versioon 1.0 |
| Tüüp | Multimodaalne embedding-mudel, dekodeerijat ei ole, väljund ainult vektor |
| Arhitektuur | Kahesuunaline Gemma 4 kodeerija, EmbeddingGemma 2 pealt fine-tune; 24 kihti, mudeli mõõde 512, peidetud 2048, sõnavara 262 144, libisev aken 1024 tokenit, mean pooling + L2, projektsioon 512 → 768 |
| Parameetrid | Kokku 740M checkpointis; aktiivne 270M ainult tekst, 440M tekst+pilt, 570M tekst+heli |
| Koosseis | Tekst 270M (130M selgroog + 140M embedder), nägemine 170M, heli 300M muutmata EmbeddingGemma 2 pealt |
| Kontekst | 8192 tokenit kõigile modaalsustele koos |
| Väljund | 768 mõõdet, Matryoshka kärpimine 512 / 256 (128 toetatud, treenimata) |
| Sisend | Kliiniline tekst, FHIR EHR, kirjandus, 2D ja mitmevaate meditsiinipilt, serialiseeritud üksikraku RNA-seq, heli (kohanemata) |
| Juurdepääs | Kaalud alla laetavad HF / Kaggle / Gemini platvorm, LiteRT-LM seadmeversioonid alla 200 MB |
| Litsents | HAI-DEF Terms of Use (mitte Apache 2.0); kood Apache 2.0 |
| Äpid / kasutus | Otsing, klassifitseerimine, klasterdamine, RAG MedGemma 2 kõrval; neli demot (röntgeni klassifitseerimine, sarnase juhtumi otsing, juhendiotsing, patoloogia) |
| Huvitav omadus | Üksikraku geenijärjestus serialiseeritakse tekstiks ja läheb samasse ruumi pildi ja tekstiga |
| Päritolu | EmbeddingGemma 2 → biomeditsiiniline kontrastne fine-tune, 29 auditeeritud korpust + umbes 5% üldandmeid |
| Staatus | Elus; eelkäija MedSigLIP kuulutati samal päeval legacyks |

**Fakt:** mudel ei genereeri teksti. Kaart ütleb otse: dekodeerijat ei ole,
väljund on numbrivektor, joondust ega väljundi modereerimist ei tehta.
Turvakiht on andmete haldus ja kasutuskoha vastutus, mitte mudeli sees.

## 2. Kolm suurust ühe checkpointi sees ja surnud kaal

**Fakt:** üks 740M fail sisaldab kolme kodeerijat, millest kasutaja laeb
ainult vajalikud. Tekst üksi 270M ja umbes 550 MB, tekst+pilt 440M ja umbes
880 MB, kogu checkpoint umbes 1,5 GB bf16-s. Heli kodeerija 300M on
EmbeddingGemma 2 oma, biomeditsiiniliselt kohanemata ja hindamata, kaasas
tööriistade ühilduvuse pärast.

Arvutusena: heli osa on 300/740 = 40,5% checkpointi parameetritest. Tekst+pilt
aktiivne osa on 59,5%, ainult tekst 36,5%. Kes laeb vaikimisi kogu faili,
maksab mälus 1,5 GB töö eest, mis vajab 880 MB, ja kannab kaasas kodeerijat,
mille väljundit tootja ise meditsiiniliseks ei hinda.

**Teooria:** see on sama muster nagu pakis 128 Mistral 5 puhul, kus nimi ei
ole arv, aga pööratult: siin on fail suurem kui mudel. Registrisse peab
minema kolm arvu eraldi — checkpointi suurus, aktiivne suurus modaalsuse
kaupa ja kohanemata osa suurus. "740M mudel" ja "440M mudel" on mõlemad
tõesed ja kirjeldavad eri asja.

Konteksti eelarve on ühine: pilt maksab vaikimisi 280 pehmet tokenit
(seadistatav 70–1120), heli 25 tokenit sekundis, üksikrakk kuni 2048 geeni
ehk kuni 6400 tokenit. Arvutusena mahub 8192 aknasse umbes 29 pilti
vaikimisi eelarvega või umbes 327 sekundit heli, aga mitte mõlemat korraga.
Mitmevaate mammogramm (4 vaadet) on hinnatud, 29 pildi piir ei ole.

## 3. Üksikrakk tekstina: geenid lähevad keelemudeli uksest sisse

**Fakt:** üksikraku profiil serialiseeritakse tekstiks: kuni 2048 väljendunud
geeni HGNC sümbolitena, norm10k + log1p, 16 lahtriga histogrammi päis,
geenid kahanevates astmetes. Näide kaardilt on loetav string, mitte eraldi
kodeerija. Arvutusena umbes 3,1 tokenit geeni kohta (6400/2048).

Tulemus tootja tabelis: kuus inimese üksikraku ülesannet, kõik võidetud
scFoundationi vastu. CZ CELLxGENE rakutüüp (608 klassi) macro AUPR 86,07 vs
77,71; haiguse staatus 91,42 vs 84,68; koe päritolu 91,88 vs 85,73.
Tahoe-100M farmakoloogiline häirija 30,27 vs 17,42. Virtual Cell Challenge
CRISPRi sihtgeen 46,45 vs 41,60. Hiire OOD kolm ülesannet samuti ees,
geenisümbolid teisendatakse suurtähtedeks 1:1 vaste jaoks.

**Teooria:** see on pakis 91 CodonFM/ESM3 liini vastassuund. Seal ehitati
valgu ja koodoni jaoks oma tokenizer ja oma mudel. Siin surutakse bioloogia
olemasoleva keelekodeerija sisendvormi ja üks mudel teenindab röntgenit,
haiguslugu ja rakku. Hind on serialiseerimise kokkulepe: geenide järjekord,
astmed ja histogramm on protokoll, mille muutmine muudab vektorit. Register
vajab serialiseerimise vormi välja samamoodi nagu tokenizeri välja.

## 4. Benchmarkid: 32/33 ja mida see arv ei ütle

**Fakt:** tootja kaart loeb 33 esmast biomeditsiinilist ülesannet, võidetud
32 (arvutusena 97,0%). MedSigLIPi vastu 26/27 pildi- ja kliinilise teksti
ülesannet (96,3%), EmbeddingGemma 2 vastu 27/27 ühe pildi sisendil.
Ainus kaotus tabelis: VinDr-Mammo tiheduse linear probe 86,00 vs MedSigLIP
87,10.

Suurimad vahed on otsingus, mitte klassifitseerimises. MIMIC-CXR pilt-tekst
Recall@5 49,96 vs MedSigLIP 13,66 (arvutusena 3,66x) ja vs EmbeddingGemma 2
0,55. CheXpert zero-shot AUROC 88,80 vs 87,17 ja 49,26. Naha US-DermMCQA
otsing 77,96 vs 39,08. Kliinilise teksti BMJ juhendite QA Recall@1 47,44 vs
MedSigLIP 11,14 ja EmbeddingGemma 2 31,00. PubMed sünteetiline QA 88,03 vs
16,21 ja 79,28.

Kolm meetodi märkust, mis arvu tähendust muudavad:

1. **Fakt:** võrdlus on ebaühtlane konteksti poolest. MedSigLIPi tekstipiir
   on 64 tokenit, uuel mudelil 8192, arvutusena 128x. Osa tekstiülesannete
   vahest on akna, mitte esituse kvaliteedi vahe. Kaart ütleb selle ise
   välja, pealkiri mitte.
2. **Fakt:** treening sisaldab laiu avalikke korpusi ja kaart hoiatab, et
   avalikud benchmarkid võivad kliinilist üldistust üle hinnata. Välised
   testid (CheXpert, BreakHis, CRC-VAL-HE-7K) hoiti fine-tune'ist väljas,
   patsiendi tasemel decontamination on kirjeldatud. Millised 33 ülesannet
   on treeningkorpustega samadest allikatest, kaardil rida-realt ei ole.
3. **Fakt:** üldkeele säilimine maksab. MTEB multilingual v2, 131 ülesannet:
   Mean (Task) 59,31 vs EmbeddingGemma 2 61,36, langus arvutusena 2,05
   punkti ehk 3,3% suhtelist. Mean (TaskType) 51,88 vs 53,82. Spetsialiseerumine
   ei ole tasuta, hind on mõõdetud ja avaldatud.

**Teooria:** 32/33 on tootja valitud komplekti võidumäär, mitte mudeli
kvaliteet. Kasulik arv on vahede kuju: otsing võidab kordades,
klassifitseerimine punktides, üks ülesanne kaotab. See sobib tootja enda
kasutuslooga — mudel on otsingukiht generaatori ees, mitte klassifikaator
omaette.

## 5. RAG: otsing teeb töö, generaator loeb

**Fakt:** kümme kliinilist ja multimodaalset RAG benchmarki, generaatorid
MedGemma 2 26B A4B ja Gemma 4 26B A4B, generaatorit ümber treenimata.
Otsing parandas suletud raamatu tulemust kõigil kümnel mõlema generaatori
juures. Sünteetiline pikaajaline haigusloo QA: MedGemma 2 üksi 10,76%,
EmbeddingGemma 2 otsinguga 88,14%, biomeditsiinilise otsinguga 95,00%,
ülempiir kõigi asjakohaste kirjetega 97,40%. Arvutusena otsingu kasu
+84,24 punkti, kaugus ülempiirist 2,40 punkti.

Nuanss, mida blogi pealkiri ei ütle: PubMedQA-l on biomeditsiiniline otsing
EmbeddingGemma 2 omast veidi halvem (71,60 vs 72,00 MedGemma 2 juures,
71,20 vs 71,40 Gemma 4 juures). Arvutusena võidab uus otsing vana 9/10
ülesandel mõlema generaatori juures, mitte 10/10. Blogi väide "parandas
kõigil kümnel" käib otsingu puudumise, mitte eelmise otsingu kohta. Mõlemad
on tõesed, eri võrdlused.

**Teooria:** see on pakkide 86–87 eesti otsingu liini kinnitus teises
domeenis: väike otsingumudel (440M) otsustab, mida suur generaator (26B)
näeb, ja täpsuse vahe tuleb peaaegu tervikuna otsingust. Hind otsingu
kohta ja hind õige vastuse kohta on siin lahutatavad, sest otsingukiht on
eraldi mudel eraldi kaardiga.

## 6. Kärpimine ja indeksi hind

**Fakt:** Matryoshka treening 768/512/256 mõõtme peal. 256 mõõtme juures
keskmine biomeditsiiniline langus umbes 0,7 punkti (pilt -0,3, kliiniline
tekst -1,3, üksikrakk -1,8), tabelis 33 ülesande keskmine 65,46 pealt 64,78
peale, arvutusena -0,68 punkti. 512 juures 65,33, langus -0,13. 128 mõõdet
on toetatud, aga MRL lossis treenimata ja langus -4,26 punkti (61,20),
kliinilise teksti otsing kukub 47,31 pealt 39,96 peale.

Arvutusena: üks vektor float32-s on 768 mõõtme juures 3072 baiti, 256
juures 1024 baiti. Miljon kirjet on 3,07 GB vs 1,02 GB enne indeksi
üldkulu. Kärpimine ostab kolm korda väiksema indeksi 0,68 punkti eest
tootja keskmisel, aga langus ei ole ühtlane: tekst ja üksikrakk maksavad
rohkem kui pilt. Eesti kliinilise teksti puhul on just teksti rida see,
mis loeb, ja seda ei ole mõõdetud.

**Fakt:** kaart hoiatab kahte vaikset viga: fp16 annab NaN-e või vaikse
kvaliteedilanguse, kasuta bf16 või fp32; kärbitud vektor tuleb float32-s
uuesti normaliseerida, vahele jätmine halvendab järjestust ilma veata.
Mõlemad on serveerimise, mitte mudeli omadused, ja kuuluvad kaardile
samamoodi nagu pakis 88 kiirusprotokolli seadistused.

## 7. Litsents: avatud kaalud, suletud kasutus

**Fakt:** kaalud on HAI-DEF Terms of Use all (viimati muudetud 2024-11-15),
mitte Apache 2.0. Kood on Apache 2.0. Tingimuste tuum algtekstist:

- "Clinical Use" on igasugune kasutus patsientide diagnoosimisel või
  ravimisel, uurimus kaasa arvatud.
- Levitamine hõlmab hostitud teenust API või veebi kaudu; levitaja peab
  kasutuspiirangud edasi andma jõustatava sättena, andma tingimuste koopia
  ja vajadusel taotlema tervishoiu reguleerija loa.
- Keelatud on kasutus, mis võiks muuta Google'i meditsiiniseadme tootjaks,
  ja Prohibited Use Policy rikkumine.
- Tuletised hõlmavad destilleerimist väljundi ja vaheesituste kaudu;
  väljund ise tuletis ei ole ja Google väljundi omandit ei nõua.
- Rikkumisel või tootjaks lugemise riski korral võib Google lepingu
  lõpetada ja koopiad tuleb kustutada.

Ärilise kasutuse üldkeeldu tingimuste loetud osas ei ole; piir on kliiniline
kasutus ja reguleerija luba, mitte raha. See erineb pakis 133 Fish Audio
500k käibepiirist ja pakis 143 territooriumipiirangust.

**Teooria:** HAI-DEF on kolmas avatuse kuju detsembri registris Apache 2.0
ja oma litsentsi kõrvale: kaalud alla laetavad, kood avatud, kasutus
reguleeritud domeeni järgi. Mudel ise "meditsiinilist funktsionaalsust ei
paku" ja on arendaja tööriist; vastutus ja reguleerimine lükatakse
kasutuskohale. Register vajab litsentsi kõrvale välja: mis tegevus on
piiratud (hostimine, äriline, territoorium, kliiniline kasutus) ja kas
piirang liigub tuletistele edasi.

**Fakt:** eelkäija MedSigLIP (400M nägemine + 400M tekst, 448x448, 64
tekstitokenit) kuulutati 2026-12-17 repos legacyks, uueks arenduseks
suunatakse EmbeddingGemma for Biomedicine peale. Pensionivorm pakist 126
järgi: asendus soovitusega, vana jääb olemasolevatele rakendustele, stopi
kuupäeva ei ole.

## 8. Eesti nurk

**Fakt:** eesti keelt kaardil ei nimetata. Üldkeele säilimist mõõdetakse
MTEB multilingual v2 131 ülesande keskmisena; pakist 25 on teada, et 131
seas on üks eesti ülesanne (klassifitseerimine), aga selle rea skoori
kaardil eraldi ei ole. Eesti kliinilise teksti, lühendite ja käändevormide
käitumine on mõõtmata, mitte mõõdetud null.

**Tõenäoline:** tekstikodeerija pärib EmbeddingGemma 2 mitmekeelse aluse ja
5% üldandmed hoiavad seda osaliselt, aga biomeditsiiniline fine-tune on
ingliskeelsete korpuste peal (MIMIC, PubMed, BMJ, sünteetiline FHIR).
Eesti haigusloo otsing on seega lahtine küsimus, millele MTEB keskmine
vastust ei anna.

Mõõtmisprotokoll järjekorda, ühendab paki 86 eesti otsingu protokolli:

1. Eesti kliinilised lühendid ja terminid: 200 päringut (diagnoos, ravim,
   protseduur) eesti ja inglise keeles samade dokumentide vastu, Recall@5
   keele kaupa, prefiksiga ja ilma.
2. Käändevormi plokk: sama termin nominatiivis, genitiivis ja osastavas
   päringuna, kas järjestus püsib.
3. MTEB eesti rea eraldi lugemine, kui ülesande kaupa tabel avaldatakse;
   keskmine 59,31 ei asenda seda.
4. Kärpimise hind eesti tekstil: 768 vs 512 vs 256 samadel päringutel,
   tootja teksti langus -1,3 punkti 256 juures on võrdlusalus.
5. Enne iga jooksu HAI-DEF tingimuste kontroll: uurimiskasutus ilma
   patsientideta ei ole kliiniline kasutus tingimuste definitsiooni järgi,
   aga levitamine ja hostimine toovad piirangud kaasa.

## 9. Registri väljad sellest pakist

1. Checkpointi suurus, aktiivne suurus modaalsuse kaupa ja kohanemata osa
   eraldi ridadena; üks parameetriarv ei kirjelda modulaarset mudelit.
2. Serialiseerimise vorm bioloogilisele sisendile (geenijärjestus tekstina)
   tokenizeri välja kõrvale.
3. Võidumäära kõrvale komplekti valija ja treeningkorpustega kattuvate
   ülesannete osakaal; 32/33 ilma selleta on pealkiri.
4. Litsentsi piiratud tegevuse liik (kliiniline, hostimine, äriline,
   territoorium) ja edasiandmise kohustus tuletistele.
5. Vaikse serveerimisvea väli: täpsus (fp16 NaN), normaliseerimine pärast
   kärpimist, prefiksita sisend.

## 10. Uued teemad järjekorda

507. EmbeddingGemma for Biomedicine eesti kliinilise teksti katse paki 145
protokolliga: lühendid, käändevormid, kärpimise hind, MTEB eesti rida.
508. HAI-DEF perekonna register: MedGemma 2, MedSigLIP legacy, HeAR ja
EmbeddingGemma biomed ühes tabelis litsentsi, asenduse ja pensionivormiga.
509. Serialiseeritud bioloogia register: geenijärjestus, koodon, valk ja
aegrida tekstina keelekodeerija sisendis versus oma tokenizer, protokolli
vorm ja selle muutmise hind.
510. Otsingukihi hind õige vastuse kohta kliinilises RAG-is: 440M otsing +
26B generaator versus generaator üksi, tokenid ja viivitus mõõdetuna,
PubMedQA erandi põhjus.

## Allikad

- Google blogi, 2026-12-17: https://blog.google/innovation-and-ai/technology/health/embeddinggemma-biomed/
- Mudelikaart: https://huggingface.co/google/embeddinggemma-biomed
- HAI-DEF tingimused: https://developers.google.com/health-ai-developer-foundations/terms
- MedSigLIP repo legacy teade: https://github.com/Google-Health/medsiglip
- MedSigLIP dokumentatsioon: https://developers.google.com/health-ai-developer-foundations/medsiglip
- Uudiste kontroll 2026-12-18: https://www.aimorningbrief.dev/brief/2026-12-18
  ja https://news.ppvnx.com/tech/en/daily/2026-12-18
