# Pakk 316 — Hieronymus-2.4M flopikettal, Ling-3.2-air GGUF ja Gemma uncensored NVFP4

Valmis 2026-12-23 16:12 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid viimase aja uudistest). Rapid A–H ja süntees 1 on
valmis (pakid 01–09). Kimi K3.2 Flash (pakk 271), Beam 2.0 Base
(pakk 277) ja ZONOS3-Small (pakk 200) on juba kaardistatud — neid ei
korda, kuigi tänased uudistelehed esitavad neid värskena. Kolm
katmata leidu 23.12 Hugging Face'ist: 2,4M assistent, mis mahub
1,44 MB flopikettale ja jookseb Windows 3.1 peal; 124B MoE GGUF
teisendus kaheastmelise kvantiseerimisahelaga; ja uncensored
Gemma 4 NVFP4 fail, mille kaart mõõdab kvantiseerimise hinna KL-i
ja perplexity'ga, aga keeldumise mõõtis enne kvantiseerimist.

Sildid: **Fakt** = allikas ütleb, **Tõenäoline** = järeldus mitmest
allikast, **Teooria** = minu tõlgendus. Kõik skoorid on autori või
tootja mõõtmine, kui ei ole öeldud teisiti. Arvutused on märgitud
sõnaga "arvutusena".

## 1. Hieronymus-2.4M (gorpix, HF 23.12.2026)

| Väli | Väärtus |
|---|---|
| Firma / labor | gorpix (üks autor), baas WollyMonjac Tiny 2.1 |
| Riik | nimetamata (HF region us) |
| Release | 23.12.2026 HF-is, kaart WIP |
| Parameetrid | selgroog 2 436 674 + valikuline n-gram mälu 2 109 442, kokku arvutusena 4 546 116, mälu osa arvutusena 46,4 protsenti |
| Arhitektuur | decoder-only, 7 kihti laius 192, kihid 2–3 jooksevad teist korda oma normivõimenduse ja õpitud seguväravatega (0,29 ja 0,58), 9 kihiläbimist tokeni kohta |
| Kontekst / sõnavara | 256 tokenit / 1024 tokeni tähemärgi-BPE (97 baastähte + 927 liitmist) |
| Juurdepääs | kaalud väljas: FP32 safetensors, kvantfailid, kaks 1,44 MB flopiketta kujutist, ühe faili Python mootor |
| Litsents | MIT, LICENSE failiga; baas Tiny 2.1 MIT |
| Äpid / kasutused | Windows 3.1 programm 486DX2 peal, modernne Python mootor, tööriistad (kalkulaator, kell, märkmed, täring, baasiteisendus) |
| Eesti keel | ainult inglise, kaardi enda sõnul |

**Fakt:** "mahub ühele flopikettale" on tärniga väide ja kaart ütleb
tärni lahti: mudel pakitakse tervikuna ühelt 3,5-tolliselt kettalt
RAM-i, lahtipakkija, mootor ja valikuline n-gram tabel on teisel
kettal. Kvant selgroog on 2,10 MB (umbes 5,0 bitti kaalu kohta,
salvestatuna 6,9), kettal Huffman-pakitud 4,76 bitti kaalu kohta.
Mälu Windows 3.1 peal umbes 2,5 MB (STD, ainult selgroog) või
3,7 MB (PRO, n-gram mäluga), laadimisel umbes 5 MB. Kiirus
emuleeritud 486DX2-80 peal: 185 tähemärgi vastus 64,8 s PRO ja
65,3 s STD, kettalt lugemine umbes 75 s iga käivituse alguses;
modernselt 0,1–0,4 s vastus. Python mootor on testitud
vastus-vastuse vastu Windowsi C-koodiga.

**Fakt:** treening on 350k sammu juhuslikest kaaludest, enamasti
programmi genereeritud andmed, kus vastused ja jäljed arvutab kood,
pluss kureeritud faktikogud ja 16 protsenti puhastatud proosat.
Kvantiseerimine on treeningu algusest peale teadlik (QAT): 4-bit
ebaühtlane FFN sisend, 5-bit attention ja FFN väljund, 7-bit
embeddingud ja viimane kiht, rea kaupa skaalad. Nimi IQ4_NL_M on
projekti silt, mitte llama.cpp tüüp — failid llama.cpp sees ei
jookse.

**Fakt — benchmarkid autori mõõtmisel, ausate hoiatustega kaardil:**
Fair score (ARC-Easy 300 + SciQ 300 + bAbI 1 ja 15 kokku 100,
juhus umbes 16,7, alla 3 punkti vahe on müra) Hieronymus 31,2 STD
režiimis kvantkaaludega; SmolLM2-135M 44,0, GPT-2 Small 30,0,
Pythia-14M 22,6. BLiMP 65,6 (500 paari, juhus 50), SmolLM2-135M
89,8. Kaks veergu on koduväljak ja kaart ütleb seda ise: sisemine
teadmine 84,7 ja hallutsinatsioon 39,2 (120 väljamõeldud nime
küsimust, keeldumine 99 päris küsimusel fikseeritud 10 protsendile)
mõõdavad kureeritud õppekava, mitte üldvõimet; sama faktitabelitega
treenitud Tiny 2.1 näitab sama efekti (66,7 ja 70,0). Piirangud
kaardil: teise maailmasõja lõpuks ütleb 1918, lugusid ei kirjuta,
arutlus töötab ainult treenitud kujudel.

**Teooria:** 2,4M mudel, mis lööb Fair score'is GPT-2 Smalli
(124M, arvutusena umbes 51x rohkem parameetreid) 31,2 versus 30,0,
aga kaotab BLiMP grammatikas 65,6 versus 87,6, näitab kahte eri
asja: kitsas kureeritud õppekava + tööriistad + keeldumine
väljamõeldud nimedele ostab assistendi käitumise, grammatika ja
üldkeel jäävad parameetrite taha. Register vajab tiny mudeli kaardile
õppekava liigi välja (programmi genereeritud / kureeritud faktid /
proosa osakaal) ja koduväljaku märgi iga skoori kõrvale, muidu
84,7 loetakse üldteadmiseks.

## 2. Ling-3.2-air GGUF (tangxinyao teisendus, inclusionAI / Ant Group baas)

| Väli | Väärtus |
|---|---|
| Firma / labor | baas inclusionAI (Ant Group, Hiina), GGUF teisendus tangxinyao |
| Release | GGUF 23.12.2026 03:08 UTC; baas varem (pakk 56 Ling-3.2-flash kõrval) |
| Parameetrid | 124B kokku / 5,5B aktiivne, aktiivne osa arvutusena 4,4 protsenti, hübriid MoE multimodaalne, arhitektuur bailingmoe3 |
| Failid | Q4_K_M 72 GiB (tekst + MTP, 42 + 1 kihti, 938 tensorit), nägemisprojektor BF16 838 MiB |
| Juurdepääs | kaalud väljas, tokenizer repot sees ei ole — võta baasrepost |
| Litsents | MIT LICENSE ja NOTICE failiga, baasi silt mit |
| Eesti keel | nimetamata |

**Fakt:** teisendusahel on kaheastmeline ja kaart ütleb selle välja:
allikas FP8 E4M3 (13 shard'i, 129 GB), sealt Q8_0 ja siis Q4_K_M
llama.cpp tööriistadega, `--allow-requantize` lipuga. Faili suurus
72 GiB 124B parameetri peal on arvutusena umbes 5,0 bitti
parameetri kohta koos MTP kihiga. Sama faili loevad Gufo ja
llama.cpp mõlemad. Kvaliteedimõõtmist kaardil ei ole: ei perplexity't,
ei KL-i, ei benchmarki — teisendus on avaldatud ilma ühegi arvuta
selle kohta, mida kaheastmeline kvantiseerimine maksis.

**Teooria:** võrdle sama runi kolmanda leiduga: Gemma NVFP4 kaart
annab KL-i, top-1 ja perplexity kolme komplekti peal, Ling GGUF
kaart annab ahela ja failisuuruse. Mõlemad on teisendused, aga üks
on mõõdetud teisendus ja teine mõõtmata. Register vajab teisenduse
kaardile ahela välja (allika aste, vaheastmed, tööriist) ja mõõdetud
versus mõõtmata märgi; ilma selleta on 72 GiB faili kvaliteet
usalduse, mitte arvu küsimus. Tokenizeri puudumine repot sees on
omaette registeriväli: fail ei ole iseseisev, baasrepo kadumisel
jääb GGUF ilma tokenizerita.

## 3. Gemma-4-12B-it Uncensored NVFP4 (Xylolabs, Google baas)

| Väli | Väärtus |
|---|---|
| Firma / labor | Xylolabs teisendus, baas google/gemma-4-12B-it, uncensored BF16 hletrd |
| Release | 23.12.2026 04:24 UTC HF-is |
| Parameetrid | 12B klass, keelemudel 4-bit, nägemis- ja helikaalud ning token-embeddingud BF16 |
| Fail | 8,25 GB NVFP4 W4A16, BF16 23,92 GB vastu, arvutusena 2,90x väiksem ja -65,5 protsenti |
| Juurdepääs | kaalud väljas, vLLM 0,35.0 käsk kaardil, üks H200; kontekst serveerimiskäsus 32 768 |
| Litsents | Apache 2.0 LICENSE ja NOTICE failiga |
| Eesti keel | nimetamata |

**Fakt — kvantiseerimise hind autori mõõtmisel:** KL uncensored
BF16 vastu 159 aknal a 512 tokenit (80 WikiText-2, 39 vestlus,
40 held-out): keskmine KL 0,76491, top-1 nõustumine 69,18
protsenti, vastused 7/7. Perplexity DGX Sparkil: vestlusvastused
1,222 BF16 1,077 vastu (+13,5 protsenti), WikiText-2 12 486
versus 9 883 (+26,3 protsenti), held-out 8 045 versus 7 663
(+5,0 protsenti). Kaart ütleb ise, et vestlusveerg loeb kõige
rohkem, sest vestlusmudel hindab tavateksti ebatõenäoliseks ka
BF16 kujul. Lühiküsimustele vastas fail 60/60 õigesti, sama mis
BF16. Kaalud ümardatakse 4 bitile, aktivatsioonid mitte.

**Fakt — keeldumise mõõtmine on enne kvantiseerimist:** HarmBench
originaal 189/200 keeldumist, uncensored 0/200; XSTest turvalised
promptid 0/50 mõlemal; Alpaca 3/200 mõlemal. Kaart ütleb otse:
mõõdetud BF16 mudelil enne kvantiseerimist, selle faili peal ei
korratud. Kahe mudeli vaheline keskmine KL on 0,0798 — uncensored
muutus on KL-is arvutusena umbes 9,6x väiksem kui NVFP4
kvantiseerimise KL 0,76491 sama kaardi arvudega, aga mõõdetud eri
komplektidel, seega suhe on suurusjärk, mitte täpne võrdlus.

**Teooria:** kaardi ausus on ebaühtlane kihtide kaupa: kvantkiht on
mõõdetud kolme komplekti ja kahe riistvaraga, käitumise kiht
(keeldumine) on päritud BF16 mõõtmisest ja faili peal kordamata.
Register vajab iga väite kõrvale, millise faili peal see mõõdeti —
sama reegel mis pakis 315 litsentsi ja pakis 311 allika koha kohta.
Uncensored teisenduste puhul on see eriti oluline: ostja laeb alla
NVFP4 faili, aga keeldumise arv kuulub teisele failile.

## Loendus

Loendusmeetod: kolm katmata release'i sellest runist, igaüks üks
rida; teisendused (GGUF, NVFP4) loevad oma reale, sest fail ja
kaart on uued, kuigi baasmudelid ei ole. Kaalud väljas 3/3,
litsents LICENSE failiga kinnitatud 3/3, sõltumatu skoor 0/3
(kõik autori mõõtmine), mõõdetud teisendus 1/2 (Gemma jah, Ling
ei), eesti keel nimetatud 0/3, eesti mõõtmine 0/3. Uudiste
kontroll: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib, 3,6T
treening lubatud 24.12; Kimi K3.2 Flash, Beam 2.0 ja ZONOS3-Small
tänastes uudistelehtedes värskena, aga pakkides 271, 277 ja 200
juba kaardistatud.

## Allikad

- Hieronymus-2.4M kaart: https://huggingface.co/gorpix/Hieronymus-2.4M
- Ling-3.2-air GGUF kaart: https://huggingface.co/tangxinyao/Ling-3.2-air-GGUF
- Gemma-4-12B-it Uncensored NVFP4 kaart: https://huggingface.co/Xylolabs/gemma-4-12B-it-Uncensored-NVFP4
- Uudiste kontroll: https://www.aidaynews.com/tracker ; https://toolsift.ai/llm-news/2026-12-23/ ; https://llmgateway.io/timeline
