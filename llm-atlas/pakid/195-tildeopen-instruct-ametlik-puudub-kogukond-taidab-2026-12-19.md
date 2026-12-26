# Pakk 195 — TildeOpen instruct: ametlikku ei ole, kogukond täidab augu kolmes keeles

Kuupäev: 2026-12-19 21:27 EET. Järjekorra teema 118 (pakist 37).
Uudiste kontroll: 19.12 lipulaevad (GPT-Live-1.2, Gemini Helium, Muse Glimmer 1.5,
INTELLECT-4, Anthropicu võimekuslagi, Rattle) on pakkides 161–194 kaetud;
katmata uut huvitava omadusega keelemudelit ei ilmunud. Seepärast järjekorra
ülemine teostatav teema: kas TildeOpenil on lõpuks ametlik instruct ja mida
kogukonna martinsu instruct eesti keeles teeb.

## Kaardid

| Väli | TildeOpen-30b / -64k (ametlik) | martinsu TildeOpen-30B-MU-Instruct | Bogula pinktilde32 | mrshu Slovak IT |
|---|---|---|---|---|
| Firma / riik | Tilde, Läti (kontorid Riia, Vilnius, Tallinn) | Martins Udris, üksikisik | Bogula, üksikisik | mrshu, üksikisik |
| Release | base 09.2025; 64k 28.04.2026 | 2025 (kaardi viide) | kuupäev kaardil puudub | kuupäev kaardil puudub |
| Tüüp | base, instructita | instruct, täis SFT | chat/RAG instruct, LoRA ühendatud | instruct, LoRA ühendatud + eraldi adapter |
| Arhitektuur | dense decoder, 30,68B | sama baas, ChatML | 64k baas, ChatML | 64k baas, slovaki vorm |
| Kontekst | 8192, 64k versioon 65 536 (YaRN) | treenitud 4096 | treenitud 32k, baas 64k | baasi 64k |
| Keeled | 34 Euroopa keelt, eesti sees | 25, eesti sees | saksa + inglise fookus | slovaki vaikimisi |
| Juurdepääs / litsents | kaalud avalikud, CC BY 4.0 | kaalud avalikud, CC BY 4.0 | kaalud avalikud, CC BY 4.0 | kaalud ja adapter avalikud |
| Äpid / kasutused | TildeMT tõlkeplatvorm sees | autori läti töö, RAG | RAG, kokkuvõte, Markdown | slovaki assistent |
| Huvitav omadus | võrdne tokenizer, curriculum | süsteemiprompt keel toimib juhtkoodina | aus keeldumine ilma kontekstita | üks keel korraga |
| Staatus | elus; instruct majasiseselt olemas, avalikku ei ole | elus, RAG SFT jätkub autori sõnul | elus | elus |
| Silt | Fakt | Fakt, skoorid autori mõõtmine | Fakt | Fakt |

## Ametlik seis: instruct on olemas, aga mitte avalik

**Fakt:** mõlema ametliku kaardi tekst ütleb sama: base mudel, instructiks
kohandamata ja inimjoonduseta; järgmine versioon pidi olema spetsialiseeritud
tõlkemudel. 64k kaart (28.04.2026) kordab seda sõnaselgelt.

**Fakt:** Tilde töötaja Toms Bergmanis kirjutas 64k teate juurde kaks asja:
majasisesed instruct-versioonid toetavad juba Tilde kohandatud lahendusi ja
avalik TildeOpen-30B-64k-Instruct võib olla plaanis. Teises postituses ütles
ta otse: kogukonna instruct-versiooni plaan lükatakse sageli kõrvale ja
tähtaega lubada ei saa. See on atlases oma staatus: sisemine mudel olemas,
avalik lubadus ilma kuupäevata (võrdle pakk 27 vaikivad laborid).

**Fakt:** see, mis ametlikult välja tuli, on tõlge, mitte üldine instruct:
26.02.2026 läks TildeOpeni peal töötav tõlkeplatvorm 34 keelega käiku,
03.09.2026 ilmus CC0 tõlkeandmestik 1 890 652 paariga. Kas platvormi
tõlke-fine-tune kaalud on avalikud, allikatest ei selgu. Paber (arXiv
2603.08182, LREC 2026) näitab tõlke-instructi ainult katsena: 462M tokenit,
100 sammu, COMET EuroLLM-22B ees samal andmestikul.

**Fakt:** suuruse liin liikus instructist kiiremini. WMT26 mudelikompressiooni
paber (28.–29.10.2026) kirjeldab kuut avalikku mudelit: TildeOpen-15B-64k
(30B-64k kärbitud ja destilleeritud), selle FP8 ja NVFP4 kvandid, 8B õpilane
ja selle kaks kvanti; väikseim 5,7 GB, suurim 30,3 GB. Need on tšehhi-saksa
tõlke SFT-ga, mitte üldinstructid, ja treeniti JUPITERil. Loendusmeetod:
paberi kuus nimetatud mudelit, kõik HF kollektsioonis avalikud.

## Kogukond täitis augu: kolm treeningut, neli artefakti

Loendusmeetod: otsing HF-ist ja veebist nime ja baasi järgi 19.12.2026;
distinct treeningujooksud, kvandid ja adapteri koopiad eraldi ridadena.
Leitud 3 kogukonna instruct-treeningut ja 4 artefakti (mrshu ühendatud
kaalud + eraldi LoRA adapter on üks treening, kaks artefakti), lisaks
mradermacheri GGUF kvant martinsu mudelist. See on alampiir: vaikne
release otsingusse ei jõua.

**Fakt (martinsu):** 1 epohh SFT, ainult vastuse mask, 163M tokenit,
181K näidet, 7514 sammu, LR 2e-5. Andmed: UltraChat 59,7M, EuroBlocks
58,6M, RAGBench 26,4M, läti Wikipedia QA 16,7M, Alpaca 2,5M tokenit.
Keeled: inglise 117,7M (arvutusena 72,2 protsenti), läti 16,7M (10,2),
hiina 10,1M (6,2) ja 15 keelt kokku 4,9M (3,0 protsenti), eesti nende seas.
Eesti osa ülempiir on seega 4,9M tokenit ja võrdse jaotuse korral arvutusena
umbes 0,33M ehk 0,2 protsenti kogu SFT-st; tegelik eesti arv kaardil puudub.

**Fakt (martinsu skoor):** EuroBlocks eval, 150 näidet mudeli kohta,
inglise ja hiina välja jäetud, autori enda smoke test: ROUGE-L 0,258 ja
BERTScore 0,750, Qwen2.5-32B-Instruct 0,185/0,714, Gemma-3-27B-IT
0,150/0,690, EuroLLM-22B-Instruct 0,077/0,694. Autor hoiatab ise: pikkus
sobib referentsiga umbes 1,0x, konkurendid umbes 3,0x, ROUGE-L karistab
pikkust ja statistilist olulisust ei arvutatud. Eesti keele rida tabelis
ei ole: 25 keele keskmine peidab eesti osa.

**Fakt (tokenizeri lõks):** baasil ei ole fast tokenizerit. TGI ja
vaikimisi AutoTokenizer ehitavad selle lennult ja mudel näeb tokeneid,
mida ta treeningus ei näinud; näites tuleb iga sõna vahele token 179 ja
väljund laguneb vaikselt, dekodeerimine näeb ikka mõistlik välja. Õige
tee on vLLM --tokenizer-mode slow või use_fast=False. Sama viga tabas
sõltumatult teist fine-tune tegijat (stefan-it postitus). See on registri
väli: tokenizeri laadimisrežiim, vaikne lagunemine jah/ei.

**Fakt (pinktilde32 ja mrshu):** mõlemad on 64k baasi peal, martinsu on
8k baasi peal ja treenis konteksti 4096 peale, arvutusena pool baasi
aknast. pinktilde32 treenis 32k peale, arvutusena pool 64k aknast, ja
kaart ütleb ausalt: 32k–64k vahemikus kehtib ainult baasi pika konteksti
võime, käitumine võib laguneda. Mõlemad valisid ühe fookuse (saksa RAG,
slovaki assistent), mitte 34 keelt.

## Eesti nurk

**Fakt:** baasi eesti number on tugev: Belebele eesti 82,6 protsenti
(TildeOpen 1.1 30b, 5-shot, tootja tabel), EuroLLM Prev 22b 82,0,
ALIA 40b 73,7, Gemma 2 27b 72,1. Tokenizeri tõhusus eesti keeles 28
protsenti parem kui LLaMA-3-l AI-BOOST projekti teate järgi. Aga instructi
eesti number puudub kõigil kolmel kogukonna mudelil ja ametlikku
instructi, millel mõõta, ei ole.

**Teooria:** auk ei ole võimekuses, vaid jaotuses. Baas on CC BY 4.0 ja
instructi tegi igaüks ise oma keele jaoks; eesti keele jaoks ei teinud
keegi, sest 30B täis-SFT maksab umbes 240 GB VRAM-i martinsu retsepti
järgi ja eesti SFT andmeid on vähe. Odavaim tee on sama, mis mrshu tegi
slovaki keelele: LoRA adapter 64k baasile eesti instruct-andmetega,
adapter eraldi artefaktina. Mõõtmisprotokoll järjekorda: EstLLM 8 testi
martinsu peal eesti süsteemipromptiga, slow tokenizer kontrollitud,
baasi few-shot võrdlusena, Declension eraldi; pinktilde32 kontrollina,
kas saksa/inglise SFT eesti keele baasist halvemaks teeb.

**Teooria:** ametliku instructi puudumine on äri, mitte tehnika: tõlkeplatvorm
ja kohandatud lahendused müüvad, avalik instruct sööks sama tööd. Sama
muster nagu pakis 27: mudel on olemas, uks on kinni. Register vajab
staatusvälja kolmes astmes: avalik kaal, majasisene kasutus, lubadus
kuupäevata. TildeOpen on kõigis kolmes korraga eri kihtides.

## Uudiste kontroll

19.12 uut katmata lipulaeva ei ilmunud; päeva release'id on pakkides
161–194 kaetud. Järjekorda lisatud teemad 663–665.

## Allikad

- TildeAI/TildeOpen-30b kaart: https://huggingface.co/TildeAI/TildeOpen-30b
- TildeAI/TildeOpen-30b-64k kaart: https://huggingface.co/TildeAI/TildeOpen-30b-64k
- martinsu/tildeopen-30b-mu-instruct kaart: https://huggingface.co/martinsu/tildeopen-30b-mu-instruct
- Bogula/pinktilde32 kaart: https://huggingface.co/Bogula/pinktilde32
- mrshu slovaki IT kaart: https://huggingface.co/mrshu/tildeopen-30b-64k-sk-alpaca-slovak-it
- TildeOpen paber: https://arxiv.org/abs/2603.08182
- WMT26 kompressioonipaber: https://www2.statmt.org/wmt26/pdf/2026.wmt-1.137.pdf
- Toms Bergmanise postitus majasisese instructi kohta: https://www.linkedin.com/posts/toms-bergmanis_tilde-machine-translation-activity-7455199203770826753-AoQA
- Aasta kokkuvõte kuupäevadega: https://www.nands.ai/a/tilde-releases-tildeopen-an-open-model-for-34-european-languages
- AI-BOOST projekti teade: https://aiboost-project.eu/tilde-has-successfully-trained-tildeopen/
