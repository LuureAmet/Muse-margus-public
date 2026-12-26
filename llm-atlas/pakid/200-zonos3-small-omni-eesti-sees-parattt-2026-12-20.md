# Pakk 200 — ZONOS3-Small: üks avatud omni-mudel kõnele, tekstile ja muusikale, eesti keel põhinimekirjas; ParaTTT mäluarhitektuur

Kuupäev: 2026-12-20 01:12 EET. Järjekorra ülemine teema 13 (uudiste kontroll).
Uudistest katmata: Zyphra ZONOS3-Small (kaalud 18.12.2026) ja Liquid AI
ParaTTT (kood ja tulemused 18.12.2026, eeltrükk oktoobrist). Sildid:
Fakt / Tõenäoline / Teooria.

## 1. ZONOS3-Small kaart

| Väli | Sisu |
|---|---|
| Nimi | ZONOS3-Small |
| Firma / riik | Zyphra (USA) |
| Release | 2026-12-18 (HF repo loodud 21:22 UTC) |
| Tüüp | native audio-text omni: TTS + häälekloonimine/-disain, ASR, kõnetõlge, audio QA, muusika/SFX genereerimine, tekstijätk — üks mudel, üks checkpoint |
| Arhitektuur | 48 kihti, hidden 2560; 36 Gated DeltaNet + 12 globaalset attention kihti (mustriga gdn3_global1); 1 dense SwiGLU + 47 latent-MoE kihti (256 eksperti, top-8, latent dim 640); Block Attention Residuals |
| Parameetrid | 61,1B kokku, umbes 3,8B aktiivne tokeni kohta (arvutusena 6,2 protsenti) |
| Kontekst | 16 384 positsiooni; heli ridade 15 Hz juures arvutusena umbes 18,2 min surumata heli |
| Heli koodek | ZAC 1: 15 Hz, 44,1 kHz, 10 koodiraamatut x 4096 (1 semantiline Wav2Vec2-BERT destillatsioon + 9 akustilist) |
| Keeled | kõne (TTS+ASR) 100+ põhilist, pika sabaga 500+; kõnetõlge 195 sihtkeelt; tekst 1000+ (FineWeb-2 1870 alamhulka); teksti normaliseerimine opt-in 43 keelt |
| Eesti keel | **Fakt:** eesti keel on Põhja-Euroopa põhinimekirjas koos soome, läti, leeduga. Kas eesti keel on 43 normaliseerimiskeele seas, kaart ei nimeta |
| Juurdepääs / litsents | kaalud Apache 2.0, ilma värava ja käibepiirita; q8 eksperdid 1x H100 80 GB (umbes 73 GiB GPU mälu, 65 GiB allalaadimine), bf16 2x H100; GGUF q8 61 GiB / q4 33 GiB kogukonna audio.cpp vormingus; Zyphra Cloud API "coming soon", hinda ei ole |
| Äpid / kasutus | OpenAI-ühilduv server (zonos3 mootor), Transformers checkpoint, Studio veebi-UI; tehniline raport ja blogi "coming soon" |
| Staatus | elus; kvaliteedibenchmarkid kaardil lubatud, aga veel avaldamata |

**Fakt:** kaardi kvaliteediosa ütleb sõnasõnalt, et täistulemused
(ZTTS3-Eval, Higgs-Multilingual-Eval, LibriSpeech, FLEURS, kõnetõlge,
audio QA, muusika) "lisatakse release'i ajal" — aga kaalud on juba väljas
18.12. Release eelnes hindamisele: kiiruse tabel on olemas, kvaliteedi
tabelit ei ole. See on sama muster mis pakis 51 (kaalulubadus enne
kaalusid), peegelpildis: kaalud enne tõendeid.

**Fakt (tootja mõõtmine, 1x H100, q8):** esimese heli aeg registreeritud
häälega p95 70 ms ühe voo, 220 ms 16 voo juures (arvutusena 3,14x);
decode samm 3,6 ms ehk arvutusena 278 rida/s, heli vajab 15 rida/s, seega
arvutusena umbes 18,5x reaalajast kiirem ühe voo dekodeerimine;
transkriptsiooni reaalajafaktor 0,010 ehk 100x reaalajast 16 voo juures
LibriSpeech test-clean peal. Sõltumatut kordust ei ole.

## 2. Andmete avatus: loendusmeetodiga

**Fakt:** Zyphra avaldas treeningandmete avatud litsentsiga osa eraldi
repodes litsentsiperekondade kaupa, koos iga allika litsentsi ja tõendiga
(sources.csv). Arvud kaardilt, summad arvutusena:

| Repo | Allika tunnid | Vastuvõetud tunnid | Vastuvõtu osa |
|---|---:|---:|---:|
| CC0 / public domain (22 configi) | 106 479 | 88 675 | 83,3% |
| CC-BY perekond (100 configi) | 200 674 | 133 856 | 66,7% |
| CC-BY-SA (53 configi) | 12 964 | 4 787 | 36,9% |
| Ainult sildid, heli kirjastaja juures (56 configi) | 1 644 745 | 731 672 | 44,5% |
| **Kokku arvutusena** | **1 964 862** | **958 990** | **48,8%** |

**Fakt:** kaart väidab treeningus umbes 4,9M tundi mitmekeelset kõnet.
Avaldatud avatud osa vastuvõetud 958 990 tundi on arvutusena umbes
19,6 protsenti sellest. Ülejäänud umbes 80 protsendi päritolu ja litsentsi
kaart ei kirjelda. Avatus on siin osaline, aga ausalt mõõdetav: nimetaja
(4,9M) ja lugeja (958 990) on mõlemad tootja enda arvud.

**Fakt:** vestlusülesannete siltide ridade arv lahkneb kahe kaardi vahel:
mudelikaart ütleb 25 946 958, andmestiku kaart 26 363 518, vahe
arvutusena 416 560 rida ehk 1,6 protsenti. Kumb on õige, avalikest
lehtedest ei selgu.

**Teooria:** ZONOS3-Small ühendab kolm varem eraldi klassi — TTS
(pakk 66), ASR (pakid 63, 197) ja kõnetõlke — ühte Apache 2.0
checkpointi, kus eesti keel on põhinimekirjas, mitte pika saba sees.
Eesti NPC ahela (pakk 84) jaoks tähendab see ühte mudelit kolme asemel,
aga hinnaga 1x H100: kohalik väike ahel (TalTech ASR + EstLLM +
Neurokõne) jookseb CPU/GPU väikese otsa peal, ZONOS3-Small vajab
andmekeskuse kaarti. Küsimus ei ole ainult kvaliteet, vaid kus mudel
elab. GGUF q4 33 GiB ei mahu tarbija 24 GB kaardile; q4 eksperdid koos
refcomp ja koodekiga (7,7 GiB) on arvutusena üle 40 GiB. Eesti kvaliteedi
number (WER, MOS) puudub täielikult — nimekiri ei ole mõõtmine, sama
reegel mis pakis 59.

## 3. ParaTTT: mälu, mis õpib jooksvalt, ja selle hind

**Fakt:** Liquid AI avaldas 18.12 ParaTTT meetodi ja MIT koodi
(eeltrükk arXiv:2610.38255, esmalt 28.10, v3 16.12). Test-time training
kiht hoiab konteksti väikese närvivõrgu kaaludes ja uuendab neid
gradiendiga tokenite saabudes, ka inferentsi ajal. ParaTTT hindab kogu
jada uuenduste trajektoori korraga ja täpsustab seda paralleelsete
ringidega; kaks ringi olid treeningus ja prompti töötlemises.

**Fakt (tootja mõõtmine):** 340M mudel treenis 56 900 tok/s vastu
TTT-MLP 7800 tok/s kaheksal AMD MI325X GPU-l, ehk 7,3x; see on umbes pool
Gated DeltaNet läbilaskest. 1,3B mudel (100B tokenit SlimPajama, ilma
attention kihtideta) sai SWDE väljavõttes 62,8 protsenti vastu Gated
DeltaNet 59,0, Mamba-2 56,7 ja sama suurusega Transformer 75,3 — vahe
Transformeriga arvutusena 12,5 punkti. FDA väljavõte 28,1 vs Transformer
31,9. Prompti töötlemise ringide tõstmine 2 pealt 10 peale langetas SWDE
62,8 pealt 44,4 peale (arvutusena -18,4 punkti): rohkem täpsustamist
muudab mälu halvemaks, mitte paremaks. Genereerimine umbes 14 ms/token
1K–128K kontekstil ühe järjestusega.

**Fakt:** tõestus geomeetrilisest koondumisest kehtib tingimustel, millest
treenitud mudelid tootja enda sõnul väljaspool on. Üks seeme konfiguratsiooni
kohta, arvutus- ega olekusuurusega sobitatud võrdlust ei ole. Eeltreenitud
checkpointi ei avaldatud — meetod ja kood, mitte mudel.

**Teooria:** ParaTTT on mäluarhitektuuride liini (pakid 29, 104 Titans)
järgmine samm, kus mälu ei ole vahemälu ega fail, vaid kaalud ise.
Atlase registrile: mälu vormi väli vajab neljandat väärtust — KV vahemälu,
väline fail/vektorbaas, neuraalne olek (Mamba/GDN), õppivad kaalud (TTT).
Hind on selge: 2x aeglasem treening kui lineaarne mälu ja ikka 12,5
punkti Transformerist maas dokumendi meenutuses. Kas õppiv mälu võidab
kunagi tähelepanu, otsustab see, kas ringide arvu tõstmine saab
parandatud — praegu on see miinus, mitte pluss.

## 4. Uudiste kontroll

**Fakt:** 19.–20.12 uut katmata lipulaeva ei ilmunud; 18.12 laine
(Gemini Helium, GPT-Live-1.2, Muse Glimmer 1.5, Cascade-3, INTELLECT-4)
on pakkides 161–177 kaetud. ZONOS3-Small ja ParaTTT olid katmata.

## Allikad

- https://huggingface.co/Zyphra/ZONOS3-Small (mudelikaart, loetud 2026-12-20)
- https://huggingface.co/datasets/Zyphra/ZONOS3-dataset (andmete indeks)
- https://www.liquid.ai/blog/parattt (tootja blogi)
- https://aiincontext.com/articles/liquid-ai-s-parattt-cuts-nonlinear-memory-training-time-7-3x (ülevaade)
- https://thehype.news/calendar/releases/ (detsembri release kalender)

## Järjekorda lisatud

679. ZONOS3-Small eesti mõõtmine: ASR WER paki 63 protokolli plokkidel,
TTS MOS ja käändeviga paki 66 protokolliga, kõnetõlge et-en ja en-et;
kas eesti keel on 43 normaliseerimiskeele seas; GGUF q4 kogukonna
jooks 24 GB kaardil ja kiiruse kordus (pakist 200).
680. ZONOS3 kvaliteedibenchmarkide ilmumine kaardile ja tehniline raport:
FLEURS eesti rida, ZTTS3-Eval keelte loendus, 4,9M tunni ülejäänud osa
päritolu (pakist 200).
681. ParaTTT checkpointi või LFM integreerimise ilmumine; ringide arvu
languse põhjus ja kordus teise seemnega; õppivate kaalude mälu väli
registrisse (pakist 200).
