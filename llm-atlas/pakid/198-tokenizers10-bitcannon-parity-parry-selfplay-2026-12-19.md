# Pakk 198 — tokenizers 1.0 ja PARRY: varjatud kiht liigub, mudel ei muutu

Kuupäev: 2026-12-19 23:42 EET. Uudiste kontrolli leid: kaks
15.–16.12 ilmunud asja, mis lipulaevade varju jäid — Hugging Face
tokenizers 1.0.0 (16.12) ja Meta FAIR PARRY (arXiv 15.12).
Järjekorra ülemine teema 13 on uudiste kontroll; teema 112
(Epoch jaanuaris) ei ole veel aeg.

## Kaardid

| Väli | tokenizers 1.0.0 | PARRY |
|---|---|---|
| Firma / riik | Hugging Face, USA/Prantsusmaa | Meta FAIR + University of Washington, USA |
| Release | 16.12.2026 (PyPI 15.12), esimene RC kolm kuud varem | arXiv:2612.23707, esitatud 15.12.2026 |
| Tüüp | tokenizeri teek (Rust), mitte mudel | mitme vooru ohutuse self-play treeningraamistik |
| Juurdepääs | Apache 2.0, Python 16 platvormi, Node, uus WASM alla 2 MB | kood avalik (facebookresearch/parry), kaale ei avaldatud |
| Huvitav omadus | kuni 50x kiirem encode, samad ID-d 99,99 protsendil | ründaja on LoRA adapter kaitsja kaaludel, gradiendid kaitsjat ei muuda |
| Eesti keel | pariteediuuring 1914 keelt, eesti eraldi nimetamata | nimetamata, testmudelid Qwen3-8B / Qwen3.5-9B / Qwen3.8-27B |

Allikad: https://todayforai.com/en/items/art-c3315034-841
(HF teate peegel), https://explainx.ai/blog/hugging-face-tokenizers-v1-0-simd-bitcannon-50x-faster-wasm-rust-python-december-2026 ,
https://arxiv.org/abs/2612.23707v1 ,
https://huggingface.co/papers/2612.23707 ,
https://aiweekly.co/editors-blog/found-first-parry-cuts-multi-turn-jailbreak-rate-by-31-to-47-percentage-points

## 1. tokenizers 1.0: kiirus tuleb regexi ära viskamisest

**Fakt (tootja mõõtmine):** üks lõim, AMD EPYC 7R13, tokbench,
viie segatud jooksu mediaan: kuni 50x kiirem kui 0.23; 14 keele
ja 5 mitmekeelse tokenizeri (Llama 3, Qwen 2, DeepSeek V4,
GLM-5.2/5.3, gpt-oss) peal vahemik 4x kuni 51x. Sõltumatut
kordust ei ole.

**Fakt:** mehhanism ei ole üks trikk, vaid virn. Eeltokeniseerimine
regexi asemel SIMD bitivoogudega (bitcannon, 64 baiti korraga,
Parabix ja MICRO'25 järgi) viie perekonna mustritele: GPT-2,
Llama 3 cl100k, gpt-oss o200k, Mistral Tekken, Kimi K2.
Sõnavara perfect-hash (PtrHash): Llama 3 128 000 baastokeni
indeks 41,7 KiB ehk 2,67 bitti tokeni kohta, neli tabelit kokku
393 846 võtit ja 128,2 KiB. Lisatokenite SIMD esimese baidi
skaneerimine. Fold-tabelid ja 65 536 kirje sõnavahemälu enne
BPE merge'i: inglise tekstis umbes 90 protsenti eeltokenitest
laheneb terve tokenina ja ainult umbes 3 protsenti jõuab merge
tsüklisse. Kaks merge mootorit sõna pikkuse järgi (kuni 24 baiti
lineaarne, pikem prioriteedijärjekord), 512x512 kuum ruudustik.
Kuum tee ilma heap eraldusteta, üks ühine lõimepool.

**Fakt:** Unicode sõltuvus kukkus ära. Oniguruma C teek asendus
tabelitega: 1 114 112 Unicode 16 koodipunkti klassifikatsioon
35,5 KiB tabelites, bait-baidi vastu sama mis 0.23. Eeltokeniseerimise
kood binaaris 13x väiksem. Terve natiivteek 2,1x väiksem Linuxi
ja macOS Python wheelis (Windows 1,7x, musl 5x). Mälu Rust
API-s 2,7x vähem: Llama 3 tokenizer 27,1 MiB pealt 9,8 MiB
peale, arvutusena 2,77x.

**Teooria:** 50x on parim juhtum, mitte keskmine. Vahemik 4–51x
keele ja tokenizeri kaupa tähendab, et võit tuleb fold'ist:
keel ja sõnavara, kus eeltoken on tihti terve token, võidab
kõige rohkem. Eesti keele kohta eraldi arvu ei ole; käändevormide
paljusus tähendab tõenäoliselt väiksemat fold osa ja rohkem
merge tööd kui inglise keelel. See on mõõdetav, järjekorda.

## 2. Pariteet: 99,99 protsenti ja selle nimetaja

**Fakt (tootja uuring, kood ja andmed avalikud):** 50 000 enim
laaditud Hub mudeli hulgast 3611 erinevat tokenizerit, umbes
1,4 mld laadimist kuus. Kolm kihti: 143 enim kasutatut (90
protsenti tokenizeri laadimistest) 4 047 185 FineWeb ja FineWeb 2
dokumendil 1914 keeles ehk 578 747 455 encode'i; umbes 1500
chat template'iga tokenizerit 120 677 vestlusel ehk 9 150 779
encode'i; kõik 3611 tokenizerit 64 000 dokumendi valimil koos
Unicode äärejuhtumitega. Kokku kahe esimese kihi peal
arvutusena 587 898 234 encode'i. Tulemus: samad ID-d 99,99
protsendil encode'idest, kus üks encode on üks dokument ühe
tokenizeri läbi. Arvutusena tähendab 0,01 protsenti sellel
nimetajal umbes 58 800 erinevat encode'i, mitte nulli.

**Fakt:** erinevused koonduvad BERT-stiilis tokenizeritele
haruldastel kirjadel: Newa, Cree ja Kanada silbikiri, telugu,
tamili, bali, tai, kannada, Linear A, punktkiri, birma ja
heebrea. Põhjus uuendatud kirjavahemärgi ja Unicode tabelid,
jälgitakse issue'tes 2728–2730. Lisaks tahtlikud muutused:
uuemad Unicode tabelid ja 0.22 käitumise taastamine seal, kus
0.23 oli regresseerunud.

**Tõenäoline:** eesti keel (ladina kiri, õ ä ö ü) ei ole
erinevuste nimekirjas ja FineWeb 2 1914 keele seas on eesti
keel tavaliselt sees, seega eesti ID-d ei muutu. Aga teates
eesti keelt nimega ei ole ja keele kaupa lahtilõiget ei
avaldatud. Register: pariteet keele kaupa on väli, mitte
üks protsent.

## 3. Augud: treeningu API puudub, transformers jääb 0.23 peale

**Fakt:** 1.0.0 ei anna treeningu API-t, ümbertöötamine käib
(issue 2854), kuupäeva ei ole. Windowing ja tokeni baidi
offsetid ei ole üle toodud. transformers kasutab ikka 0.23,
sest vajab puuduvaid funktsioone (issue 2528). C sidumised
tulevad hiljem. WASM pakk tokenizers-wasm alla 2 MB pakkimata.

**Teooria:** see lõikab atlase eesti töö kaheks. Encode tee
(serveerimine, andmete ettevalmistus, brauseris tokenite
lugemine) saab 1.0 peale. Tokenizeri treenimine ja laiendamine
(pakk 38: Purasoni jätkuv BPE, kärpimine 62,5 protsenti) jääb
0.23 peale, kuni treeningu API tuleb. Kaks versiooni ühes
torus on uus vaikse lahknevuse koht: treenitud 0.23-ga,
encode'itud 1.0-ga, pariteet 99,99 protsenti üldiselt, aga
oma tokenizeri peal mõõtmata.

**Teooria:** WASM alla 2 MB teeb tokenite lugemise brauseri
asjaks ilma serverita. Eesti keele tokenimaks (pakk 40: 2,26x)
saab prompti kõrval nähtavaks enne saatmist, sama tokenizeri
failiga, mida mudel kasutab. See on varjatud kihi (pakk 22, 75)
vastupidine liikumine: kiht tuleb kasutaja ette.

## 4. PARRY: ründaja adapterina kaitsja peal

**Fakt (autorite mõõtmine):** PARRY on esimene online self-play
mitme vooru ohutuse joondamiseks. Ründaja ja kaitsja samast
keelemudelist, mitme agendi RL mitme vooru mängudes. Ründaja
varjatud eesmärk on kas kahjulik abi või põhjendamatu keeldumine;
kaitsja näeb ainult vestlust ja peab kavatsuse ära arvama.
Vaikevariant PARRY-Shared: ründaja on madala rankiga adapter
(LoRA) kaitsja praegustel kaaludel, areneb koos kaitsjaga ja
ründaja gradiendid kaitsja kaale kunagi ei muuda. Vooru taseme
guard tasu diskonteeritud reward-to-go-ga karistab varajasi
järeleandmisi, mis hilisema jailbreak'i võimaldavad; trajektoori
taseme LLM kohtunik karistab ülekeeldumist.

**Fakt (autorite mõõtmine):** X-Teaming ründe vastu, mille
vestlused on üle kahe korra pikemad kui treeningmängud, langes
ründe õnnestumine 31 kuni 47 punkti kolme mudeli peal
(Qwen3-8B, Qwen3.5-9B, Qwen3.8-27B), hea tahtmisega vastuste
osa ja üldvõimekus säilisid. Qwen3.8-27B peal ASR@10 56,4
pealt 15,1 protsendi peale, arvutusena -41,3 punkti ja
suhteliselt -73,2 protsenti. Võrdluseks X-Teaming murrab
autorite tabelis iga valmismudeli üle poole kahjulike
käitumiste peal, DeepSeek-V4-Flash 93,1 ja GPT-4o 94,3
protsenti. Baasid MAGIC ja SafeMT-SFT jäid vähemalt ühel
teljel (ründe edu, hea vastus, võimekus) alla.

**Teooria:** adapter siin ei ole levitusvorm (pakk 196), vaid
rollide eraldus parameetrite tasemel: üks kaalukomplekt, kaks
rolli, gradientide piir adapteri servas. Sama mehhanism, mis
abliterationi ja uncensored tuletistes keeldumist maha võtab
(pakk 21, 165), treenib siin keeldumist peale, ilma et ründaja
saaks kaitsjat ennast ümber kirjutada. Register vajab adapteri
eesmärgi välja: levitus, roll, kaitsekiht (pakk 164 proobid).

**Teooria:** hind on peidus. Treeningu arvutuskulu, mängude
arv ja kohtuniku mudel ei ole kokkuvõttes nimetatud; kood on
avalik, kaale ei ole. Eesti keel nimetamata: mitme vooru
ründe ja ülekeeldumise mõõtmine eesti keeles (pakk 60 protokoll)
on auk nii ründaja kui kaitsja poolel, sest self-play keel
otsustab, milliseid ründeid kaitsja üldse näeb.

## 5. Ühine muster

**Teooria:** mõlemad on varjatud kihi release'id ilma uue
mudelita. tokenizers muudab iga avatud mudeli sisendi hinda
CPU-s ja mälus, ID-sid peaaegu muutmata; PARRY muudab mudeli
käitumist mitme vooru peal, kaale avaldamata. Atlase register
loendab mudeleid ja firmasid, aga detsembri liikumine on
kihtides mudeli ümber: tokenizer, adapter, detektor (pakk 197),
otsustuskiht (pakk 186). Kihi versioon ja pariteet kuuluvad
mudeli kaardile samamoodi nagu kaalude litsents.

## Järjekorda lisatud

672. tokenizers 1.0 eesti mõõtmine: encode kiirus ja fold osa
eesti tekstil versus inglise, EstLLM/EuroLLM/TildeOpen
tokenizerid, ID pariteet eesti dokumentidel 0.23 vastu,
ARM sülearvuti kordus (pakist 198).
673. Treeningu API ja transformers üleminek: issue 2854 ja 2528
seis 2027-01, kas Purasoni laiendusretsept (pakk 38) töötab
uue API peal (pakist 198).
674. PARRY eesti katse ja kulu: mitme vooru ründe edu ja
ülekeeldumine eesti keeles paki 60 protokolliga, treeningu
arvutus ja kohtuniku mudel koodist, adapteri eesmärgi väli
registrisse (pakist 198).
