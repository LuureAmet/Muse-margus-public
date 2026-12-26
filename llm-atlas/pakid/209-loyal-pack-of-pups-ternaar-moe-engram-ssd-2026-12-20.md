# Pakk 209 — Loyal Pack of Pups: ternaarne MoE ja SSD peal elav Engram

Kuupäev: 2026-12-20 07:57 EET. Uudiste kontroll: 19.–20.12 lipulaevad
(INTELLECT-4, Glimmer 1.5, Cascade-3, Mistral 5) on pakkides 168, 175,
177 ja 139 juba kaardistatud. Uus kaardivääriline on Loyal AI Pack of
Pups, mis ilmus Hugging Face'il 17.–19.12 ja mida atlas veel ei kata.
Järjekorra teema 287 (Loyal 6GB ternaar 27B peal) on teine mudel;
see pakk ei asenda seda.

## Mudeli kaart

| Väli | Pack of Pups |
|---|---|
| Nimi | Loyal Pack of Pups |
| Firma / riik | Loyal AI / riik kaardil nimetamata |
| Release | repo loodud 17.12.2026, kaalude commit 19.12.2026 (teisejärgulise kokkuvõtte järgi) |
| Tüüp | tekst sisse, tekst välja; mõtlemine ja tööriistakutsed sees, nägemine eemaldatud |
| Arhitektuur | MoE, 40 kihti, igas 256 eksperti + 1 jagatud ekspert; tokeni kohta 8 marsruuditud + 1 jagatud |
| Parameetrid | 35B kokku, umbes 3B aktiivne tokeni kohta; lisaks Engram tabel 20,5B kirjet |
| Kontekst | ametlik serveerimisnäide 131 072; kogukonna GGUF jooks 262 144 (vt all) |
| Treeningandmed / meetod | avaldamata; kaart ütleb ainult, et kaalud on muudetud ja mudel treenib Loyali harnessis edasi |
| Juurdepääs / litsents | kaalud avalikud, Apache 2.0; baas Qwen4-35B-A3B samuti Apache 2.0 |
| Äpid / kasutus | kohalik isiklik assistent; Loyal Maci äpp kutsega |
| Huvitav omadus | eksperdid ternaarsed (-1/0/+1), Engram n-gram tabel SSD peal, aktiivne osa voogedastatakse kettast |
| Päritolu | Qwen4-35B-A3B tuletis, nägemisosa maha võetud |
| Staatus | elus; praegune revisjon on factuality checkpoint, skoorid eelmiselt checkpointilt |
| Keeled | kaardil nimetamata; eesti keel nimetamata |
| Silt | Fakt (tootja kaart ja leht), kiirused tootja ja kogukonna mõõtmisel eraldi märgitud |

## 1. Suurus: kolm arvu, kolm tähendust

**Fakt (tootja kaart, detsimaalsed GB kettal):**

| Osa | Salvestus | Pack of Pups | 16 bitti |
|---|---|---:|---:|
| Eksperdid, 32,2B kaalu | ternaarne | 8,71 GB | 64,42 GB |
| Attention, jagatud kihid, tokenizer | enamasti 8-bitine | 2,92 GB | 5,65 GB |
| Engram, 20,5B kirjet | ternaarne | 4,42 GB | 40,96 GB |
| Kokku | | 16,05 GB | 111,04 GB |

**Fakt (arvutusena):** 111,04 / 16,05 = 6,92, tootja "6,9 korda
väiksem" peab. Ekspertkaalu hind on 8,71 GB x 8 / 32,2B = 2,16 bitti
kaalu kohta ja Engrami kirje hind 4,42 x 8 / 20,5 = 1,72 bitti.
Ternaarse väärtuse teoreetiline põrand on log2(3) = 1,585 bitti, nii
et eksperdid maksavad põranda peale umbes 36 protsenti lisaks
(skaalad ja sammu koodid, vt osa 4) ja Engram umbes 9 protsenti.

**Fakt:** parameetrite arv ja kirjete arv ei ole sama nimetaja.
Mudel on 35B parameetrit, Engram tuleb selle peale lisaks: kokku
55,5B salvestatud väärtust 16,05 GB sees on arvutusena 2,31 bitti
väärtuse kohta, aga see segab 8-bitise attentioni ternaarse osaga.
Register peab hoidma kolm arvu eraldi: parameetrid, tabeli kirjed,
bitti väärtuse kohta osa kaupa.

**Tõenäoline:** Engram on sama perekonna nähtus nagu Qwen4-Max
328B n-gram tabel pakist 203 ja Nex-IC-Flash 51B tabel pakist 181:
teadmine kolib kaaludest otsingutabelisse, mida loetakse ridade
kaupa. Vahe on skaala ja koht: siin on tabel 20,5B kirjet ehk
arvutusena 58,6 protsenti mudeli parameetrite arvust ja see elab
SSD peal, mitte GPU mälus.

## 2. Skoorid: keskmine peidab ühe suure languse

**Fakt (tootja mõõtmine, mõlemad mudelid samadel testidel, baas
16 bitil; skoorid esimeselt checkpointilt, factuality uuenduse
järel kordamata; matemaatika keskmisest väljas):**

| Test | Pack of Pups | Qwen4 35B | Säilinud | Vahe punktides |
|---|---:|---:|---:|---:|
| τ²-bench | 78,8 | 79,9 | 99% | -1,1 |
| τ³-bench | 71,9 | 77,8 | 92% | -5,9 |
| BFCL v4 | 67,2 | 70,4 | 96% | -3,2 |
| IFEval | 80,0 | 87,1 | 92% | -7,1 |
| IFBench | 41,0 | 53,0 | 77% | -12,0 |
| MuSR | 63,3 | 66,4 | 95% | -3,1 |
| MBPP+ | 65,3 | 70,9 | 92% | -5,6 |
| Keskmine säilinud | | | 92% | |

**Fakt (arvutusena):** säilinud protsentide keskmine on
(99+92+96+92+77+95+92)/7 = 91,9 protsenti, tootja 92 peab.
Tootelehe väide "agendiülesannetel 96 protsenti" on kolme testi
(τ², τ³, BFCL) keskmine (99+92+96)/3 = 95,7, ümardatult 96.
Mõlemad arvud on õiged, nimetajad erinevad: 7 testi versus 3 testi.

**Teooria:** langus ei ole ühtlane. Tööriistade ja kliendiülesannete
read säilivad 92–99 protsenti, aga uute reeglite järgimine (IFBench)
kaotab 12,0 punkti ehk 22,6 protsenti baasi skoorist. Kui ternaarne
surumine ja Engram säilitavad harjunud mustreid paremini kui värsket
reeglite sidumist, on see sama kuju nagu pakis 206, kus detektor
ennustas teise detektori otsust, mitte päritolu. Kontroll on
sõltumatu IFBench ja eesti juhiste test, mitte tootja keskmine.

**Fakt:** praegune revisjon muutis 22 attention projektsiooni
ajaloofaktide keeldumiste pärast; eksperdid, Engram, tokenizer ja
failivorm jäid samaks. Kaart hoiatab ise, et kuupäevad, arvud ja
omistamised võivad ikka valed olla. Praegune checkpoint on seega
mõõtmata: skoorid kuuluvad eelmisele.

## 3. Mälu ja kiirus: allalaadimine ei ole jooksumälu

**Fakt (tootja mõõtmine, MacBook Pro M5 Max; prefill umbes
1000 tokeni prompt, decode lühike küsimus):**

| Režiim | Mälu | Prefill tok/s | Decode tok/s |
|---|---:|---:|---:|
| CPU, aktiivsed kaalud SSD-lt | 3,4 GB | 21 | 14 |
| CPU, eksperdivahemäluga | 3,9 GB | 20 | 18 |
| GPU, kõik eksperdid mälus, Engram SSD-l | 12,4 GB | 860 | 71 |
| GPU, kõik mälus | 15,7 GB | 1310 | 108 |

**Fakt (arvutusena):** täismälu GPU režiim on CPU SSD režiimist
decode'is 108/14 = 7,7 korda kiirem ja mälu 15,7/3,4 = 4,6 korda
suurem. Eksperdivahemälu lisab 0,5 GB ja tõstab decode'i 14 pealt
18 peale ehk 28,6 protsenti; tootja ütleb tabamuseks umbes 6
kümnest. Apple Watch Ultra 4 väide on 0,47 tok/s tootja lehel,
sõltumatult kontrollimata.

**Fakt:** ametlik kiirtee ei jookse ternaarselt. Kaardi quick start
pakib mudeli lahti 16-bitisse kausta, mis vajab umbes 112 GB vaba
ketast allalaadimise peale, ja serveerib vLLM 0,35.0 ühe H200 peal
kontekstiga 131 072. Ternaarne kuju on transpordivorm, kuni
runtime seda otse loeb.

**Fakt (kogukonna mõõtmine, DogukanUrker GGUF repack 19.12):**
bit-täpne ümberpakkimine 17,1 GB GGUF faili hoiab kaalud ternaarsena
llama.cpp patchiga. Ühel RTX 3060 12GB ja 16GB RAM-iga, kontekst
262 144, q4_0 KV: decode lühikeses vestluses 36–37,5 tok/s, pärast
14K prompti 33, pärast 110K prompti 22; prefill 300–430 tok/s;
VRAM 11,8 GB, 11 kihi eksperdid RAM-is (umbes 2,5 GB), Engram
SSD-l. Autor ütleb ise, et benchmarke selle faili peal jooksnud ei
ole ja skoorid kuuluvad Loyali vLLM teele. Stock llama.cpp faili
ei lae; vaja on PrismML fork pluss patch.

**Teooria:** siin kordub paki 179 chonk.cpp ja paki 208 3FS muster
tarbijariistvara skaalal: MoE aktiivne osa on väike (3B/35B =
arvutusena 8,6 protsenti), nii et ülejäänu võib elada aeglasemas
mälus. Hind liigub mälu pealt ketta ja vahemälu tabamuse peale.
Registri väli ei ole enam ainult faili suurus, vaid neli arvu:
allalaadimine, lahtipakitud suurus, jooksumälu režiimi kaupa,
vahemälu tabamus.

## 4. Kuidas ternaarne tegelikult salvestatud on

**Fakt (kogukonna repack'i kaart, Loyali failivormi kirjeldus):**
ekspertkaal on skaala x trit x M, kus M tuleb 2-bitise sammu koodi
ja grupi nullist erinevate trittide arvu järgi neljast tasemest;
skaala on fp16 iga 256 kaalu kohta, sammu kood iga 4 kaalu kohta,
kaalud on pööratud baasis ja runtime rakendab Hadamardi teisendust
aktivatsioonidele. Engram on ternaarsed 128 reaga plokid fp16
skaalaga. Attention ja jagatud osad on 8-bitised koodid fp16
skaalaga iga 128 kohta.

**Fakt (arvutusena):** see seletab 2,16 bitti ekspertkaalu kohta:
1,585 bitti triti informatsiooni, pluss sammu kood 2 bitti iga 4
kaalu kohta ehk 0,5 bitti kaalu kohta, pluss skaala 16/256 = 0,0625
bitti. Kokku umbes 2,15 bitti, mis klapib mõõdetud 2,16-ga.
"Ternaarne" ei tähenda seega kolme taset lõplikus väärtuses:
sammu kood annab neli suurustaset triti märgi peale.

**Tõenäoline:** meetod, kuidas Qwen4 kaalud ternaarseks said
(kvantiseerimisjärgne surumine, treening teadlikuna, destilleerimine),
ei ole kaardil ega lehel avaldatud. Ilma selleta ei saa öelda, kas
92 protsendi säilimine on surumise või lisatreeningu teene.
Võrdlus teema 287 Loyal 6GB mudeliga ja Bonsai perekonnaga vajab
seda välja.

## 5. Litsents ja päritolu

**Fakt:** Apache 2.0 nii tuletisel kui baasil, kaalud avalikud ja
väravata. See on puhas ahel võrreldes pakkide 190 ja 196
mitteäriliste tuletistega ja paki 139 käibepiiriga MIT variandiga.
Nägemisosa ja MTP pea on eemaldatud; mudel on tekstimudel, kuigi
baas on multimodaalne. Keeled on nimetamata, eesti number puudub.

## Kokkuvõte registrile

Kolm välja mudeli kaardile: bitti väärtuse kohta osa kaupa koos
skaala ja sammu koodi hinnaga (2,16 / 1,72 / 8), tabeli kirjete arv
parameetrite kõrval (20,5B Engram 35B mudeli peal) ja jooksumälu
režiimi kaupa koos vahemälu tabamusega (3,4–15,7 GB, tabamus umbes
60 protsenti). Arvud loendusmeetodiga: suurused tootja kaardi
detsimaalsetes GB-des, skoorid tootja seitsme testi mõõtmisel
esimeselt checkpointilt matemaatikata, kiirused tootja M5 Max
mõõtmisel ja kogukonna RTX 3060 mõõtmisel eraldi. Uudised:
ülejäänud 19.–20.12 lipulaevad juba pakkides; järjekorda 707–709.

## Allikad

- Loyal AI mudeli kaart (algallikas):
  https://huggingface.co/LoyalAI/Pack-of-Pups
- Loyal AI tooteleht, mälu- ja kiirusrežiimid (algallikas):
  https://loyal.ai/packofpups
- Kogukonna GGUF repack ja failivormi kirjeldus:
  https://huggingface.co/DogukanUrker/Pack-of-Pups-PTQ1_S-GGUF
- Teisejärguline kokkuvõte kuupäevadega:
  https://aiexplorershub.com/news/2026-12-20-loyal-ai-publishes-pack-of-pups-a-35b-ternary-mixture-of-experts-model-built-on/
