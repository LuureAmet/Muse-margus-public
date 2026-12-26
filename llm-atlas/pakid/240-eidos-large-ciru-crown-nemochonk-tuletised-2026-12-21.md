# Pakk 240 — Eidos-Large ja Ciru CROWN: ühe baasi kaks tuletist, kahandamine versus riistvaraport

Kuupäev: 2026-12-21 07:12 EET. Järjekorra teema 13 (uued huvitava omadusega
mudelid uudistest). Mõlemad ilmusid Hugging Face'is 21.12.2026 hommikul ja
mõlemad on tuletised samast baasist `mistralai/NemoChonk-Nano-95B-A7B-Preview`
(Mistral 5 Nano, pakid 128/139). Üks kahandab mudelit ennast, teine ei
kahanda midagi ja portib selle ühe kindla kiibi peale. Sildid: Fakt /
Tõenäoline / Teooria.

## Kaardid

| Väli | Eidos-Large | Ciru CROWN |
|---|---|---|
| Nimi | Eidos-Large | Mistral-5-Nano-95B-A7B-Ciru-CROWN |
| Tegija / riik | theycallmenerdyy (HF kasutaja), riik nimetamata | ciruai (HF kasutaja), riik nimetamata |
| Release | 2026-12-21 03:18 UTC (HF kaart) | 2026-12-21 04:46 UTC (HF repo) |
| Tüüp | struktuurselt kokkusurutud tuletis | riistvaraport / kvantiseeritud pakend |
| Baas | NemoChonk-Nano-95B-A7B-Preview | sama, revision `9cd610c3` kinnitatud |
| Parameetrid | 72,65B (baas 95,20B) | 95B klass, parameetrite arvu ei muudeta |
| Faili suurus | 51,30 GB (baas 63,28 GB) | 55,13 GiB koos nägemistorniga |
| Kontekst | 1M, baasi oma | 1M, DSA Top-2048 |
| Juurdepääs / litsents | kaalud HF-is, litsents kaardil nimetamata | kaalud HF-is, license: other, baasi Mistral 5 Ecosystem Open-Weight License |
| Käivitus | Mistrali ametlik vLLM fork, null oma koodi | ainult AMD Strix Halo gfx1151, 128 GB ühtne mälu, hrx-loom 0.3.0 |
| Huvitav omadus | eksperte ei kustutata, eksperdi peidetud mõõde 4096 pealt 3072 peale | eksperdid bititäpselt originaalis, tihe tüvi 7,25 bitti kaalu kohta Hessian-GPTQ |
| Staatus | elus, värske | elus, värske, kaaslane MASTERCLASS olemas |
| Eesti keel | nimetamata | nimetamata |

Allikad: https://huggingface.co/theycallmenerdyy/Eidos-Large ja
https://huggingface.co/ciruai/Mistral-5-Nano-95B-A7B-Ciru-CROWN (mõlemad
loetud 2026-12-21).

## 1. Eidos-Large: kahandamine ilma ekspertideta kustutamata

**Fakt:** Project Eidos 1.0 väide kaardil on null eksperti kustutatud ja null
globaalset destilleerimist. Kokkusurumine tuleb eksperdi peidetud mõõtme
kahandamisest 4096 pealt 3072 peale kõigil 512 eksperdil. Parameetrid
95,20B pealt 72,65B peale, arvutusena -23,7 protsenti; fail 63,28 GB pealt
51,30 GB peale, arvutusena -18,9 protsenti. Formaat jääb baasi natiivseks
MXFP4/FP8, tokenizer ja reasoning parser samad, käivitub Mistrali ametlikus
vLLM forkis ilma oma koodita — drop-in asendus.

**Fakt:** autori enda mõõtmine 42 prompti, 6 domeeni, greedy,
reasoning_effort low: baas 42/42, Eidos-Large 33/42 ehk arvutusena
78,6 protsenti baasi skoorist. Kaotus koondub Pythoni (10/10 pealt 6/10
peale) ja faktidesse (12/12 pealt 10/12 peale), rahandus ja teadus
puutumata. Silmused (loops) 0/42 pealt 3/42 peale — kahandamine lisas
kordamise, mida baasil ei olnud. Valim on väike ja autori enda oma,
sõltumatut kordust ei ole.

**Teooria:** eksperdi laiuse kärpimine on ekspertide kustutamise peegelpilt:
kõik 512 eksperti jäävad ruuterile kättesaadavaks, aga iga ekspert on
kitsam. Paki 234 LUCI puhul oli vastupidi — eksperte lisati, aga ruuter ei
valinud neid. Register vajab mõlema välja eraldi: ekspertide arv ja
eksperdi mõõde. Hind kvaliteedis on siin mõõdetud ja avaldatud, mis on
ausam kui enamik kahandamisväiteid.

## 2. Ciru CROWN: port, mis ei kahanda midagi

**Fakt:** CROWN on sama baasi pakend AMD Strix Halo (gfx1151, 128 GB ühtne
mälu) jaoks Loom runtime'i peal. Kõik 512 ruuterdatud eksperti 24 MoE kihis
pakendatakse ümber natiivses MXFP4 formaadis ilma uuesti kvantiseerimata —
kaardi väitel null kadu ekspertides. Tihe tüvi ja lm_head, 314 maatriksit,
kvantiseeritakse 7,25 biti peale kaalu kohta Hessian-GPTQ meetodiga
(80K kalibreerimine). Pixtral nägemistorn 30 kihti jääb BF16 kujul
kadudeta, 3,11 GiB.

**Fakt:** tootja mõõtmisel WT2 4K KLD 0,00129 versus stock HF MXFP8
0,00351, arvutusena 2,72 korda puhtam; OOD 8K KLD 0,00874 versus 0,01313,
arvutusena 1,50 korda puhtam. MTP-2 spekulatiivne dekodeerimine 7/7
bititäpne AR vastu autori testis. HumanEvalSweep 161/164 ehk 98,17
protsenti ühe katsega C8 koormusel. NIAH 5/5 vahemikus 4K kuni 256K.
Kõik tootja enda arvud, sõltumatut kordust ei ole. Kaaslane MASTERCLASS
lubab kiiremat dekodeerimist (53,1 tok/s AR, 69,8–81,0 MTP-2) madalama
truuduse hinnaga — kaks astet samale kiibile.

**Fakt:** pakendi osad: eksperdid 46,22 GiB, tihe tüvi 3,69 GiB,
nägemistorn 3,11 GiB, baasiosa 1,88 GiB, MTP pead umbes 236 MiB kokku.
55,13 GiB on arvutusena 43,1 protsenti 128 GB ühtsest mälust — ülejäänu
jääb KV vahemälule ja kontekst 1M on presetis sees. Litsents HF väljal
other, kaart viitab baasi Mistral 5 Ecosystem Open-Weight License'ile.

**Teooria:** see on juurdepääsu kolmas telg kaalude ja litsentsi kõrval:
riistvara. Kaalud on väljas ja litsents baasi oma, aga käivitada saab ainult
ühel kiibil ühe runtime'iga. Sama baasi Eidos jookseb igal pool, kus
vLLM fork jookseb, aga kaotab kvaliteeti; CROWN ei kaota peaaegu midagi,
aga jookseb ühes kohas. Register vajab käivitusriistvara ja runtime'i
välju litsentsi kõrvale.

## 3. Loendus

Loendusmeetod: 21.12.2026 hommiku HF release'id uudisteotsingu ja kaartide
lugemisega, ainult katmata tuletised samast baasist. Kaalud väljas 2/2,
äriliselt vaba litsents kinnitatud 0/2 (Eidos nimetamata, CROWN other
baasi litsentsiga), sõltumatu skoor 0/2, eesti keel nimetatud 0/2.
Ülejäänud 20.–21.12 lipulaevad on juba pakkides 140–239; INTELLECT-4
uudis on paki 177 kordus, Hone-X paki 239 oma.

## Järjekorda

804. Eidos-Large sõltumatu kordus suuremal komplektil ja eesti mõõtmine
EstLLM 8 testiga; eksperdi mõõtme kärpimise kõver teistel MoE baasidel
(3072 versus 2560 versus 2048) (pakist 240).
805. Ciru MASTERCLASS kaart ja CROWN sõltumatu KLD kordus; Strix Halo
teiste mudelite pordid ja Loom runtime'i katvus (pakist 240).
806. NemoChonk tuletiste loendus: mitu tuletist 17.12 baasist 21.12
seisuga, klassid kahandamine / port / uncensored / kvant, litsentsi
säilimine (pakist 240).
