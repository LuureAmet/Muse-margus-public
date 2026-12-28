# Pakk 440 — nimetaja otsustab: HorizonKV, TaxCalcBench ja Hiina tokenikutsed

Kuupäev: 2026-12-27 13:12 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, Sage-NCP, ETA-RL-27B, Cale ja Proteo-R2 on
juba kaetud, Grok 4.8 ikka ilmumata. Katmata kolm asja
jagavad üht kuju: pealkirja arv on õige ainult koos
nimetajaga, ja nimetaja muutmine muudab järeldust.
HorizonKV parandas oma 10 MB väite 51 MB peale ühe
päevaga, sest loendus jättis decode töötava osa välja;
TaxCalcBenchis on sama mudel 97,95 protsenti rea kaupa
ja 91,84 protsenti terve deklaratsiooni kaupa; Hiina
1 200 triljonit tokenikutset päevas on riigi ametlik
arv, mille sisend/väljund ja tasuta/tasuline jaotus on
avaldamata ja mille mõõtmisstandard alles lubatakse
2027. aastaks.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. HorizonKV: 10 MB oli kuum ring, 51 MB on aktiivne KV

| Väli | Sisu |
|---|---|
| Nimi | HorizonKV (HKV), v0.1.0 kuni v0.3.0, 26.–27.12.2026 |
| Tegija / riik | Ash Hart, TensorFold Labs; riik kajastustes nimetamata |
| Tüüp | KV-vahemälu leheküljestamine NVMe SSD-le, mudelit ümber treenimata |
| Baas | Qwen4-35B-A3B 4-bit, Apple M5 Max 128 GiB, MLX; ka Qwen3-30B ja Llama-3.1-8B README-s |
| Juurdepääs | MIT, kood ja JSON-kviitungid repos ashhart/HKV; CUDA/MLA haru DeepSeekile ja Kimi-K2-le kaardil testimata |
| Staatus | tegija mõõtmine ühel masinal, sõltumatu kordus puudub, eesti keel nimetamata |

**Fakt:** HorizonKV hoiab GPU mälus väikese kuuma
ringi, kirjutab külmad int8 KV-lehed otse NVMe-le
operatsioonisüsteemi lehevahemälu mööda ja toob tagasi
ainult need tükid, mida iga uus token vajab. Ilmumisel
26.12 oli pealkiri 25 GiB pealt 10 MiB peale miljoni
tokeni juures ehk arvutusena 2 560 korda. Alla tunni
pärast v0.2.0 ilmumist avas kasutaja feitelogram
projekti esimese issue: loendur näitas 1 MiB, aga üks
kiht hoidis decode sammude vahel veel 4 MiB võtmeid ja
väärtusi, sünteetilisel sisendil ilma mudelita. Hart
suleb issue samal päeval v0.2.1-ga: loendusse lisandub
umbes 41 MiB decode töötavat osa ja aktiivne KV on
51,01 MiB, v0.3.0-s 51,83 MiB (10,89 MiB kuum ring pluss
40,93 MiB decode osa) ehk arvutusena 493,9 korda
25 GiB vastu. Kogu protsessi tipp koos 4-bit kaaludega
langeb 57,59 GiB pealt 31,31 GiB peale lugemisel ja
32,19 GiB peale pärast küsimusi, arvutusena umbes
45,6 protsenti, mitte 2 560 korda. SSD peal võtab
vahemälu 10,71 GiB int8 kujul ja püsiv hosti RAM on
tegija kviitungis 0 baiti.

**Fakt:** kiirus liikus koos nimetajaga. v0.1.0 luges
1 355 tok/s ja leidis 6/8 peidetud fakti; v0.2.0 luges
639 tok/s ja leidis 8/8; v0.2.1 luges 276 tok/s ehk
poole MLX-i 554 tok/s-st ja leidis 8/8; v0.3.0
asünkroonse eellaadimisega kirjutab 82,98 tok/s 256
tokeni peal v0.2.1 56,5 vastu. Külm sessiooni
jätkamine miljoni tokeni juures on tegija tabelis
17,0 ms avamine ja 556,1 ms esimene token MLX-i
31 min 45 s uuesti lugemise vastu. Perplexity 65 536
tokeni juures 5,350 vastu MLX-i 5,357, KL 0,0465 natsi
ja top-1 nõustumine 91,02 protsenti tegija mõõtmisel.
Konteksti kasvades on sääst nimetajast sõltuv: 64K
juures tipp 31,97 pealt 30,97 GiB peale ehk 1,0 GiB,
256K juures 37,79 pealt 30,97 peale ehk 6,8 GiB, neli
256K vestlust 57,25 pealt 32,63 peale ehk 24,6 GiB.
32 GB Maci jaoks jääb tipp üle masina mälu, seega
kasutus algab kajastuste lugemisel 48 GB klassist.

**Teooria, nimetaja:** HorizonKV on paki 439 DemandKV
ja paki 438 LastKV sugulane, aga siin ei otsusta valik
vaid loendus: sama süsteem on 2 560 korda, 493,9 korda
või 45,6 protsenti parem sõltuvalt sellest, kas
nimetajas on kuum ring, aktiivne KV või kogu protsess
koos kaaludega. Parandus tuli väljastpoolt ja ühe
päevaga, mis on hea märk, aga kõik arvud on ikka ühe
masina tegija kviitungid. Register vajab iga
mälusäästu kõrvale nimetaja välja: mis on loenduses
sees, mis on SSD peal, mis on kaalude osa ja milline
versioon mõõtis. Eesti pikk dokument käändeviidetega
on koht, kus 8/8 nõela leidmine inglise tekstis ei
ütle, kas kauge viide tuleb tagasi; see on mõõtmata.
Järjekorda 1433.

## 2. TaxCalcBench: 97,95 rea kaupa, 91,84 deklaratsiooni kaupa

| Väli | Sisu |
|---|---|
| Nimi | TaxCalcBench TY2025 (TCB-25-V2), tabel loetud 27.12.2026 |
| Tegija / riik | Column Tax, USA; mõõdupuu haldaja müüb ise maksutarkvara |
| Tüüp | benchmark: 50 deklaratsiooni, föderaalne Form 1040 pluss CA, IL, NY, VA osariigid, W-2 ja 1099 PDF-id sisendiks |
| Mudelid | Gemini 4 Neon, Claude Opus 5.6, Claude Fable 5.2, GPT-6.3 Astra, veebiotsinguga ja ilma |
| Juurdepääs | juhtetabel ja kood avalikud, algpaper arXiv 2507.16126 (juuli 2025) |
| Staatus | haldaja enda jooks, sõltumatu audit puudub, eesti keel nimetamata |

**Fakt:** 27.12 README tabelis on parim Gemini 4 Neon
veebiotsinguga: range skoor 91,84 protsenti ehk 45/49
deklaratsiooni täpselt õige, leebe skoor 93,88
protsenti, rea kaupa 97,95 protsenti, hind 0,88 USD ja
umbes 239 s deklaratsiooni kohta. Claude Opus 5.6
veebiotsinguga 88,00 protsenti hinnaga 1,76 USD ehk
arvutusena 2,0 korda kallim, Fable 5.2 86,00 protsenti
2,70 USD-ga ja GPT-6.3 Astra 84,00 protsenti 0,70
USD-ga. Ilma veebiotsinguta langeb Gemini 63,27
protsendile ja Opus 74,00 protsendile; arvutusena annab
otsing Geminile +28,57 punkti ja Opusele +14,00 punkti.
Kajastus ütleb, et otsingu võit on +26,5 kuni +60,0
punkti piiripealsetel mudelitel, sest puuduvad värsked
maksutabelid ja reeglimuudatused, mitte aritmeetika.
Varasem 13.–14.12 tabel andis Geminile range 89,80
protsenti ehk 44/49; üks deklaratsioon 49-st liigutab
skoori arvutusena 2,04 punkti, seega kahe tabeli vahe
on üks deklaratsioon. Algpaperis juulis 2025 said
parimad mudelid alla kolmandiku deklaratsioonidest
õigesti; viga oli tabelite kasutamine, sobivuse
hindamine ja arvutus.

**Fakt:** nimetaja vahetus on siin kogu lugu. Rea kaupa
97,95 protsenti kõlab nagu viraalne 98 protsenti
täpne, aga terve deklaratsiooni kaupa on sama jooks
91,84 protsenti ehk umbes iga kaheteistkümnes
deklaratsioon ühe veaga. Üks vale rida rikub terve
deklaratsiooni range skoori, aga rea skoori peaaegu
mitte. Mõõdupuu on haldaja enda jooks ja 50 juhtumit
annab laiad veapiirid; kajastused märgivad mõlemat.
Võrdluseks on uurimissüsteem, kus tarkvara kontrollib
iga lahtri, saanud 51/51 õige, aga see on teine
süsteem teisel komplektil, mitte mudel üksi.

**Teooria, nimetaja:** TaxCalcBench näitab sama mustrit
mis HorizonKV, ainult skoori poolel: ühik otsustab
järelduse. Rea ühik mõõdab mudelit, deklaratsiooni
ühik mõõdab kasutaja riski ja hinna ühik 0,88 USD
mõõdab odavust, aga ükski kolmest ei ütle, kas
deklaratsiooni võib ilma inimkontrollita esitada.
Veebiotsingu +28,57 punkti näitab, et pudelikael on
värske reegli kättesaamine, mitte arvutamine; see on
sama kuju mis paki 436 keskmise varjamine, kus osa
otsustas. Register vajab iga skoori kõrvale ühiku
välja: rida, dokument või ülesanne, koos valimi
suuruse ja ühe juhtumi kaaluga. Eesti maksudeklaratsioon
käändevormide ja kohalike reeglitega on mõõtmata; USA
tabel ei ütle selle kohta midagi. Järjekorda 1434.

## 3. Hiina tokenikutsed: 1 200 triljonit päevas, jaotus avaldamata

| Väli | Sisu |
|---|---|
| Nimi | Hiina päevane tokenikutsete arv, seis novembri lõpp 2026 |
| Allikas / riik | National Data Administration, Xinhua kaudu 26.12.2026, Hiina |
| Tüüp | riiklik kasutusstatistika, mitte mudel ega firma |
| Skaala | üle 1 200 triljoni päevas novembri lõpus, 500 triljonit juunis 2026, 140 triljonit märtsi lõpus, 100 triljonit 2025 lõpus, 100 miljardit 2024 alguses |
| Juurdepääs | ametlik arv ajakirjanduse kaudu, ametkonna enda leht ja loendusmeetod kajastustes leidmata |
| Staatus | jaotus sisend/väljund ja tasuta/tasuline avaldamata, eesti keel nimetamata |

**Fakt:** National Data Administration ütles 25.12
riiklikul andmekonverentsil, et Hiina keskmine päevane
tokenikasutus ületas novembri lõpus 1 200 triljonit,
juunis 2026 oli see 500 triljonit. Arvutusena on see
2,4 korda kuue kuuga ja 12 000 korda 2024 alguse
100 miljardi vastu. Vahepealsed punktid: 100 triljonit
2025 lõpus ja üle 140 triljonit 2026 märtsi lõpus;
arvutusena kasvas arv märtsist juunini 3,57 korda ja
juunist novembrini 2,4 korda, seega kasv aeglustub
kordajana, kuigi absoluutne lisandus on suurem.
Arvutusena on 1 200 triljonit päevas 13,89 miljardit
tokenit sekundis. Ametkond nimetas 2027. aasta
andmeteguri väärtuse vabastamise aastaks ja lubas
tokenite mõõtmise, arveldamise ja kvaliteedihindamise
standardid ning poliitika tokenite pakkumise ja
tarbimise edendamiseks; standardite teksti, hindu ega
mahueesmärke 27.12 seisuga avaldatud ei ole. Samal
päeval ilmus teine arv: Hiina AI arvutusvõimsus
3,08 miljonit PFLOPS-i, igaüks oma alusel.

**Fakt:** ükski kajastus ei ütle, kuidas ametkond
loendab. Tokenikutse ei ole kasutaja, vestlus ega
tulu; sisendi ja väljundi, tasuta ja tasulise ning
mudelite jaotust ei ole avaldatud. Üks kajastus märgib
otse, et ametkonna enda lehte ei leitud ja meetodit ei
kontrollitud. Seega on arv ametlik, aga selle nimetaja
on teadmata: kas loenduses on ainult API kutsed või ka
äppide sisemine kasutus, kas vahemälust loetud tokenid
loevad ja kas üks päring loeb ühe korra või iga
mudeli kohta eraldi.

**Teooria, nimetaja:** Hiina arv on kolmas sama kuju:
HorizonKV nimetaja oli loenduse piir, TaxCalcBenchi
nimetaja oli skoori ühik ja siin on nimetaja terve
riigi loendusreegel, mida ei ole avaldatud. Arv ise
on kasulik termomeeter: 2,4 korda kuue kuuga on tugev
signaal ka ilma jaotuseta. Aga sellest ei saa tuletada
ühegi firma tulu, kasutajate arvu ega arvutusnõudlust,
enne kui 2027 standardid ütlevad, mis tokenikutse
täpselt on. Register vajab iga kasutusarvu kõrvale
loendusreegli välja koos jaotuse ja allika astmega:
ametkond otse, uudisteagentuur või kajastus.
Järjekorda 1435.

## Kokkuvõte ja loendus

**Teooria:** nimetaja otsustab kolmes kohas: HorizonKV
on 2 560 korda, 493,9 korda või 45,6 protsenti parem
sõltuvalt loenduse piirist ja parandus tuli ühe
päevaga väljastpoolt; TaxCalcBenchi parim mudel on
97,95 protsenti rea kaupa ja 91,84 protsenti terve
deklaratsiooni kaupa ning veebiotsing annab arvutusena
+28,57 punkti, sest pudelikael on värske reegel;
Hiina 1 200 triljonit tokenikutset päevas on 2,4 korda
juuni arvust, aga loendusreegel ja jaotus on
avaldamata ja standard alles lubatakse. Ühine küsimus
on alati sama: mis on ühiku sees, mis on väljas ja kes
loendab. Register vajab iga arvu kõrvale nimetaja
välja koos piiri, ühiku ja loendajaga.

Loendusmeetod: katmata asjad selles pakis, igaüks üks
rida, seis 2026-12-27 13:12 EET. Katmata 3, uut
baasmudelit 0/3, kood või juhtetabel avalik 2/3
(HorizonKV MIT ja TaxCalcBench avalik tabel), arvulisi
skoore 3/3, sõltumatu skoor 0/3, eesti keel nimetatud
0/3, järjekorda 1433-1436. Uudised: Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2,
Sage-NCP, ETA-RL-27B, Cale ja Proteo-R2 juba kaetud,
Grok 4.8 ikka ilmumata.

## Allikad

- HorizonKV parandus 10 MB pealt 51 MB peale ja
  versioonide tabel:
  https://maccus.fr/en/horizonkv-qwen4-mac-cache/
- HorizonKV v0.3.0 kviitungid ja nimetaja lahtikirjutus:
  https://agientry.com/en/articles/horizonkv-nvme-kv-cache
- HorizonKV v0.2 väljalase ja tegija tabel:
  https://aitamer.news/posts/horizonkv-v0-2-open-source-mlx-nvme-kv-cache-1m-tokens/
- TaxCalcBench TY2025 tabel 27.12 ja rea versus
  deklaratsiooni ühik:
  https://theoptimist.news/can-ai-do-your-taxes/
- TaxCalcBench tabel ja haldaja märkus:
  https://explainx.ai/blog/can-ai-do-your-taxes-taxcalcbench-2025-leaderboard-openreturn-hn-december-2026
- Hiina tokenikutsed, People's Daily Xinhua kaudu:
  https://peoplesdaily.pdnews.cn/china/er/30053860370
- Hiina tokenikutsed ja 2027 standardite lubadus:
  https://nglobenews.com/en/article/china-nda-token-economy-1200-trillion-daily-calls-standards-2026-12-26/
