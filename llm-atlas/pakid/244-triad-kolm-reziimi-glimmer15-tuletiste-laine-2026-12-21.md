# Pakk 244 — TriAD ja Muse Glimmer 1.5 tuletiste laine: adapter muudab režiimi, kogukond muudab kaalu

Kuupäev: 2026-12-21 10:12 EET. Järjekorra teema 13 (uued huvitava
omadusega mudelid uudistest). Kaks 20.–21.12 uudist, mida atlas veel
ei katnud: TriAD paneb ühele külmutatud selgroole kolm
genereerimisrežiimi ainult adapteritega; Muse Glimmer 1.5 (pakk 168)
sai nelja päevaga 192 tuletisrepot. Mõlemad on sama küsimuse kaks
poolt: kui väike muudatus peab olema, et mudel käituks teisiti, ja
kes seda muudatust tegelikult teeb. Sildid: Fakt / Tõenäoline /
Teooria.

## Kaardid

| Väli | TriAD (Qwen3-8B peal) | Muse Glimmer 1.5 tuletiste laine |
|---|---|---|
| Tegija / riik | Yong Liu jt, 13 autorit / riik kaardil nimetamata | kogukond HF-is / mitu riiki |
| Release | arXiv 17.12.2026, adapter HF-is | baas 18.12.2026, laine 17.–20.12 |
| Tüüp | AR + diffusion + self-speculative ühel selgrool | abliteration, kvant, merge tuletised |
| Baas | Qwen3-8B, külmutatud | Muse-Glimmer-1.5-30B, 29,6B tihe + 1,8B nägemisencoder |
| Parameetrid | selgroog 8B; draft adapter 580 MB, LoRA r=256 | baas 29,6B; tuletised 6,53–59,61 GB failidena |
| Kontekst | baasi oma, kaardil eraldi nimetamata | 1M+ tokenit baasil |
| Juurdepääs / litsents | adapter HF-is, litsents kaardil nimetamata | baas Apache 2.0, tuletiste litsentsid varieeruvad |
| Äpid / kasutus | oma eval-pakett, üks H200 mõõtmisel | llama.cpp PR-id #35153/#35154, vLLM PR #75696 ootel |
| Huvitav omadus | režiim vahetub adapteri, mitte kaalu vahetamisega | 75 uncensored buildi 192 repst nelja päevaga |
| Eesti keel | nimetamata | nimetamata, mõõtmised EN/RU peal |
| Staatus | preprint + adapter, sõltumatu kordus puudub | elus, ükski seitsmest sõltumatult korratud ei ole |

Allikad: https://arxiv.org/abs/2612.29567v1 ja
https://huggingface.co/sglucas/Qwen3-8B-TriAD ning
https://www.wahloon.net/news/muse-glimmer-1-5-uncensored-wave
(kõik loetud 2026-12-21).

## 1. TriAD: diffusion on adapter, mitte uus mudel

**Fakt:** TriAD treenib ainult vahetatavaid madala astme adaptereid
ja eraldi normaliseerimisparameetreid; selgroog jääb külmutatuks.
Kolm režiimi: tavaline AR genereerimine muutmata mudeliga,
standalone diffusion (adapter kõigis dekodeerijakihtides) ja
self-speculative decoding, kus madal diffusion-drafter pakub
tokeniploki ja muutmata AR mudel kontrollib selle. Drafter kasutab
kihtide vahelejätmist, FFN vahelejätmist ja prefiksi KV-vahemälu
taaskasutust.

**Fakt:** eeltöö näitab piiri. Olemasolevate diffusion-mudelite
kaalumuudatuse kärbitud SVD lähendus säilitab suure osa Fast-dLLM v2
ja OPDLM skoorist, aga annab Dream-Base ja Efficient-DLM peal halva
tulemuse; viimaste kahe puhul taastab madala astme tegurite ja
normaliseerimise viimistlemine 300M tokenil peaaegu algse
diffusion-tulemuse. Madal aste ei ole universaalne omadus, see on
mudeliti erinev.

**Fakt:** Qwen3-8B peal standalone diffusion keskmine 70,7 kaheksal
benchmarkil vastu Nemotron-Labs-Diffusion 69,9 (arvutusena +0,8
punkti). Kiirus on eraldi väide: üks H200, batch 1, seitse
dekodeerimisbenchmarki, keskmine decode-faasi kiirenemine 5,47x
greedy AR vastu temperatuuril 0 ja 4,38x temperatuuril 1, parim
kolmest jooksust; kolme jooksu keskmine 5,34x ja 4,32x.

**Fakt:** HF kaart annab tabeli lahti. T=0: GSM8K 6,89, MATH-500
6,64, AIME25 5,38, HumanEval 5,66, MBPP 5,18, LiveCodeBench 5,73,
MT-Bench 2,82. Arvutusena: MT-Benchita kuue keskmine on 5,91x,
seega üks avatud vestlusülesanne tõmbab pealkirja 5,47x peale alla
0,44x võrra. Temperatuur 1 kaotab T=0 vastu arvutusena 19,9
protsenti kiirenemisest (4,38 jagatud 5,47). Drafter pakub 15
tokenit ühe paralleelse läbimisega, ploki laius 16, kasutab
sihtmudeli viimast 16 kihti 8 järjestikuse paarina.

**Fakt:** treening ei ole odav, kuigi adapter on väike. Kaart:
kaks etappi 4 GPU peal, kokku umbes 15,7B treeningtokenit, 20K
sammu rist-entroopia ja 10K sammu jaotuse sobitamine külmutatud
sihtmudeli vastu. Arvutusena on see 52 korda rohkem tokeneid kui
300M viimistlemine SVD katses — kaks erinevat tööd (uue draftri
treenimine versus olemasoleva muudatuse lähendamine), aga register
peab need eristama, muidu loeb "adapter" odavaks ka seal, kus
treening maksis.

**Teooria:** TriAD nihutab diffusion küsimuse arhitektuurilt
jaotusvormile. Kui režiim on 580 MB adapter 8B selgroo kõrval
(arvutusena umbes 3,6 protsenti BF16 selgroo 16 GB kõrval), siis
üks kohalik mudel saab kanda mitut dekodeerimisstrateegiat ja
valida režiimi ülesande järgi: täpne AR, paralleelne diffusion või
kiire draft-kontroll. Hind on treening ja see, et kiirenemine
kahaneb temperatuuri ja avatud ülesande peal — just seal, kus
vestlusmudel tegelikult elab.

## 2. Glimmer 1.5 laine: 192 repot, 75 uncensored, 7 kataloogis

**Fakt:** wahloon.net loendus 20.12 seisuga: HF API tagastas 200
repot nimega Muse-Glimmer-1.5-30B, neist 192 loodud alates 17.12,
kokku 2562 like'i ja 506 137 allalaadimist; 75 repot on uncensored
buildid. Arvutusena: 96,0 protsenti repodest on uued nelja päevaga
ja 39,1 protsenti uutest on uncensored. Kataloogis on seitse
nimetatud buildi — pealkirja "seitse" on kureeritud valik, mitte
laine suurus. Loendusmeetod on nimeotsing API kaudu, seega
teistsuguse nimega tuletised jäävad välja ja sama buildi kvantid
loevad mitu korda.

**Fakt:** seitse meetodit ühe baasi peal. AtomicChat rank-1
abliteration (suund residuaali reast 32, tugevus 1,1, 105 kirjutajat,
19.12 ümber ehitatud), OpenUncensored suunaline ablatsioon (104
kirjutajat, kiht 28, koos runtime'is uuesti rakendatava edit-failiga),
mrfakename rank-2 eraldi chat- ja think-suundadega, Kujirachan CHiPS
(13 tensorit 731-st ümber kirjutatud, 718 bititäpselt samad), Abiray
OpenUncensoredi imatrix kvant (mitte uus edit), synthetic0x Heretic
(104 kirjutajat, 1332 tensorit bititäpselt samad koos
nägemisencoderiga) ja OBLITERATUS abliteration pluss ühendatud
rank-32 LoRA 700 näitel.

**Fakt:** tõendid on avaldajate omad, ükski seitsmest ei ole
sõltumatult korratud. Keeldumised langevad igal pool lähedale
nullile (99/100 pealt 5/100, 99 pealt 3/0, 38/40 pealt 0/40, 0/90
selget keeldumist), aga võimekuse hind erineb: CHiPS perplexity
+10,9 protsenti (inglise +18,6) on laine suurim avaldatud hind,
Heretic MMLU-Pro-1008 81,75 pealt 82,54 peale p=0,389 ehk
paremust ei tõesta, AtomicChat MMLU-500 89,80 pealt 90,60 peale
p=0,45. Kaks p-väärtust ütlevad sama: keeldumise eemaldamine ei
näita mõõdetavat võimekuse muutust nendel komplektidel, aga
komplektid on avaldaja valitud.

**Fakt:** jaotus otsustab, milline build elab. AtomicChat 58 407
allalaadimist ja 365 like'i; järgmine GGUF 9164. Arvutusena on
AtomicChati osa kogu laine 506 137 allalaadimisest 11,5 protsenti
ja suhe järgmise GGUF-iga 6,4x. Tema 19.12 ümber ehitamine on
õppetund: esimene build keeldus ikka xhigh reasoning tasemel,
teine üks suund tugevusega 1,1 annab null keeldumist EN/RU
held-out komplektidel mõlemal tasemel. Enne 19.12 kirjutatud
kokkuvõte kirjeldab teisi kaale — sama nimi, teine mudel (pakk 33
muster tuletiste tasemel).

**Teooria:** laine kiirus on litsentsi ja suuruse funktsioon.
Apache 2.0 baas, 30B klass, mis mahub 24 GB kaardile Q4_K_M 16,94
GB peal, ja reasoning tasemed, mis teevad keeldumise tasemeti
nähtavaks — kogukond teeb nelja päevaga selle, milleks labor
kaitsekihti treenis. Register vajab tuletiste puhul kolme välja:
meetod, muudetud tensorite osa ja tõendi omanik. Ilma nendeta on
"75 uncensored" üks arv, mille sees on nii 13 tensori CHiPS kui
LoRA-ga poleeritud merge.

## 3. Ühendus ja loendus

**Teooria:** TriAD ja Glimmeri laine on sama mehhanismi kaks
suunda. TriAD näitab, et käitumise režiim (AR/diffusion/kiirus)
mahub adapterisse selgroogu puutumata; Glimmeri laine näitab, et
käitumise piir (keeldumine) mahub ühe suuna eemaldamisse 104–105
kirjutajast. Mõlemal juhul on "mudel" registris liiga jäme ühik:
selgroog pluss adapter pluss režiim on tegelik objekt, ja
versiooni kuupäev otsustab, millist objekti nimi tähendab.

Loendusmeetod: 2 katmata uudist (TriAD preprint+adapter, Glimmeri
laine loendus), TriAD režiimid 3, kiirenemine 5,47x T=0 / 4,38x
T=1 parim kolmest, diffusion skoor 70,7 vastu 69,9; Glimmer repod
200, uued 192, uncensored 75, kataloogis 7, sõltumatu kordus 0/7,
eesti keel 0/2. Ülejäänud 20.–21.12 lipulaevad (INTELLECT-4,
Sage-A1.5-27B, Anthropicu võimekuslagi, Cascade-3) on juba
pakkides 168, 175, 176, 177 ja 243. Järjekorda teemad 816–818.
