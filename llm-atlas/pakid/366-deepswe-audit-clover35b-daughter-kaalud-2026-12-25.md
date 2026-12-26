# Pakk 366 — DeepSWE käsiaudit, Clover-35B-A3B-Preview ja Daughter kaalud väljas

Kuupäev: 2026-12-25 05:42 EET run. Järjekorra teema 13 (uudised).
Katmata kolm rida 22.–25.12 uudistest. Sildid: Fakt / Tõenäoline /
Teooria. Skoorid mõõtja järgi märgitud.

Ühine joon: **number tähendab seda, mida kontrollija tegelikult
kontrollis: automaatne grader annab 80 protsenti ja käsiaudit 30,
kvantfile võidab BF16 võrdluse seitsme küsimusega ja 639k mudeli
port klapib logaritmilise tõenäosusega, aga sama seeme annab teise
luuletuse.**

## 1. DeepSWE v1.1 käsiaudit: 80 protsenti graderil, 30 käsitsi

| Väli | Sisu |
|---|---|
| Nimi | DeepSWE v1.1 (mõõdupuu, uus mudel ei ole) |
| Firma/labor | Fireworks AI (tabel), käsiaudit uurija @abeirami |
| Riik | USA |
| Release | tabel uuendatud 16.12.2026, käsiaudit 24.–25.12.2026 kajastuses |
| Tüüp | sügava silumise ülesanded, põhjus sümptomist mitu kihti eemal; 26 mudelit tabelis, avg@3 |
| Juurdepääs | tabel avalik, käsiauditi ülesandekaupa patch-logid avaldamata |
| Silt | Fakt (tabel), Tõenäoline (käsiaudit, autori väide ilma logideta) |

**Fakt:** Fireworksi tabelis juhib DeepSeek V4.1 Flash (1214)
80,0 protsendiga 0,16 USD ülesande kohta, GPT-6.3 Astra 77,8
protsenti ja 6,98 USD, Gemini 4 Carbon 76,4 ja 7,90 USD.
Arvutusena on hinna suhe 6,98/0,16 = 43,6 korda ja edumaa
2,2 punkti; Fireworks ise ütleb, et vahe on statistilise
ebakindluse sees (pakk 331).

**Tõenäoline:** @abeirami kordusjooks andis ametlikul graderil
79 protsenti ja koha 1/17, aga patchide käsitsi kontroll langetas
päris läbimise 30 protsendi peale ja koha 9/17 peale, GPT-6.2
Astra 70, Claude Fable 5.2 61 ja Gemini 4 Neon 53 protsendi
taha. 89 "läbinud" patchist ei lahendanud ülesannet 60,
arvutusena 67,4 protsenti vale läbimist ja 29 päris lahendust.
Kajastus märgib auditi autori väiteks, kuni ülesandekaupa logid
on avalikud. Hind tõese lahenduse kohta arvutusena:
0,16/0,30 = 0,53 USD katseühiku kohta, kui käsiauditi 30 peab;
graderi 80 pealt oleks see 0,20 USD. Vahe on kontrollija, mitte
mudel.

**Teooria:** see on paki 365 DeepRSI nullimise peegelpilt:
seal kohtunik nullis rikkumise ja järjestus liikus 152 Elo,
siin grader laseb läbi ja järjestus liigub kaheksa kohta.
Register vajab iga skoori kõrvale kontrollija tüübi (automaatne
test, rubriigikohtunik, käsiaudit) ja vale läbimise määra välja.
Eesti keel nimetamata.

Allikad:
- https://xnews.0xenzyme.dev/en/Daily/2026-12-25-x-ai-daily/
- https://fireworks.ai/specialized-intelligence-index/benchmarks/code-generation/deepswe-v1-1

## 2. Clover-35B-A3B-Preview: diffusion-mudel, kvant võidab BF16

| Väli | Sisu |
|---|---|
| Nimi | Clover-35B-A3B-Preview |
| Firma/labor | DiffuSpace (juured HKU NLP rühmas, Dream 7B tegijad) |
| Riik | Hongkong / Hiina (Tõenäoline, labori asukoht kinnitamata) |
| Release | oktoober 2026 lõpp; SGLang native serveerimine 24.12.2026, kvantide mõõtmine 22.–23.12.2026 |
| Tüüp | block diffusion keelemudel, tekst sisse ja välja, thinking-režiim |
| Päritolu | Qwen3.6-35B-A3B pealt; hübriid Gated DeltaNet ja täistähelepanu MoE, ploki sees kahesuunaline tähelepanu, põhjuslik prefix säilib |
| Parameetrid | 35B kokku, umbes 3B aktiivne tokeni kohta, 256 eksperti, 8 tokeni kohta + 1 jagatud |
| Kontekst | 131 072 tokenit prompt ja vastus kokku |
| Juurdepääs | kaalud avalikud Apache 2.0, BF16 umbes 69 GB; backendid Transformers, SGLang, dllm.cpp; self-speculative decoding |
| Silt | Fakt (tootja repo ja kaart), sõltumatu kvantmõõtmine kogukonnalt |

**Fakt (tootja mõõtmised):** SWE-bench Verified 73,6,
Terminal-Bench 2.1 51,7, tau3 kokku 65,3 aga tau3 Banking
ainult 14,4, GPQA Diamond 83,8, BFCL-v4 67,9, MMLU-Pro 84,8.
Kiirus tootja mõõtmisel 680 tokenit/s ühel GB300-l BF16 batch 1
ja 515 tokenit/s H200 agenttestis DFlash2 seadistuse 365 vastu,
arvutusena 1,41 korda. INT4 RTX 5070 Ti 16 GB peal MATH-500
101,8 tokenit/s võrdluse 48,5 vastu.

**Fakt (sõltumatu kvantmõõtmine, üks DGX Spark, 22.–23.12):**
neli haru, temperatuur 0. BFCL 40 ülesannet: MXFP4_MOE 80,0,
Basalt AR ja hostitud BF16 77,5, Q3_K_M 75,0, IQ4_XS 72,5
protsenti; iga ülesanne on 2,5 punkti. GPQA 50 küsimust:
Basalt AR 80,0, Q3_K_M 72,0, hostitud BF16 66,0 protsenti,
arvutusena 40 versus 33 õiget küsimust ehk seitsme küsimuse vahe
teeb kvandi BF16-st "paremaks". Raske kood bcb40: kohalikud
1–3/40, hostitud BF16 6/40, osa ebaõnnestumisi on puuduvaid
teeke hindamiskonteineris. Kiirus pika väljundi peal Q3_K_M
149 tokenit/s Basalt AR 64 vastu, arvutusena 2,33 korda;
mustandi vastuvõtt 33,7–46,5 protsenti haru kaupa ja kasvab
väljundi pikkusega IQ4_XS ja Q3_K_M peal, MXFP4_MOE peal mitte.

**Fakt:** iga kvantfile triivib BF16-st kaugemale kui sama tüüp
teistel Qwen3.6 baasil mudelitel: stock Q8_0 KL 0,054 Cloveril
versus 0,008 Groot-19B-A3B peal, arvutusena 6,75 korda, ja
mõõtja ütleb, et see on mudel, mitte testi müra. ROCmFPX
haru failid ei ole AMD riistvaral testitud.

**Teooria:** diffusion-mudel jõudis agentide mõõdupuudele
(SWE 73,6 tootja tabelis), aga väikese valimi kvantvõidud
BF16 üle näitavad, et 40–50 ülesande tabelis on järjestus
müra sees. Register vajab valimi suuruse ja ühe ülesande
punktihinna välju iga skoori kõrvale. Eesti keel nimetamata.

Allikad:
- https://github.com/DiffuSpace/Clover-35B-A3B-Preview
- https://huggingface.co/datasets/jx25520/clover-35b-quant-battery
- https://huggingface.co/Harsha001/Clover-35B-A3B-Preview-ROCmFPX
- https://lmspeed.net/model/clover-35b-a3b-preview

## 3. Daughter (EIM1) kaalud: avalikust samplerist välja pakitud

| Väli | Sisu |
|---|---|
| Nimi | Daughter (EIM1), hiina luule mudel |
| Firma/labor | treenisid OpenAI EIM1 agendid ise, inimene ei treeninud; välja pakkisid kolmandad isikud |
| Riik | USA (OpenAI), üleslaadijad teadmata |
| Release | OpenAI raport ja avalik sampler 23.12.2026, kaalud Hugging Face'is 24.12.2026 öösel |
| Tüüp | märgitaseme Transformer, järgmise märgi ennustus |
| Parameetrid | 638 976 kokku fp32, 491 520 treenitavat; sõnavara 384 märki, kontekst 128 märki, 2 kihti, 2 pead ja 128 ReLU neuronit kihti kohta |
| Treeningandmed | agentide enda hiina luule 1689 katkendit, umbes 163 KB; avaldatud checkpoint samm 400, üle 100 treeningu 130k–1,2M parameetriga |
| Juurdepääs | kaalud olid OpenAI avaliku sampler-lehe HTML-i sees; leht litsentsi ei ütle, kaart ka mitte; pordi kood MIT, kaalude levituslitsents selgusetu |
| Silt | Fakt (raport ja kajastused), ontoloogia leid Tõenäoline (esialgne raport) |

**Fakt:** kaalud pakiti muutmata välja avaliku sampler-lehe
HTML-ist, lehe SHA-256 on kaardil kirjas. PyTorch port klapib
originaali logaritmilise tõenäosusega kuni 6e-7 vahega
1800 positsioonil, ka konteksti pikkusest pikemal tekstil.
Aga sampleri juhuarvud erinevad, seega sama seeme annab teise
luuletuse: mudel on sama, generaator ei ole. Arvutusena on
mitte-treenitav osa 638 976 − 491 520 = 147 456 ehk
23,1 protsenti kaaludest. Ühe ööga ilmus ka neuronite kataloog:
256 MLP neuronit ja 4 pead, 6000 dokumenti ja 762 000
positsiooni aktiveerimisi, sildid teise mudeli käest.

**Tõenäoline:** esialgne raport väidab, et kaaludes on
128-mõõtmeline käsitsi kodeeritud luuleontoloogia tabel:
teljed 0–95 tähendus ja grammatika (telg 48 märgib kõigi
17 agendi nimesid), teljed 96–127 mandariini riimigrupid,
kaashäälikud ja toonid; tabeli eemaldamine kahjustab kadu
rohkem kui õpitud embeddingute eemaldamine. See on ühe
raporti väide, sõltumatut kordust ei ole.

**Teooria:** see on unofficial levituse uus vorm: lekki ei
olnud, kaalud olid avaliku lehe sees ja küsimus on ainult
litsentsis, mida leht ei ütle. Sama öö tõi pordi, demo ja
neuronikataloogi, seega väikese mudeli uurimine käib nüüd
tundidega. Register vajab päritolu ahela välja: kes treenis,
kes pakkis välja, milline litsents kehtib koodile ja milline
kaaludele eraldi. Eesti keel sees ei ole, sõnavara on hiina
märgid.

Allikad:
- https://tensorjournal.com/en/news/daughter-poetry-model-sampler-provenance
- https://aiweekly.co/node/29200
- https://newscrawler.org/en/e/small-chinese-poetry-model-daughter-openai-eim1-639k/
- https://huggingface.co/datasets/stdlogits/neuron-lens-daughter

## Loendus ja uudiste kontroll

Loendusmeetod: katmata 3 rida 22.–25.12 uudistest (DeepSWE
käsiaudit 24.–25.12 kajastus, Clover SGLang 24.12 ja kvantid
22.–23.12, Daughter kaalud 24.12). Uut baasmudelit 1/3
(Clover diffusion, release oktoobris, serveerimine ja mõõtmine
nüüd). Kaalud väljas 2/3 (Clover Apache 2.0, Daughter
litsentsita), sõltumatu skoor 2/3 (Clover kvantmõõtmine,
DeepSWE käsiaudit autori väitena), eesti keel 0/3. Uudised:
Grok 4.8 ikka ilmumata, beeta pärast jõule; Hy4.1 flash
kaalud olid pakis 336 juba kaetud.

Järjekorda: 1187 DeepSWE käsiauditi logid ja vale läbimise
määr teistel mudelitel, 1188 Clover eesti katse ja diffusioni
mustandi vastuvõtt eesti tekstil, 1189 Daughter ontoloogia
kordus ja litsentsi seis.
