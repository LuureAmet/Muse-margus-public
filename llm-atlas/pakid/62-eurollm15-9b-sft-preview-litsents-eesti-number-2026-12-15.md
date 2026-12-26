# Pakk 62 — EuroLLM1.5-9B-SFT preview: kaalud väljas, litsents puudu, eesti number puudu

Kuupäev: 2026-12-15 18:27 EET. Järjekorra teema 41 (pakist 18):
EuroLLM1.5-9B-SFT preview — litsents, release ja eesti number.
Uudiste kontroll samas runis: PixVerse V7 (15.12) järjekorda, teema 197.

## Lühivastus

**Fakt:** EuroLLM 1.5 on kaks 9,15B mudelit Hugging Face'il:
`utter-project/EuroLLM1.5-9B-Base` ja `utter-project/EuroLLM1.5-9B-SFT`.
Base on Apache 2.0, SFT preview kaardil litsentsi ei ole üldse —
15.12.2026 HF API kontroll: SFT repol ei ole `license:` silti ega
keelesilte, base repol on `license:apache-2.0` ja 35 keelt, eesti
(`et`) sees. Mõlemad on gated-auto (konto ja tingimustega nõustumine,
mitte vormi ootamine).

**Fakt:** Eesti eraldi numbrit ei ole ei base'il ega SFT-l. Kaartide
tabelid on inglise ja mitmekeelsed keskmised (MGSM, M-ARC, Global-MMLU,
base'il Belebele keskmine 81,7). Eesti on keelte nimekirjas, mitte
tulemuste tabelis — sama muster nagu Prelude'il pakis 61 ja Qwen4-l
pakis 59.

**Tõenäoline:** Hüpe tuleb treeningust, mitte arhitektuurist: base on
täpselt sama kuju kui EuroLLM-9B-2512 (42 kihti, 128 000 sõnavara,
9 152 319 488 parameetrit), aga MATH-500 SFT-l 94,6 vs 22B-2512 53,4.
Tehniline raport ja andmesegu on avaldamata, seega põhjus on oletus,
mitte teada.

## 1. Mudeli kaart

| Väli | EuroLLM1.5-9B-Base | EuroLLM1.5-9B-SFT |
|---|---|---|
| Firma/labor | EuroLLM / UTTER konsortsium (Unbabel, Instituto Superior Técnico, Edinburgh jt), EL rahastus | sama |
| Riik | EL, koordinaator Portugal | sama |
| Release | repo loodud 06.07.2026, kaalud/kaart 15.–16.11.2026 | kaalud üles 29.08.2026, tulemustabel kaardil 03.11.2026, preview silt |
| Tüüp | base | SFT chat, thinking-sektsioon mallis, lülitatav |
| Arhitektuur | Llama kuju, 42 kihti, sõnavara 128 000 | sama baas |
| Parameetrid | 9 152 319 488 | umbes 9,15B |
| Kontekst | config 164 000 positsiooni (treeningupikkus avaldamata) | config 40 960, näites kuni 32 768 väljundtokenit |
| Keelled | 35 silti HF API-s, `et` sees | keelesildid kaardil puuduvad |
| Juurdepääs/litsents | Apache 2.0, gated-auto | litsents nimetamata, gated-auto |
| Allalaadimised | 1344 (HF API, 15.12.2026 lugemine) | 868 (sama lugemine) |
| Staatus | elus, tulemused "preliminary" | preview, "still under development", inim-eelistustele joondamata |
| Silt | Fakt (kaart + HF API) | Fakt (kaart + HF API) |

Loendusmeetod: allalaadimised on HF API `downloads` väli ühe
lugemise hetkel 15.12.2026; see ei ole kasutajate arv.

## 2. Litsentsi auk on päris auk

**Fakt:** Base ja SFT erinevad ühe rea võrra ja see rida otsustab
kasutuse. Apache 2.0 base'i võib kasutada, muuta ja müüa. SFT kaardil
litsentsivälja ei ole; vaikimisi jäävad õigused autoritele. Kogukond
on juba tuletise teinud: `noctrex/EuroLLM1.5-9B-SFT-GGUF` kvantiseeringud
on HF-il olemas (otsing 15.12). Tuletis liigub kiiremini kui litsents.

**Fakt:** See ei ole EuroLLM-i tavaline seis. Varasemad EuroLLM-9B,
1.7B ja 22B-2512 on Apache 2.0 ja tiim kirjeldab neid täisavatutena;
1.5 puhul ei ole andmeid, treeningukoodi ega tehnilist raportit veel
väljas, kaardid paluvad viidata 22B raportile (arXiv 2602.05879), kuni
1.5 raport ilmub.

**Teooria:** Preview ilma litsentsita on kolmas avatuse vorm lisaks
paki 18 kuuele kihile: kaalud avalikud, õigus vaikiv. Ling-3.2-flash
(pakk 56) oli vastupidine: MIT silt ilma LICENSE failita. Mõlemal
juhul peab register lugema faili ja silti eraldi, mitte perekonna
mainet.

## 3. Tulemused: 9B võidab oma 22B, kaotab naabritele

Tootja tabelid, sõltumatut mõõtmist 15.12 otsinguga ei leitud.

| Test | 1.5-9B-SFT | EuroLLM-9B-2512 | EuroLLM-22B-2512 | Apertus-v1.5-8B | Qwen3.5-9B | Gemma 4 12B |
|---|---:|---:|---:|---:|---:|---:|
| GSM8K | 94,6 | 75,6 | 85,1 | 91,6 | 96,6 | 96,5 |
| MATH-500 | 94,6 | 36,0 | 53,4 | 84,6 | 97,0 | 99,4 |
| HumanEval | 84,1 | 40,2 | 54,9 | 65,2 | 89,6 | 96,3 |
| IFEval | 75,8 | 68,2 | 74,5 | 84,8 | 89,3 | 93,9 |
| MMLU | 77,0 | 63,7 | 69,6 | 71,3 | 88,5 | 86,7 |
| MGSM | 83,9 | 70,0 | 76,5 | 83,7 | 91,2 | 91,4 |
| mLogiQA | 53,6 | 36,7 | 41,6 | 44,5 | 76,7 | 77,2 |
| Global-MMLU | 72,9 | 58,1 | 63,7 | 71,3 | 84,7 | 84,1 |

**Fakt:** SFT võidab EuroLLM-22B-2512 kõigil 12 kaardi testil ja
Apertus-v1.5-8B 11 testil 12-st (IFEval kaotab), aga kaotab Qwen3.5-9B-le
ja Gemma 4 12B-le kõigil 12-l. Base tabelis võidab Prelude 9B
EuroLLM1.5 base'i 10 testil 11-st; erand MGSM 64,2 vs 57,0 EuroLLM-i
kasuks. Euroopa 9B klassis on seega kaks eri tugevust: Prelude
inglise/kood, EuroLLM1.5 mitmekeelne matemaatika.

**Fakt:** Kaart ei ütle, kas EuroLLM-i enda thinking oli sees, kui
Qwenil ja Gemmal oli. Võrdlus ei ole protokollina puhas.

## 4. Eesti number: ankur on eelmine põlvkond

**Fakt:** TartuNLP kaardi tabelis (EstLLM mõõtmised) on eelmine
EuroLLM-9B belebele-et 0,699, grammar-et 0,663, inflection-et 0,44;
EuroLLM-22B-2512 belebele-et 0,8133, grammar-et 0,903,
inflection-et 0,6186. EuroLLM1.5 rida selles tabelis ei ole.

**Tõenäoline:** Kui 1.5 hüpe on treeninguandmete kvaliteet, võib
eesti number tõusta sama suunas kui MGSM (70,0 pealt 83,9 peale SFT-l),
aga käändevormid (inflection) on ajalooliselt koht, kus mitmekeelne
mudel kaotab kohandatud mudelile (pakk 12: EstLLM-8B keskmine 69,5,
EuroLLM-9B 61,1). Ilma mõõtmiseta on see oletus.

Mõõtmine on tekitatav: kaalud on HF-il, 9B mahub ühele 24 GB GPU-le
BF16 kujul umbes 18,3 GB (hinnang, mitte kaardi arv), EstLLM 8 testi
protokoll on pakkides 37/59 valmis. Takistus on litsents SFT-l ja GPU
masin, mitte juurdepääs. Base'i mõõtmine on Apache 2.0 all puhas juba
täna. Järjekorda teema 198.

## 5. Uudiste kontroll 15.12

**Fakt:** Detsembri tracker (üks meetod, 15.12 uuendatud) nimetab
15.12 release'ina PixVerse V7, Fugu Max v2 ja Eleven Dubbing v2.5;
kaks viimast on juba järjekorras (teemad 195 ja 170), PixVerse V7 ei
ole atlases — järjekorda teema 197. Sage-Decision-1.5 viis mudelit
(15.12 08:53 UTC, Apache 2.0, Qwen3.8/3.5 baasid) on pakis 54 juba
kaardistatud.

## Allikad

- EuroLLM1.5-9B-SFT kaart (algallikas): https://huggingface.co/utter-project/EuroLLM1.5-9B-SFT
- HF API lugemine 15.12.2026: `https://huggingface.co/api/models/utter-project/EuroLLM1.5-9B-SFT` ja `.../EuroLLM1.5-9B-Base` (litsents, keeled, allalaadimised, gated)
- Nands ülevaade kaartidest ja commit-ajaloost: https://www.nands.ai/a/eurollm-says-its-new-9b-model-beats-its-22b-on-maths-and-code
- TartuNLP EstLLM kaart eesti ankruarvudega: https://huggingface.co/tartuNLP/Llama-3.1-EstLLM-70B-0826
- Detsembri tracker uudiste kontrolliks: https://www.nocode.mba/ai-release-tracker/2026/12
