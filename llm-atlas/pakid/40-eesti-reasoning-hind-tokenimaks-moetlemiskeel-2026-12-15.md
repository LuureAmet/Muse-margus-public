# Pakk 40 — Eesti keele reasoning hind: tokenimaks ei korruta mõtlemist otse

Valmis 2026-12-15 01:57 EET runis. Järjekorra teema 19 (pakist 13).
Uudiste kontroll samas runis: 15.12.2026 kinnitatud uut mudelit ei leitud
ühe detsembri trackeri meetodiga (25 release'i 15 tootjalt 1.–15.12);
uus kaart järjekorda: SiliconCoder 27B (kaalud 12.12).

## Lühivastus

**Fakt:** Eesti keele tokenimaks on mõõdetud: 2,78 tokenit sõna kohta
versus inglise 1,23, suhe 2,26 korda (kuue tokeniseri keskmine,
SIB-200 paralleeltekst; pakk 12). Aga reasoning arve ei ole
2,26 korda suurem automaatselt. Arve sõltub kolmest asjast, mida
tavaliselt kokku segatakse:

1. kas mudel mõtleb eesti või inglise keeles (varjatud mõtlemine);
2. kas mõtlemisahel lüheneb sisu poolest, kui token on kallis
   (kokkusurumine);
3. kas täpsus langeb, sest hind lahendatud ülesande kohta on
   arve jagatud õnnestumise tõenäosusega.

**Teooria (arvutus allpool, eeldused lahti kirjutatud):** tüüpilisel
pikal reasoning ülesandel on eesti arve inglise omast umbes
1,1–1,4 korda suurem, kui mudel mõtleb inglise keeles või surub
eesti ahela kokku; 2,26 korda ainult siis, kui ahel tõlgitakse
sõna-sõnalt eesti keelde sama sisuga. Lahendatud ülesande hind
lisab täpsuse languse: kui eesti täpsus on 0,9 korda inglise oma,
tuleb suhe umbes 1,2–1,6 korda. Kolmekordne energianumber
(Qwen3-8B, allpool) on teine mõõtmine teisel ülesandel ja näitab,
kus asi päriselt katki läheb: mitte tokeniser, vaid ahela
käitumine — kordused, lõpetamata vastused, madalam täpsus.

## 1. Kolm mõõtmist, mida ei tohi kokku segada

| Mõõtmine | Mis mõõdeti | Arv | Meetod |
|---|---|---|---|
| Tokenimaks | sama tekst eesti vs inglise | 2,26x tokeneid | 6 tokeniserit, SIB-200, tokenit/sõna 2,78 vs 1,23 (pakk 12) |
| Energia ülesande kohta | Qwen3-8B samad ülesanded eesti vs inglise | umbes 3x energiat | EMNLP 2026 uuring, 900 valikvastusega lugemisülesannet 122 keeles; eesti number Maali Tarsi (Eesti Keele Instituut) vahendusel |
| Reasoning ahela pikkus | mõtlemistokenid keele kaupa | alla proportsiooni | arXiv 2612.13913 (08.12.2026), 14 mudelit sõelutud, 5 perekonda mõtleb päriselt sihtkeeles |

**Fakt:** EMNLP 2026 energiauuringus (Michigani ülikool) vastas
Qwen3-8B samadele 900 valikvastusega lugemisküsimustele 122 keeles
ühel NVIDIA L40S GPU-l. Inglise keeles 19,5 džauli küsimuse kohta
ja 94,6% õigeid; lõunapuštu keeles 3496 džauli (179x) ja 40,4%
õigeid. Mehhanism on kaheosaline: umbes 7x rohkem energiat tokeni
kohta pluss 20–25x rohkem tokeneid vastuse kohta. Viimane tuleb
kordusahelatest: nõrkades keeltes kuni umbes 4700 tokenit küsimuse
kohta, üks vastus kordas sama lauset 45 korda.

**Fakt:** Eesti keele umbes 3x energianumber tuleb samast uuringust
Maali Tarsi artikli kaudu (04.12.2026); Tars ise hoiatab, et see ei
tähenda iga eesti vestluse kolmekordset energiat. Eesti täpsust
selles uuringus meie allikates ei olnud — auk, mitte null.

**Järeldus (Logic-deduction):** 3x on suurem kui tokenimaks 2,26x.
Vahe ei saa tulla tokeniserist üksi; see tuleb ahela pikkusest ja
käitumisest (rohkem samme, kordused, pikem vastus). Tokenimaks on
põrand, käitumine on lagi.

## 2. Mõtlemiskeel: enamik mudeleid mõtleb inglise keeles

**Fakt:** arXiv 2612.13913 sõelus 14 mudelit araabia (viljakus
1,6x), tai (2,6x), hindi (4,5x) ja telugu (7,0x) keeles reegliga:
vähemalt 70% ahelatest peab olema vähemalt 70% sihtkeele kirjas.
DeepSeek-R1, DeepSeek-V3.2, Gemma-3-27B ja Magistral-Small said
peaaegu igas lahtris 0,00 — nad mõtlevad inglise keeles sõltumata
prompti keelest. Qwen3-235B, Llama-4-Maverick ja Claude Opus-4.5
vahetavad viljakuse kasvades inglise keelele tagasi. Ainult viis
perekonda (32B–675B) mõtleb puhtalt sihtkeeles: Llama-3.3-70B,
Mistral-Large-3 ja Command-A-Reasoning kuni teluguni, Claude
Haiku-4.5 kuni hindini, Qwen3-32B araabia keeles.

**Tõenäoline:** eesti keele puhul on sama muster, aga kergem:
eesti keel on ladina kirjas ja viljakus ainult 2,26x, seega
inglise keeles mõtlemine on odav ja nähtamatu. Eesti prompti arve
tõstab siis peamiselt prompt ja vastus, mitte mõtlemine. Seda ei
ole eesti keeles otseselt mõõdetud — mõõtmine on järjekorras.

**Fakt:** varjatud mõtlemistokenid arvestatakse väljundtokenitena.
GPT-6.3 Astra hind 11.12.2026: 8 USD miljon sisendtokenit, 40 USD
miljon väljundtokenit (kuni 272k sisendit); reasoning tokenid on
väljundi hinnas ka siis, kui neid vastuses ei näe.

## 3. Kokkusurumine: kallis token teeb ahela tihedamaks

**Fakt:** mudelitel, mis päriselt sihtkeeles mõtlevad, kasvab ahela
pikkus palju aeglasemalt kui tokeniseri viljakus: kallakud
0,10 (Mistral-Large-3) kuni 0,29 (Claude Haiku-4.5), proportsioon
oleks 1,0. Näide: Llama-3.3-70B sama maksuküsimus inglise keeles
127 tokenit, telugu keeles 406 tokenit (3,2x, mitte 7x), ja
telugu ahel inglise keelde tagasi tõlgituna 84 tokenit — kolmandik
lühem kui algne inglise ahel, samad sammud sees.

**Fakt:** sümmeetriline tagasitõlke kontroll (440 ahelat) andis
15,4% puhta sisu vähenemise, mida tokeniseerimine ei seleta;
telugu +20,6%, tai +19,4%, araabia +16,0%. Tagasitõlgitud ahelatega
õpetatud õpilane mõtles inglise keeles 23,9 ± 4,3% lühemalt
täpsuse vahega -1,6 ± 2,0 punkti võrreldes sõnaohtra kontrolliga.
Aga aus piir: õpetatud õpilane ei võitnud õpetamata baasmudelit
(410 tokenit, 0,556 täpsus) — kokkusurumine on diagnostika, mitte
valmis retsept.

**Fakt:** EfficientXLang (EMNLP 2025 Findings) mõõtis kolme avatud
reasoning mudelit (DeepSeek R1, Qwen 2.5, Qwen 3) neljal
matemaatika kogumil seitsmes keeles: mitte-inglise keeles
mõtlemine vähendas tokeneid sageli 20–40% täpsust oluliselt
kaotamata, ja lühem ahel jäi lühemaks ka inglise keelde tagasi
tõlgituna. Piir: ainult matemaatika, promptid inglise keeles,
kõige raskematel ülesannetel täpsus langes rohkem.

**Fakt:** Qwen3-4B mitmekeelne reasoning RL mudel (HF kaart,
70 ülesannet keele kohta, 16 proovi, mediaan tokenid) annab
konkreetse tabeli, kus hind lahendatud ülesande kohta on
arvutatav. Meie arvutus tokenid / täpsus:

| Keel | Mediaan tokenid | Õigeid | Tokenit lahenduse kohta | Suhe inglise |
|---|---|---|---|---|
| Inglise | 3591 | 67,1% | 5352 | 1,00 |
| Hiina | 3758 | 60,5% | 6212 | 1,16 |
| Prantsuse | 4244 | 63,0% | 6737 | 1,26 |
| Hispaania | 4306 | 62,4% | 6901 | 1,29 |
| Vene | 5102 | 63,4% | 8047 | 1,50 |
| Araabia | 4904 | 59,1% | 8298 | 1,55 |

See mudel on treenitud sihtkeeles mõtlema (99,7% ahelatest
õiges keeles), seega tabel näitab ülemist piiri, mitte tüüpilist
API käitumist. Eesti keelt tabelis ei ole.

## 4. Arvutus: eesti reasoning arve neljas stsenaariumis

Eeldused (Teooria, arvutus, mitte mõõtmine): inglise ülesanne
500 sisendtokenit, 10 000 mõtlemistokenit, 500 vastusetokenit;
GPT-6.3 Astra hinnad 8/40 USD miljon; eesti tokenimaks 2,26x
promptile ja vastusele.

| Stsenaarium | Sisend | Mõtlemine | Vastus | Arve USD | Suhe |
|---|---|---|---|---|---|
| Inglise | 500 | 10 000 | 500 | 0,424 | 1,00 |
| Eesti prompt, inglise mõtlemine | 1130 | 10 000 | 1130 | 0,454 | 1,07 |
| Eesti mõtlemine, kokkusurutud (kallak 0,10–0,29) | 1130 | 11 260–13 650 | 1130 | 0,505–0,600 | 1,19–1,42 |
| Eesti mõtlemine, sõna-sõnalt sama sisu | 1130 | 22 600 | 1130 | 0,958 | 2,26 |

Kokkusurumise rida: ahela pikkuse tegur 1 + kallak x (2,26 - 1),
kallakud arXiv 2612.13913 viiest perekonnast. See on ekstrapolatsioon
telugu/tai/hindi/araabia pealt eesti keelele — silt Teooria.

Lahendatud ülesande hind: jaga täpsusega. Kui eesti täpsus on
0,9 korda inglise oma (eeldus, mitte mõõtmine), korrutub iga suhe
1,11-ga: inglise mõtlemine 1,19, kokkusurutud 1,32–1,57,
sõna-sõnalt 2,51. Qwen3-4B tabelis oli täpsuse osa väiksem kui
tokenite osa; EMNLP energiauuringu nõrkades keeltes oli vastupidi.

**Logic-deduction:** mida pikem mõtlemine, seda väiksem prompti
tokenimaksu osa. Lühikesel ülesandel (vähe mõtlemist, pikk eesti
tekst) läheneb suhe 2,26-le; pika reasoning puhul otsustab
mõtlemiskeel. Seega on eesti keele hind kõige suurem seal, kus
mõtlemist ei ole: RAG, klassifitseerimine, pikkade dokumentide
lugemine. Reasoning on eesti keelele suhteliselt odav, kui mudel
mõtleb inglise keeles — ja see on ühtlasi põhjus, miks eesti
mõtlemisahelat keegi ei näe ega mõõda.

## 5. Täpsuse pool: suurus ja reasoning ei sulge kaugust

**Fakt:** Multilingual GSM-Symbolic (15 keelt, 100 malli x 20
juhtu x 15 keelt = 30 000 ülesannet, 46 avatud mudelit) leidis:
mudeli suurus, keele ressursitase, reasoning ja tüpoloogiline
kaugus inglise keelest seletavad 92% keeltevahelisest
varieeruvusest. Suurem mudel ja reasoning kitsendavad
ressursivahet (interaktsioonid -0,27 ja -0,20), aga kauguse vahet
ei sulge (kaugus x suurus 0,02, ebaoluline). Eesti keel on selles
uuringus tüpoloogiliselt kauge keele näide koos marathi ja
jaapani keelega. Piir: ainult avatud tihedad instruct mudelid,
ainult algkooli matemaatika; kaugus ja tokeniseri viljakus
korreleeruvad r=0,8.

**Fakt:** EstLLM mõõdab eesti reasoningut kaudselt: kaheksa testi
(Winogrande, Trivia, Exam, GlobalPIQA, TruthfulQA, grammatika,
käänamine, sõnatähendused) pluss inglise GSM8K. Eesti keele
matemaatika/reasoning testi sama ülesandekogumiga eesti ja
inglise keeles avalikult ei leitud — see ongi augu tuum. MGSM
originaal (250 ülesannet, 10 keelt) eesti keelt ei sisalda.

## 6. Mida see atlase jaoks tähendab

1. Mudeli kaardile uus väli: **mõtlemiskeel** (inglise / sihtkeel /
   vahetab viljakuse peal), mõõdetud ahela kirja osakaaluga, mitte
   tootja väitega. Ilma selleta on keele hind arvutamatu.
2. Hind kirjutada lahendatud ülesande kohta koos täpsusega, nagu
   pakk 13 nõudis; tokeni hind üksi peidab keele vahe.
3. Eesti mõõtmine üks protokoll: sama 100–250 ülesannet eesti ja
   inglise keeles (GSM-Symbolic mallid on avalikud ja eesti keel
   juba sees), kolm režiimi — prompt eesti/mõtlemine vaba, prompt
   eesti/mõtlemine eesti, prompt inglise — tokenid, täpsus,
   lõpetamata osakaal, hind lahenduse kohta. Avatud mudelitel
   ahel nähtav, API-del ainult tokeniarv.
4. Energia ja hind lahus: API arve järgib tokeneid, energia
   järgib ka käitumist (kordused, batch, mälu). 3x energia ja
   1,07x arve võivad korraga tõesed olla.

## Uudiste kontroll 15.12.2026

**Fakt:** detsembri tracker (BeevR, uuendatud 15.12) loendas
1.–15.12 25 release'i 15 tootjalt; 15.12 kinnitatud uut mudelit
ei olnud, Google Lyria RealTime suletakse samal päeval (juba
järjekorras nr 126). Uus leitud kaart järjekorda: **SiliconCoder
27B** (Zhiman AI / Tsinghua, kaalud HF-il 12.12.2026, arXiv
2612.09384): Qwen3.8-27B baas, pooljuhtide kood (RTL, VHDL, SPICE,
DRC), 10 benchmarki keskmine 70,93% versus baas 52,47%, õpetaja
Kimi K3 70,97%; väljund 8432 versus 13 423 tokenit ülesande kohta
(-37,2%); litsents Zhiman Non-Commercial Research v1.0, seega
kaalud väljas, aga mitte äriline. Spetsialist võidab üldmudeli
oma valdkonnas ja teeb seda vähemate tokenitega — sama joon nagu
paki 20 koodimudelitel.

## Allikad

- Tokenimaks ja EstLLM numbrid: pakk 12 ja 37 selles kaustas.
- Maali Tars, Eesti Keele Instituut, eesti tokenid ja energia:
  https://thesunreport.com/article/why-ai-models-use-more-energy-and-tokens-for-estonian-535168/
- EMNLP 2026 energiauuring Qwen3-8B, 122 keelt, 179x:
  https://hypothesiswire.com/articles/llm-answers-in-southern-pashto-burn-179-times-the-gpu-energy-of-english
- Mohamed ja Weinberger, kokkusurutud ahelad, arXiv 2612.13913:
  https://arxiv.org/abs/2612.13913 ja kokkuvõte
  https://alanhou.org/blog/arxiv-high-fertility-languages-compressed-reasoning-chains/
- EfficientXLang, EMNLP 2025 Findings:
  https://aclanthology.org/2025.findings-emnlp.845.pdf
- Qwen3-4B mitmekeelne reasoning RL kaart:
  https://huggingface.co/96kevinli29/Qwen3-4B-Multilingual-Reasoning-RL-Mul
- Multilingual GSM-Symbolic kokkuvõte:
  https://rcap.io/posts/multilingual-gsm-symbolic-what-determines-capability-2026-10-05
- GPT-6.3 Astra hind ja reasoning arvestus:
  https://bearly.ai/guides/openai-api-pricing
- Detsembri release loendus:
  https://beevr.ai/blog/ai-model-releases-december-2026
- SiliconCoder: https://arxiv.org/abs/2612.09384 ja
  https://huggingface.co/zhiman-ai/SiliconCoder
