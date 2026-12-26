# Pakk 238 — GroovaScore ja Haas-ja-v1.5: hindaja ja fookusrežiim

Kuupäev: 2026-12-21 05:42 EET run. Uudiste kontroll: 20.–21.12 lipulaevad
juba pakkides 140–237; katmata leide kaks — Ant Groupi muusika hindaja
GroovaScore (HF 17.12, kataloogis 21.12) ja Third Intelligence'i jaapani
ASR Haas-ja-v1.5 (18.12). Mõlemad on spetsialistid, kelle huvitav omadus
ei ole suurus, vaid see, kuhu otsus mudeli sees paigutub.

## 1. GroovaScore — muusika esteetika hindaja (Ant Group, Hiina)

| Väli | Väärtus |
|---|---|
| Nimi | GroovaScore (benchmark + hindaja) |
| Firma / riik | Ant Group, Groova Team / Hiina |
| Release | paper arXiv 2612.11348 (07.12.2026), HF kaalud 17.12.2026 |
| Tüüp | hindaja / otsustusmudel: heli sisse, skoorid 1–5 välja |
| Arhitektuur | MuQ (enesekontrolliga muusika esitus, mel-residuaalne vektor-kvantimine) selgroona + hindamispead; neli checkpointi: inimese/AI x vokaal/instrumentaal |
| Parameetrid | avaldamata |
| Treeningandmed | 10 532 lugu (5335 inimese, 5197 AI; 7844 vokaal, 2688 instrumentaal), 175 hindajat, 3 hinnet loo kohta |
| Juurdepääs / litsents | kaalud HF-il, GroovaScore Academic Research License: ainult mitteäriline akadeemiline uurimine, tootmine keelatud; MuQ eraldi litsentsiga |
| Äpid / kasutused | muusika valik, tootmisvoog, genereerimismudeli optimeerimine (paperi nimetatud sihtkasutused) |
| Huvitav omadus | kuus mõõdet (sõnad, meloodia, seade, laulmine, miks, üldine), aga heli-checkpointid sõnu ei hinda — sõnade mõõde on eraldi LLM-i töö |
| Päritolu | MuQ peale treenitud hindamispead; sõnade hindaja Qwen3.8-Max mõtlemisrežiimis |
| Staatus | elus |
| Silt | Fakt (paper + HF kaart), skoorid autorite mõõtmisel |

**Fakt.** Loendus meetodiga: 10 532 lugu, inimese osa arvutusena
50,7 protsenti, vokaali osa 74,5 protsenti. Võrdlusbenchmarkid on kaldu:
SongEval 2399 lugu, neist umbes 100 inimese oma; SongBench 11 717, inimese
oma kuni 1000. GroovaScore on esimene, kus inimese ja AI muusika on peaaegu
pooleks. Hindamisprotokoll kolmes etapis: sõltumatu hinne koos põhjendusega,
pime parandus kaaslaste põhjendustega (numbreid ei näidata), eksperdi
vahekohtunik. Hindajate arv 175, iga lugu 3 hinnet, arvutusena 31 596
üksikhinnet enne parandusringe.

**Fakt.** Skoorid autorite mõõtmisel. Loo tasemel üldine LCC/SRCC: AI
vokaal 0,86/0,75, AI instrumentaal 0,88/0,89, inimese vokaal 0,79/0,67,
inimese instrumentaal 0,78/0,76. Inimese muusika on süstemaatiliselt
raskem hinnata kui AI muusika; suurim vahe meloodias vokaalil (0,82 vs
0,68). Süsteemide järjestus OOD komplektil: 13 vokaalsüsteemi, 32 lugu
süsteemi kohta, SRCC 0,945 SongBench 0,659 ja SongEval 0,599 vastu,
keskmine järjestusviga 0,92 positsiooni 2,46 ja 2,62 vastu. Instrumentaalil
6 süsteemi, SRCC 0,943, viga 0,33. Autorid märgivad ise: kaks süsteemi
(StepAudio 3 Music, HappyShrimp 1.0) näivad olevat järel-treenitud vanade
hindajate vastu — vanad hindajad panid nad teiseks ja esimeseks, eksperdid
seitsmendaks ja üheksandaks.

**Fakt.** Parandusringi katse 50 kõrge lahknevusega loo peal: parim oli
R2 — kaaslaste põhjendused ilma numbriteta. Lahknevus jäi 5 protsendile
lähte 63 protsendi vastu ainult-oma-info rühmas. Kaaslaste numbrite
näitamine tekitab ankurdamise; LLM-i tagasiside oli inimese põhjendustest
halvem.

**Tõenäoline.** Hindaja on kaks mudelit ühe nime all: heli osa on avatud
checkpointid, sõnade osa on kinnine Qwen3.8-Max mõtlemisrežiimis. Kuuest
mõõtmest viis tuleb kaaludest, kuues (sõnad) API-st. Kes laeb checkpointid,
saab viis mõõdet; kuues nõuab kinnist mudelit, mille versiooni ja hinda
kaart ei nimeta. Paper ütleb "open-source evaluator", litsents ütleb
ainult akadeemiline mitteäriline kasutus ja tootmine keelatud. Avatuse
silt ja litsents lahknevad, nagu pakis 236 FLiTo juures.

**Teooria.** GroovaScore on otsustusmudelite klassi muusikaharu (pakid 36,
187, 188, 237): teksti ei genereerita, väljund on kalibreeritud skoor.
Vahe teksti otsustusmudelitega: siin ei mõõdeta kalibreerimist (ECE), vaid
järjestuse kokkulangemist ekspertidega (SRCC). Hindaja, mille vastu
genereerijad juba optimeerivad, on Goodharti sihtmärk: autorite enda
märkus kahe süsteemi kohta on esimene dokumenteeritud juhtum muusikas,
kus hindaja on treeningu osa. Register vajab hindaja kaardile välja:
kas hindaja on avalik ja kas selle vastu on teadaolevalt optimeeritud.

Eesti keel: nimetamata. Sõnade hindaja keeled avaldamata; eesti sõnade
hindamine mõõtmata, järjekorda 798.

## 2. Haas-ja-v1.5 — jaapani ASR fookusrežiimiga (Third Intelligence, Jaapan)

| Väli | Väärtus |
|---|---|
| Nimi | Haas-ja-v1.5 (Hear Anything At Speed), eelkäija v1.0 22.10.2026 |
| Firma / riik | Third Intelligence / Jaapan |
| Release | 18.12.2026 |
| Tüüp | kõnetuvastus (ASR), üks keel |
| Arhitektuur | FastConformer encoder 24 kihti + TDT dekodeerija, ennustusvõrk Kimi Delta Attention; kõneleja tingimus ReDimNet2-B6 + FiLM; režiimivektor verbatim/intended |
| Parameetrid | 629,0M (encoder 608,9M, kõnelejavõrk 12,7M, ennustus 3,9M, ühendus 3,0M, modulatsioon 0,4M) |
| Kontekst | täiskontekst offline; voog 5,6 s vasak kontekst, viivitus 0,56–1,12 s valitav |
| Treeningandmed | v1.0 umbes 46 000 h (ReazonSpeech, Common Voice 26.0, YODAS, sisemised); v1.5 andmed kaardil nimetamata |
| Juurdepääs / litsents | kaalud + kood Apache 2.0; Core ML, GGUF, ONNX seadmeversioonid |
| Äpid / kasutused | koosolekute transkriptsioon, subtiitrid, dikteerimine, mürane ruum ühe kõnelejaga |
| Huvitav omadus | fookusrežiim: 0,5–60 s näidis ühe kõneleja häälest ja mudel järgib teda kattuva kõne sees; sama kaal verbatim või intended stiilis |
| Päritolu | NVIDIA Parakeet-TDT arhitektuur, KDA Kimi Linearist, ReDimNet2 |
| Staatus | elus |
| Silt | Fakt (mudelikaart), skoorid tootja mõõtmisel, benchmark ja hindamisskript avalikud |

**Fakt.** Encoder on arvutusena 96,8 protsenti parameetritest, kogu
fookusrežiimi lisakulu (kõnelejavõrk + modulatsioon 13,1M) on 2,1
protsenti. Režiimivektor: intended on õpitud vektor ennustusvõrgu
sisendis, verbatim on nullvektor — stiilivahetus maksab ühe vektori,
mitte teist mudelit. Kirjavahemärkide F1 44,8 pealt 81,2 peale.

**Fakt.** Skoorid tootja mõõtmisel asr-ja-bench v2.0 peal (8 alamkomplekti,
19 817 lausungit, 25,58 h, kuus avalikku korpust): kaalutud CER strict
5,11 protsenti, v1.0 6,00 vastu, neljas 36 mudeli seas kommerts-API-d
sees, avatud mudelitest parim. Voog vaikimisi 0,8 s viivitusega 5,55
protsenti, ikka parem kui v1.0 offline. Müra: SNR 0 dB juures 8,61 pealt
6,35 peale. Fookusrežiim kahe kattuva kõneleja juures SIR 5 dB: CER 21,54
pealt 5,84 peale, arvutusena -72,9 protsenti; ilma kattumiseta hind
4,14 pealt 4,25 peale (+0,11 punkti). Kiirus: RTFx 23 217 ühel H200
batch 512 juures, tund heli arvutusena 0,16 s; tootja hind 1752–2348 h
heli 1 USD eest. Seadmel Apple M5 Max: Core ML FP16 1,2 GB CER 5,12
RTFx 332; GGUF Q4_K 344 MB CER 5,14 RTFx 217 — kvantiseerimine maksab
arvutusena 0,02 punkti CER-i ja säästab 71 protsenti failisuurust.

**Tõenäoline.** Fookusrežiim on kõneleja tingimus, mitte eraldamine:
mudel ei lahuta hääli, vaid moduleerib encodri esimest kihti ühe
häälejälje järgi. Hind ilma kattumiseta on peaaegu null, seega saab
tingimuse dikteerimisel alati sisse jätta. Sarnaste häälte korral kaart
tunnistab nõrkust ise. Sõltumatut kordust ei ole; benchmark, mürakomplekt
ja hindamisskript on avalikud, seega kordus on võimalik.

**Teooria.** Haas näitab ükskeelse spetsialisti majandust vastupidi
GroovaScore'ile: üks keel, 629M, Apache 2.0, ja võit tuleb liidesest
(fookus, stiil, sõnavara, voog) ühe kaalu sees, mitte skaalast. Eesti
keele jaoks on see retsepti küsimus: TalTechi voog-Zipformer ja
Voxtral-Mini-3B-estonian (pakk 84) on sama klassi eesti kandidaadid,
aga fookusrežiimi ja verbatim/intended stiili eesti ASR-il ei ole
mõõdetud. Register vajab ASR kaardile tingimuse välja: kas mudel võtab
kõneleja näidise vastu ja mis on tingimuse hind ilma kattumiseta.

Eesti keel: ei ole, mudel on ainult jaapani. Järjekorda 799–800.

## Loendus ja kokkuvõte

Kaks katmata detsembri release'i. Kaalud väljas 2/2, äriliselt vaba 1/2
(Haas Apache 2.0; GroovaScore akadeemiline mitteäriline), sõltumatu
skoor 0/2 (mõlemad tootja/autorite mõõtmisel, aga mõlemal on avalik
benchmark või hindamisskript), eesti keel nimetatud 0/2. Ühine joon:
otsus kolib genereerimisest kõrvale — GroovaScore hindab ilma tekstita,
Haas tingib transkriptsiooni ühe vektoriga. Mõlemal juhul on huvitav
omadus liides, mitte parameetrite arv.

## Allikad

- GroovaScore paper: https://arxiv.org/html/2612.11348v2
- GroovaScore HF uudis: https://aihot.news/en/items/h32ytab8sjsqm507ku9j5icf7
- Haas-ja-v1.5 kaart: https://huggingface.co/third-intelligence/Haas-ja-v1.5
- Haas-ASR repo: https://github.com/third-intelligence/Haas-ASR

## Järjekorda lisatud

798. GroovaScore eesti katse: eesti sõnade hindamine Qwen3.8-Max sõnade
mõõtme peal versus inimese hindajad, heli-checkpointide skoor eesti
muusikal, hindaja vastu optimeerimise jälg registrisse (pakk 238).
799. Eesti ASR fookusrežiimi katse: kõneleja tingimus TalTechi
voog-Zipformeri või Voxtral-Mini-3B-estonian peal, kattuv kõne ja
tingimuse hind ilma kattumiseta Haasi protokolliga (pakk 238, ühendab
pakid 63 ja 84).
800. Verbatim/intended stiil eesti dikteerimises: režiimivektori hind
ühe kaalu sees versus eraldi puhastuskiht, käändevormide säilimine
intended stiilis (pakk 238, ühendab pakid 155 ja 159).
