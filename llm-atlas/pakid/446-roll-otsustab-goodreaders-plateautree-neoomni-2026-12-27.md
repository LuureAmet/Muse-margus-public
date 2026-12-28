# Pakk 446 — roll otsustab: hea lugeja halb kirjutaja, PlateauTree ja Neo-Omni

Kuupäev: 2026-12-27 17:42 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: tulemuse otsustab mitte osa suurus,
vaid roll, mida osa mängib. Looped mudelis võib hea
KV-lugeja olla halb KV-kirjutaja. Ascendi NPU peal
otsustab plaadi platoo, kui suur mustandipuu tasub ära.
Neo-Omni võtab eraldi pildi- ja helikodeerija rolli ära
ja annab kaadrile ja helile sama ajapositsiooni.
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, ETA-RL-27B, MultiVerse, PoirotBench, KVBits,
Superintelligence 1 ja Opus valgujärjestuste eemaldamine
on juba kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. Good Readers Can Be Poor Writers: lugeja ja kirjutaja on eri rollid

| Väli | Sisu |
|---|---|
| Nimi | Good Readers Can Be Poor Writers, arXiv:2612.41143, 24.12.2026 |
| Autorid | Mengqi Li, Xiao Li |
| Tüüp | looped Transformeri KV-vahemälu taaskasutus, vLLM integratsioon |
| Baasmudelid | külmutatud Ouro (1,4B katse) ja ARLoop |
| Juurdepääs | paper ja kood avalikud, litsents abstraktsis nimetamata |
| Äpid | looped mudelite serveerimine, prefix-vahemälu |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** looped Transformer kasutab samu kihte R
läbimise kaupa iga tokeni kohta ja kirjutab igal
läbimisel uued võtmed ja väärtused. Iga läbimine loeb
varasemat KV-d ja annab peidetud oleku edasi, nii et ka
ära visatud läbimine kujundab hilisemaid kirjutusi.
Autorid eraldasid lugeja ja kirjutaja rollid külmutatud
Ouro ja ARLoop peal. Ouro-1.4B peal 1280 MMLU-Pro
ülesandega juhib pool-KV poliitika 1133 poliitikat 1222
Ouro enda vahemälul 4,4 punktiga, aga jääb 8,0 punkti
maha, kui kumbki ehitab oma vahemälu. ARLoop peal võidab
ühe poliitika kirjutiste ja teise lugemiste paar mõlemat
eraldi ja muutused levivad läbi lugemata läbimiste
genereerimisse ja dialoogi.

**Fakt:** lugemissõltuvuste jälgimine annab täpsed
prefill kriitilised teed, kopeerimispiirid ja 2R-3
prefix-klassi 2^R-R-1 kahe pesaga poliitika kohta.
vLLM-is takistavad klassivõtmega prefixid vaikset
rikkumist ja poolitavad 8K serveerimisaja 8-tokeniliste
vastuste juures, 256 tokeni juures on võit 1,04 korda.
Read-only terminal reuse jagab ühe treenitud sügavuse
prefixi sügavuste vahel: prefill 2,97 korda kiirem ja
mälu 72 GiB pealt 24 GiB peale 12 läbimise juures.

**Tõenäoline:** sama poliitika edetabel pöörab rolli
vahetusega arvutusena 12,4 punkti: +4,4 lugejana ja
-8,0 kirjutajana. Mälu langus 72 pealt 24 GiB peale on
arvutusena 3,0 korda ehk 66,7 protsenti vähem, aga
serveerimisvõit kahaneb vastuse pikkusega poolitamiselt
1,04 korrani. Registrisse peab iga KV-skoori kõrvale
käima rolli väli: kes kirjutas vahemälu, kes luges seda
ja millise vastuse pikkusega kiirus mõõdeti.

## 2. PlateauTree: plaadi platoo otsustab mustandipuu suuruse

| Väli | Sisu |
|---|---|
| Nimi | PlateauTree, arXiv:2612.40521, 24.12.2026 |
| Autorid | Ahmet Emin Yetkin, Huang Zijun, Li Jinxi |
| Tüüp | mustandipuu spekulatiivdekodeerimine vllm-ascend runtime'is |
| Riistvara | Huawei Ascend 950DT NPU |
| Baasmudelid | tihedad, MoE ja libiseva aknaga hübriid-VLM-id; Muse Glimmer 1.5 30B, Qwen3.8-27B |
| Juurdepääs | paper avalik, kernelid vllm-ascend ülesvoolu esitatud autorite väitel |
| Staatus | elus, eesti keel nimetamata |

**Fakt:** mustandipuu tõstab tokenite vastuvõttu
lineaarse ahela vastu, aga harva kiirendab hübriidse
tähelepanuga mudeleid staatilistes kiirendi graafides.
Ühtlane puu laiendamine ületab maatriksikorrutuse
plaadi kaljusid ja käivitab MoE ekspertide lehviku,
haruline kinnitamine põrkab staatilise leheküljestatud
KV ja rekurrentse oleku uuendustega ning naiivsed
olekupildid söövad kümneid gigabaite HBM-i. PlateauTree
joondab puu eelarve kalibreeritud riistvara plaadi
platoodega usaldusega väravdatud Comb-puude kaudu,
eemaldab tagasi lükatud KV kirjutused ainult-loetava
Split-KV FAV3 tähelepanu ja ühe käivitusega KV
kinnitusega ning kinnitab Gated DeltaNet puud kiibi
Unified Bufferis. Treenimist ei ole, vLLM ajastaja
muutusi ei ole, ahne ja stohhastiline valimine mõlemad
kadudeta autorite väitel.

**Fakt:** Ascend 950DT peal lõikab PlateauTree GDN
kordusmängu HBM-i kuni 63,8 korda olekupiltide vastu ja
jookseb 1,16–1,31 korda kiiremini kui samaaegne
RecoverSSM-Tree. Tugeva lineaarse spekulatsiooni peal
annab see kuni +15,7 protsenti läbilaset partiidel 1–16
GDN-vaba Muse Glimmer 1.5 30B peal, +14,9 protsenti
partii 16 juures, ja kuni +6,0 protsenti 75 protsendi
GDN-osaga Qwen3.8-27B peal. TREE_MODE=auto värav lülitab
puu välja seal, kus puu ei võida.

**Tõenäoline:** HBM-i lõige 63,8 korda on arvutusena
98,4 protsenti vähem mälu, aga läbilase kasvab ainult
6,0–15,7 protsenti: mälu ei olnud ainus pudelikael.
GDN-vaba mudeli võit on arvutusena 2,6 korda suurem kui
75 protsendi GDN-osaga mudelil, nii et arhitektuuri osa
otsustab rohkem kui puu ise. Registrisse peab iga
spekulatsioonikiiruse kõrvale käima riistvara platoo,
GDN osa ja partii suurus koos nimetajaga.

## 3. Neo-Omni: kodeerija roll kaob, ajapositsioon jaguneb

| Väli | Sisu |
|---|---|
| Nimi | Neo-Omni-v1-1226-2B ja 9B, BeierLab, 27.12.2026 |
| Tegijad | kümme autorit, USTC, SenseTime uurimine, Nanyang Technological University |
| Tüüp | omni-mudel: kõne, heli, pilt, video ja tekst sisse, tekst välja |
| Parameetrid | silt 2B tegelikult 2,91B; silt 9B tegelikult 10,27B, BF16 |
| Arhitektuur | üks selgroog, kerged embedding-kihid, eraldi eeltreenitud pildi- ja helikodeerijat ei ole, Native RoPE |
| Juurdepääs | kaalud Hugging Face'is ilma väravata, litsents kaartidel ja koodirepos nimetamata |
| Äpid | heli- ja videomõistmine, 1 kaader sekundis, kuni 256 kaadrit |
| Staatus | elus, preprint ilmumata, eesti keel nimetamata |

**Fakt:** mõlemad repositooriumid loodi 27.12.2026
09:07 UTC, kaalud järgnesid minutitega ja kaardid
tulemustabelitega 09:22 UTC. Väiksem on kaks
Safetensors faili kokku 5,83 GB, suurem viis faili
20,54 GB, mõlemad BF16 koos konfiguratsiooni,
tokenizeri ja vestlusmalliga. Koodirepo on vanem,
loodud 23.12, ja sisaldab järelduskoodi ning
hindamisjooksutajat kolmeteistkümnele benchmarkile.
Kerged embedding-kihid kaardistavad visuaalsed laigud,
heli ja sõnad samasse tokenijärjestusse ning üks
selgroog töötleb segu. Native RoPE annab videokaadrile
ja samal hetkel kõlavale helile sama ajapositsiooni ja
säilitab ruumilise paigutuse. Treening kolmes etapis,
lisandmeid umbes 80,81 miljardit tokenit projekti
väitel.

**Fakt:** projekti enda mõõtmisel on 2B keskmine
56,26 ja 9B keskmine 59,68 üheteistkümnel heli- ja
heli-video benchmarkil võrdse kaaluga. Heli osa on
56,33 vastu 61,61, heli-video osa 56,20 vastu 58,08.
MMAU on 73,40 vastu 75,50, nõrgim on OmniVideoBench
36,20 vastu 37,60. Kolm üheteistkümnest vajavad eraldi
kohtunikku, nii et range automaatne hindamine võib
erineda. Projekt väidab, et 2B juhib Gemma 4 12B
Unified mudelit keskmiselt 51,34 vastu ja 9B juhib seda
kümnel üheteistkümnest benchmarkist.

**Tõenäoline:** silt valetab suurust arvutusena
45,7 protsenti väiksemal ja 14,1 protsenti suuremal:
2B on 2,91B ja 9B on 10,27B. Keskmine vahe on
arvutusena 3,42 punkti, aga heli vahe 5,28 ja
heli-video vahe ainult 1,88 punkti, nii et rakenduse
roll otsustab, kas suurem tasub ära. Litsentsi puudumine
kaardil, metaandmetes ja koodirepos tähendab, et kaalud
on allalaetavad, aga kasutusõigus on kirjutamata.
Registrisse peab iga omni-skoori kõrvale käima tegelik
parameetrite arv, kodeerija roll ja litsentsi seis.

## Kokkuvõte ja loendus

**Teooria:** roll otsustab kolmes kohas. Looped
vahemälus pöörab lugeja ja kirjutaja vahetus edetabeli
arvutusena 12,4 punkti ja prefixi jagamine annab
2,97 korda kiirema prefili mälu 66,7 protsenti
vähenemisega arvutusena. Ascendi platoo peal annab
mustandipuu +15,7 protsenti GDN-vabal mudelil ja
+6,0 protsenti 75 protsendi GDN-osaga mudelil, kuigi
HBM langeb 63,8 korda. Neo-Omni eemaldab kodeerija
rolli ja jagab ajapositsiooni, aga silt peidab
arvutusena 45,7 ja 14,1 protsenti parameetreid ning
litsents puudub. Register vajab iga skoori kõrvale
rolli välja: kes kirjutas, kes luges, milline osa
arhitektuurist kandis ja mis roll eemaldati.

Loendus: katmata 3 leidu, uut baasmudelit 1/3, kaalud
või kood avalikud 3/3, arvulisi skoore 3/3, sõltumatu
kordus 0/3, eesti keel 0/3. Uudised: Ling-3.3-flash,
Hy4.1 Flash, Dory 2.0, LLM-jp-4.2, Neutrino-2,
ETA-RL-27B, MultiVerse, PoirotBench, KVBits,
Superintelligence 1 ja Opus valgujärjestused juba
kaetud, Grok 4.8 ikka ilmumata.

## Allikad

- Good Readers Can Be Poor Writers, arXiv:2612.41143,
  24.12.2026: https://arxiv.org/abs/2612.41143v1
- PlateauTree, arXiv:2612.40521, 24.12.2026:
  https://arxiv.org/abs/2612.40521
- Neo-Omni kaardid ja arhitektuur, Intelligenz Welt,
  27.12.2026:
  https://intelligenz-welt.de/en/articles/neo-omni-beierlab-open-weights-omni/
  https://intelligenz-welt.de/en/articles/neo-omni-architecture-without-encoders/
  https://intelligenz-welt.de/en/articles/neo-omni-benchmarks-eleven-scores/
