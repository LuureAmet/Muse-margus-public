# Pakk 184 — Reflection Beam 1.0 kaart ja Beam 2 eeltreening

Kuupäev: 2026-12-19 13:57 EET. Uudiste kontroll: 19.12 pealkirjad
(Helium, GPT-Live-1.2, Glimmer 1.5, INTELLECT-4, Anthropicu lagi)
on pakkides 161–183 kaetud. Katmata jäi oktoobri mudel, mille nimi
tuli 19.12 uudistes uuesti esile: Reflection AI Beam. Atlases oli
Beam seni ainult teise harness'i võrdlusreana, oma kaarti ei olnud.
See pakk täidab augu ja lisab 08.12 Beam 2 eeltreeningu teate.

## Mudeli kaart

| Väli | Beam 1.0 |
|---|---|
| Nimi | Beam-1.0-501B-A23B |
| Firma / riik | Reflection AI, USA (New York) |
| Teade / kaalud | teade 2026-10-05, kaalud 2026-10-16 |
| Tüüp | instruct, tekst sisse ja välja, kood ja agendid |
| Arhitektuur | sparse MoE, 52 kihti (3 tihedat + 49 MoE), 256 eksperti |
| Parameetrid | 501,3B kokku, 23,4B aktiivne tokeni kohta |
| Kontekst | 1M tokenit kaardil; ühe värava kirjelduses 262 144 |
| Sõnavara | 152k tokenit, muudetud Harmony vestlusmall |
| Eeltreening | 23,8T tokenit veebist ja litsentsitud andmetest |
| Teadmiste piir | 2026-06-30 |
| Juurdepääs / litsents | Apache 2.0, väravata; BF16, FP8, NVFP4 + DFlash2 mustandmudel |
| Äpid / kasutused | Mirror CLI, Reflection API beeta, üle 40 partneri ja integratsiooni tootja loenduses |
| Huvitav omadus | RL skaala: üle 100M rollout'i 4 nädalaga |
| Päritolu | nullist eeltreenitud, tootja väide |
| Staatus | elus; Beam 2 eeltreening valmis 08.12 teate järgi |
| Keeled | peamiselt inglise keel; eesti keel nimetamata |

**Fakt:** aktiivne osa on arvutusena 23,4 / 501,3 = 4,67 protsenti
koguarvust. Eeltreeningu tokenid parameetri kohta on arvutusena
23,8T / 501,3B = 47,5. Mõlemad arvud on kaardi arvudest tuletatud,
mitte eraldi mõõdetud.

**Fakt:** litsents on puhas Apache 2.0 ilma käibepiiri, MaaS-keelu
ja väravata. Kaart ütleb, et destilleerimine, fine-tune,
kvantiseerimine ja merge ei ole keelatud. Atlase käibepiiride
skaalal (pakk 182: 0,5M / 10M / 20M ainult MaaS / 1000M USD) on
Beam seega nullpiiri ots: piir puudub, mitte ei ole kõrge.

## RL on selle mudeli skaalaargument

**Fakt (tootja arvud):** kõrge arvutusega RL jooksis 10 500 GB300
GPU peal 4 nädalat, üle 100M rollout'i, maksimaalne kontekst
asünkroonses treeningus 256K tokenit, umbes 1,3 mld liivakasti
treeningus, hindamises ja ablatsioonides, peaaegu 1M keskkonda.
Keskmiselt 110k samaaegset rollout'i, tipp 883 006 vCPU 23 klastris
GCP ja AWS peal. Kaalude uus versioon jõudis inference-parki
mediaanina umbes 12 sekundiga.

**Fakt (tootja arvud):** stabiilsus hoiti ka ühe päeva vanuste
näidistega, 107 kaaluversiooni taga. Pikkuse karistus oli
juhitav: varases RL faasis paranes skoor lühemate vastustega,
hiljem kasvas pikkus koos agentse võimega. Kasutaja saab
reasoning effort parameetriga sama vahetust juhtida.

**Tõenäoline:** Beam on näide, kus post-training arvutus on
eeltreeningu kõrval teine skaalatelg, mitte viimistlus. Võrdlus
tootja enda tabelis: Inkling 30M rollout'i, MiMo 753k, Beam
üle 100M. Loendusmeetod on tootja oma: rollout on üks
keskkonna läbimine, 80M sellest oli reasoning-eksperdi osa.
Sõltumatut rollout'i loendust ei ole.

**Teooria:** kui RL jätkub ilma platoota, nagu tootja väidab,
siis järgmise põlvkonna piir ei ole baasmudeli suurus, vaid
keskkondade arv ja kvaliteet. Tootja ise ütleb, et andmete
kvaliteedi kompromissid tekitasid platoosid. Registrisse kuulub
seega keskkonna arv mudeli kõrvale, nagu pakis 175 Cascade-3
juures peaaegu 1M keskkonda.

## Kaks Terminal-Benchi, üks nimi

| Mõõtja | Test | Beam |
|---|---|---|
| Reflection, BF16 | Terminal Bench v2.1 | 80,1 protsenti |
| Artificial Analysis, 16.10 | Terminal-Bench 4.0 | 3,0 protsenti |
| Reflection, BF16 | SWE-bench Verified | 81,6 protsenti |
| Reflection, BF16 | SWE-Bench Pro v1 / v2-Hard | 66,1 / 76,5 protsenti |
| Reflection, BF16 | AIME 2026 | 97,7 protsenti |
| Reflection, BF16 | GPQA Diamond | 90,6 protsenti |
| Artificial Analysis v4.3.2 | Intelligence Index | 30, USA avatud mudelite 2. |
| Artificial Analysis | AA-Omniscience hallutsinatsioon | 47 protsenti |
| Artificial Analysis | väljundtokenid ülesande kohta | umbes 26k |

**Fakt:** tootja 80,1 ja sõltumatu 3,0 ei ole vastuolu, vaid eri
testiversioonid. Pakk 68 näitas sama mustrit SWE-bench
järglaste juures: versioon ja harness liigutavad skoori rohkem
kui mudelivahetus. Registris hoitakse testi versioon skoori
kõrval alati.

**Fakt:** tokenisäästu väide peab suuna, mitte kordaja.
Reflection ütleb 3–4x vähem inference-arvutust GLM-5.2 tasemel;
AA mõõtis umbes 2x väljundtokeneid K2 Horizon vastu (26k vs 52k
ülesande kohta) ja indeksi kogukulu 79M tokenit klassi mediaani
140M vastu. Kiirus AA mõõtmisel 324,2 tok/s, hind mediaanina
0,70 / 2,10 USD 1M tokeni kohta pakkujate peal.

**Tõenäoline:** Beam tugevus on agentne töö ja hind, nõrkus
faktiküsimused ilma otsinguta: 47 protsenti hallutsinatsiooni
AA-Omniscience peal. Eesti keele kohta ei ole ühtegi arvu;
kaart ütleb peamiselt inglise keel. Eesti mõõtmine läheb
järjekorda sama protokolliga nagu pakis 59.

## Beam 2: eeltreening valmis, mudelit ei ole

**Fakt (08.12 teade, teisejärguline kokkuvõte):** Beam 2 on
839B MoE, 39B aktiivne, 60 kihti, 8 eksperti 256-st tokeni
kohta, eeltreenitud 30,7T tokenil 32k kontekstiga. Tootja
väidab 2,03x arvutustõhusust esimese Beam baasi vastu,
treeningu goodput 76,9 pealt 92,4 protsendile ilma
tagasikerimisteta (enne 9), skaalaseaduse prognoos 0,3784
baiti/baidi kohta versus mõõdetud 0,3823, umbes 1 protsendi
viga 360,9x arvutuse ekstrapolatsioonil.

**Fakt:** võrdlusbaasid olid tootja enda komplektid: erakood
viiest repot, arXiv pärast 01.11, veeb pärast 14.10. Kolmele
rivalile (Kimi K3.1 Pro, Inkling 2 Small, Amazon Ergo), kellel
baaskontrollpunkti ei ole, tegi Reflection ise fine-tune'i, et
neid üldse mõõta. Tootja tunnistab: vormindatud seadistuses
juhtis Beam 2 Base, toorfailidel juhtis Ergo.

**Teooria:** baasi perplexity võit ei ole valmis mudeli võit.
Midtraining ja post-training on pooleli, kaale, litsentsi ega
kuupäeva ei ole. Beam 1 lugu näitab, et selle labori tulemus
sünnib RL faasis; Beam 2 baasi arv ütleb seega vähem kui
Beam 1 puhul oleks öelnud. Register hoiab Beam 2 rida
eeltreeningu staatusega, mitte release'ina.

## Kokkuvõte

Beam täidab atlases augu: suur USA avatud mudel puhta Apache 2.0
litsentsiga, mille skaalaargument on RL, mitte ainult
eeltreening. Kaks õppetundi registrile: testi versioon skoori
kõrval ja keskkonna arv mudeli kõrval. Beam 2 on lubadus
arvudega, mitte mudel.

## Allikad

- Reflection, Introducing Beam: https://reflection.ai/blog/introducing-beam?utm_source=assurcast&utm_medium=content&utm_campaign=tools&utm_content=reflection-ai-introduces-beam-a-501b-open-weight-ai-model-for-coding-and-agentic-workloads
- Reflection, Beam is now available: http://reflection.ai/blog/beam-is-available
- LLM Match Maker, Beam kaardi ja AA arvude audit koos 08.12 Beam 2 uuendusega: https://llmmatchmaker.com/blog/reflection-beam
- Mudelikaardi peegel: https://huggingface.co/RedHatAI/Beam-1.0-501B-A23B
- Beam 1.0 ülevaade: https://www.aiblogly.com/models/beam-1-0
