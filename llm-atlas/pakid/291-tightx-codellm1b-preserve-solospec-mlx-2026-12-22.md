# Pakk 291 — TightX CodeLLM 1B preserve ja SoloSpec MLX adapter

Kuupäev: 2026-12-22 21:27 EET. Uudiste kontroll: 22.12 päevakirjad
ja HF otsing. Kaks katmata 22.12 asja: TightX/code-llm-1b-preserve
(HF 22.12 13:03 UTC) ja oneiron-dev/Qwen3-8B-SoloSpec-MLX
(esimene release 22.12). Grok 4.8 ikka ilmumata, nädal
21.–27.12 käib; Claude Opus/Sonnet 5.6, GPT-Ada ja GPT-6.2 Cyber
on atlasesse juba kantud.

## 1. CodeLLM 1B preserve (TightX)

| Väli | Väärtus |
|---|---|
| Nimi | CodeLLM 1B, checkpoint preserve, samm 146 |
| Labor / riik | TightX, riik nimetamata |
| Release | HF 2026-12-22 13:03 UTC, BF16 eksport |
| Tüüp | Pythoni täiendusmudel, decoder-only, chat-mallita |
| Arhitektuur | 20 plokki, peidetud laius 2048, 16 pead, SwiGLU 5120, RoPE theta 500 000, pre-RMSNorm |
| Parameetrid | 1 095 845 888 |
| Kontekst | 1024 tokenit |
| Tokenizer | 32K baittaseme BPE |
| Juurdepääs | kaalud HF-il, projekti panus MIT, andmed oma tingimustega |
| Äpid | kohalik täiendus oma CodeLLM koodiga, Transformers AutoModel puudub |
| Silt | Fakt kaardi kohta, skoorid tootja mõõtmisel |

**Fakt:** baas treeniti nullist ühe RTX 5090 peal 30 977 679 360
tokeniga, arvutusena 28,3 tokenit parameetri kohta, ja 21 hilise
checkpointi võrdse keskmisena. Preserve on CN samm 80 järglane:
146 uuendust, igas 48 juhendatud näidet ja 16 säilituskonteksti,
õppemäär 2e-6, säilituskordaja 0,35. Kaardi nimi preserve tähistab
säilituslossi varasemate näidete peal, mitte kaalude külmutamist.

**Fakt, tootja mõõtmisel:** mudel valiti arendustulemuste järgi
enne avalikku benchmarki, 25 projekti checkpointi seas parim
kombineeritud täitmisarv. Projekti komplekt 36/55 ehk arvutusena
65,5 protsenti, HumanEval 31/164 ehk 18,9 protsenti, summa
67/219 ehk 30,6 protsenti, kus iga projekti funktsioon kaalub
viis korda (11 funktsiooni, 5 seemet). CN samm 80 vastu tuli
juurde üks projekti läbimine ja HumanEvalis neli ülesannet juurde
ja neli ära: netokasu on üks läbimine 219 katsest.

**Fakt, tootja mõõtmisel:** sama kaart näitab nõrkuse eraldi.
Täielike ingliskeelsete juhistega 42/55, eraldi kirjutatud
päringutel üksikprogrammid 23/196 ja mõlemad paaris 4/98,
pime paneel 20 perekonda 24/720 ehk arvutusena 3,3 protsenti
üksikatsetest ja 0/360 paari mõlemad õiged. Kaart ütleb ise, et
väike sõnastuse muutus muudab tulemust ja üldist tarkvaratöö
usaldusväärsust need katsed ei tõenda. Eksport kontrolliti
tensorite ja kolme CPU proobi logitite identsusega.

**Teooria:** säilitusloss ostab ühe läbimise, mitte võimekuse
hüppe, ja kaardi väärtus on nõrkuse loendus sama tabeli kõrval:
tuttav funktsioon 65,5 protsenti, pime paneel 3,3 protsenti.
Register vajab valiku välja: mitme checkpointi seast ja millise
komplekti peal mudel valiti, sest 25 seast parim ei ole sama
number kui juhuslik checkpoint. Eesti keel: Pythoni täiendus,
eesti juhised mõõtmata ja kontekst 1024 tokenit piirab kasutust
ühe funktsiooni ümbrusega.

## 2. Qwen3-8B-SoloSpec-MLX (oneiron-dev)

| Väli | Väärtus |
|---|---|
| Nimi | Qwen3-8B-SoloSpec-MLX, versioon 22 Dec 2026 |
| Labor / riik | oneiron-dev, riik nimetamata; meetod NVIDIA SoloSpec |
| Release | HF 2026-12-22, esimene release |
| Tüüp | draft-only LoRA adapter, mitte iseseisev mudel |
| Baas | Qwen/Qwen3-8B koos mlx-community 4-bit MLX versiooniga, kinnitatud revisioon |
| Adapter | rank 128, alpha 256, BF16 234,0 MiB, arvutusena umbes 122,7M parameetrit |
| Juurdepääs | adapter ja oma MLX runner HF-il, Apache 2.0, baas eraldi |
| Äpid | Apple M4 Max kohalik serveerimine, üks kasutaja, greedy |
| Silt | Fakt kaardi kohta, kiirus tootja mõõtmisel |

**Fakt:** adapter lülitatakse sisse draft-ridadele ja välja
kontrolliridadele samas läbimises: 4-bitine mudel ennustab
adapteriga järgmised kaks tokenit ja kontrollib varasemaid
ennustusi adapterita. Kaart keelab adapteri baasi ühendamise,
sest kontrolliread peavad jooksma adapterita. Teist mudelit
mällu ei ole vaja; tippmälu kogu stäkil 5 583 287 115 baiti ehk
arvutusena 5,20 GiB, lisakaalu baite 0.

**Fakt, tootja mõõtmisel:** 120 hoitud prompti (80 IFEval,
20 HumanEval, 20 GSM8K), greedy, kuni 64 tokenit, ABBA plokid.
Otsast otsani 92,26 vs 79,21 tok/s ehk 1,1647x, paarisvahemik
[1,1445, 1,1842]; decode 110,63 vs 91,80 ehk 1,2051x.
Eelregistreeritud lävi oli 1,10x konservatiivne otsast otsani.
Iga 4-rea ring 12,905 ms ja 1,4276 tokenit ringi kohta,
10 088 ringi. Kontrolli kordus 120 promptil: 0 tokeni erinevust
29 284 positsioonil sama runneri vastu.

**Fakt:** piirid on kaardil koos pealkirjaga: sampling, mitu
kasutajat, pikk kontekst, thinking ja teised kiibid testimata;
prompt pluss 64 tokenit peab mahtuma 892 tokeni sisse;
tokeniseerimine, külmkäivitus ja 170,22 s jahutuspausid on
mõõtmisest väljas. mlx-lm, llama.cpp, vLLM ja SGLang SoloSpeci
selle MLX paigutuse jaoks 22.12 ei toeta, seega tuleb oma
runner kaasa. Sama autori eraldi DFlash-2 drafter llama.cpp
peal sai varasemas paaritamata katses 2,0989x, aga vajab teist
mudelit mälus.

**Teooria:** adapter on siin lüliti, mitte teadmine: sama kaal
on draft-reas sees ja kontrollireas väljas, seega ühendamine
hävitaks meetodi. Register vajab adapteri režiimi välja
(alati sees / draft-only / kontroll-only) ja ühendamise keelu
märget, sest LoRA rida üksi ei ütle, kas ühendamine on lubatud.
Eesti keel nimetamata; promptid olid inglise komplektidest.

## 3. Ühendus

**Teooria:** mõlemad on väikese tegija ausa kaardi näited
vastassuunas: TightX näitab nõrkuse loendust (pime paneel
3,3 protsenti pealkirja 67/219 kõrval), oneiron näitab kiiruse
piire (892 tokeni lagi, jahutuspausid väljas, 0 erinevust ainult
oma runneri vastu). Mõlema pealkirjanumber kehtib ainult koos
valiku ja piiridega: preserve valiti 25 checkpointi seast,
SoloSpec 1,16x kehtib greedy ühe kasutaja lühikese väljundi
peal. Loendus: katmata 2, päris uusi 2/2, kaalud 2/2,
API 0/2, sõltumatu skoor 0/2, eesti keel 0/2.

## Allikad

- https://huggingface.co/TightX/code-llm-1b-preserve
- https://huggingface.co/oneiron-dev/Qwen3-8B-SoloSpec-MLX
- https://www.nocode.mba/ai-release-tracker/2026/12
- https://grokshelf.com/news/grok-4-8-grok-5-release-date
