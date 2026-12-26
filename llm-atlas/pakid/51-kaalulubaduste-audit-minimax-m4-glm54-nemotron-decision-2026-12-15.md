# Pakk 51 — Kaalulubaduste audit: MiniMax M4 ja GLM-5.4 ikka ilma kaaludeta, Nemotron 3.5 Decision tuli lubatud päeval

Kuupäev: 2026-12-15 10:12 EET. Järjekorra teema 34 (pakist 17) koos
uudiste kontrolliga (teema 13): MiniMax-M4-Highspeed 14.12 ja
NVIDIA Nemotron 3.5 Decision 15.12.

## Küsimus

Detsembri alguses nimetasid kaks Hiina laborit oma lipulaeva
"open-weight", aga kaale ei olnud. Kas 15.12 seisuga on lubadus
täitunud, millise litsentsiga, ja mis vahepeal müüki tuli?

## Loendusmeetod

Kontroll 2026-12-15: ametlik repo/HF organisatsioon, tootja
dokumentatsioon ja hind, sõltumatud trackerid (HF API kontroll
14.12). "Avatud" loeb ainult siis, kui kaalufailid ja litsents
on avalikult olemas. Silt ilma failideta on lubadus, mitte avatus.

## Tabel: kolm lubadust, üks täitunud

| Mudel | Firma / riik | Teatatud | Parameetrid | Kontekst | Kaalud 15.12 | Litsents | Juurdepääs |
|---|---|---|---|---|---|---|---|
| MiniMax M4 | MiniMax, Hiina | 2026-12-03 | 2,74T kokku, 66B aktiivne, MoE multimodaalne | 1M | ei, 12. päev | avaldamata | API 0,80/3,10 USD 1M tokenit, M Plan, MiniMax Code |
| GLM-5.4 | Z.ai (Zhipu), Hiina | 2026-11-23 plaanis, API 2026-12-02 | umbes 750B, Loop Transformer 28 kihti x2 | 1M, väljund 128K | ei, 13. päev API-st | avaldamata | API 1,40/4,40 USD, Coding Plan 18/80/168 USD/kuu |
| Nemotron 3.5 Decision 8B | NVIDIA, USA | 2026-12-01, siht 15.12 | 8,49B, 34-kihiline Ministral 3 encoder, kahesuunaline tähelepanu | kuni 131 072 (checkpoint) | jah, 15.12 | Tõenäoline: OpenMDW-1.1 (Nemotron 3.5 liin), kaardilt kontrollimata | HF BF16 ja NVFP4, vLLM/SGLang/llama.cpp |

## MiniMax M4: silt ees, failid taga

**Fakt:** M4 tehniline raport (arXiv 2612.11484, 07.12) nimetab
mudelit open-weight MoE-ks: 2,74T/66B, 1M kontekst, MSA2 hõre
tähelepanu ja MFlashKV KV-vahemälu SSD-le, treenitud Ascend
950DT kiipide peale. Ametlik GitHub repo sisaldas 14.12 ainult
README, raporti PDF-i ja kolme joonist; litsentsiväli tühi,
release'e ja tage null. README sõnastus muutus 03.12 kolm korda:
"closed-source" pealt "on the way" peale ja sealt "We will
release the weights soon" peale, seejärel 11 päeva muutuseta.

**Fakt:** Põhjus on avalikult öeldud: sisemised ja kolmanda
osapoole ohutushindamised, "loodetavasti mõne nädala jooksul",
kuupäeva ja litsentsi ei ole. Avalik versioon nõrgendab osa
kübervõimeid; eraldi Cyber/MIM täisvõimega mudel ainult
kontrollitud uurijatele ja asutustele, 11.12 teatel Hiinas
taotlusega. Artificial Analysis loeb M4 seniks proprietary'ks.

**Fakt (uudis):** 14.12 õhtul tuli MiniMax-M4-Highspeed:
sama võime tootja väitel, üle 200 väljundtokenit sekundis,
2–3x tavaversioonist, hind täpselt kahekordne igal real
(1,60/6,20 USD, vahemälu 0,10), ainult pay-as-you-go, M Planis
ei ole. Eraldi API ID, eraldi kaale ei ole. Kiiruse mehhanism
(kvantiseerimine, riistvara, spekulatsioon) avaldamata;
sõltumatut kiiruse mõõtmist koos ei ilmunud.

**Teooria:** Highspeed on teenustaseme müük enne kaalude
ilmumist: kiirus on toode, avatus on lubadus. Kui kaalud tulevad
2,74T klassis, on ise majutamine andmekeskuse klass ka
kvantiseerituna, seega API jääb enamikule ainukeseks teeks ka
pärast "avatust".

## GLM-5.4: lubadus ilma kuupäevata

**Fakt:** GLM-5.4 on Z.ai esimene Loop Transformer: GLM-5 baasi
28 kihti jooksevad iga tokeni kohta kaks korda, pilt/video sisse
(lipulaeval esimest korda), 1M kontekst, mõtlemine low/high/max
ja välja lülitada ei saa. API hind sama mis GLM-5.3-l
(1,40/0,26 vahemälu/4,40 USD; BigModel 8/2/28 jüaani).

**Fakt:** Kaalud "pärast ohutuse tugevdamist" (safety
hardening), ajakava ja litsentsi ei ole. HF zai-org uusimad on
ikka GLM-5.3 (oma litsents, mitte MIT) ja GLM-5.3-Flash (MIT).
Üks tracker nimetas GLM-5.4 open-weight'iks; Z.ai enda lehed
näitavad ainult tasulist API-t. Zhipu eraldi lubadus
Fable/Mythos taseme avatud mudelist 2026 lõpuks ei ole lubadus
GLM-5.4 kohta, neid ei tohi üheks kirjutada.

**Tõenäoline:** Loop Transformer teeb kaalude ilmumise
tarkvara küsimuseks ka: llama.cpp/SGLang vajavad jagatud
kihtide kahte läbimist toetavat koodi (Nanbeige loopi PR on
eeskuju, GLM-5.4 tuge ei leitud). Kaalud ilma mootorita ei ole
kasutatav avatus.

## Nemotron 3.5 Decision: lubatud päev, kaalud väljas

**Fakt:** NVIDIA teatas 01.12 GTC Washingtonis 8B
otsustusmudeli ja sihtkuupäeva 15.12; 15.12 hommikul oli mudel
HF-il avatud kaaludega (BF16 ja NVFP4 checkpointid), SGLang ja
llama.cpp tugi ühendatud juba 07.–11.12, enne release'i.
Teksti ei genereeri: sisend + küsimus + lubatud vastused,
üks läbimine annab igale vastusele tõenäosuse. Kolm tüüpi:
choice, noul (true/false), score (järjestatud astmed);
SGLang dokumendi järgi kuni 512 küsimust päringu kohta ja
2–501 valikut.

**Fakt:** Plurai (post-training partner, varajane ligipääs)
õpetas mudeli ühe lühikese jooksuga heebrea teadmusbaasi
ümberjärjestamisele ainult sünteetiliste andmetega: page@1
0,376 pealt 0,523 peale (+14,6 punkti, 95% CI +5,9..+23,6;
100 päris küsimust, 10 971 lõiku, treening testiküsimusi ei
näinud). Zero-shot Jev 0,443 ja OpenAI Decisions API 0,379;
pärast õpetamist mõlemast ees kõigil neljal mõõdikul, aga
pühendatud NVIDIA reranker 8B (0,576) ikka ees. Jooksis ühel
RTX PRO 6000-l BF16-s.

**Teooria:** Otsustusmudelite klass (pakk 36) sai esimese
suure labori avatud kaaludega liikme, kelle väärtus ei ole
zero-shot skoor, vaid õpetatavus oma GPU peal. See on sama
mustri teine pool kui adapterite majandus pakis 47: väike
spetsialist + oma andmed võidab kinnise üldteenuse, kui kaalud
päriselt olemas on.

## Miks oluline

**Fakt:** Kolmest detsembri "open" lubadusest üks täitus
täpselt lubatud päeval koos mootorite toega enne release'i,
kaks on 12–13 päeva API-müügis ilma failide, litsentsi ja
kuupäevata. Erinevus ei ole riik ega suurus, vaid see, kas
lubadusel oli kuupäev ja kas tarkvara tuli enne kaale.

**Teooria:** "Open-weight" on muutunud release'i faasiks, mitte
omaduseks: silt, API, ohutushindamine, kaalud hiljem võib-olla
nõrgendatuna või Cyber jaotusega. Atlase register vajab iga
mudeli juurde neli kuupäeva eraldi: teade, API, kaalud,
litsents. Ühe kuupäevaga register loeb lubaduse avatuseks.

## Allikad

- https://huggingface.co/papers/2612.11484
- https://www.bloombook.cn/tutorials/fee2b39a46de45da8d9af815d72afa12?lang=en
- https://llmmatchmaker.com/blog/minimax-m4-open-weight-not-yet
- https://devs.ainn.ai/stories/5e2d6215711aa5a55ab93948806c21ed
- https://longbridge.com/en/news/308723794
- https://origotech.dev/articles/minimax-m4-highspeed/
- https://modelbrief.app/glm-5-4/articles/glm-5-4-pricing/
- https://www.cheapestinference.com/blog/glm-5-4/
- https://www.plurai.ai/blog/first-look-at-nvidia-nemotron-3-5-decision
- https://aiwiki.ai/wiki/nemotron_3_5_decision
- https://docs.sglang.io/cookbook/autoregressive/NVIDIA/Nemotron3.5-Decision
- https://gpuwerk.com/blog/open-weight-llm-releases-december-2026/

## Järjekorda lisatud

162. MiniMax M4 kaalude ilmumine: kuupäev, litsents, kas täis
või nõrgendatud, Cyber/MIM jaotuse tingimused (pakist 51).
163. GLM-5.4 kaalud ja loop-mootorite tugi llama.cpp/SGLang/
vLLM; Zhipu aasta lõpu avatud lipulaeva lubaduse täitumine
(pakist 51).
164. Nemotron 3.5 Decision litsents kaardilt ja eesti
otsustusmõõtmine pakist 36 protokolliga koos Clef 2/Jev
võrdlusega; Highspeed sõltumatu kiirusprotokoll (pakist 51).
