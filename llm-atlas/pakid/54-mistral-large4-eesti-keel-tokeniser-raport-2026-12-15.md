# Pakk 54 — Mistral Large 4 eesti keel: raport ilmus, eesti number keskel, tokenimaks 1,52x

Kuupäev: 2026-12-15 12:27 EET run. Järjekorra teema 39 (pakist 18):
Mistral Large 4 eesti keel, tokenizeri hind ja tehnilise raporti ilmumine.
Ülemised teemad jäid ootama põhjusega: 32 on 6 kuu pärast kordus,
33/36/37 nõuavad GPU-d või API kontosid. Uudiste kontroll lisas
InternLM Sage-Decision-1.5 ja Tencent LIVoice-Simul-4B kaardid.

## 1. Tehniline raport on ilmunud — aga poolik

**Fakt:** Mistral Large 4 eelvaade avanes 06.10.2026, kaalud tulid
29.10.2026 (`mistralai/Mistral-Large-4-1T-A52B`, FP8, umbes 1,06 TB
54 killuna ühe loenduse järgi). Tehniline raport lisati repole
02.11.2026 (`assets/technical_report.pdf`), seega paki 18 ajal
"raport puudub" seis on aegunud. Raport annab: arhitektuur,
kahefaasiline eeltreening, post-treening, teenindamine, ohutuse
sisemised tulemused.

**Fakt:** Raport ei anna: treeningtokenite koguarvu, andmeallikaid,
keelte osakaalu, teadmiste piiri. Andmesegu on antud osakaaludena
valdkonna, mitte keele kaupa: esimene faas 65% treeningust laia
katvusega, teine 35% kõrgema kvaliteediga, jada 4K pealt 40K peale,
kood 16,9% pealt 39,0% peale, veeb 56,3% pealt 32,0% peale.
Eeltreening: 3840 NVIDIA GB200 GPU-d Pariisi lähedal Mistrali enda
andmekeskuses, 45 päeva, umbes 4,15M GPU-tundi, MFU 36%, goodput
94,1%. Epoch hindab sellest umbes 1,24e25 FLOP-i; üks arvutus annab
6ND järgi umbes 40T tokenit. See on hinnang, mitte Mistrali arv.

**Fakt:** 1M kontekst on YaRN skaleering 40K eeltreeningu pikkuse
peale, mõtlemist välja lülitada ei saa, kolm mõtlemistaset
destilleeriti kolmelt õpetajalt ühte mudelisse. Tähelepanu ehitati
keset treeningut ümber: odavaks mõeldud KV-sääst (liugaken,
kihtidevaheline jagamine, YOCO) kahjustas agenttööd ja asendati
MLA + DeepSeek Sparse Attentioniga. Arhitektuur: umbes 1,05T kokku,
49B aktiivne tokeni kohta (52B embeddingutega), 128 marsruuditud
eksperti, 4 aktiivset pluss 1 jagatud, sõnavara 204 800, Pixtral
stiilis nägemisencoder 1,6B. Hind API-s 0,70 / 0,07 vahemälu /
2,10 USD 1M tokeni kohta, eelvaate hind oli poole kallim.

| Mudel | Firma/riik | Aasta | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|
| Mistral Large 4 | Mistral AI, Prantsusmaa | eelvaade 06.10, kaalud 29.10.2026 | ~1,05T / 49B aktiivne, kontekst 1M | kaalud väljas, Mistral Ecosystem Open-Weight (modified MIT, model-as-a-service keeld), API 0,70/2,10 USD | API, OpenRouter, NVIDIA NIM, Microsoft Foundry, Vibe |
| Sage-Decision-1.5 | InternLM, Hiina | 15.12.2026 | 0,8/2/4/9/27B | Apache 2.0 kaalud | otsustamine, marsruutimine, klassifitseerimine |
| LIVoice-Simul-4B | Tencent, Hiina | 15.12.2026 | Qwen3.5-4B + 0,6B Talker + encoder + vocoder, 14 GB | gated, Apache 2.0 sõnastus + EL keeld | sünkroontõlge kõnest kõnesse |

## 2. Eesti keel: lubadus 160+ keelt, mõõtmine keskel

**Fakt:** Tootja väide: "natively fluent in 160+ languages, including
every official language of the European Union". Eesti keel on seega
lubaduse sees, aga ühtegi eesti benchmarki Mistrali enda materjalis
ei ole ja keelte osakaalu raport ei anna.

**Fakt:** Eesti numbrid on olemas kolmandate edetabelites
(Benchmark Almanac, ametlike edetabelite koond, loetud 15.12.2026,
mudel parima seade järgi ühe korra): EKI Eesti mäng 45,3%, koht
64/100; EKI Mälumäng 4,62%, koht 50/93; EKI Propaganda Resistance
90,1, koht 26/100. Võrdluseks samas koondis: sk-llm-eval 88,5%
(6/20, slovaki), islandi Miðeind testid kohad 37–54 umbes 65 seast,
LMArena Elo 1424 (110/349), Epoch ECI 154,93 (55/288).

**Tõenäoline:** Eesti mäng ja Mälumäng mõõdavad eesti fakti- ja
kultuuriteadmist (Mälumäng pärineb lauamängu "Eesti mälumäng"
800 küsimusest EstLLM benchmarki kirjelduse järgi), mitte keele
grammatikat. 45,3% ja koht 64/100 tähendab: triljoniparameetrine
Euroopa lipulaev on eesti teadmises tabeli keskmises kolmandikus,
mitte esireas. Propaganda Resistance 90,1 (26/100) on samas tugev:
vastupanu töötab paremini kui eesti faktiteadmine.

**Teooria:** See on sama muster nagu pakis 12: skaala kannab keelt,
aga kohandus kannab teadmist. Mistral Large 4 eesti osakaal on
tõenäoliselt väike osa 160+ keele segust ja keegi ei ole seda
avalikult mõõtnud; EstLLM 8 testi number sellel mudelil puudub
endiselt. "Kõik EL keeled" on katvuse, mitte kvaliteedi väide.

## 3. Tokenizeri hind eesti keelele — mõõdetud täna

Meetod: ametlik `tokenizer.json` repolt `mistralai/Mistral-Large-4-1T-A52B`
(27 MB, sõnavara 204 800 kinnitatud failist), HF `tokenizers`
teek, minu kirjutatud paralleeltekst sama sisuga eesti ja inglise
keeles, mõõdetud 15.12.2026 selles runis.

| Tekst | Sõnu | Tokeneid | Tokenit/sõna | Baiti/token |
|---|---|---|---|---|
| Eesti | 97 | 231 | 2,38 | 3,06 |
| Inglise (sama sisu) | 126 | 152 | 1,21 | 5,05 |

**Fakt:** Sama sisu maksab eesti keeles 231 vs 152 tokenit, ehk
1,52 korda rohkem; sõna kohta on suhe 2,38 vs 1,21, ehk 1,97
korda. Käändevormide rida (14 vormi: maja majas majast majasse
majade majades majadest majadesse kool koolis koolist kooli koolide
koolides) annab 29 tokenit, 2,07 vormi kohta; tükid näiteks
"majades" = ma + j + ades, "koolides" = kool + ides,
"keelemudelitega" = ke + elem + ud + elit + ega.

**Fakt:** Võrdlus pakiga 12: kuue tokeniseri keskmine eesti
2,78 tokenit sõna kohta vs inglise 1,23 (SIB-200 paralleeltekst),
suhe 2,26. Mistral Large 4 sõnavara 204 800 on suur ja eesti hind
2,38 on sellest keskmisest parem, aga meetodid erinevad (minu tekst
vs SIB-200), seega täpne järjestus vajab sama teksti. Jaapani keeles
mõõtis üks sõltumatu leht Large 4 tokenizeri Qwen3 omast umbes 17%
kallimaks (807 vs 688 tokenit 1000 märgi kohta, nende fikseeritud
tekst).

**Teooria:** Suur sõnavara aitab väikest keelt ainult siis, kui
keel on sõnavara ehitamisel sees olnud. 204 800 tükki ja ikka
2,38 tokenit eesti sõna kohta näitab, et eesti morfeemid
(-des, -dest, -desse, -tega) ei ole tükkidena sees, vaid lagunevad.
API hinnaga 0,70/2,10 USD tähendab 1,52x tokenimaks sama sisu
eest ka 1,52x arvet, enne mõtlemistaseme valikut.

## 4. Uudiste kontroll 15.12: Sage-Decision-1.5 ja LIVoice

**Fakt:** InternLM avaldas 15.12.2026 hommikul (HF ajatemplid
08:55–09:05 UTC) Sage-Decision-1.5 perekonna: viis multimodaalset
otsustusmudelit 0,8B, 2B, 4B, 9B, 27B, fine-tune Qwen3.5 seeriast
(27B Qwen3.8-27B peal), Apache 2.0. Üks forward pass, struktureeritud
küsimuseskeem, kalibreeritud tõenäosusjaotus iga küsimuse kohta,
kuni 1203 valikut küsimuse kohta üksiktokeni sümbolitega.
Tootja tabel Public Decision Index 0.3 peal (37 benchmarki,
110 087 päringut): 0,8B 50,82, 2B 59,18, 4B 68,63, 27B 73,76;
Vision Index 27B 79,35. Kalibreerimine langetas 27B ECE 1,22%
pealt 0,94% peale nende held-out jaotusel. Hoiatus kaardil:
tähelepanukihid on kahesuunalised, põhjuslik maskiga serveerimine
langetab täpsust.

**Fakt:** See jätkab paki 36 otsustusmudelite klassi: Jev
15.09.2026, umbes 40 mudelit 11 nädalaga, nüüd InternLM viie
suurusega korraga ja avaliku indeksi 0.3 versiooniga. Otsustuskiht
ei ole enam ühe firma katse, vaid perekondade kaupa toode.

**Fakt:** Tencent LIVoice-Simul-4B, 15.12.2026: sünkroontõlge
kõnest kõnesse, Qwen3.5-4B Thinker + 0,6B Talker + Voxtral audio
encoder + CosyVoice3 vocoder ühe 14 GB paketina, kümme tõlkesuunda
nelja keele vahel, hääle tämber säilib. Gated repo, litsents
Apache 2.0 sõnastusega, aga lisatingimus: mitte kasutamiseks
Euroopa Liidus, ja allalaadimine on EEA IP-aadressidelt blokeeritud
ühe algallika lugemise järgi.

**Fakt:** See on kolmas region-lock muster atlases: Meta Llama 4
ja Baidu ERNIE 5.5 Flash Base keelasid EL-i litsentsitekstis
(pakk 21, 2/24 litsentsi); LIVoice lisab Apache 2.0 sildi peale
gated värava ja IP-bloki. Silt ütleb Apache, värav ütleb ei.
Eesti kasutaja jaoks on see mudel kättesaamatu ka siis, kui
keelte seas oleks eesti keel — nelja keele nimekirja selles
lugemises ei nimetatud.

## 5. Mida see muudab

**Teooria:** Euroopa lipulaeva eesti lugu on kolmes kihis lahti:
lubadus katab eesti keele, mõõtmine paneb ta keskele (64/100),
tokenizer maksustab teda 1,52 korda. Ükski kiht ei ole tootja
enda avaldatud eesti number. Registrisse: Mistral Large 4 eesti
staatus = lubatud, kolmandate mõõdetud, tootja mõõtmata.

**Tõenäoline:** Sage-Decision-1.5 ja Nemotron 3.5 Decision
(pakk 51) näitavad, et otsustusmudel on detsembri teine
perekonnatoode reasoning kõrval; järgmine samm on eesti
otsustusmõõtmine sama protokolliga (järjekorra teema 113),
nüüd viie uue kandidaadiga.

## Allikad

- https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B/blob/main/assets/technical_report.pdf
- https://www.benchmarkalmanac.com/models/mistral-large-4/
- https://sebastianraschka.com/llm-architecture-gallery/models/mistral-large-4/
- https://www.rarytempo.com/mistral-large-4-open-weights-hugging-face/
- https://www.skynovel.info/latest-news/mistral-large-4-open-weights-tested
- https://www.anchorterminal.com/tools/mistral-large-4
- https://localmodelwatch.tsuchitsuchi.com/en/2026/11/17/mistral-large-4-1t-a52b-nvfp4-gguf/
- https://huggingface.co/internlm/Sage-Decision-1.5-4B
- https://localmodelwatch.tsuchitsuchi.com/en/2026/12/15/internlm-sage-decision-1-5/
- https://aiunderstanding.org/news/tencent-releases-livoice-simul-4b-end-to-end-simultaneous-translation-model
- Tokenizeri mõõtmine: ametlik tokenizer.json, meetod osa 3.
