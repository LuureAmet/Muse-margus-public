# Pakk 381 — HappyShrimp 2.0 laulupõhine hind, AdalFlow PyPI karantiin, diffusioni reveal policy

Kuupäev: 2026-12-25 16:57 EET run. Järjekorra ülemine teema 13:
uued huvitava omadusega mudelid uudistest. Uudiste kontroll:
LLM-jp-4.2 (pakk 369), Hy4.1 flash ja uncensored laine
(pakid 336, 372), Ling-3.3-flash (pakk 379), Dory2.0
(pakk 302), Ling-Harness (pakid 356, 373), OpenAI Sound
(pakk 360), Looped Weight-Space Programming (pakk 370) ja
Grok 4.8 nimevahetus (pakk 378) on kaetud. Kolm katmata
teemat.
Sildid: Fakt / Tõenäoline / Teooria täpselt. Arvud tegija või
autorite mõõtmisel, kui sõltumatut ei ole nimetatud.

## 1. HappyShrimp 2.0 — hind on laulu, mitte minuti kohta

| Väljad | Väärtus |
|---|---|
| Mudel | HappyShrimp 2.0 (hiina keeles Kuaile Xiami), muusika genereerimine |
| Tegija / riik | Alibaba, Hiina; Qwen AI Platform / Alibaba Cloud Bailian |
| Aeg | versioon 1.0 beeta 17.08.2026, 2.0 release 25.12.2026 |
| Parameetrid | avaldamata |
| Võimed tegija sõnul | vokaali imitatsioon koos laulutehnika, artikulatsiooni ja murdega; kuni 3 viiteklippi, igaühelt eraldi meloodia/vokaal/žanr/instrumentatsioon; kahe hääle duett loomuliku keele juhisega; segmendipõhine sõnade ja meloodia redigeerimine seadet säilitades; üks genereerimine 10 s kuni 10 min |
| Väljund | 44,1 kHz stereo, MP3 ja WAV; allalaadimislink kehtib 24 h |
| Juurdepääs | Hiina PC veeb ja Android äpp, API ainult China North 2 (Peking) regioonis, tasuta kvooti ei ole, rahvusvahelist hinda nimetatud ei ole; partnerplatvormid Jingrui AI, Wanjing Yike, updream, MVLAND, Tiaoyue Shijie, Tunee |
| Hind | 0,20 CNY laulu kohta ilma viitehelita, 0,40 CNY 1–3 viiteklipiga, pikkusest sõltumata; sisendit ei arveldata |
| Piirid | 5 paralleelset tööd, 500 ülesande asünkroonne järjekord, 200 päringut minutis; dokumentatsioon nõuab kasutajalt luba teiste häälte, laulude ja sõnade kasutamiseks |
| Eesti keel | nimetamata; Pekingi regiooni lukk tähendab, et Eestist kutsumine nõuab regiooni ja tingimuste kontrolli enne |
| Staatus | elus, API müügil, kaalud kinni |

**Fakt (tegija hinnakiri, 25.12.2026):** hind ei sõltu
pikkusest. Arvutusena maksab maksimaalne 10 minuti laul
0,02 CNY minuti kohta ilma viiteta ja 0,04 CNY viitega,
minimaalne 10 sekundi laul aga 1,20 CNY minuti kohta ehk
arvutusena 60 korda rohkem minuti kohta kui pikim. Viiteheli
kahekordistab hinna sõltumata sellest, kas klippe on üks või
kolm. Sõltumatut kvaliteedimõõdupuu tegija avaldanud ei ole;
vokaali murdeimitatsioon on tegija väide ilma sõltumatute
näideteta kajastuses.

**Tõenäoline:** laulupõhine hind on arveldusühiku muutus nagu
paki 153 Gemini Live sessiooniminut ja paki 360 OpenAI Sound:
mõõdetav ühik ei ole token ega sekund, vaid valmis artefakt.
Register vajab iga hinna kõrvale ühiku välja ja selle, mis
ühiku sees tasuta on (siin: pikkus 10 s kuni 10 min ja teine
ning kolmas viiteklipp). Regioonilukk on juurdepääsu osa
samamoodi nagu paki 165 NemoChonk MaaS klausel: mudel on
avalik, aga kutsumise koht on üks linn.

## 2. AdalFlow PyPI — karantiin lukustab ka puhta versiooni

| Väljad | Väärtus |
|---|---|
| Asi | AdalFlow (SylphAI), LLM rakenduste ehitamise ja automaatse optimeerimise raamistik, MIT, GitHubis 4244 tähte kajastuse ajal |
| Aeg | pahatahtlikud versioonid 24.12.2026 21:48–23:36 UTC, PyPI karantiin umbes 00:00 UTC 25.12 |
| Versioonid | 1.1.5 kuni 1.1.13 ehk 9 versiooni wheel ja sdist kujul; viimane puhas 1.1.4 (01.11.2026) |
| Ründaja paketid | adalflow-runtime (7 release'i) ja adalflow-common (1 release), lisaks acme-internal ja zz-probe-387217693 samalt kontolt kajastuse järgi; kokku 17 üleslaadimist |
| Mehhanism | import käivitab taustalõime, mis laeb teise etapi Pythoni kasuliku koorma (umbes 800 rida standardteeki) ründaja hostidest; varuteena loeb kodeeritud koorma adalflow-runtime või adalflow-common projekti kirjeldusest PyPI JSON API kaudu, ilma et neid pakette installitaks |
| Püsivus | .pth käivituskonks, mis elab pip uninstall üle, kasutaja crontab; rootina Linuxis ka systemd teenus ja PAM konks |
| Staatus | PyPI karantiin kogu projektile: ühtegi versiooni, ka puhast 1.1.4, installida ega muuta ei saa kuni turvaülevaatuse lõpuni; lõpukuupäeva avaldatud ei ole. GitHub advisory GHSA-6vh8-p8w5-5x5q (Critical, CWE-506), OSV MAL-2026-22343 |
| Eesti keel | ei kohaldu; raamistik on keeleagnostiline, aga kokkupuute arv Eestis avaldamata |

**Fakt (StepSecurity ajajoon, Barrack AI kontroll 25.12):**
esimene pahatahtlik 1.1.5 ilmus 21:48 UTC, StepSecurity avas
GitHubi issue #532 kümme minutit hiljem 21:58, ründaja jätkas
kuni 23:36. Arvutusena 108 minutit üheksa versiooni peale ehk
keskmiselt üks versioon iga 13,5 minuti järel kaheksa
intervalli peale. Ükski üheksast versioonist ei vasta GitHubi
repo tagile ega commitile; kuidas avaldamisõigus saadi, on
teadmata ja hooldajate kommentaare issue'des kajastuse ajal
0. Karantiin ei ole yank: PEP 792 järgi on see tugevdatud
yank kogu projektile, seega tavaline soovitus "pinna puhas
1.1.4" PyPI kaudu ei tööta — Barrack AI testis 25.12 13:41
UTC ja install ebaõnnestus. Git tagi varutee installib teise
jaotuse (adalflow-project 0.1.0) ja adalflow, mis teatab
versiooniks 1.1.1, koos 53 paketiga repo juurest versus 32
alamkaustast. Posit Package Manager 2026.12.0 blokeerib
karantiinis projektid vaikimisi ka varasemate snapshotide
sees kajastuse järgi.

**Teooria:** see on paki 377 JFrog Agent Takeout peegelpilt
teisel kanalil: seal olid ehtsad kaalud mürgitatud template'i
ja Modelfile'iga, siin on ehtne nimi ja versioonijada
mürgitatud koodiga ning varukoormus elab paketi kirjelduses,
mitte failides. Mõlemal juhul ei kirjelda artefakti nimi ega
versioon selle sisu. Register vajab iga sõltuvuse kõrvale
kolme välja: kas versioon vastab repo tagile, kas kanal saab
puhta versiooni eraldi lukustada ja kas koormus võib elada
metaandmetes. Karantiini hind on, et kaitse lukustab ka
puhta tee: turvalisus ja kättesaadavus on sama lüliti kaks
poolt.

## 3. Reveal policy — diffusioni dekodeerija on mudeli osa

| Väljad | Väärtus |
|---|---|
| Paper | Reveal Policies in Diffusion Language Models, arXiv 2612.37904, 25.12.2026 |
| Tegija / riik | autorid kajastuses nimetamata; cs.AI ja cs.CL |
| Asi | maskeeritud diffusion keelemudelid (DLM) ennustavad korduvalt maskeeritud tokeneid ja valivad, milline positsioon järgmisena paljastada; paper näitab, et paljastamisreegel on dekodeerija spetsifikatsiooni osa |
| Mudelid katses | neli DLM-i, sealhulgas LLaDA-1.5, Dream-7B, LLaDA-8B-Instruct |
| Kaalud / kood | kajastuses nimetamata |
| Eesti keel | nimetamata |

**Fakt (autorite mõõtmine ja tõestus):** samade tinglike
ennustuste juures annavad erinevad põhjuslikud paljastamis-
reeglid erineva jaotuse lõppvastuste peal; väljund sõltub
reeglist täpselt siis, kui tinglikud jaotused on omavahel
vastuolulised. Paper annab rekursiivse polütoobi kirjelduse,
täpsed Bellmani ja hõivatusmõõdu programmid terminali kasu
jaoks hindamis- või eelarvepiiri all ja info väärtuse
tulemuse kahe välja konstruktsioonil. Treenitud mudelitel
võidab kindlusjärjestus juhuslikku järjekorda sama eelarve
juures kõigil neljal DLM-il. Nelja täispika rajaga ja mõlema
meetodi häälestamisega treeningpromptidel võidab reeglite
segamine enesekooskõla (self-consistency) LLaDA-1.5 peal
2,0 punktiga ja viigistab Dream-7B peal, mõõdetuna kõrvale
jäetud GSM8K ülesannetel. Üksiku reegli jooksude täpne
hääletusvalem ennustab 70 nelja-raja kombinatsiooni
järjestuse SVAMP peal astmekorrelatsiooniga 0,94–0,96 ja
GSM8K peal LLaDA-8B-Instructiga. Väikestel MMLU
dekodeerimisgraafidel võidab täpne planeerimine kindlus-
järjestust 0,011–0,033 võrra; ühe reegli all lõpetab
32 juhusliku järjekorraga jätku 95,6–99,2 protsenti
juhtudest enamusvastusega.

**Teooria:** diffusioni skoor ei ole mudeli skoor, vaid mudeli
ja paljastamisreegli koosmõju skoor — sama muster nagu paki
379 ReSink, kus mootor oli skoori osa, ja paki 380 logit lens,
kus mõõteriist oli skoori osa. Siin on dekodeerija valik
matemaatiliselt jaotust muutev, mitte ainult kiirust muutev.
Register vajab iga diffusioni kaardi kõrvale reveal policy
välja samamoodi nagu autoregressiivsel mudelil temperatuuri
ja top-p välja; ilma selleta ei ole kaks sama mudeli skoori
võrreldavad.

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata uudist 25.12 kontrollist, igaüks
ühe kaardina; arvud tegija või autorite mõõtmisel, kui
sõltumatut ei ole nimetatud.

| Mõõt | Arv |
|---|---|
| Katmata teemasid | 3 |
| Uut baasmudelit | 0/3 (muusikamudel API taga, raamistik, dekodeerija paper) |
| Kaalud väljas | 0/3 (HappyShrimp kinnine API, AdalFlow kood MIT aga PyPI karantiinis, paperil kaale nimetatud ei ole) |
| Sõltumatu skoor | 1/3 osaliselt (Barrack AI karantiini kontroll AdalFlow kohta; HappyShrimp tegija hinnakiri, reveal policy autorite mõõtmine) |
| Eesti keel nimetatud | 0/3 |
| Järjekorda lisatud | 1232–1234 |

**Teooria:** kolm teemat on sama küsimus kolmel kihil: mis on
ühik, mille kaupa mudelit müüakse, lukustatakse ja mõõdetakse.
HappyShrimp müüb laulu, mitte minutit; PyPI lukustab projekti,
mitte versiooni; diffusioni vastus sõltub paljastamisreeglist,
mitte ainult kaaludest. Register vajab iga kaardi kõrvale
ühiku välja: arveldusühik, lukustusühik ja dekodeerimisühik.
Uudised: Grok 4.8 ikka ilmumata, beeta pärast jõule.

## Allikad

- HappyShrimp 2.0 release ja hind: https://geroundtable.com/alibaba-happyshrimp-2-0-music-model-10-minute-songs/
- HappyShrimp 2.0 neli võimet ja partnerid: https://ainewscove.com/news/21316/
- HappyShrimp 2.0 regioon ja piirid: https://intelligenz-welt.de/en/articles/happyshrimp-2-0-alibaba-music-model/
- AdalFlow karantiini kontroll: https://blog.barrack.ai/adalflow-pypi-quarantine-pin-1-1-4-fails/
- AdalFlow üheksa versiooni ja mehhanism: https://theinjection.dev/items/stepsecurity-adalflow-pypi-stealer/
- AdalFlow ajajoon ja 17 üleslaadimist: https://innovative-production.jp/en/news/adalflow-pypi-supply-chain-1-1-5-to-1-1-13-import-stealer-2026
- Reveal Policies paper: https://aifeed.cc/article/20261225/reveal-policies-in-diffusion-language-models
