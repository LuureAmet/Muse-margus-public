# Pakk 304 — HF Local LLM Leaderboard, Loyal Puli 30B ternaar ja NeuTTS Mini 1

Kuupäev: 2026-12-23 07:12 EET. Järjekorra ülemine teema 13
(uudiste kontroll). Kolm 22.12 katmata asja: Hugging Face'i
kohalike kvantfailide edetabel, Muse Glimmer 1.5 ternaarne
versioon 6,9 GB-s ja 81 MB kõnemudel telefonile. Ühine joon:
kõigi kolme pealkirjanumber kehtib ainult koos sellega, mis
sellest välja jäi. Grok 4.8 ikka ilmumata, nädal 21.–27.12
käib, 3,6T treening lubatud 24.12.

## 1. Local LLM Leaderboard: hinnatakse faili, mitte mudelit

| Väli | Väärtus |
| --- | --- |
| Asi | Local LLM Leaderboard v0.1 preview |
| Firma / riik | Hugging Face OpenEvals / USA |
| Release | 22.12.2026 |
| Ühik | üks kvantfail + mootor + riistvara, mitte mudeliperekond |
| Indeks | 50% DeepSWE (113 ülesannet) + 50% Terminal-Bench 2.1 (88/89) |
| Juurdepääs | avalik Space, skoorid ja hindamiskood avalikud, üksikasjalikud logid privaatsed |
| Keeled | testid inglise keeles; eesti keel nimetamata |

**Fakt.** OpenEvals teatas 22.12 kohalike mudelite
edetabelist: indeks on kahe koodiagendi testi keskmine,
DeepSWE 113 ülesannet ja Terminal-Bench 2.1 88 ülesannet,
üks katse ülesande kohta, üks harness, kontekst 262 144
tokenit, jooks NVIDIA H200 või RTX PRO 6000 peal HF Jobsi
kaudu. Tootja ütleb kuluks 12 000 GPU-tundi. Ridade arv
lahkneb lugemise järgi: 58 rida indeksfailis 22.12 ühel
lugemisel, 60 rida teisel; kohalikke faile loendab üks
analüüs 53. Arvutusena 12 000 / 60 = 200 GPU-tundi rea
kohta — edetabeli hind on omaette registerarv.

**Fakt.** Tabeli tipp ei ole kohalik fail: esimene rida on
DeepSeek-V4.1-Flash FP8 API viiterida skooriga 83,4.
Parim kohalik fail on sama mudeli UD-Q2_K_XL 82,65, aga
fail on 334,79 GB ja miinimum-VRAM 201,3 GB. Muse
Glimmer 1.5 Q8_0 sai 77,1 (vahemik 71,0–82,6), NVFP4
70,25 (63,7–76,4) 20,0 GB VRAM-iga, 3-bitine 11,3 GB
fail 69,0 15,6 GB VRAM-iga ja 2-bitine 8,6 GB fail 61,2.
Parim Qwen4 rida on 62,5, aga veavahemikud kattuvad ja iga
ülesannet prooviti üks kord. 53 kohalikust failist ainult
6 on Pareto-piiril: ükski teine fail ei saa sama või
väiksema graafikamäluga kõrgemat skoori. Kõik kuus on kahe
mudeli kvandid (Glimmer 1.5 neli, DeepSeek V4.1 Flash
kaks). NemoChonk-Nano on 11. skooriga 66,0.

**Fakt.** Leht ise hoiatab: v0.1 preview, kaalud,
benchmarkid ja katsete arv võivad enne v1.0 muutuda.
Osa ridu on esialgsed ja kasutavad vanemaid DeepSWE
skoore. Skoorid ja hindamiskood on avalikud, üksikasjalikud
logid privaatsed, et testandmed treeningusse ei jõuaks.
Plaanitakse Terminal-Bench 4.1 lisamist, rohkem katseid
ülesande kohta ja oma kvantide esitamist.

**Teooria.** See on registri ühikumuutus: hinnatav asi ei
ole enam mudel, vaid fail. Sama Glimmer 1.5 esineb tabelis
vähemalt nelja reana ja skoor liigub 61,2 pealt 77,1 peale
ainult bitiarvu järgi — arvutusena 15,9 punkti sama kaalu
erineva pakendi vahel. Kes võrdleb mudeleid nime järgi,
võrdleb tegelikult pakendajaid (Unsloth, Magnitude,
NVIDIA, kogukond). Register vajab iga skoori kõrvale
faili, mootori, riistvara ja katsete arvu välju. Eesti
keel: indeks mõõdab ainult inglise koodiagenti; eesti
number 0/60 rea kohta.

## 2. Loyal Puli 30B: 6,9 GB ja 99 protsenti, mis ei klapi

| Väli | Väärtus |
| --- | --- |
| Mudel | Loyal Puli 30B (27,85B kaardil) |
| Firma / riik | Loyal AI / riik nimetamata |
| Release | 22.12.2026, esimene checkpoint, treening käib |
| Baas | Meta Muse Glimmer 1.5 30B (Apache 2.0) |
| Arhitektuur | ternaar -1/0/+1 umbes 25B projektsioonikaalul, ülejäänu 8/4/3 bitil |
| Kontekst | 131K (baasi 1M ei kandu üle), tekst ainult, nägemine ära |
| Juurdepääs | kaalud HF-il, oma formaat glimmer-ternary-v2, GGUF puudub |
| Litsents | muudatused No Anthropic License v1.0, baas Apache 2.0 |
| Keeled | nimetamata; eesti keel nimetamata |

**Fakt.** Puli pakendab Glimmer 1.5 peaaegu iga kaalu
kolme väärtusena: allalaadimine 6,9 GB (tabelis 6,99 GB)
16-bitise 55,71 GB vastu, arvutusena 8,07x väiksem.
312 attentioni ja MLP projektsiooni on ternaarsed,
väärtusprojektsioonid 8-bitised, väljundpea 4-bitine,
embeddingud 3-bitised. Kontekst jääb 131K peale, mõtlemine
ja tööriistakutsed alles, nägemisosa eemaldatud. Käivitamine
ainult repo enda laadijatega: MLX Apple siliconil, CUDA
üks GPU, vLLM ainult pärast 16 bitile lahtipakkimist
(umbes 56 GB lisakettaruumi). GGUF-i ei ole, seega Ollama,
LM Studio ja llama.cpp seda ei loe. Tootja mõõtmine ühel
M5 Maxil 128 GB-ga: 45 tok/s, draftiga 66 tok/s, tippmälu
10 GB. See on teine Loyal ternaar pärast pakis 289
kirjeldatud Qwen3.8-27B 6GB versiooni.

**Fakt.** Lehe pealkiri ütleb: 99 protsenti 16-bitise
skooridest, keskmine 8 testi peal. Sama lehe tabel annab
kuue avaliku testi säilimiseks 92, 86, 85, 91, 90 ja
84 protsenti, arvutusena keskmine 88,1 protsenti. Kaks
oma testi (Underdog Bench 116 ja Underdog Tool Bench
149 protsenti) tõstavad keskmist, aga ka nendega ei tule
99 välja. Kajastused loevad kaardilt: 85 protsenti 8
avaliku testi peal, 94 protsenti oma testidega koos.
Kolm arvu — 99, 94, 85 — ühe ja sama väite kohta, ja
pealkirjas on suurim. Sõltumatut skoori ei ole.

**Fakt.** Litsents on omaette leid: No Anthropic License
v1.0 keelab Anthropicul ja tema nimel tegutsejatel Puli
kasutada ning keelab Puli ja tema väljundeid Claude'i
treenimiseks, hindamiseks või parandamiseks kasutada;
üks kajastus ütleb, et ka arendaja ei tohi lasta Pulil ja
Claude'il teineteise väljundit automaatselt töödelda.
Piirang katab Loyali muudatused, baas jääb Apache 2.0
alla. Lisaks: kaardi baas on Glimmer 1.5, aga repo
pack.json nimetab augusti Glimmer 30B-d — kas nimeviga või
teine baas, on kontrollimata.

**Teooria.** Ternaarne pakendamine on jõudnud teise
baasini (Qwen3.8 järel Glimmer), aga formaat on iga
tegija oma: ilma GGUF-ita on 6,9 GB fail loetav ainult
tegija laadijaga ja kohaliku edetabeli (osa 1) ühikuga
see ei ühildu. Litsents liigub suunakeelu poole: mitte
"kes tohib äri teha", vaid "milline nimetatud firma ei
tohi üldse". Register vajab litsentsi kõrvale keelatud
isiku välja. Eesti keel nimetamata, eesti number puudub.

## 3. NeuTTS Mini 1: 81 MB, mis ei sisalda kõike

| Väli | Väärtus |
| --- | --- |
| Mudel | NeuTTS Mini 1 |
| Firma / riik | Neuphonic / riik blogis nimetamata |
| Release | 22.12.2026, neutts v2.0.0 |
| Parameetrid | selgroog 37,0M + dekooder 16,8M blogis; kaart ütleb dekooder umbes 10,7M |
| Arhitektuur | väike LLM selgroog (9 kihti, d=512) + SEANet dekooder, Q8_0 GGUF |
| Juurdepääs | kaalud HF-il, kood GitHubis, ilma PyTorchi ja GPU-ta |
| Litsents | Neuphonic/NeuTTS Open License (versioon 1.0 ja 1.1 eri kohtades), häälekooder Apache 2.0 |
| Keeled | 9: en, fr, de, es, pt, it, ko, zh, ja; eesti keel puudub |

**Fakt.** Mini 1 on seadmes jooksev TTS: 24 kHz voog,
22 sisseehitatud häält, hääle kloonimine paarist sekundist
helis ja transkriptsioonist, sõnade ajatemplid, numbrid ja
kuupäevad loetakse iga keele kombe järgi lahti. Blogi
spetsifikatsioon: selgroog 37,0M (51,6 MB) + dekooder
16,8M (29,4 MB) = 53,8M ja 81,0 MB. Kaart ja README
ütlevad dekooder umbes 10,7M ja koguarv umbes 47M ning
märgivad, et mõõtmine tehti varasema 16M dekoodriga ja
välja antud 10M on väiksem. Kaks dekoodri suurust ühe
release'i sees. Pealkirja 81 MB ei sisalda: häälekooder
46,9 MB, jaapani sõnastik 102,3 MB, Apple CoreML paketid
116,4 MB. Arvutusena 81,0 + 46,9 + 102,3 = 230,2 MB, kui
kloonimine ja jaapani keel kaasa võtta.

**Fakt (tootja mõõtmine).** 65 päris telefoni TestMul
17.–18.12, viis inglise lauset: esimene kuuldav kõne
mediaan Androidil 48 ms Phonon 40M 209 ms vastu (43/43
telefonil kiirem), iPhone'il 19 ms 147 ms vastu (20/20).
Aga tootja avaldab ka kaotused: iPhone'i esimene heli
13 ms Phononi 11 ms vastu, real-time factor 0,045
0,038 vastu, ilma Neural Engine'ita on Phonon esimese
heli peal kaugel ees. Vaikuse osa: Phononi 209 ms-st on
136 ms juhtiv vaikus. Open TTS Leaderboardil 22.12
esimene oma 9 keele peal: veamäär 2,36 protsenti
sisseehitatud häältega, 1,94 kloonimisega, inglise
1,07 protsenti. Sõltumatut kordust ei ole; mõõtja on
tootja, aga protokoll ja kaotused on avaldatud.

**Teooria.** Kõnemudeli pealkirjanumber on jalajälg, ja
jalajälg sõltub sellest, millised tükid loendusse võetakse
— sama väljajäetu muster nagu pakkides 289 ja 297.
Uus on mõõtmise ausus: kaotused ja vaikuse lahutamine on
samal lehel võitudega. Eesti keel 9 seas puudub; väike
keel saab siit protokolli (esimene kuuldav kõne, vaikus
eraldi, telefonide arv nimetajana), mitte mudelit.

## Kokkuvõte

**Teooria.** Kolm 22.12 asja, üks ühine joon: number on
õige ainult koos nimetajaga. Edetabeli 69,0 on ühe faili,
ühe katse ja kattuva veavahemiku number; Puli 99 protsenti
ei klapi oma tabeli 88,1 protsendiga; NeuTTS 81 MB on
ilma kloonija ja sõnastikuta. Register vajab iga pealkirja
kõrvale väljajäetu ja nimetaja välju. Loendus: katmata 3,
uusi baasmudeleid 1/3 (NeuTTS), kaalud 2/3, sõltumatu
skoor 0/3, eesti keel 0/3, järjekorda 1000-1002. Uudised:
Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib, 3,6T
treening lubatud 24.12.

## Allikad

- https://maccus.fr/en/local-llm-leaderboard-muse-glimmer-qwen4/
- https://digialps.com/local-llm-leaderboard-huggingface/
- https://blog.remixt.app/en/p/7190/
- https://loyal.ai/puli
- https://digialps.com/loyal-puli-30b-run-locally/
- https://younesai.com/blog/loyal-puli-30b/
- https://www.neuphonic.com/blog/introducing-neutts-mini-1
- https://github.com/neuphonic/neutts
