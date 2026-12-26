# Pakk 310 — Earlybird-29M ennustav voog-ASR, DreamyAI-Open-Coder-4B kopeeritud kaart ja BenchLeaderi detsembri loendus

Kuupäev: 2026-12-23 11:42 EET. Järjekorra teema 13 (uued huvitava
omadusega asjad viimase aja uudistest). Rapid pakid A–H ja süntees 1
on valmis (pakid 01–09), seega see run võtab uudiste kihi.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga.

| Mudel / asi | Kes | Riik | Kuupäev | Tüüp | Parameetrid | Juurdepääs | Eesti keel |
|---|---|---|---|---|---|---|---|
| Earlybird-29M | Sahil Mahendrakar (üks autor) | avaldamata | kaalud HF-il 07.11.2026, paper 10.11, trending 22.12 | voog-ASR, sõna enne lõppu | 29M, 4-bit 16,8 MB | MIT, kaalud + kood | ainult inglise |
| DreamyAI-Open-Coder-4B | Sepeix (HF konto) | avaldamata | 22.12.2026 | koodi fine-tune Qwen3 baasil | 4 022 468 096 | kaalud HF-il FP16, litsents kaardil nimetamata | nimetamata |
| BenchLeader detsember | BenchLeader (indeks) | avaldamata | andmed 23.12.2026 seisuga | loendus + suhteline indeks | 401 mudelit järjestatud | CC BY 4.0 oma arvud | ei kohaldu |

## 1. Earlybird-29M: mediaansõna 90 ms enne sõna lõppu, hind on parandused

**Fakt (kuupäev).** See ei ole detsembri release: kaalud ilmusid
Hugging Face'il 07.11.2026, paper arXiv 2611.14421 on 10.11 ja
Product Hunti start 11.11. Detsembris liikus ta trending nimekirjas
(22.12 kajastus, umbes 1261 allalaadimist ja 126 meeldimist ühe
lugemise järgi; teine lugemine samal ajal 1,6k allalaadimist —
loendusmeetod ja hetk erinevad, seega arv on suurusjärk, mitte
täpne seis). LiteRT teisendus Androidile ilmus 20.12 kolmanda
käe alt, MIT sama mis originaalil. See on detsembri viies
kuupäevajuhtum atlases: trending kuupäev ei ole release kuupäev.

**Fakt (retsept).** Baas on Moonshine streaming Tiny (34M, MIT),
encoder-decoder 80 ms helitükkidega. Sõnavara kärbiti 19 007
inglise tokenini pluss kõik üksikmärgid, mudel 34M pealt 29M
peale (arvutusena -14,7 protsenti) ja kärbitud mudel jääb
originaalist iga testikomplekti peal 0,4 WER punkti sisse.
Treening lõikab iga lausungi juhuslikul 80 ms sammul — täpselt
see asend, kus voogmudel igal uuendusel on. Õpetaja destilleerimise
kadu rakendub ainult kohtadel, kus õpetaja on õige, ja kolm
vaikusekaadrit encoderi täiteks liigutavad mediaanvarasuse
-50 ms pealt -90 ms peale LibriSpeech test-clean peal. Arhitektuuri
ei muudetud ja tuleviku heli ei kasutata.

**Fakt (autori mõõtmine).** Sõna viivitus on esimene hetk, mil
referentsõna ilmub õiges kohas õigesti ja jääb lausungi lõpuni
muutumatuks, mõõdetuna sõna akustilise lõpu suhtes; negatiivne
tähendab ekraanil enne sõna lõppu. Samadel 67 LibriSpeech clean
lausungil: Earlybird mediaan -90 ms ja lõpp-WER 2,3 protsenti,
Moonshine Tiny runtime +270 ms / 3,9, Whistle +400 / 3,1,
Whisper base (ümberdekodeeritud iga 0,48 s) +90 / 2,3. Varasus
püsib kõigil kuuel ajastatud komplektil (-46 kuni -90 ms) ja
täiskomplektidel: -90 ms kõigil 2620 clean lausungil Moonshine
+296 vastu. Sõnadest 68,8 protsenti ennustatakse clean peal
õigesti enne lõppu (Moonshine 3,4, Whistle 9,1, Whisper base
25,4; alamkomplekt 50 lausungit, kus kõik neli andsid väljundi).
Kaheksa inglise Open ASR komplekti keskmine 4-bit versioonil
12,6 WER Moonshine runtime'i 14,4 ja Whistle 12,2 vastu;
täistäpsus 11,4. Üks Xeon Platinum 8488C CPU lõim: keskmine
39 ms iga 80 ms sammu kohta, p95 64 ms — arvutusena umbes
2,05x reaalajas keskmiselt, aga viivitusbenchmark töötlusaega
ei sisalda.

**Fakt (hind).** Varane väljund maksab parandustega: 1,29
tagasivõetud sõna iga räägitud sõna kohta clean peal (Moonshine
2,07, Whistle 0,16, Whisper base 0,39) ja 2–6 spontaansel või
mürarikkkel kõnel. Taustakõne 10 dB juures WER 32,0 Whisper
base 8,9 vastu. Ainult inglise keel; kalibreerimine laguneb
domeenivälisel käskluskõnel (SLURP ECE 8,8 vastu 3,7–5,5
tavalises). Sõltumatu kordus: üks 2018. aasta i5 katse 06.12
andis lõpp-transkripti 0,16 s pärast kõne lõppu Nemotron 3.5
0,36 vastu ja inglise sõnasobivuse 96 protsenti, hindi 0
protsenti — suund kinnitab, protokoll on teine.

**Teooria.** Viivitus ei ole siin riistvara ega suuruse küsimus,
vaid treeningjaotuse küsimus: mudel, mida treenitakse lõigatud
lausungitel, õpib vastama enne tõendi lõppu, ja hind ilmub
paranduste, mitte WER-ina. Register vajab voogmudeli kaardile
kolme välja koos: mediaanviivitus märgiga, parandused sõna
kohta ja lõpp-WER — üks ilma teiseta on poolik number. Eesti
tee oleks sama retsept eesti voog-ASR baasi peal (pakid 63, 84),
aga sõnavara kärpimine 19k peale on inglise keele arv: eesti
käändevormide hulk (pakid 75, 86) teeb kärpimise hinna teise
küsimuse ja see tuleb eraldi mõõta.

## 2. DreamyAI-Open-Coder-4B: 3B ja 4B kaart on sama kaart

**Fakt (kaart, 22.12).** Sepeix/DreamyAI-Open-Coder-4B on
koodile suunatud fine-tune, baas kaardi järgi unsloth/Qwen3-4B
base "peamiselt arhitektuuri jaoks", 4 022 468 096 parameetrit,
treeningkontekst 32k, FP16 safetensors, teadmiste piir detsember
2026. Kaart lubab paremat reasoningut C++, C#, Rusti ja Pythoni
koodis ning pöördprojekteerimises, thinking lüliti Qwen3 vormis.
Litsentsi kaart ei nimeta, treeningandmeid ega samme ei nimeta,
eesti keelt ei nimeta.

**Fakt (tootja mõõtmine, oma komplektid).** DreamyAI-Open-Quick-1.0
on kaardi enda sõnul lühike sanity-check ekspordi ajal:
reasoning umbes 58, juhiste järgimine umbes 87, kood umbes 74,
koodi reasoning umbes 68 protsenti. Teine komplekt
DreamyAI-Knowledge-Fast1.0: teadmiste reasoning umbes 68,
hallutsinatsioonid 23 protsenti, kaart ütleb ise, et mudel
hallutsineerib peamiselt üldteadmiste küsimustel. Ülesannete
arvu, promptide ega kontrollijat kumbki komplekt ei avalda,
seega protsentidel ei ole nimetajat.

**Fakt (kopeerimine).** Päev varem, 21.12, ilmus
Sepeix/DreamyAI-Open-Coder-3B sama baasi, sama parameetrite arvu
4 022 468 096, sama 32k konteksti ja samade nelja Quick skoori
(58/87/74/68) kaardiga. Nimi ütleb 3B, kaart ütleb 4,02B.
Arvutusena on kahe release'i kaardiväited identsed 4/4 skoori ja
parameetrite arvu osas; kas kaalud erinevad, kaardilt ei selgu
ja seda siin ei kontrollitud (kaale alla ei laeta).

**Teooria.** See on unofficial kihi tavaline vorm detsembris:
üks konto, üks baas, mitu nime, oma benchmark ilma nimetajata ja
litsentsiväli tühi. Atlase jaoks ei ole küsimus, kas 74 protsenti
on tõsi, vaid et kaart ei anna vahendeid selle kontrollimiseks —
erinevalt Earlybirdist, kus iga number kannab komplekti, suurust
ja võrdlusmudelit. Register vajab kaardikvaliteedi välja:
nimetaja olemas või puudub, litsents olemas või puudub, sama
kaardi kordus teise nime all. Loendusmeetodina: HF repo ei ole
mudel, kui kaks repot jagavad üht kaarti.

## 3. BenchLeader detsember: 27 release'i, 41 protsenti avatud, indeks liigub meetodiga

**Fakt (loendus, 23.12 seis).** BenchLeader jälgib detsembri
release'e oma nimekirja sees: 27 mudelit release kuupäevaga
01.–23.12, neist 15 juba indeksis järjestatud ja 11 teadaoleva
litsentsiga mudelist avatud kaaludega — lehe tekst ütleb "11 of
the 27 with a known licence (41%)", arvutusena 11/27 on 40,7
protsenti, aga nimetaja sõnastus jätab lahtiseks, kas 27 on
kõik või ainult teadaoleva litsentsiga. Loendusreegel on
kirjas: dateeritud checkpoint loeb oma mudelina, serveerimisaste,
dateeritud nimekiri ja hosti ehitus olemasolevast mudelist ei
loe. Järjestatud mudeleid on 401. Võrdluseks atlase enda
loendusmeetod pakist 11 ja Epoch pakist 183: igaüks mõõdab eri
asja ja 27 on BenchLeaderi jälgitav hulk, mitte detsembri
kõikide mudelite arv.

**Fakt (indeks).** Indeks on suhteline: iga päev asetab iga
mudeli selle päeva välja suhtes, 50 on keskmine mudel, seega
punkt ühel kuupäeval ei ole sama mõõdupuu teisel. Leht võrdleb
kuupäevi koha, mitte punkti järgi. Tipp 23.12: Claude Opus 5.6
87,6, Fable 5.2 ja Sonnet 5.6 mõlemad 84,6, GPT-6.3 Astra 81,2,
Gemini 4 Neon 80,7 (30.11 esikoht 83,4 peal). Neli uut mudelit
top 10 sees. Suurim langus top 50 sees väljasuhtes Qwen4 Max
-5,1 punkti 66,5 peale, koht 31. USA parim koht 1, Hiina parim
Kimi K3.2 Flash koht 28 (66,9), vahe 20,7 punkti; 30.11 olid
kohad 1 ja 15. Odavaim top 5 sees Sonnet 5.6 segahinnaga
4,00 USD 1M tokenit (kolm sisendit ühe väljundi vastu),
top 10 odavaim Gemini Helium 3,00. Top 10 mediaankiirus
115 tok/s, kiireim Helium 235; kiirused ja hinnad on teiste
mõõdetud ja leht ütleb, et need ei ole taaskasutuseks, oma
arvud on CC BY 4.0.

**Fakt (meetod liigub kuu sees).** Indeksi meetod muutus
detsembris kolm korda: v1.7 04.12, v1.8 09.12, v1.9 18.12, ja
lehe arvud on salvestatud praeguse meetodi järgi. Ajalugu algab
08.09.2026, esimene kuu raportiga on oktoober, sest kuu vajab
eelneva päeva ajalugu. Leht ehitatakse iga tund ümber kuni
31.12, pärast seda jääb URL kuu lõppseisuks. Indeks kasutab
ainult sõltumatute benchmarkide avaldajaid, mitte tootja
stardinumbreid, lehe enda väitel.

**Teooria.** Kolm asja koos näitavad detsembri kolme tõendikihti:
paper koos nimetajatega (Earlybird), kaart ilma nimetajata
(DreamyAI) ja indeks, mis keeldub tootja numbritest, aga muudab
oma meetodit kolm korda kuu sees (BenchLeader). Kõik kolm on
kasutatavad, kui iga arvu kõrval on meetod ja kuupäev; ükski ei
ole kasutatav pealkirjana üksi. Registri väli: tõendi kiht
(paper / kaart / indeks / tootja teade) ja meetodi versioon
skoori kõrvale, sama loogika nagu pakkide 68 ja 183 juures.

## Loendus

Loendusmeetod: selles pakis käsitletud katmata asjad uudiste
kontrollist 2026-12-23 11:42 EET; Kimi K3.2 Flash, GPT-6.2 Cyber,
Opus/Sonnet 5.6 ja Mistral 5 olid juba pakkides 260, 263, 271 ja
139, seega siin ei korrata. Katmata 3, uusi keelemudeleid 1/3
(DreamyAI; Earlybird on kõnemudel, BenchLeader loendus),
kaalud väljas 2/2 mudelil (Earlybird MIT, DreamyAI litsentsita),
sõltumatu skoor 1/3 (BenchLeaderi indeks tootja numbriteta,
Earlybirdil üks sõltumatu katse teise protokolliga), eesti keel
0/3. Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib,
3,6T treening lubatud 24.12.

Järjekorda: 1018 Earlybirdi retsept eesti voog-ASR peal ja
sõnavara kärpimise hind käändevormidele, 1019 DreamyAI perekonna
repo loendus ja kaalude erinevus 3B/4B vahel räsi järgi ilma
allalaadimiseta, 1020 BenchLeaderi detsembri lõppseis 01.01.2027
ja meetodi versiooni mõju kohtadele.

## Allikad

- https://www.airadar.tv/ai-radar/huggingface/zz-hf-2026-12-22-2
- https://www.alphaxiv.org/abs/2611.14421v1
- https://www.aimodeling.com/en/news/slug/earlybird-29m-predictive-streaming-asr
- https://huggingface.co/sahilmahendrakar/Earlybird-29M/tree/main
- https://huggingface.co/mlboydaisuke/Earlybird-29M-LiteRT
- https://www.agentropic.ai/blog/local-models/earlybird-29m/
- https://huggingface.co/Sepeix/DreamyAI-Open-Coder-4B
- https://huggingface.co/Sepeix/DreamyAI-Open-Coder-3B
- https://www.benchleader.com/reports/2026-12
- https://www.aidaynews.com/tracker
