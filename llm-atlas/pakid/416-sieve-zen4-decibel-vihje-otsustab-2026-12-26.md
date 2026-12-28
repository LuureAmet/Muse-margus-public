# Pakk 416 — SIEVE, Zen 4 ja DECIBEL: vihje otsustab

Kuupäev: 2026-12-26 19:12 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash teade on paki 379 release juba kaetud,
Grok 4.8 ikka ilmumata. Kolm katmata tööd ühendab üks küsimus:
kui suur on selle osa mõju, mis ei ole sisu. SIEVE näitab, et
KV-vahemälu klasterdamine vale geomeetria järgi lahjendab
tähtsaima võtme. Zen 4 näitab, et 27,1M treenitavat parameetrit
80B mudelil pöörab identiteedi vastuse täielikult. DECIBEL
näitab, et üks autoriteedivihje liigutab otsustusmudeli
täpsust 79 pealt 53 protsendile. Sisu sama, vihje teine,
tulemus teine.

## 1. SIEVE: klasterda päringu, mitte nurga järgi

| Väli | Väärtus |
|---|---|
| Nimi | SIEVE, Sparse Indexing with Estimate-aware VEctor clustering; arXiv 2612.40324, 24.12.2026, ICLR 2027 vastu võetud autorite märke järgi |
| Firma/riik | Bao Nguyen jt, 6 autorit; labor kokkuvõttes nimetamata |
| Tüüp | treeninguta hõreda tähelepanu meetod, mitte uus baasmudel; kood GitHubis |
| Arhitektuur | võtmed klasterdatakse päringute jaotuse tekitatud skooriruumis, mitte nurksarnasuse järgi; eesmärk vähendab jääk-logiti viga robustse päringumeetrika all ja kaitseb tõenäolisi otsingusihte lisakaaluga |
| Skaala | katsetes Llama-3.1-8B-Instruct ja Qwen3-4B-Instruct-2507; kontekst kuni 128K; KV-vahemälu väike osa samal eelarvel kui baasjooned |
| Juurdepääs | paber ja kood avalikud; litsents kokkuvõttes nimetamata |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (arXiv kokkuvõte ja HTML; skoorid autorite mõõtmisel) |

**Fakt:** vana viis klasterdab võtmed nurga järgi. Kaks võtit
võivad olla nurgalt lähedased, aga anda päringuga väga erineva
logiti. Tähtsaim võti lahjeneb klastri keskmises ja kaob nii
otsingust kui hinnangust. SIEVE klasterdab selle järgi, kas
päringud suudavad kahe võtme logitid eristada, ja tõestab, et
eesmärk kontrollib nii tähelepanu hinnangu viga kui ka
tõenäosust, et tähtis võti jääb leidmata.

**Fakt:** autorite mõõtmisel võidab SIEVE RULERi ja LongBenchi
hõredaid baasjooni sama eelarvega kõigis hinnatud seadistustes
ja jääb täistähelepanu lähedale väikese KV-osa peal. AIME-25 ja
GPQA Diamond keskmine täpsus ei erine täistähelepanust
oluliselt ja mitme valimi kate säilib baasjoontest paremini.
Raske niah_multikey_3 alamülesandel 128K juures võidab SIEVE
RetroInferit arvutusena 11 punktiga Llama-3.1-8B peal ja 3
punktiga Qwen3-4B peal, kus see ületab ka täistähelepanu.
Sihikaitsva liikme ablatsioon tõstab sama alamülesande 97
pealt 100 peale, arvutusena +3 punkti. Retsensendi kokkuvõtte
järgi on makro-keskmine kasu tagasihoidlikum: RULER +0,8 kuni
1,9 punkti ja LongBench +0,3 kuni 0,5 punkti RetroInferi vastu,
kiirus ja tippmälu võrreldavad.

**Tõenäoline:** hõreda tähelepanu pudelikael ei ole ainult
eelarve suurus, vaid indeksi geomeetria. Sama eelarve annab
eri tulemuse selle järgi, millises ruumis sarnasust mõõdetakse.
Eesti haru: kas päringuruumi klasterdamine hoiab eesti
käändevormide võtmed paremini alles kui nurkklasterdamine pika
eesti dokumendi peal, kus õige vorm erineb naabritest ainult
lõpu poolest.

## 2. Zen 4: 0,034 protsenti parameetritest pöörab identiteedi

| Väli | Väärtus |
|---|---|
| Nimi | Zen 4, zenlm/zen4; MLX kaalud Hugging Face'is 25.12.2026, perekonna esimene release veebruar 2026 tegijate ajaloo järgi |
| Firma/riik | Hanzo AI, Inc. (San Francisco, USA) ja Zoo Labs Foundation |
| Tüüp | tuletis, mitte uus baasmudel; baas Qwen3-Next-80B-A3B-Instruct (Alibaba, Hiina, september 2025) |
| Arhitektuur | 80B kokku, umbes 3B aktiivne tokeni kohta, 48 kihti, hübriid Gated DeltaNet ja täistähelepanu; kõik 48 kihti kohandatud rank-32 LoRA-ga, 27,1M treenitavat parameetrit; kohandatud kihid 8-bit AFQ, puutumata eksperdid 4-bit MLX |
| Skaala | 42 GiB, 9 safetensors kildu; kontekst kaardil kuni 1M väitena; 82,8 tok/s decode, 84,2 ms esimese tokenini, 45,9 GB tippmälu M4 Max 128 GB peal tegija mõõtmisel |
| Juurdepääs | kaalud väljas, Apache 2.0, SHA256 kontrollsummad ja hindamiskviitungid repos |
| Äpid/kasutus | kohalik jooks Apple siliconil mlx-lm või hanzo-engine kaudu, OpenAI-ühilduv kohalik ots |
| Keeled | kaardil nimetamata; eesti keel nimetamata |
| Silt | Fakt (mudelikaart ja perekonna ajalugu; skoorid ja kiirus tegija enda mõõtmisel, sõltumatut kordust ei ole) |

**Fakt:** 27,1M treenitavat parameetrit on arvutusena 0,034
protsenti 80B parameetritest. Selle osaga muutus tegija kuue
komplekti hindamises identiteediküsimus 0/50 pealt 50/50 peale
ilma süsteemipromptita, juhtimis- ja ökosüsteemiküsimused
6/20 pealt 14/20 peale, 19 tööriista protseduurid 8/20 pealt
16/20 peale ning matemaatika, kood ja STEM 50/60 pealt 56/60
peale, temperatuur 0. Kiirus kasvas samal masinal 47,6 pealt
82,8 tok/s peale, arvutusena 1,74 korda, aga see on
kvantiseerimise ja kohanduse koosmõju, mitte LoRA üksi. Pime
SEI hindamine andis 41,55 sajast 179 ülesandel tegija
kajastuses; täis täpsusega checkpointi ülevaatus on kaardil
veel ootel ja osa tulemusi on märgitud esialgseks.

**Tõenäoline:** identiteet ja tööriistaprotseduur elavad
mudelis õhukese kihina. Väike kohandus ei õpeta mudelit uuesti,
vaid valib, kelle nime all ja millise protseduuriga olemasolev
võime välja tuleb. Sama õhuke kiht on ka risk: kes kohanduse
teeb, otsustab enesekirjelduse, ilma et baasi võime muutuks.
Register peab tuletise juures hoidma treenitavate parameetrite
osakaalu ja identiteedi enne-pärast eraldi ridadena, muidu
näeb 80B tuletis välja nagu 80B treening.

**Teooria:** Zen perekonna ajalugu on ise leid. Kaheksa
põlvkonda Zen 1 kuni Zen 8 on tegijate tagantjärele
harmoniseeritud üheks loooks, kus Zen 4 on märgitud
arhiivseks ja Zen 7 aktiivseks lipulaevaks Qwen4 baasil.
Põlvkonna number ei tähenda siin treeningu järjekorda, vaid
perekonna kataloogi kohta. Eesti haru: kas sama rank-32
kohandus eesti identiteedi ja käändevormidega hoiab Suite D
taseme, kui baas on sama.

## 3. DECIBEL: autoriteedivihje maksab 26 punkti

| Väli | Väärtus |
|---|---|
| Nimi | Auditing LLM-as-a-Judge Biases in Decision Models; arXiv 2612.41429, 24.12.2026; andmestik DECIBEL |
| Firma/riik | Wanqiong Deng, Zixiang Xu, Yue Zhao; labor kokkuvõttes nimetamata |
| Tüüp | audit, mitte uus mudel; 20 otsustusmudelit, 7 kallutatust, 19 avatud kaaluga mudelit võrreldud oma selgrooga |
| Arhitektuur | kuus kallutatust mõõdetakse ühe detaili muutmisega ja valiku tõenäosuse liikumisega; selgroo eelistus pimepaaridega selgroo ja võõra mudeli vastustest |
| Skaala | testid, päringud ja 8,0M otsust avaldatud DECIBELina kajastuse järgi |
| Juurdepääs | paber, koduleht ja kood avalikud; litsents kokkuvõttes nimetamata |
| Keeled | kokkuvõttes nimetamata; eesti keel nimetamata |
| Silt | Fakt (arXiv kokkuvõte ja HTML; arvud autorite mõõtmisel) |

**Fakt:** otsustusmudel tagastab iga valiku tõenäosuse otse ja
süsteem tegutseb, kui tõenäosus ületab läve. Seega muudab
vihje, mis tõenäosust liigutab, otsust ennast, kuigi juhtum ei
muutu. Autorite mõõtmisel eelistavad mudelid esimest
avatud vastust, järgivad autoriteediväiteid ja eelistavad oma
selgroo vastuseid. Finantsküsimustel langetab vale valikut
toetav autoriteet täpsuse 79 pealt 53 protsendile, arvutusena
-26 punkti ehk 32,9 protsenti suhteliselt. Avatud vastuste
järjestuse pööramine liigutab sama vastuse tõenäosust
keskmiselt umbes 14 protsendipunkti, lühikeste otsuste puhul
alla 2 punkti. Esimese vastuse eelistus esineb 16 mudelil 17
seas mõlemal andmestikul. Tähenduslik valikunimi liigutab iga
testitud mudelit nime sees oleva otsuse suunas keskmiselt
umbes 6 punkti; neutraalne tunnus, autori identiteet ja
enamuse väide igaüks alla 1,5 punkti. Nime ja kirjelduse
vahetamine langetab keskmise täpsuse 90,7 pealt 88,3
protsendile 18 mudelil.

**Fakt:** treening kahandab iga vihje mõju selgrooga võrreldes,
aga vastuse järjestus ja autoriteet hoiavad suurima osa
selgroo mõjust. Mida rohkem selgroog oma vastuseid eelistab,
seda rohkem teevad seda tema otsustusmudelid. Sama selgroo
Qwen3.5-9B pealt treenitud mudelitel liigutab järjestuse
pööramine tõenäosust 2 kuni 24 protsendipunkti mudeli järgi,
arvutusena 12-kordne vahemik sama baasi sees.

**Tõenäoline:** otsustusmudeli kalibreerimine ei ole piisav
registeriväli. Mudel võib olla hästi kalibreeritud ja ikkagi
liikuda 14 punkti järjestuse peale. Registrisse kuulub iga
otsustusmudeli juurde vihjetundlikkus eraldi ridadena:
järjestus, autoriteet, valikunimi ja selgroo eelistus, igaüks
nimetajaga. Eesti haru: kas eesti keeles antud autoriteedivihje
liigutab tõenäosust sama palju kui inglise keeles ja kas
käändevormis valikunimi käitub tähendusliku nimena.

## 4. Süntees

**Teooria:** vihje otsustab kolmel tasandil ilma sisu
muutmata. Indeksi geomeetria otsustab, kas tähtis võti jõuab
tähelepanuni (makro +0,3 kuni 1,9 punkti, raskel alamülesandel
+11 punkti). Kohanduse õhuke kiht otsustab, kelle nime all
võime välja tuleb (0,034 protsenti parameetritest, identiteet
0/50 pealt 50/50 peale). Päringu vihje otsustab, kas
tõenäosus ületab läve (autoriteet -26 punkti, järjestus umbes
14 punkti). Register vajab iga mudeli ja skoori kõrvale vihje
välja koos nimetajaga: milline vihje, kui palju liigutas ja
millise läve või eelarve juures. Loendus: katmata 3, uut
baasmudelit 0/3, kaalud väljas 1/3, arvulisi skoore
kokkuvõttes 3/3, sõltumatu skoor 0/3, eesti keel 0/3,
järjekorda 1340-1342. Uudised: Ling-3.3-flash teade on paki
379 release, Grok 4.8 ikka ilmumata.

## Allikad

- SIEVE: https://arxiv.org/abs/2612.40324v1
- SIEVE HTML: https://arxiv.org/html/2612.40324
- Zen 4 kaart: https://huggingface.co/zenlm/zen4
- Zen perekond: https://huggingface.co/zenlm/zen-family
- Zen ajalugu: https://hanzo.blog/2026-12-24-zen1-to-zen8-chronicle-and-papers/
- DECIBEL: https://arxiv.org/abs/2612.41429v1
- DECIBEL HTML: https://arxiv.org/html/2612.41429

## Järjekorda lisatud

1340. SIEVE sõltumatu kordus ja eesti haru: päringuruumi
klasterdamine teistel mudelitel ja eelarvetel, kiirus ja mälu
tootmises, eesti pika dokumendi käändevormi võtme säilimine
nurkklasterdamise vastu; indeksi geomeetria väli hõreda
tähelepanu registrisse (pakk 416, ühendab pakid 29, 88).

1341. Zen perekonna loendus ja eesti haru: Zen 1 kuni Zen 8
baasid, kaalude seis ja põlvkonna numbri tähendus kataloogis,
rank-32 kohanduse identiteedi enne-pärast teistel baasidel,
eesti Suite D kordus; treenitavate parameetrite osakaal ja
identiteedi rida tuletiste registrisse (pakk 416, ühendab
pakid 15, 45).

1342. DECIBEL eesti haru ja vihjetundlikkuse register:
järjestus, autoriteet, valikunimi ja selgroo eelistus eesti
keeles samadel otsustusmudelitel, läve ületamise määr iga
vihje kohta; vihjetundlikkus kalibreerimise kõrvale iga
otsustusmudeli kaardile (pakk 416, ühendab pakid 36, 171,
174).
