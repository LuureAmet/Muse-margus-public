# Pakk 300 — WBench-Long hindajapakett ja CellGemma E8 kvant

Kuupäev: 2026-12-23 04:12 EET. Järjekorra ülemine teema 13
(uudiste kontroll). Kaks 22.12 õhtul ilmunud katmata asja:
Meituan LongCat avaldas maailmamudelite mõõdupuu hindajate
kaalud ühe paketina ja kapitoshkina-ai avaldas CellGemma
kvantiseeritud tuletise, kus kvantiseeritakse ainult MLP osa
ja ülejäänu jääb kadudeta. Uusi keelemudeleid ei ilmunud.
Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib.

## 1. WBench-Long hindajate pakett (Meituan LongCat + Fudan)

**Fakt.** 22.12.2026 14:20 UTC avaldas meituan-longcat
Hugging Face'is repo `WBench-Long-weights`: kuus hindajat
ühes paketis, et igaüks saaks WBench-Longi skoori ise
korrata. Andmed ja videot genereerivad maailmamudelid on
eraldi. Kood ja andmed on MIT, aga paketi sees on
mitteärilisi checkpoint'e ja iga osa hoiab oma litsentsi.

| Hindaja | Töö | Litsents kaardil |
| --- | --- | --- |
| Depth Anything 3 Giant 1.1 | kaamera poos ja sügavus | CC BY-NC 4.0 |
| DreamSim ensemble | visuaalne kaugus külastuste vahel | MIT (DINO/CLIP/OpenCLIP sees) |
| DINOv2 ViT-B/14 | kaadri kehtivus ja vaate kattuvus | Apache 2.0 |
| d3-mini (Decision 3.0) | kvaliteet, lagunemine, kokkuvarisemine, triiv | Apache 2.0 |
| MASt3R | geomeetria taastamine MEt3R jaoks | CC BY-NC-SA 4.0 |
| FeatUp + DINO ViT-S/16 | tihedad tunnused MEt3R jaoks | MIT |

**Fakt.** Kohtunik d3-mini on kinnitatud täpse commit'iga
(`bd0090d`) ja manifest ütleb baasi: Qwen3.5-4B täpse
commit'iga (`851bf6e`), käivitus Transformers 5.17.0 peal.
See on detsembri registris haruldane: kohtuniku versioon,
baas ja käivitusversioon on kõik nimetatud (vrd pakk 106,
kontrollijate register, ja pakk 68, kontrollija versioon
liigutab skoori).

**Fakt.** Mõõdupuu ise (arXiv 2612.05396, 03.12.2026):
840 esimeses isikus navigeerimissessiooni, 120 stseeni,
kestus 1 minut kuni 1 tund, 15 mõõdikut neljas mõõtmes
(juhtimistäpsus, maailma järjepidevus, visuaalne kvaliteet,
tõhusus). Hinnati 17 avatud kaaludega mudelit. Tulemused
autorite mõõtmisel:

- 8 mudelit 17-st (arvutusena 47,1 protsenti) jõuavad oma
  genereerimispiirini minutitega ja taaskäivituse järel
  varasemat kohta peaaegu ei leia.
- 9 mudelist, mis genereerivad tunni järjest, 6-l
  (arvutusena 66,7 protsenti) kasvab pööramisviga samade
  käskude peal statistiliselt oluliselt; optiline voog
  kinnitab pöördesuuna kadu 3-l.
- Tagasipöördumise edu langeb vahe kasvades kõigil
  arhitektuuridel. Tugevaim, WorldCrafter: 82,52 protsenti
  kuni 2 minuti vahega, 19,39 protsenti üle 10 minuti vahega
  (arvutusena -63,13 punkti, alles jääb 23,5 protsenti
  algtasemest).

**Fakt.** Piir autorite endi sõnul kokkuvõtetes: stseenid
on sünteetilised ja enamasti staatilised, visuaalne sobivus
tõendab koha leidmist, mitte täpse vaate ega sisu säilimist.
Eesti keel ei kohaldu: sisend on navigeerimiskäsk, mitte
tekstikeel; käskude keel kaardil nimetamata.

**Teooria.** Mõõdupuu avaldamine hindajate kaaludega koos
on tugevam kui leaderboard üksi: skoor muutub korratavaks
ja kohtuniku vahetus nähtavaks. Hind on litsentsiahel:
MIT koodi sees istub kaks mitteärilist checkpoint'i, nii et
äriline kordusmõõtmine vajab asendushindajaid ja nende
skoor ei ole enam sama mõõdupuu. Register vajab mõõdupuu
juurde hindajate loendust litsentsiga igaühe kohta ja
kohtuniku commit'i välja.

## 2. CellGemma-E4B-E8-RANS3 (kapitoshkina-ai)

**Fakt.** 22.12.2026 18:11 UTC ilmus HF-il
`kapitoshkina-ai/CellGemma-E4B-E8-RANS3`, Apache 2.0 silt,
0 allalaadimist ja 0 meeldimist kaardi lugemise ajal.
Baas on Google'i `google/cellgemma-e4b` BF16 checkpoint
(pakk 224: Gemma 4 E4B peal, geenitokenid sõnavaras,
13 dekodeerijat nimekirjas 10 — siin kaart ütleb 13
dekodeerijat, vastuolu püsib).

**Fakt.** Kvantiseerimine puudutab ainult osa mudelist:
42 kihi MLP FFN, 126 maatriksit (arvutusena 3 maatriksit
kihi kohta), 2,6548 bitti parameetri kohta, 1,021 GiB,
keskmine SQNR 13,90 dB tootja mõõtmisel. Arvutusena
katab see umbes 3,30B parameetrit. Kõik muu — tähelepanu,
kihipõhised embeddingud, tokeniembeddingud, normid,
väljundpea ja dekodeerijad — jääb kadudeta BF16/FP32
kujule. Fail on üks safetensors, 8192 baidi joondusega.

**Fakt.** Tõend kaardil on tootja oma: 5 AMD Instinct MI50
kaardil 6 ülesannet, keskmine CVaR erinevus BF16 vastu
0,000156, saba kattuvus (tail4_jaccard) 0,9288. Sõltumatut
kordust ei ole. Kaart lubab täieliku kaardi, telemetria ja
allkirja hilisemas metadata-commit'is; lugemise ajal on
need lubadus, mitte sisu. Kaasautorite rida nimetab
mudeleid (DeepSeek-V4.1-Flash-1214, Gemini Carbon ja Neon),
mitte inimesi — päritoluväide, mida kaart ei tõenda.

**Teooria.** See on sama majandus mis pakis 289 (Loyal
6GB) ja pakis 297 (Glimmer NVFP4 parandus), aga vastupidi
jagatud: seal suruti kogu mudel kokku ja täisaken maksis
KV mälu, siin surutakse ainult MLP ja selgroog jääb
täpselt alles. Pealkirja bittide arv (2,65) kehtib ainult
kvantiseeritud osa kohta; terve faili bittide arv
parameetri kohta kaardil puudub, sest kadudeta osa suurust
ei öelda. Register vajab kvantiseerimise juurde
kvantiseeritud osa osakaalu ja terve faili suurust baitides
— ilma nendeta ei saa kahte kvanti võrrelda.

## 3. Ühine telg: mõõtmine ja pakend on toode

**Teooria.** Mõlemad asjad müüvad korratavust, mitte uut
võimet. WBench-Long pakendab kohtunikud commit'idega,
et skoor oleks järeletehtav; CellGemma kvant pakendab
transkodeerimise tõendid (SQNR, CVaR, kattuvus), et
kokkusurumine oleks usutav. Mõlemal juhul on nõrk koht
sama: tõend on tootja enda mõõtmine ja sõltumatu kordus
puudub (0/2). Vahe on selles, et WBench annab korduseks
vajalikud kaalud kätte, CellGemma kvant annab ainult
arvud kaardil.

## Loendus

Loendusmeetod: 23.12 uudiste kontroll (kolm otsingut: uus
mudel, Grok 4.8, avatud kaalud; kaks täpsustavat)
võrreldud INDEXi katvusega. Katmata 2 asja, uusi
keelemudeleid 0/2, kaalud 2/2 (hindajapakett ja kvant),
API 0/2, sõltumatu skoor 0/2, eesti keel 0/2 (WBenchil ei
kohaldu, CellGemmal geenitokenid). Grok 4.8 ikka ilmumata,
nädal 21.–27.12 käib, 3,6T treening lubatud 24.12.
Ülejäänud 21.–22.12 lipulaevad pakkides 260–299.

## Järjekorda

988. WBench-Long hindajate äriline asendus: kas Depth
Anything 3 ja MASt3R mitteärilistele checkpoint'idele on
ärilised asendajad ja kui palju skoor nende vahetusel
liigub; leaderboardi mudelite loendus ja d3-mini kohtuniku
inimnõustumine (pakk 300, ühendab pakid 106 ja 283).
989. CellGemma E8 kvandi terve faili suurus ja
kvantiseeritud osa osakaal baitides; kas lubatud
metadata-seal ilmub ja kas keegi kordab CVaR mõõtmist
sõltumatult; dekodeerijate arv 10 versus 13 lõplikult
(pakk 300, jätkab teemat 756).
990. Kvantiseerimise osakaalu register: detsembri kvandid
kvantiseeritud osa, terve faili baitide ja tõendi liigi
järgi (tootja arv, sõltumatu kordus, laaditavus), 
loendusmeetodiga (pakk 300, ühendab pakid 289, 293 ja 297).

## Allikad

- https://huggingface.co/meituan-longcat/WBench-Long-weights
- https://github.com/meituan-longcat/WBench
- https://arxiv.org/abs/2612.05396
- https://huggingface.co/kapitoshkina-ai/CellGemma-E4B-E8-RANS3
- https://chinaairecord.com/weekly/2026-W52
