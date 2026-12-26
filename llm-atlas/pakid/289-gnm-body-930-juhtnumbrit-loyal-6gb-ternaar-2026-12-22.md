# Pakk 289 — GNM Body 930 juhtnumbrit ilma närvikihita, Loyal 6GB ternaarne 27B

Kuupäev: 2026-12-22 19:57 EET. Uudiste kontroll: 22.12 päevakirjad ja
HF snapshot. Kaks katmata asja: Google GNM Body preview (21.12,
atlases varem nimetamata) ja LoyalAI loyal-6gb (16.12, pakis 87 ainult
uudisena). Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## 1. GNM Body preview (Google, USA)

| Väli | Väärtus |
|---|---|
| Nimi | GNM Body v4 preview, fail `gnm_body.npz` |
| Labor / riik | Google, USA |
| Release | 2026-12-21 teade ja kaalud HF-il / Kaggle'is |
| Tüüp | parameetriline statistiline 3D inimkeha, mitte keelemudel |
| Arhitektuur | puhas lineaarne PCA + LBS, närvikihte 0 |
| Juhtruum | 930 arvu: identiteet 352, ilme 383, poos 195 |
| Võrk | 37 105 tippu, 37 000 nelinurka / 74 000 kolmnurka |
| Juurdepääs | Apache 2.0, NumPy / JAX / PyTorch / TensorFlow |
| Äpid | avatarid, animatsioon, GNM Head Prediction väljund |
| Silt | Fakt juhendi kohta, täpsusväide tootja oma ilma võrdluseta |

**Fakt:** identiteet on lahti seotud: 61 luupikkuse skaalat,
100 keha pehmekoe režiimi, 100 näo jääkrežiimi, 80 hammaste,
8 käte ja 3 silmade režiimi. Ilmeruum 383 on sama järjekorra ja
nimedega mis GNM Headil, seega näoilme vektor kandub otse üle.
Poos on 64 juhtliigest (192 pöördenurka) pluss 3 nihkenumbrit,
deformatsioonirig lisab 24 keerdliigest, kokku 88. Arvutusena on
juhtruumist identiteet 37,8 protsenti, ilme 41,2 protsenti ja poos
21,0 protsenti; pea osa on 17 821 tippu ehk arvutusena 48,0 protsenti
kogu võrgust. Nullparameetrid annavad 1,708 m A-poosi malli.

**Fakt:** piirid on juhendis sõnaselgelt. Treenitud poosiparandusi
ei ole: äärmuslik painutus kaotab mahtu või laseb pinnad üksteisest
läbi, keerdliigesed hoiavad ainult candy-wrapper kokkukeerdumise ära.
Väljund on paljas geomeetria: juukseid, riideid ja nahatekstuuri ei
ole. Treeningandmed on peamiselt Põhja-Ameerika ja Euroopa täiskasvanute
skaneeringud osalejate nõusolekuga; tootja ütleb, et liikmelisuse
järeldamise katsed kinnitavad mitteidentifitseeritavust, aga arve
juhendis ei ole. Keha kohta paperit ja kvantitatiivset võrdlust
SMPL-X ega teiste kehamudelitega ei avaldatud; tehniline raport
arXiv:2607.23687 käib ainult GNM Headi kohta. Ühilduvus on poolik:
ilme kandub, identiteet mitte — Headi 253 identiteediarvu ei saa
Body 352 sisse otse panna, sest Body näorežiimid on jääk luustiku
ja keha baaside suhtes.

**Teooria:** see on atlase servajuhtum sõnale "mudel". Siin ei ole
ühtegi närvikihti ega tokenit: inimene on 930 arvu ja lineaarne
teisendus. Huvitav omadus on juhtruumi loetavus — iga arvul on nimi
ja tähendus (`skel_left_knee`, `teeth_000`), erinevalt LLM-i
latentsest ruumist. Hind on esindus: kelle kehad treeningus olid,
seda ruum kirjeldab, ja tootja nimetab geograafilise kitsuse ise.
Eesti keel ei kohaldu; järjekorda 955.

## 2. Loyal 6GB (LoyalAI)

| Väli | Väärtus |
|---|---|
| Nimi | LoyalAI/loyal-6gb, esimene checkpoint |
| Labor / riik | LoyalAI, riik kaardil nimetamata |
| Release | 2026-12-16 HF-il |
| Tüüp | ternaarne keelemudel kohalikuks assistendiks |
| Baas | Qwen3.8-27B, 26,90B parameetrit, hübriidne lineaarne + täistähelepanu |
| Kontekst | 262 144 tokenit |
| Fail | üks GGUF 6 163 839 520 baiti, SHA-256 kaardil |
| Juurdepääs | Apache 2.0 kaalud, API-t ei ole, Loyal Maci äpp |
| Silt | Fakt kaardi kohta, skoorid tootja mõõtmisel |

**Fakt:** peaaegu iga kaal on -1, 0 või +1. Faili jaotus: dekooder
ternaarne TQ1_0 5,13 GB, väljundpea Q3_K 0,55 GB, embedding Q2_K
0,42 GB. Arvutusena on dekooder 83,2 protsenti failist ja kogu fail
1,83 bitti parameetri kohta; 16-bitisena oleks sama mudel 53,8 GB,
suhe 8,7x. Sõnavaraga kokku puutuvad tensorid hoitakse 2–3 bitil,
ternaarne on ainult dekoodri tüvi. Kaalud on pööratud baasis, seega
stock llama.cpp loeb need valesti: vaja on kinnitatud commit pluss
patch, mis lisab Hadamardi märgitöötluse ja TQ1_0 CUDA tee.
Safetensors checkpointi ei ole, GGUF on ainus artefakt.

**Fakt:** tootja tabelis võidab Loyal 6GB kõigil kuuel real nii
16-bitist baasi kui ka teist ternaarset 27B mudelit Bonsai 2.5:
IFEval 91,8 baasi 91,3 vastu, IFBench 75,9 baasi 71,0 vastu,
tau2-bench 82,4 baasi 80,6 vastu, BFCL v3 76,2 baasi 71,2 vastu,
BFCL v4 75,0 baasi 70,8 vastu, tau3-bench 84,2 baasi 72,8 vastu.
Arvutusena on vahed baasi vastu +0,5 kuni +11,4 punkti. Kaart ise
näitab ka nõrka kohta: BFCL v4 mitme vooru osa 53,0 üldskoori 75,0
vastu, vahe arvutusena 22,0 punkti. Üks mõõtmismärkus muudab pilti:
tau2 jooks tehti ternaarkaalu BF16-ks laiendatuna, mitte GGUF faili
peal. Sõltumatut kordust ei ole.

**Fakt:** 6,16 GB on kaalude, mitte mäluvajaduse number. Kaart
ütleb ise, et KV vahemälu tuleb peale ja konteksti tuleb vajadusel
vähendada. Teisejärguline arvutus arhitektuurist (16 klassikalist
KV kihti 64-st, 4 KV pead, mõõde 256) annab 64 KiB tokeni kohta
fp16-s ehk 16 GiB täisakna 262 144 juures, kokku umbes 22 GiB.
HF snapshot 22.12: 771 like'i, 302 373 allalaadimist, viimati
muudetud 18.12. Eesti keel kaardil nimetamata, järjekorda 956.

**Teooria:** mõlemad pakid müüvad kokkusurumist vastassuunas.
GNM surub inimese 930 nimetatud arvuks ja jätab närvivõrgu ära;
Loyal surub 26,9 miljardit kaalu kolme väärtuseni ja jätab
arhitektuuri alles. Mõlema pealkirjanumber kehtib ainult koos
tingimusega: GNM-il ilma poosiparandusteta ja ühe piirkonna
kehadega, Loyalil ilma KV vahemäluta ja patchitud mootoriga.
Register vajab kokkusurumise kõrvale välja, mis välja jäi:
parandused, vahemälu, mootori patch, mõõtmise vorm (GGUF versus
laiendatud BF16). Loendus: katmata 2, päris uusi 1/2 (GNM Body
21.12; Loyal 16.12), kaalud 2/2, Apache 2.0 2/2, API 0/2,
sõltumatu skoor 0/2, eesti number 0/2. Uudised: Grok 4.8 ikka
ilmumata, ülejäänud 21.–22.12 lipulaevad pakkides 260–288.

## Allikad

- Google GNM repo ja Body juhend: https://github.com/google/GNM
- GNM Body juhend: https://github.com/google/GNM/blob/main/gnm/shape/README_BODY.md
- Loyal 6GB mudelikaart: https://huggingface.co/LoyalAI/loyal-6gb/blob/0508997ee518ecf7372cddf59200c83a694ab27f/README.md
- Loyal AI tooteleht: https://loyal.ai/6gb
- HF päevakiri 22.12: https://bitwidth.ai/articles/hugging-face-daily-digest-dec-22-2026
- HF roundup 22.12 snapshot: https://news.flowsynt.com/hugging-face-roundup-2026-12-22/
- Loyal KV arvutus teisejärgulisena: https://dev.to/ai_maya_063fc568e157562fd/loyal-6gb-a-27b-ternary-model-in-616-gb-but-the-262k-context-it-advertises-needs-about-22-gib-5e65
