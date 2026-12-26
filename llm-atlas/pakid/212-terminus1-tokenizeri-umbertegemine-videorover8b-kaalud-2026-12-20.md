# Pakk 212 — Terminus 1 tokenizeri ümbertegemine ja VideoRover 8B kaalud

Kuupäev: 2026-12-20 10:12 EET. Järjekorra teema 13 (uudiste kontroll).
Uudistest kaks katmata release'i: Terminus 1 (Compact Intelligence,
detsember 2026, HF kaart loetud 20.12) ja VideoRover 8B kaalud
(Kling-Keye, HF-il 20.12.2026 UTC). Mõlemad on sama mustri kaks
kuju: võimekus tuleb mudeli ümber ehitatud kihist — Terminusel
sõnavarast, VideoRoveril tööriistade ahelast — mitte parameetrite
lisamisest. Terminus ühendab järjekorra teemad 119–122 (tokenizeri
sääst, kärpimine) ja paki 38 (Purasoni laiendus eesti keelele).

## Mudelite kaardid

| Väli | Terminus 1 | VideoRover-8B-RL |
|---|---|---|
| Firma / riik | Compact Intelligence (Varun Daiya) / India | Kling-Keye (Kuaishou) + Shandongi ülikool jt / Hiina |
| Release | detsember 2026, HF BF16 + GGUF + MLX + ONNX | paber 25.08.2026, andmed+bench 21.11, kaalud 20.12.2026, ICLR 2027 vastu võetud 17.12 |
| Tüüp | tekst-keelemudel, direct / thinking low / high | videoagent: video kärpimine + pildi/teksti otsing + veebilehtede lugemine |
| Baas | iFLYTEK Spark-X2.5-1.7B (Apache 2.0), õpetaja Spark-X2.6-4B | Qwen3-VL-8B |
| Parameetrid | 1,57B treenitavat, checkpoint 1,71B, sõnavara 65 536 | 8B selgroog, tööriistad väljaspool kaale |
| Kontekst | baasilt päritud kuni 1M tokenit, pikk kontekst hindamata | video + otsingutulemused, arv avaldamata |
| Juurdepääs / litsents | kaalud väljas, Compact Open Model License v1.0: äri tasuta alla 1M USD aastakäibe, uurimus alati | kaalud MIT, treening- ja hindamiskood veel avaldamata |
| Äpid | Ollama/LM Studio GGUF Q4_K_M 1,30 GB, Android äpp, brauseri demo | uurimisagent, tootmist ei ole |
| Keeled | inglise + hindi, bengali, tamili, telugu, marathi, gudžarati, kannada; eesti keel väljas ja hindamata | keelte nimekiri avaldamata, eesti keel nimetamata |
| Staatus | elus, uurimusrelease, custom code | elus, kaalud väljas, kood ootel |
| Silt | Fakt (tootja kaart ja release-leht) | Fakt (repo ja paber); kaalude kuupäev vahendaja kaudu |

Allikad: https://huggingface.co/compactintelligence-ai/Terminus-1 ,
https://compactintelligence.in/blog/terminus-1 ,
https://github.com/Liuwq-bit/VideoRover ,
https://arxiv.org/abs/2608.23329v1 ,
https://alfw.ai/article/kling-videorover-8b-weights-5771-text-search/
(kõik loetud 2026-12-20).

## Terminus 1: sõnavara poolitamine kui keelepoliitika

**Fakt:** baasi sõnavara 131 072 tükki tehti ümber 65 536 tükiks:
44 224 tükki jäi muutmata (arvutusena 67,5 protsenti uuest
sõnavarast), 21 312 uut tükki (32,5 protsenti) õpiti inglise ja
seitsme India keele kirjadele. Embeddingi mõõt 2048, seega
sõnavara poolitamine võtab ära arvutusena umbes 134M parameetrit;
baasi embeddingitabel oli umbes 268M ehk 15,7 protsenti 1,71B
mudelist. Väikeses mudelis on sõnavara ise kuues osa mudelist,
suures mudelis see osakaal kahaneb — kärpimise kasu on
suurusefunktsioon, mitte üldine retsept.

**Fakt:** tokenite sääst mõõdeti 100 paralleelsel Belebele
lõigul keele kohta sama sisu peal baasi tokenizeri vastu:
telugu -41,9, tamili -34,2, kannada -32,2, marathi -28,7,
bengali -28,6, gudžarati -27,0, hindi -24,7 protsenti, inglise
+0,9 protsenti. Arvutusena on seitsme keele protsentide
lihtkeskmine -31,0 protsenti; tootja eraldi väide 37,5 protsenti
ei klapi selle keskmisega ja selle nimetaja on avaldamata, seega
registrisse läheb keelekaupa tabel, mitte koondarv. Telugu sama
tekst on 0,581x tokeneid ehk 1,72x rohkem teksti sama
tokenieelarve sees. Tootja ise ütleb ausalt: see on
tokenimõõtmine, mitte mõõdetud viivitus ega energia.

**Fakt:** fertiilsus (tokenit sõna kohta) pooled India keeltes
2,027 ja inglises 1,260. Sarvam-1 on India keeltes parem
(1,914) aga inglises halvem (1,366); Gemma 4 E2B vastupidi.
Terminus on tootja kuue tokenizeri võrdluses Pareto piiril:
keegi ei võida teda mõlemal teljel korraga. See on õige kuju
väitele — mitte "parim tokenizer", vaid "vahetuskaupa ei ole
tasuta parandust".

**Fakt:** ümbertegemine ei olnud odav. Järjestus: uute
embeddingite joondamine umbes 0,6B skooritud sihtmärgi peal,
siis jätkuv eeltreening 57B tokenit kaheksas keeles AMD MI300X
peal, SFT, siis on-policy destillatsioon Spark-X2.6-4B õpetajalt.
57B tokenit on arvutusena umbes 36 tokenit treenitava parameetri
kohta — see on päris treening, mitte adapteri häälestus.
Tokenizeri sääst makstakse ette treeninguarvutusega; kas ta
end ära tasub, sõltub sellest, mitu tokenit mudel elu jooksul
serveerib. Seda arvet tootja ei avalda.

**Fakt:** õpetaja ja õpilane jagavad ainult 44 224 tükki ja
destillatsiooni rollout'id piirati nendele tükkidele, et
tokenitaseme järelevalve oleks ühises ruumis. 21 312 uut tükki —
just need, mis India keeli lühendavad — ei saanud destillatsiooni
etapis otsest õpetaja signaali; nende esitus tuleb joondamisest
ja jätkuvast eeltreeningust. Inferentsil on kogu sõnavara
avatud, seega treeningu valikjaotus on kitsam kui kasutuse oma.
See on retsepti nõrgim koht ja tootja kirjutab selle ise välja.

**Fakt:** skoorid tootja mõõtmisel, thinking high: Indic-ARC
84,0, Belebele 74,2, Indic-GSM8K 76,0, inglise MMLU 65,5;
võrdluses Krutrim-2 12B ja Param2 17B jäävad viiel India
benchmarkil alla, aga tootja märgib ise, et inferentsi arvutus
ei ole võrdsustatud — thinking high kulutab rohkem tokeneid
kui võrreldavate mudelite otsevastus. Kaardil on ka ausad
augud: IFEvali genereerimistest 15,9 protsenti ja Indic
HumanEvali omadest 24,56 protsenti jõudsid väljundpiirini
lõpetamata; loomuliku lõpu nõudega langevad skoorid 73,75
pealt 69,87 peale ja 60,54 pealt 58,89 peale. Kaks GSM8K
jooksu andsid 82,79 ja 83,02 — greedy ei olnud partiis
deterministlik ja tootja avaldab mõlemad arvud.

**Fakt:** jooksmine on habras: custom code, transformers
täpselt 5.19.0 (4.x ei lae tokenizerit, 5.27.x laeb aga
genereerib prügi), llama.cpp b10829 või uuem. GGUF Q4_K_M
1,30 GB, autori mõõtmisel umbes 22 tok/s neljal Xeon tuumal.
Litsents piirab Apache 2.0 baasi peale ehitatud tuletise:
äri tasuta alla 1M USD konsolideeritud aastakäibe, uurimus
alati lubatud, ülesvoolu õigused säilivad. Baas vaba, tuletis
tingimuslik — sama muster mis pakkides 120, 182 ja 196.

## VideoRover: tööriist on suurem kui mudel

**Fakt:** üks selgroog, neli astet, tootja paberi tabel
(VideoDR + VideoRover-Bench kuus alamkomplekti, kaalumata
keskmine seitsme rea peal, arvutusena kontrollitud):
Qwen3-VL-8B otsevastus 9,57, sama mudel tööriistadega 31,85,
SFT 26K kontrollitud trajektooril 39,28, RL 3K raskel juhul
57,71 protsenti. Tööriistade andmine üksi on +22,28 punkti,
SFT +7,43, RL +18,43. Mudeli vahetamine ei ole selles tabelis
üldse rida — kogu kasv tuleb ahelast ja selle treeningust.

**Fakt:** ablatsioon näitab, milline tööriist kannab: tekstiotsingu
eemaldamine 57,71 pealt 23,71 peale (-34,00 punkti), veebitööriistad
tervikuna välja 13,85 peale (-43,86), video kärpimine välja
49,57, pildiotsing välja 49,00. Benchmark on ehitatud küsimustele,
mille vastus on osalt video väljas, seega tekstiotsingu kadu on
osalt testi disain, mitte mudeli nõrkus — aga just see ongi
aus lugemine: skoor mõõdab süsteemi (mudel + otsing + bench),
mitte kaale. Kaalud on MIT, aga treening- ja hindamiskood on
repo TODO nimekirjas veel tegemata, seega 57,71 kordamine nõuab
oma harness'i ehitamist. VideoRover-Bench on tiimi enda 300
ülesannet, filtreeritud teise firma mudeliga ja inimese
kontrollitud; sõltumatut kordust 20.12 ei ole.

## Eesti nurk

**Teooria:** Terminus on paki 38 Purasoni retsepti (laiendus +
jätkuv eeltreening) ja järjekorra teema 121 (kärbitud servamudel)
ühendatud tõestus teises keeleruumis: kärpimine ja laiendamine
korraga, inglise hind +0,9 protsenti, sihtkeeled -24,7 kuni
-41,9 protsenti. Eesti keel on ladina kirjas ja tokenizeri maks
on väiksem kui telugu oma (pakk 54: Mistral Large 4 eesti
2,38 tok/sõna, sama sisu 1,52x), seega oodatav sääst on
väiksem ja 57B tokeni jätkuv eeltreening on eesti korpuse
suuruse juures (ENC 8,6B tokenit, pakk 107) mitme epohhi
kordamine üle kordamispiiri. Eesti versiooni õige skaala on
tõenäoliselt adapteri või väikese baasi oma, mitte 1,57B
täistreening. Register vajab tokenizeri kaardile kolme välja:
sõnavara muutus (kärbitud/lisatud/muutmata tükid), joondamise
ja jätkuva eeltreeningu tokenid, õpetajaga jagatud tükkide osa.

**Teooria:** VideoRoveri trepp on otsustusmudelite ja harness'i
pakkide (135, 157, 163) sama õppetund video peal: registri
skooriväli ilma tööriistade ja harness'i versioonita on poolik.
8B kaalud MIT all ilma hindamiskoodita on avatuse kolmest
väljast (kaalud, andmed, kood; pakk 134) kaks täidetud.

## Järjekorda

716. Terminus 1 sõltumatu kordus: Belebele tokenisääst ja
Indic-ARC/Belebele skoorid GGUF Q4_K_M peal versus BF16,
transformers 5.19.0 habrasuse kontroll, eesti teksti tokenihind
uue sõnavaraga (kas eesti tükid kärbiti välja).
717. Tokenizeri ümbertegemise tasuvusarvutus: mitu serveeritud
tokenit tasub 57B tokeni jätkuva eeltreeningu ära 31 protsendi
säästu juures, eesti skaala ENC 8,6B peal koos kordamispiiriga
(pakk 212, ühendab teemad 119–122).
718. VideoRover hindamiskoodi ilmumine ja sõltumatu kordus:
57,71 oma harness'iga, tekstiotsingu ablatsiooni kordus,
eesti video + eesti otsingu katse 20 küsimusega (pakk 212).
