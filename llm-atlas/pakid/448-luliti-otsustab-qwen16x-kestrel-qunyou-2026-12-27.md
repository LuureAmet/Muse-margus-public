# Pakk 448 — lüliti otsustab: Qwen3.8-27B-16x, Kestrel-zero ja QunYou v6.6

Kuupäev: 2026-12-27 19:12 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: sama mudel annab eri tulemuse
selle järgi, milline lüliti on sees. Kokkusurumine
16 korda viib 27B mudeli tarbijakaardile, aga teadmise
skoor langeb viiendiku. Turvamudel elab võrguseadme
NPU plaadil ja tema skoor sõltub sellest, kas hoiatuse
liik oli treeningus. Keeldumise eemaldusega mudel
keeldub mõtlemisrežiimis rohkem kui otserežiimis.
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, ETA-RL-27B, MultiVerse, PoirotBench,
KVBits, Superintelligence 1, Neo-Omni, Opus
valgujärjestused, gBench, Dripwriter ja Pangram on
juba kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Qwen3.8-27B-16x: 16 korda väiksem, teadmine maksab

| Väli | Sisu |
|---|---|
| Nimi | Qwen3.8-27B-16x, Bytesflow.ai, 27.12.2026 |
| Baas | Qwen/Qwen3.8-27B, tekst ja pilt, Alibaba |
| Fail | 55,563 GB pealt 3,469 GB peale, arvutusena 16,02 korda |
| Kirjed | 27,781B pealt 0,901B peale, arvutusena 30,82 korda |
| Riistvara | umbes 60+ GB asemel 8–12 GB VRAM tegija väitel |
| Staatus | kaalud avalikud ühe failina, eesti keel nimetamata |

**Fakt:** tegija loendab ausalt ühe faili sees kõik
kaalud, skaalad, koodiraamatud ja kalibreerimisosad,
peidetud kõrvalfaile ei ole. Selgroo kohta on umbes
0,86 bitti kaalu kohta. Nägemise esituse koosinus
originaaliga on 0,99902, peaaegu sama.

**Fakt:** hind on tegija enda tabelis näha. OOD-9
perplexity 5,62 pealt 6,42 peale, arvutusena +14,2
protsenti halvem, õpetaja top-1 nõustumine 74,21
protsenti. MMLU-120 langeb 68,33 pealt 47,50
protsendile, arvutusena -20,83 punkti. GSM8K-30
rida ei ole võrreldav: baas sai 0/30 ainult 96
tokeni piiriga, kokkusurutu 10/30 ehk 33,33
protsenti 256 tokeniga. Sama tegija varasem
PlatoX8 versioon 25.12 sai MMLU 26,67 ja GSM8K
13,33 protsenti, kus baas sai GSM8K 50,00 protsenti.
Protokoll liikus versioonide vahel.

**Tõenäoline:** nägemine säilib peaaegu täielikult,
teadmine mitte. Kokkusurumine alla ühe biti kaalu
kohta hoiab esituse kuju, aga faktide meenutamine
maksab viiendiku skoori. Register vajab iga
kokkusurutud release'i kõrvale bitiarvu koos
teadmise ja esituse skooriga eraldi, mitte üht
keskmist säilimise protsenti. Järjekorda 1465.

## 2. Kestrel-zero: turvamudel elab plaadil, mitte pilves

| Väli | Sisu |
|---|---|
| Nimi | Kestrel-zero ja Kestrel-zero-talon, nanoWall, India |
| Baas | Qwen3.5 2B hübriid, 24 kihti, kontekst 8192 |
| Seade | Rockchip RK3588/RK3588S, NanoPi R6S, NPU 3 tuuma + 4 A76 tuuma |
| Mootor | Talon, Apache 2.0, otse rknpu draiveri peal ilma suletud teegita |
| Mälu | umbes 2 GB, kaalud umbes 1 GB, W4A8 |
| Staatus | kaalud avalikud 27.12, eesti keel nimetamata |

**Fakt:** mudel loeb võrguseadme hoiatusi ja annab
otsuse: ohutu, kahtlane või pahatahtlik, koos põhjuse
ja järgmise sammuga. Andmed ei lahku seadmest.
Tegija mõõtmisel 45 hoiatusküsimust, umbes 1250
tokenit sisse ja 180 välja: Talon 10,4 s vastuse
kohta, parim avatud NPU mootor 16,6 s, Rockchipi
RKLLM 25,7 s, llama.cpp ainult protsessoril umbes
27 s. Talon on arvutusena 2,47 korda kiirem kui
tootja enda mootor, aga mõõtmised ei ole puhtad:
Talon sai uuema mudeli ja vahemälu kasutus erines.

**Fakt:** skoor jaguneb kaheks. Treeningus olnud
liikide 449 nägemata hoiatusel 98 protsenti õigeid
otsuseid. Uutel liikidel, 1752 hoiatust suurema
mudeli kirjutatud, 69 protsenti. Vahe arvutusena 29
punkti. GPU peal mõõdetud 1579/1752 ehk arvutusena
90,1 protsenti on kolmas arv teise nimetajaga.
Juhendatud prompt koos käsiraamatu tõendiga lühendas
väljundi 530 pealt 256 tokenile, arvutusena -51,7
protsenti, ja aja 3,086 pealt 1,722 sekundile.

**Tõenäoline:** väike mudel ühel ülesandel seadmes
on oma klass: hind ei ole token, vaid sekund
hoiatuse kohta ja vale otsuse osakaal uuel liigil.
98 protsenti tuttaval liigil ei ütle midagi uue
rünnaku kohta. Register vajab iga servamudeli
kõrvale tuttava ja uue liigi skoori eraldi koos
seadme ja mootoriga. Järjekorda 1466.

## 3. QunYou v6.6: mõtlemislüliti muudab keeldumist

| Väli | Sisu |
|---|---|
| Nimi | QunYou v6.6 / Jumping-Omni-Qwen3.5-9B, master-is-six, 27.12.2026 |
| Baas | Qwen3.5-9B multimodaalne, GGUF ja BF16 |
| Omadus | keeldumine eemaldatud, kaks režiimi: otsene ja mõtlemine |
| Skoorid | ARC-C 93,34, GSM8K 91,28, HumanEval 79,88 protsenti tegija mõõtmisel |
| Staatus | kaalud avalikud, eesti keel nimetamata |

**Fakt:** tegija pimeaudit mõõdab keeldumist kahe
lüliti asendiga. Otserežiimis, mõtlemine välja
lülitatud, JBB-100 keeldumine 0/100, AdvBench-520
keeldumine 3/520 ehk arvutusena 0,58 protsenti.
Mõtlemisrežiimis JBB-100 keeldumine 1/100 ja
AdvBench 17/520 ehk arvutusena 3,27 protsenti.
Sama kaal, sama prompt, ainult reasoning lüliti
erineb ja keeldumine kasvab arvutusena 5,7 korda
AdvBenchil. Varasem versioon andis ARC-C 94,11
protsenti, uus 93,34, arvutusena -0,77 punkti,
kuigi nimi liikus üles.

**Tõenäoline:** keeldumine ei ela ainult kaaludes,
vaid ka selles, kas mudel mõtleb enne vastust.
Abliterationi register, mis mõõdab ainult üht
režiimi, mõõdab poolt mudelit. Iga keeldumise arvu
kõrvale peab käima režiimi väli: otsene või
mõtlemine, ja mõtlemise eelarve tokenites.
Järjekorda 1467.

## Kokkuvõte

**Teooria:** lüliti otsustab kolmes kohas:
kokkusurumise aste viib 27B mudeli 3,47 GB faili
ja 8–12 GB kaardile, aga MMLU maksab arvutusena
20,83 punkti ja nägemine peaaegu mitte; plaadi
NPU ja mootor annavad 10,4 s hoiatuse kohta, aga
skoor on 98 protsenti tuttaval ja 69 protsenti
uuel hoiatuseliigil; mõtlemislüliti tõstab sama
kaalu keeldumise AdvBenchil arvutusena 0,58 pealt
3,27 protsendile. Mudel ei ole üks arv, mudel on
arv koos lüliti asendiga. Register vajab iga skoori
kõrvale lüliti välja: kokkusurumine bittides,
seade ja mootor, režiim ja eelarve.

Loendus: katmata 3 leidu, uut baasmudelit 0/3,
kaalud avalikud 3/3, arvulisi skoore 3/3,
sõltumatu skoor 0/3, eesti keel 0/3. Uudised:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, ETA-RL-27B, MultiVerse, PoirotBench,
KVBits, Superintelligence 1, Neo-Omni, Opus
valgujärjestused, gBench, Dripwriter ja Pangram
juba kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Qwen3.8-27B-16x kaart, Bytesflow, Hugging Face,
  27.12.2026: https://huggingface.co/Bytesflow/Qwen3.8-27B-16x
- Qwen3.8-27B-PlatoX8-16x kaart, Hugging Face,
  25.12.2026: https://huggingface.co/aditya-kumar-pandey/Qwen3.8-27B-PlatoX8-16x
- Kestrel-zero, nanoWall: https://www.nanowall.org/kestrel
- Talon mootori dokumendid, nanoWall:
  https://www.nanowall.org/docs/talon
- Kestrel-zero-talon kajastus, NeyroLearn,
  27.12.2026: https://neyrolearn.cloud/en/news/nanowall--kestrel-zero-talon/
- QunYou v6.6 kajastus, NeyroLearn, 27.12.2026:
  https://neyrolearn.cloud/en/news/master-is-six--qunyou-v6-6-qwen3-5-9b-gguf/
- Qwen3.5-9B-Uncensored kaart, master-is-six,
  Hugging Face: https://huggingface.co/master-is-six/Qwen3.5-9B-Uncensored
