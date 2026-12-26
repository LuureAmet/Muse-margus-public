# Pakk 224 — Matilda Quokka 1 retrofit ja CellGemma jääk

Kuupäev: 2026-12-20 19:12 EET. Järjekorra teemad 402 ja 393, mõlemad
katmata kaardid. Uudiste kontroll: 19.–20.12 lipulaevad on juba
pakkides 140–223, uut katmata ei leitud. Sildid: Fakt / Tõenäoline /
Teooria. Arvutused on märgitud sõnaga arvutusena.

## 1. Kaks kaarti ühes tabelis

| Väli | Matilda Quokka 1 | CellGemma |
|---|---|---|
| Firma / riik | Maincode, Austraalia (Melbourne) | Google DeepMind, USA |
| Release | 17.12.2026, pilt lisandus 18.12 | 01.12.2026 |
| Tüüp | reasoning, tekst+pilt sisse, tekst välja | raku häirituse ennustus |
| Arhitektuur | dense 96 kihti, Relay ühendus | Gemma 4 E4B dense, 42 kihti + MLP dekodeerijad |
| Parameetrid | 39,1B + 0,46B pilditorn | 4,5B efektiivne, 8B koos embeddingutega |
| Kontekst | 262 144 | 16K |
| Juurdepääs | Apache 2.0 kaalud, oma kood | Apache 2.0 kaalud, HF/Colab/AI Studio |
| Päritolu | kahe Qwen 27B kihid, ei eeltreenitud nullist | Gemma 4 E4B + 19 881 geenitokenit |
| Eesti keel | nimetamata | ei kohaldu, geeninimed |
| Staatus | elus, mootoritugi pluginatega | elus, uurimisvahend, kliiniline kasutus keelatud kaardil |

## 2. Matilda Quokka 1: mudel, mida ei eeltreenitud

**Fakt:** Kaart ütleb ise: retrofit transformer. Eesmine osa ühe Qwen
27B, tagumine osa teise Qwen 27B kihid, vahel uus Relay kiht, mis
kaardistab peidetud oleku tagumise osa oodatud kujule. Nii jookseb üks
võrgu etapp kaks korda eri kaaludega. Neli faasi: Relay sobitus,
jätkuv eeltreening (midtraining), SFT kontrollitud reasoning-jälgedel,
RL verifierite tasuga. Esimesed kaks faasi kokku umbes 8800 GPU-tundi
AMD Instinct MI355X peal, tootja hinnangul 240–580 korda vähem kui sama
arhitektuuri nullist eeltreening. SFT ja RL ei ole 8800 sees ja doonorite
eeltreening samuti mitte.

**Fakt:** Sõltumatu kaalude lugemine (Sulat, 17.12): kihid 0–43 on
bititäpselt Qwen3.8-27B, kihid 44–95 vastavad Qwen3.6-27B kihtidele
12–63 edasise treeningu nihkega. Relay on üks 5120 x 5120 maatriks
pluss bias float32 kujul pärast kihti 43, kaugus ühikmaatriksist 0,89
ühikmaatriksi enda suurust — see ei ole läbilask. Arvutusena on Relay
26,2M parameetrit ehk 0,067 protsenti 39,1B-st: uus osa on tühine,
töö teeb ühendus ja jätkutreening. Eesmine osa on arvutusena 45,8
protsenti kihtidest, tagumine 54,2 protsenti.

**Fakt:** Skoorid on tootja enda harness, 13 avatud mudelit samade
seadetega (temperatuur 1,0, thinking sees, kuni 64 000 väljundtokenit,
range vastuse väljalugemine, LLM kohtunikku ei ole). 24 benchmarki
keskmine 88,1 versus Qwen3.8-27B 87,1 ja Qwen3.6-27B 86,0; vahe
Qwen3.8 vastu +1,0 punkti, 95 protsendi bootstrap intervall 0,5–1,5.
Mõlemast doonorist ees 16 benchmarkil, taga kolmel: HumanEval+,
MATH-500, MedQA. Matemaatika 93,8 ja kood+tööriistad 90,7 on tabeli
tipud, teadus+üldteadmine 82,1 kaotab Qwen3.5-397B 84,2-le.

**Fakt:** Agentne osa on segasem. SWE-bench Verified 73,8 protsenti
(500 ülesannet, üks katse) versus Qwen4-35B-A3B 72,6, vahe 1,2 punkti
ilma olulisuse testita. Terminal-Bench 2.1 71,2 versus 70,0, kolm
katset ülesande kohta ja 300 000 väljundtokeni eelarve, Quokka
katsetel puudus kümne minuti ühe kutse piir, mis teistel esimesel
jooksul oli — kaart ütleb selle ise välja. SWE-bench Pro 62,9 versus
Qwen4-35B-A3B 75,2, arvutusena -12,3 punkti. Üks harness, kolm
erinevat vastust küsimusele, kas retrofit võidab.

**Fakt:** Hind liigub ehituselt serveerimisele. Inferents maksab
tootja sõnul umbes 1,48 korda 27B mudeli tokeni arvutust, kaalud
79,2 GB bf16. Ühel MI355X-l 59 tok/s üks voog ja umbes 1100 tok/s 32
vooga, ühel H200-l 44 ja umbes 1100, tootja mõõtmisel. Stock mootor
seda ei lae: Transformers vajab trust_remote_code, vLLM ja SGLang
oma pluginat, llama.cpp oma quokka arhitektuuri patchi, GGUF failid
(Q4_K_M kuni Q8_0) on olemas aga stock llama.cpp peatub veaga
unknown model architecture. SGLang serveerib ainult teksti, pilt
töötab vLLM pluginas ja Transformersis. Kontekst 262 144 on
konfiguratsioon, kvaliteeti täispikkusel mõõdetud ei ole, hindamine
jäi prompt pluss 64 000 väljundi sisse.

**Teooria:** Retrofit on merge perekonna uus liige pakkide 15 ja 46
kõrvale: mitte kaalude keskmine ega kihtide kuhjamine samast mudelist,
vaid kahe eri põlvkonna õmblus ühe maatriksiga. Register vajab
doonorite kihtide vahemikke, muutmata kihtide osakaalu, ühenduse
parameetrite arvu ja ehituse GPU-tundide ulatust (millised faasid
sees). Eesti mõõtmine ja GGUF patchi ülesvoolu jõudmine jäävad
järjekorda, kaart eesti keelt ei nimeta.

## 3. CellGemma: mudel ennustab ainult jääki

**Fakt:** CellGemma (Google DeepMind, 01.12.2026, Apache 2.0) ennustab,
kuidas inimraku geenide aktiivsus muutub ravimi, CRISPR häirituse,
tsütokiini või kliinilise ravi järel. Alus Gemma 4 E4B, 4,5B
efektiivset ja 8B parameetrit koos per-layer embedding tabelitega,
42 kihti, 16K kontekst. Sõnavara 282 025 tokenit: 262 144 baasi pluss
19 881 HGNC valgukodeeriva geeni tokenit, arvutusena 7,05 protsenti
sõnavarast. Üks geen on üks token, rakk on tema 1000 kõige
väljendunuma geeni järjestatud nimekiri.

**Fakt:** Süsteem on kaheastmeline. Keelemudel väljastab järjestatud
geenide nimekirja pluss/miinus märgiga populatsiooni keskmise nihke
suhtes. Väike MLP dekodeerija andmestiku kaupa teeb sellest pidevad
väljenduse ja log-fold-change vektorid. Järjekorra teema 393 ütles 13
dekodeerijat, sõltumatu lugemine loendab kaardil 10 nimega
dekodeerijat (tahoe, l1000, emeraldbay, sciplex, nadig/replogle, vcc,
norman, parse, dong, tisch) — loendus lahkneb, register võtab
nimekirja, mitte arvu. Treening: üle 564M üksikraku profiili, umbes
500B tokenit, arvutusena umbes 887 tokenit profiili kohta; fine-tune
10 andmestikul, 15 905 häiritust, 235 rakuliini, 20 koe sugupuud.

**Fakt:** Mudel ei ennusta kogu profiili, ainult jääki pärast keskmise
nihke lahutamist. Pealkirja number: 48,9 protsenti saavutatavast
signaalist Pearson delta mõõdikus 32 kõrvale pandud jaotusel versus
keskmise nihke 32,7, vahe arvutusena 16,2 punkti ja suhe 1,50 korda.
Kaine number samas raportis: Normalized Recovery 0,466 versus 0,389
ja Benchmark Score 0,818 versus 0,794, vahe arvutusena 0,024. Lineaarne
Rhaister saab 0,516 Normalized Recovery kitsamal kattuvusel. Kõik 32
jaotust võidab keskmist nihet, aga sõltumatu audit kaardi ridade peal:
7 võitu 32-st jääb kombineeritud veapiiride sisse, 20 ületab kahekordsed
piirid. Kasu on suur uue häirituse ja uue mehhanismi juures, väike uue
rakuliini ja uue doonori juures, vahed 0,02–0,07.

**Fakt:** Märglabori katse on prospektiivne: umbes 19 880 geenide
mahavaigistust ja 15 000 ühendit virtuaalselt, viis valitud ühendit
lauale, ükski ei olnud treeningu ega hindamise andmetes. NVP-BHG712
tõstis pinna GPNMB-d kõigis kolmes kilpnäärme kartsinoomi liinis ja
parandas CAR T tapmist kahes, marimastat ja DMH-1 ühes liinis.
Preprint ei ole eelretsenseeritud, andmed on vähiliinide ja
immuunrakkude poole kaldu, kaart keelab kliinilise kasutuse.
Allalaadimised kontrolli ajal: baasrepo 14 517, kogukonna GGUF
20 811, arvutusena 1,43 korda rohkem — esimene soov on jooksutada
oma riistvaral.

**Teooria:** CellGemma on pakis 91 CodonFM/ESM3 liini kolmas vorm:
mitte järjestuse keelemudel ega struktuur, vaid oleku ülemineku
mudel, kus baasjoon antakse promptis kaasa ja mudel õpib ainult
parandust. Sama muster kehtib tekstis: RAG annab keskmise vastuse,
mudel parandab jääki. Register vajab väljundivormi välja (järjestatud
nimekiri versus pidev vektor), dekodeerija nimekirja ja baasjoone
nime, sest skoor ilma baasjooneta ei tähenda midagi.

## 4. Ühine joon

**Teooria:** Mõlemad release'id ehitavad olemasoleva peale ja maksavad
väikese uue osa eest: Quokka üks maatriks kahe doonori vahel,
CellGemma geenitokenid ja dekodeerijad Gemma peal. Mõlemal on avatud
kaalud Apache 2.0 all ja mõlemal on kitsaskoht mujal kui litsentsis:
Quokkal mootoritugi, CellGemmal andmestikupõhine dekodeerija ja
kliinilise kasutuse keeld kaardil. Loendusmeetod: kaks kaarti, kaalud
avatud 2/2, sõltumatu skoor 0/2 täielikuna (Quokka kaalude lugemine ja
CellGemma ridade audit on osalised kontrollid), eesti keel nimetatud
0/1 kohalduvast.

## 5. Kuumad leiud

1. **Fakt:** Quokka eesmine 44 kihti on bititäpselt Qwen3.8-27B ja
   Relay on 26,2M parameetrit arvutusena 0,067 protsenti mudelist;
   8800 GPU-tundi katab ainult Relay ja midtrainingu. Miks oluline:
   uue põlvkonna mudeli ehitushind võib olla doonorite õmblus, aga
   serveerimine maksab 1,48 korda iga tokeni pealt edasi.
2. **Fakt:** Quokka võidab doonoreid 24 benchmarki keskmises +1,0
   punktiga intervalliga 0,5–1,5, aga kaotab SWE-bench Pro 62,9
   versus 75,2 Qwen4-35B-A3B-le. Miks oluline: üks harness ei tee
   ühte vastust, agentne skoor sõltub ülesande vormist.
3. **Fakt:** CellGemma pealkiri 48,9 versus 32,7 protsenti signaalist
   ja kaine Benchmark Score 0,818 versus 0,794 on sama tabeli kaks
   lugemist; 7 võitu 32-st jääb veapiiride sisse. Miks oluline:
   normaliseerimise valik on osa skoorist, registrisse kuulub mõõdiku
   nimi ja baasjoon.
4. **Fakt:** CellGemma dekodeerijaid on nimekirjas 10, järjekorra
   märge ütles 13; GGUF allalaadimisi 20 811 versus baas 14 517.
   Miks oluline: loendus nimekirja järgi, mitte mälu järgi, ja
   kogukonna kvant on esimene kasutuskanal ka biomudelis.
5. **Teooria:** Õmblus ja jääk on sama majandus: maksa ainult selle
   eest, mida olemasolev ei tea. Register vajab doonori kihtide,
   ühenduse suuruse, baasjoone ja väljundivormi välju.

## 6. Järjekorda

755. Quokka eesti mõõtmine EstLLM 8 testiga ja GGUF patchi ülesvoolu
     jõudmine llama.cpp-sse; retrofit teistel laboritel loendusega
     (pakk 224, teema 402 jääk).
756. CellGemma dekodeerijate arv 10 versus 13 algallikast ja uue
     andmestiku dekodeerija treenimise hind; CodonFM/ESM3/CellGemma
     kolm vormi ühes tabelis (pakk 224, teema 393 jääk).
757. Õmblusmudelite register: retrofit, frankenmerge, kihtide
     kuhjamine ühe tabelina doonorite, muutmata osa ja ühenduse
     suurusega loendusmeetodiga (pakk 224).
758. Jäägi ennustamine tekstis: baasjoon promptis pluss parandus
     versus täisväljund, eesti RAG katse protokoll (pakk 224).

## Allikad

- Matilda Quokka 1 mudelikaart, Maincode, HF:
  https://hf.yi-lab.net/Maincode/Matilda-Quokka-1-40B
- Sulat kaalude lugemine 17.12.2026:
  https://news.sulat.com/2026/12/17/maincode-matilda-quokka/
- explainx kokkuvõte:
  https://explainx.ai/blog/maincode-matilda-quokka-1-40b-retrofit-transformer-qwen-layers-apache-2-benchmarks-december-2026
- CellGemma teade, Google DeepMind 01.12.2026:
  https://blog.google/innovation-and-ai/models-and-research/google-deepmind/cellgemma/?utm_source=deepmind.google&utm_medium=referral&utm_campaign=gdm&utm_content=
- CellGemma sõltumatu lugemine ja ridade audit:
  https://ml.co.ke/posts/cellgemma-residual-perturbation-screen/
- CellGemma tehniline raport:
  https://storage.googleapis.com/deepmind-media/gemma/cellgemma-report.pdf
- CellGemma mudelikaart:
  https://gemma.ai/models/cellgemma/model-card/
