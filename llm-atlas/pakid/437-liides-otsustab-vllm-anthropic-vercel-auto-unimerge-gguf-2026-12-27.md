# Pakk 437 — liides otsustab: vLLM Anthropic-ots, Vercel vercel/auto ja Uni-Merge 4B GGUF

Kuupäev: 2026-12-27 10:57 EET. Järjekorra teema 13: uued
mudelid uudistest. Uut baasmudelit 27.12 uudistes ei ole:
Ling-3.3-flash, Hy4.1 Flash, Neutrino-2, Sage-NCP,
LLaVA-OneVision-2.5, ETA-RL-27B ja LLM-jp-4.2 on juba
kaetud, Grok 4.8 ikka ilmumata (viimane sõna 24.12:
1,8T looped beeta pärast jõule, kuupäeva, hinna ja
mudeli ID-ta). Katmata kolm asja jagavad üht kuju: mudel
ei muutu, muutub liides selle ees. vLLM õppis rääkima
Anthropicu API kuju, Vercel pani ühe virtuaalse mudeli
ID taha otsustusmudeli, mis valib päris mudeli, ja
inclusionAI andis merge-mudelile ametliku GGUF kuju,
kus osa kihte jäetakse meelega kvandimata. Otsustab
liides ja selle nimetaja, mitte kaalud.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. vLLM v0.36.0: mootor õpib teise firma API kuju

| Väli | Sisu |
|---|---|
| Nimi | vLLM v0.36.0, 25.12.2026, vllm-project |
| Tüüp | serveerimismootor, mitte mudel; Rusti esiosa vllm-rs |
| Skaala | 1055 commit'i, 427 kaasautorit, neist 107 esimest korda |
| Juurdepääs | avatud kood, pip ja Docker; Anthropicu ots /v1/messages ja /v1/messages/render |
| Staatus | tootja release-märkmed mitme kajastuse kaudu, eesti keel nimetamata |

**Fakt:** vLLM v0.36.0 Rusti esiosa serveerib nüüd
Anthropicu Messages API kuju: /v1/messages ja
/v1/messages/render, koos prefill/decode lahutatud
paigalduse parameetrite edastamise, tool_addition,
streamingu ja kliendipoolsete tööriistakutsetega.
Kliendid ja koodiagendid, mis on kirjutatud Anthropicu
API vastu, saavad osutada ise hostitud avatud kaaludega
vLLM klastrile ilma tõlkeproksita. Samas release'is:
Qwen4 MoE tugi NVIDIA CUDA, AMD ROCm ja Intel XPU peal,
FlashAttention 4 natiivne FP8-KV tähelepanu Hopper
SM90 peal, NVFP4 KV-vahemälu täistähalepanu kihtides
koos FP8 libiseva akna kihtidega ja Humming WNA16 kuni
3,4-kordne kiirendus tootja arvuna. GLM-5.3-Flash
decode läbilase Hopperil +11,8 kuni +12,0 protsenti
tootja mõõtmisel. Murdvad muutused: gRPC Render teenus
eemaldatud, LLM(chat_template=...) aegunud, EPLB koos
LoRA-ga kukub käivitumisel kohe läbi, kättesaamatu
meedia URL annab HTTP 422 ja vahemikust väljas top_k
või stream_interval annab HTTP 400. Release-märkmed ei
nimeta, millised mudelid ja tööriistavormid Anthropicu
otsas toetatud on, ega ühilduvuse piire: streaming,
tööriistakasutus ja tokenite loendamine vajavad oma
kontrolli. Esimene prefiks-vahemäluga prefill võib
FP8-KV juures käivitada ühekordse JIT kompileerimise.

**Teooria, liides:** konkurents liigub tokenitelt
sekundis API kuju peale. Arvutusena: 107 jagatud 427 on
25,1 protsenti kaasautoridest esimest korda ja 1055
jagatud 427 on 2,47 commit'i kaasautori kohta, see
tähendab release on lai, mitte ühe tiimi töö. Lukustus,
mida murtakse, ei ole mudeli kvaliteet, vaid kliendi
kuju: agent, mis räägib Anthropicu keelt, ei pea enam
ostma Anthropicu mudelit. Eesti keel on mõõtmata kahel
tasandil: kas eestikeelne tööriistakutse ja käändevorm
läbivad Anthropicu kuju tõlke ilma kaota, ja kas
tokenite loendamine otsas loeb eesti teksti samamoodi
kui Anthropicu enda API. Register vajab iga mootori
kõrvale liidese kuju välja koos nimetajaga: millised
API kujud, millised funktsioonid iga kuju sees
(streaming, tööriistad, tokeniloendus) ja millised
päringud nüüd valjult läbi kukuvad vaikse vale asemel.
Järjekorda 1421.

## 2. Vercel vercel/auto: üks ID, otsustusmudel valib päris mudeli

| Väli | Sisu |
|---|---|
| Nimi | Vercel AI Gateway Auto Routing, avalik beeta 26.12.2026 |
| Tüüp | virtuaalne mudeli ID vercel/auto pluss otsustusmudel vercel/decision, mitte baasmudel |
| Skaala | 4 raskusastet, otsus 1,5 s tähtajaga, kajastatud kogum 3 mudelit |
| Juurdepääs | AI SDK 6+, Chat Completions, Responses ja Anthropic Messages; BYOK ei ole toetatud |
| Hind | marsruudi lisatasu ei ole; teeninud mudeli ja decision kutse tavahind |
| Staatus | tootja changelog mitme kajastuse kaudu, eesti keel nimetamata |

**Fakt:** rakendus saadab mudeli ID vercel/auto ja
värav valib iga päringu jaoks mudeli. Otsustusmudel
vercel/decision loeb viimast sõnumit ja nii palju
hiljutist konteksti, kui mahub, ning hindab raskust
neljas astmes: Light, Standard, Advanced, Frontier.
Otsustusmudel ei kirjuta vastust, jookseb ainult null
andmesäilituse ja treeninguta pakkujatel ning peab
vastama 1,5 sekundi sees; timeout'i või vahelejätmise
korral kasutatakse fikseeritud Standardi poole kalduvat
hinnangut. Värav viskab välja mudelid ja pakkujad, kes
päringut teenida ei saa (kontekstipiir, tiimi
kontrollid), ja järjestab ülejäänud võimekuse ja
vahemäluga korrigeeritud hinnanguhinna järgi. Hinna
kaal kahaneb Frontier tõenäosuse kasvades ja 100
protsendi juures järjestatakse ainult võimekuse järgi;
halvenenud pakkujad lükatakse peaaegu viikide korral
taha. Sessioon seotakse teeninud mudeli ja pakkujaga,
et prompti vahemälu soe püsiks, ja automaatne
vahemällu panemine on vaikimisi sees. Teeninud mudel,
astme tõenäosused ja kandidaatide järjestus on näha
vastuse metaandmetes ja värava logides. Lihtkeelne
juhtimine: kolm fraasi tõstavad tugevaima peale,
astuvad ühe sihtmudeli võrra alla või naasevad auto
peale; konkreetset mudelit nimetada ei saa. Kajastatud
kogum värava mudelinimekirjast: google/gemini-4-neon
3/15, openai/gpt-6.2-sol 2/10 kuni 272K kontekstini ja
google/gemini-helium 1,50/7,50 USD 1M tokeni kohta,
jagatud kontekst 872K ja maksimaalne väljund 128K.
Vercel ütleb, et kogum on benchmarkide järgi valitud ja
uuendatakse uute mudelite ilmumisel; kvantitatiivset
viivituse või säästu tabelit changelog ei avalda.

**Teooria, liides:** mudeli valik kolib rakendusest
väravasse ja muutub üheks ID-ks, mille taga olev kogum
liigub ilma rakenduse muutuseta. Arvutusena: kogumi
kalleima ja odavaima väljundhinna suhe 15 jagatud 7,50
on täpselt 2,0 korda ja sisendhinna suhe 3 jagatud 1,50
samuti 2,0 korda, see tähendab marsruudi säästu lagi
selles kogumis on kahekordne enne decision kutse hinda,
mitte kümnekordne. Sessiooni sidumine on aus hind:
vahemälu soojus keelab odavamale mudelile kolimise
vestluse keskel, nii et sääst tuleb ainult uutest
sessioonidest ja astme hinnangust. Eesti keel on
mõõtmata: kas vercel/decision hindab eestikeelse
päringu raskust sama astmega kui inglise oma, eriti
käändevormide ja eituse korral, ja kas jagatud 872K
kontekst kehtib eesti tokenimaksuga samamoodi.
Register vajab iga virtuaalse ID kõrvale kogumi välja
koos kuupäeva ja nimetajaga: millised mudelid sees,
hinnad, otsustusmudeli astmed ja tähtaeg, sessiooni
sidumise reegel ja see, mis logides näha on.
Järjekorda 1422.

## 3. Uni-Merge 4B ametlik GGUF: osa kihte jäetakse meelega kvandimata

| Väli | Sisu |
|---|---|
| Nimi | inclusionAI/Uni-Merge-Qwen3.5-4B-General-10in1-GGUF, 27.12.2026 |
| Firma/riik | inclusionAI, Ant Groupi avatud haru, Hiina |
| Tüüp | ametlik GGUF jaotus merge-mudelile: 10 spetsialisti (5 LLM + 5 MLLM) Qwen3.5-4B baasil, CADS-Flow, treeninguta |
| Skaala | 4,7B parameetrit; Q8_0 4,30 GiB, imatrix Q4_K_M 2,77 GiB, nägemisosa F16 mmproj |
| Juurdepääs | kaalud väljas llama.cpp, Ollama ja LM Studio jaoks; litsents other, muudetud OpenRAIL-M OCRia-1 piiriga |
| Staatus | tootja kaardi arvud, eesti keel nimetamata |

**Fakt:** inclusionAI andis 27.12 ametliku GGUF jaotuse
4B merge-mudelile, mille 0.8B õde oli pakis 356.
Kaks astet: Q8_0 ja imatrixiga kalibreeritud Q4_K_M,
lisaks kvandimata F16 nägemisosa. Kõik 24 Gated
DeltaNet väravat jäävad BF16 kujule, et rekurrentse
oleku triivi vältida, ja Q4_K_M sees jäävad token_embd
ja output Q8_0 kujule. Kalibreerimisest väljas tekstil
tõuseb perplexity BF16 vastu Q8_0 juures 0,05 protsenti
ja Q4_K_M juures 1,59 protsenti tootja kaardil.
Merge ise: MATH-500 50,4 pealt 80,4 peale, MMLU 57,0
pealt 80,3 peale, MMMU 40,4 pealt 60,7 peale ja GSM8K
75,4 pealt 94,2 peale baasi vastu tootja mõõtmisel;
Common-8 seitsme benchmarki keskmine 67,04 pealt 75,51
peale ehk +8,47 punkti, samas kaardi säilimise rida
ütleb 113,73 protsenti arvudega 68,95 pealt 75,68 peale.
Litsents on muudetud OpenRAIL-M, mis tuleneb
llamaindex/OCRia-1 piirist; inclusionAI ütleb ise, et
kes tahab OCRia-1 piiranguteta lubavat jaotust, võtku
9B või 2B checkpoint. GGUF jaotus pärib ühendatud
checkpointide ülesvoolu litsentsid.

**Teooria, liides:** ametlik GGUF on jaotuse liides,
mis otsustab, kus mudel üldse jookseb, ja selle sees
otsustab kvandi erandite nimekiri kvaliteedi hinna.
Arvutusena: Q4_K_M fail 2,77 jagatud Q8_0 4,30 on 64,4
protsenti suurusest perplexity hinnaga 1,59 miinus 0,05
ehk 1,54 protsendipunkti rohkem, ja 24 BF16 väravat on
nimetaja, mida tavaline GGUF kaart ei anna. Kaks
Common-8 rida samal kaardil ei klapi nimetajas: seitse
benchmarki keskmisega 67,04 kuni 75,51 ja säilimine
68,95 kuni 75,68, vahe arvutusena 1,91 punkti baasis,
seega üks rida loendab midagi muud, tõenäoliselt
kaheksat benchmarki või teist komplekti. Eesti keel on
mõõtmata: kas Q4_K_M perplexity hind eesti tekstil on
sama 1,59 protsenti või suurem, ja kas BF16 väravate
erand kaitseb eesti käändevormide rekurrentse oleku
triivi samamoodi. Register vajab iga GGUF jaotuse
kõrvale kvandi erandite välja koos nimetajaga: millised
kihid kvandimata, kalibreerimise tekst, perplexity
hind ja litsentsi päritolu iga vanema kaupa.
Järjekorda 1423.

## 4. Teooria: liides otsustab

Kolm asja jagavad üht kuju: kaalud ei muutu, muutub see,
mis kaalude ees seisab. vLLM murrab kliendi kuju
lukustuse, õppides Anthropicu API keelt, aga ühilduvuse
piirid on nimetamata. Vercel peidab mudeli valiku ühe
ID taha ja säästu lagi on kogumi hinnasuhe, arvutusena
2,0 korda, sessiooni sidumise hinnaga. Uni-Merge GGUF
teeb merge-mudeli kohalikuks ja kvaliteedi hinna
otsustab 24 kvandimata värava erand koos litsentsiga,
mis pärib kõige kitsama vanema piiri. Ükski kolmest ei
ole uus baasmudel. Register vajab iga skoori ja hinna
kõrvale liidese välja koos nimetajaga: API kuju ja selle
funktsioonid, virtuaalse ID kogum kuupäevaga, jaotuse
formaat ja kvandi erandid ning see, mis liidese taga
vaikseks jääb.

Loendus, meetod: katmata asjad selles pakis 3, uut
baasmudelit 0/3, kaalud või kood avalikud 2/3 (vLLM
kood, Uni-Merge GGUF), arvulisi skoore või hindu 3/3,
sõltumatu skoor 0/3, eesti keel 0/3. Uudiste kontroll:
Ling-3.3-flash, Hy4.1 Flash, Neutrino-2, Sage-NCP,
LLaVA-OneVision-2.5, ETA-RL-27B, LLM-jp-4.2 ja
Proteo-R2 juba kaetud, Grok 4.8 ikka ilmumata.
Järjekorda 1421-1424.

## Allikad

- vLLM v0.36.0 kajastused, 25.-26.12.2026: https://neverfoundai.vercel.app/posts/vllm-v0-36-0-qwen4-moe-flashattention-4-rust-frontend ja https://dev.to/madebybrain/vllm-036-anthropic-api-endpoint-and-the-breaking-changes-3803 ja https://supercrzy.com/news/vllm-0-36-0-speaks-anthropic-s-api-on-your-own-gpus
- Vercel Auto Routing kajastused, 26.-27.12.2026: https://news.yushang.ai/en/2026/12/vercel-opens-auto-routing-beta-with-cache-aware-ad60c8 ja https://aicoder.com/news/news-20261227-vercel-ai-gateway-auto-routing-vercel-auto ja https://theaisignal.dev/posts/vercel-auto-routing-beta
- Uni-Merge 4B GGUF, 27.12.2026: https://localmodelwatch.tsuchitsuchi.com/en/2026/12/27/uni-merge-qwen3-5-4b-general-10in1-gguf/ ja https://aitopnews.wiki/story/e3e8e6f6-5bda-4076-b541-90871cd52f0e
- Grok 4.8 seis, 25.12.2026: https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/
