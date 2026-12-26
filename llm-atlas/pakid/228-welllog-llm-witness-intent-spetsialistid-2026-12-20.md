# Pakk 228 — WellLog-LLM ja Witness Intent: spetsialist võidab üldmudeli, aga tõend erineb

Kuupäev: 2026-12-20 22:12 EET run. Teema: uudiste kontroll (järjekorra teema 13).
20.12 lipulaevad on juba pakkides 140–227. Kahelt varasemalt detsembri päevalt
jäi kaardita kaks spetsialiseeritud mudelit, mis väidavad sama asja eri
tõendiga: WellLog-LLM (17.12, puuraugu mõõtmiste tõlgendamine) ja
Witness Intent (16.12, ettevõtte kaitsekiht). Üks avaldab meetodi ja
kontrolli, teine ainult tootja skoori. See vahe on paki sisu.

Sildid: **Fakt** = algallikas ütleb, **Tõenäoline** = järeldus mitmest
allikast, **Teooria** = minu tõlgendus. Arvutused on märgitud sõnaga
"arvutusena".

## 1. Mudelite kaardid

| Nimi | Firma/labor | Riik | Release | Tüüp | Parameetrid | Juurdepääs/litsents | Äpid/kasutus |
|---|---|---|---|---|---|---|---|
| WellLog-LLM-3.7B / 7B / 27B | MBZUAI + Inception42 | Araabia Ühendemiraadid | 2026-12-17 (arXiv 2612.29327, ICLR 2027 vastu võetud) | domeenispetsialist, puuraugu logide tõlgendamine | 3,7B / 7B / 27B (selgrood K2-Horizon-3.7B, K2-Horizon-7B, Qwen3.5-27B) | andmestik HF-il (EnergyAI-MBZUAI/WellLogBench), Petrophys avatud koodina; mudelite kaalude litsentsi artiklis ei nimetata, HF-i paberilehel seotud mudelit ei ole | nafta- ja gaasitööstuse petrofüüsika: süsivesinike tsoonid, varud, puuraugu lõpetamine |
| Witness Intent (+ Witness Context) | WitnessAI | USA (Mountain View) | 2026-12-16 | kaitsekihi klassifikaator, kavatsuse lugemine | avaldamata | kinnine platvorm, demo kaudu; käitumisreegleid litsentsitakse ka teiste riistvarale/SaaS-ile; hind avaldamata | ettevõtte inimeste ja agentide valitsemine, Claude'i skillide ja MCP kontroll |

**Fakt:** WellLog-LLM ei ole uus eeltreening. Kolm avatud selgroogu
läbivad sama retsepti: DPO, siis GRPO, siis GRCO. GRCO ei muuda kaale:
see destilleerib jooksu kontrastid loomuliku keele reeglite raamatukokku,
mis lisatakse prompti järelduse ajal. Igal selgrool on oma raamatukogu.

**Fakt:** toores LAS-fail (puuraugu mõõtmised) võib olla üle 2M tokeni
ja üle 30 omavahel seotud kõvera. Petrophys teeb sellest struktureeritud
konteksti ja Dynamic Feature Selection (DFS) lõikab mudelile antavat
konteksti kuni 70 protsenti. Arvutusena: 2M tokeni pealt jääb pärast
70 protsendi lõiget umbes 600k tokenit — ikka pikk kontekst, mitte
lühike küsimus.

**Fakt:** Witness Intent ühendab tootja sõnul mitu varasemat eraldi
mudelit üheks käitumuslikuks keelemudeliks, mis teeb poliitika kontrolli,
jailbreak'i avastuse ja riskianalüüsi ühe läbimisega, eelkäijast vähem
kui poole ajaga. Poliitika kirjutatakse lihtsas inglise keeles ja mudelit
ei treenita ümber. Sama tegevus võib ühe tiimi jaoks olla töö ja teise
jaoks andmeleke — otsus sõltub rollist, mitte sõnastusest.

## 2. WellLogBench: mõõdupuu on kallim kui mudel

**Fakt:** WellLogBench on 1075 eksperti kontrollitud küsimuse-vastuse
paari 40 avalikust puuraugust kolmes basseinis (Geolink Põhjameri 667,
COSTA Lähis-Ida karbonaat 271, Taani kriit 137), kuus petrofüüsika
kategooriat, kolm arutlustaset (üks formatsioon, formatsioonide võrdlus,
mitme puuraugu süntees). Jaotus 646 avalikku ja 429 privaatset.
Ekspertide ülevaatus üle 1000 tunni. Arvutusena on see vähemalt
55,8 minutit eksperdiaega ühe paari kohta.

**Fakt:** küsimused genereeris Gemini 2.5 Pro ekspertide mallide järgi,
auditeeris GPT-5, parandasid vanempetrofüüsikud. Hindamine on kahe
kohtunikuga: põhiline kohtunik (GPT-5) võrdleb vastust eksperdi
viitega ilma pika logikontekstita, arvulise täpsuse kohtunik
(Qwen3 Next 80B A3B) loeb ka logisid. 13 alamõõdikut neljas rubriigis,
Overall kaaludega 40/20/20/20.

**Fakt:** kohtuniku kontroll on avaldatud. Eksperdid hindasid pimesi
50 vastusepaari: eksperdi ja LLM-kohtuniku absoluutse kokkuleppe
ICC(A,1) = 0,721, ekspertide omavaheline 0,765 — vahe ainult 0,044.
Sama 11 mudeli skoorimine kolme teise kohtunikuga andis mudelite
järjestuse Spearmani rho vähemalt 0,96 ja top-3 ei muutunud.
Avaliku ja privaatse jaotuse skoorid erinevad WellLog-LLM variantidel
kuni 0,1 punkti.

| Mudel | Overall (täis / avalik) | Parameetrid | Märkus |
|---|---|---|---|
| GPT-5.6 Luna (high) | 71,4 / 71,8 | kinnine | tabeli juht, tootja mõõtmine artiklis |
| DeepSeek V4.1 Flash | umbes 67,6 privaatsel / 67,4 avalikul | 763B | avatud kaalud |
| WellLog-LLM-27B | 66,9 / 67,0 | 27B | arvutusena 28,3x väiksem kui DeepSeek |
| WellLog-LLM-7B | umbes 66 / 66,6 | 7B | arvutusena 109x väiksem kui DeepSeek |
| WellLog-LLM-3.7B | avalikul 64,6 | 3,7B | Kimi-K2.6 (1T) tasemel artikli sõnul |
| Gemini 2.5 Pro | avalikul 65,8 | kinnine | 7B variant on temast ees |

**Fakt:** järeltreening tõstab iga selgroo Overall skoori 9–11 punkti.
Avalikul jaotusel: 27B 58,1 pealt 67,0 peale, 7B 57,9 pealt 66,6 peale,
3,7B 54,4 pealt 64,6 peale. GRCO osa sellest on väike: +0,9 / +0,7 /
+0,7 punkti. Vale järelduse määr langeb umbes poole võrra
(31,1–43,4 protsendilt alla), arvulised vead jäävad 0,3–0,6 protsendi
juurde. Stiil on nõrgim rubriik: kasu on sisu, mitte sõnastus.

**Teooria:** siin ei võida väike mudel suurt. Võidab paar
"struktureeritud kontekst + ekspertide mõõdupuu + järeltreening".
DFS lõikab sisendit kuni 70 protsenti enne, kui mudel midagi teeb, ja
Petrophys teeb arvutused korratavalt väljaspool mudelit. Registri
kaardile kuulub seega spetsialisti juurde kontekstitehase rida: kes
teeb toorandmest mudeli sisendi ja kui palju tokenit see ära lõikab.
Sama muster oli pakis 213 SpannerCG juures (koodigraaf lõikab tokeneid)
ja pakis 224 Quokka juures (jäägi ennustamine). Kolm eri domeeni, üks
mehhanism: sisendi kuju on pool mudelist.

**Tõenäoline:** kaalude puudumine HF-i paberilehel ja litsentsi
nimetamata jätmine tähendab, et täna on avatud andmestik ja kood, mitte
mudel. "Avatud selgrood" ei ole sama mis avatud tuletis — sama lõhe
mis pakis 62 EuroLLM1.5 SFT ja pakis 190 SiliconCoderi juures.

## 3. Witness Intent: sama väide, tootja mõõdupuu

**Fakt:** tootja enda testis on riskianalüüsi F1 keskmine 94,4 sajast
kümnel benchmarkil. Lähim avatud rivaal NVIDIA Nemotron 3.5 Content
Safety 88,3 (arvutusena vahe 6,1 punkti), OpenAI gpt-oss-safeguard
76,9 (vahe 17,5 punkti). Testiti ka Mistrali, Alibaba, IBM-i ja Meta
mudeleid, kokku kaheksa avatud rivaali. Sõltumatul MLCommonsi
AILuminate benchmarkil on vahe väiksem: 92,6 vastu 90,8, arvutusena
1,8 punkti.

**Fakt:** suurim väljatoodud vahe on kahjulikud palved luuletuste ja
lugude kujul: 91 vastu parima rivaali 55. See test on tootja oma
76 prompti. Arvutusena on 76 prompti juures ühe prompti kaal
1,3 protsendipunkti ja 36 punkti vahe tähendab umbes 27 prompti —
suur vahe, aga väike nimetaja ja tootja valitud komplekt.

**Fakt:** istutatud juhiste avastus sõltub poliitika sõnastusest
rohkem kui mudelist. Üldise poliitikaga 43 protsenti, e-posti assistendi
poliitikaga 96 protsenti samal avalikul benchmarkil (vahe 53 punkti).
Dokumendilugeja agendi poliitika tõstis teise benchmarki 74 pealt
98 peale (vahe 24 punkti).

**Teooria:** see on paki kõige olulisem arv ja see ei ole mudeli kohta.
Kaitsekihi skoor on poliitika teksti funktsioon: sama mudel, sama
benchmark, 43 või 96 protsenti sõltuvalt sellest, kas poliitika
kirjeldab konkreetset tööd. Register, mis salvestab kaitsekihi F1
ilma poliitika tekstita, salvestab numbri, mida ei saa korrata.
WellLogi pool on sama asi teistpidi: GRCO reeglite raamatukogu on
poliitika tekst, mis annab +0,7–0,9 punkti, ja autorid avaldavad selle
koha retseptis. Üks pool mõõdab poliitika mõju ja ütleb selle välja,
teine müüb seda mudeli omadusena.

**Fakt:** platvorm katab tootja sõnul üle 900 000 töötaja ja agendi.
Rahastus: 27,5M USD mais 2024 (Google Ventures, Ballistic Ventures),
58M USD jaanuaris 2026 Sound Venturesi juhtimisel koos Agentic
Security lansseerimisega. Parameetrid, kontekst, hind, keeled ja
viivitus on avaldamata. Eesti keelt ei nimetata kummalgi mudelil;
Witnessi poliitika keel on nimetatud inglise keelena.

## 4. Võrdlus registri jaoks

| Väli | WellLog-LLM | Witness Intent |
|---|---|---|
| Väide | 7B jõuab 763B tasemele | 6,1 F1 punkti ees lähimast avatud rivaalist |
| Mõõdupuu omanik | autorid, aga ekspertide kontroll ja privaatne jaotus avaldatud | tootja; üks sõltumatu benchmark (AILuminate) väiksema vahega |
| Nimetaja | 1075 paari, 40 puurauku, üle 1000 eksperditunni | 10 benchmarki nimetamata suurusega, luuletuste test 76 prompti |
| Kohtuniku kontroll | ICC 0,721 ekspertide 0,765 vastu, kolm asenduskohtunikku rho vähemalt 0,96 | ei avaldata |
| Sisendi kuju | Petrophys + DFS, kuni -70 protsenti tokeneid | poliitika tekst rolli kohta, +53 punkti avastust |
| Avatus | andmestik ja kood avatud, kaalud/litsents nimetamata | kinnine platvorm, demo, litsentsimine teistele toodetele |
| Hind | avaldamata (uurimistöö) | avaldamata (demo) |
| Eesti keel | ei nimetata | ei nimetata, poliitika inglise keeles |

**Teooria:** detsembri spetsialistide laine (pakid 36 otsustusmudelid,
129–132 kaitsekihid, 190 SiliconCoder, 223 OTel) jaguneb kaheks
tõendiklassiks. Esimene klass avaldab mõõdupuu ehituse ja kohtuniku
vea — WellLogBench on selle puhtaim näide seni, sest eksperditundide
arv ja ICC on välja kirjutatud. Teine klass avaldab ainult skoori ja
rivaalide nimed. Registrisse kuulub väli "mõõdupuu omanik ja kohtuniku
kontroll", muidu seisavad 66,9 ja 94,4 kõrvuti nagu sama liiki arvud.
Nad ei ole.

**Tõenäoline:** Eesti nurk mõlemal puudub ja see on struktuurne.
WellLogi andmed on Põhjameri, Lähis-Ida ja Taani puuraugud — Eesti
põlevkivi ja fosforiidi logid ei ole sees, kuigi Taani kriit on
geoloogiliselt lähim. Witnessi poliitika inglise keeles tähendab, et
eesti ettevõtte reeglid tõlgitakse enne kontrolli, ja tõlke viga
läheb kaitsekihi skoori sisse mõõtmata.

## 5. Järjekorda

768. WellLog-LLM kaalude ja litsentsi ilmumine HF-il; Petrophys
litsents ja DFS kordus eesti geoloogilisel logil (põlevkivi puurauk),
kontekstitehase rida registrisse koos SpannerCG ja Quokkaga (pakk 228).
769. Witness Intent sõltumatu kordus: AILuminate täistabel, poliitika
teksti mõju eesti keeles (inglise poliitika vs eesti poliitika vs
tõlgitud poliitika) paki 130 protokollil, hind ja viivitus demo
asemel avaldatuna (pakk 228).
770. Mõõdupuu omaniku ja kohtuniku kontrolli väli registrisse:
detsembri spetsialistide loendus kahe tõendiklassi kaupa meetodiga
(pakk 228, ühendab pakid 30, 106 ja 174).

## Allikad

- WellLogBench artikkel, arXiv 2612.29327 (17.12.2026, ICLR 2027):
  https://arxiv.org/abs/2612.29327v1 ja täistekst
  https://arxiv.org/html/2612.29327
- HF paberileht, seotud mudelit ei ole:
  https://huggingface.co/papers/2612.29327
- WitnessAI teade 16.12.2026:
  https://witness.ai/resources/witnessai-introduces-first-language-model-trained-to-understand-and-govern-human-and-agentic-behavior/
- SiliconANGLE 16.12.2026, tootja testide arvud ja AILuminate:
  https://siliconangle.com/2026/12/16/witnessai-launches-model-to-spot-when-people-or-ai-agents-break-company-policy/
- Uudiste kontroll 20.12: https://ai.info/daily/2026-12-20 —
  lipulaevad juba pakkides 140–227, uut kaardita lipulaeva ei ilmunud.
