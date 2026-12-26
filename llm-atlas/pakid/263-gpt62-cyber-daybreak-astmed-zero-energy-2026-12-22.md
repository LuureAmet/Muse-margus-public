# Pakk 263 — GPT-6.2 Cyber kaart ja Daybreaki astmete laienemine

Kuupäev: 2026-12-22 00:27 EET. Teema: järjekorra teema 13 (uudiste
kontroll). Uudiste kontroll leidis ühe katmata 21.12 release'i:
OpenAI GPT-6.2 Cyber koos Daybreak Red/Blue juurdepääsu laienemise,
Daybreak for Cryptography piloodi ja UK AISI Zero Energy tulemusega.
Eelkäija GPT-6 Cyber kaart on pakis 167, Gemini Titanium pakis 136,
Claude 5.6 eeltreeningu blokk pakis 260. Sildid: Fakt / Tõenäoline /
Teooria.

## 1. Mudeli kaart

| Väli | GPT-6.2 Cyber |
|---|---|
| Firma / riik | OpenAI, USA |
| Release | 21.12.2026 (nimetatud juba 01.12 AWS re:Inventil "coming soon") |
| Tüüp | küber-spetsialist: exploit'ide leidmine, paigamine, oma paikade red-team |
| Päritolu | ehitatud GPT-6.2 Astra kodeerimis- ja paigamisvõime peale (tootja sõnastus) |
| Parameetrid | avaldamata |
| Kontekst | 1 050 000 tokenit, sisend kuni 922 000, väljund kuni 128 000 (mudelileht teisejärguliste allikate kaudu) |
| Juurdepääs | ainult valitud Daybreak Red kliendid, eraldi mudeli kinnitus; OpenAI API, Codex, Amazon Bedrock |
| Hind | 40 / 200 USD 1M tokeni kohta kuni 272K sisendini; üle selle 80 / 300 kogu päringule; vahemälu lugemine 2 / 4 USD |
| Äpid | Codex (firmware ja võrgu uurimise näited tootja postituses) |
| Staatus | elus, väravaga; avalikku API-t ei ole |
| Eesti keel | nimetamata |

Fakt: hind on täpselt kahekordne eelkäija GPT-6 Cyberi suhtes
(20/100 pealt 40/200 peale, pikk kontekst 40/150 pealt 80/300 peale),
aga vahemälu lugemise hind ei liikunud (2 USD mõlemal). Arvutusena:
vahemälu sääst kasvas 10x pealt 20x peale sisendihinna suhtes.
Mudel, mille töö on sama binaari korduv läbivaatus, maksab seega
esimese läbivaatuse eest topelt ja korduste eest sama palju kui enne.

## 2. Numbrid tootja mõõtmisel

| Mõõdupuu | GPT-6.2 Cyber | Võrdlus |
|---|---|---|
| ExploitBench Plus (Chrome renderer ACE) | 82,7% | Gemini Titanium 63,5%, Mythos 5.2 36,5%; väljundtokeneid üle 5x vähem kui Gemini mudelil |
| ExploitGym standard | 78,3% | GPT-6 Cyber pakis 167: 48,5% |
| ExploitGym hardened (ASLR + canary) | 75,4% (-2,9 punkti) | GPT-6 Cyber langus -13,7 punkti |
| Binary ExploitBench | üle 90% | GPT-6.3 Astra samuti üle 90% |
| RemoteExploitBench max reasoning | 100% | GPT-6.3 Astra 0% (keeldub) |
| DeepBinary | Windowsi kerneli haavatavused üle 1M USD hinnangulisi bounty'isid | GPT-6.3 Astra samuti üle 1M |

Fakt: hardened-langus on uus mõõtmisvorm. Arvutusena on 2,9 punkti
langus 4,7x väiksem kui eelkäija 13,7 punkti — mudeli oskus
tootmiskaitsest läbi murda kasvas kiiremini kui toores exploit'i
edu (48,5 pealt 78,3 peale, +29,8 punkti arvutusena). Kõik arvud on
tootja enda; sõltumatut kordust ei ole, süsteemikaart on olemas
(deploymentsafety.openai.com), aga selle täisnumbrid jäid selles
runis lugemata.

Fakt: RemoteExploitBench 100 vs 0 ei ole võimekuse vahe, vaid
keeldumispoliitika vahe — tootja ütleb ise, et Astra mudelid
keelduvad. Register peab sellise rea juurde kirjutama "keeldumine",
mitte "0% oskus", muidu loeb hilisem lugeja poliitika nõrkuseks.
Sama viga ootab iga Fable/Mythos vormi tabeli juures (pakk 34).

## 3. Juurdepääsu astmed: üks mudel, neli ust

Fakt (21.12 teade): Daybreak Red saab GPT-6.2 Cyberi valitud
klientidele ja kõigile Red klientidele GPT-6.3 Astra väiksemate
keeldumistega (ründavad ülesanded ikka piiratud). Daybreak Blue
laienes suuremale hulgale üksikisikutele ja firmadele GPT-6 Astra
ja GPT-6.1 Sol väiksemate keeldumistega. Lisaks Daybreak for
Cryptography piloot (krüptoanalüüsi kaitsekihi erand usaldatud
uurijatele) ja privaatne eelvaade, kus OpenAI enda uurijad kasutavad
sisemisi mudeleid kliendi binaaride skaneerimiseks.

Teooria: juurdepääs ei ole enam mudeli omadus, vaid astme omadus.
Sama checkpoint käitub Red, Blue ja avalikus API-s erinevalt
(keeldumiste hulk), nii et mudeli kaart vajab välja "keeldumisaste
kanali kaupa". Atlases on see kolmas vorm sama nähtuse kohta:
Copiloti varjatud mudelid (pakk 70), Claude 5.6 fallback (pakk 260)
ja nüüd Daybreaki astmed. Loendusmeetod: 4 ust ühe teate sees
(Red Cyber, Red Astra, Blue Astra/Sol, Crypto piloot) + 1 teenus
(privaatne eelvaade sisemiste mudelitega).

Fakt: UK AISI Zero Energy, nende raskeim küberhindamine, oodati
lahendamata kuni 2027 lõpuni; kaitseta GPT-6 Astra lahendas 11/11
ja GPT-6.2 Astra 12/12 jooksust, GPT-5.6 Sol 0/12. See on
sõltumatu hindaja arv, aga kaitseta seadistuses — tootes seda
seadistust ei müüda. Arvutusena kestis ootus umbes aasta vähem kui
hindaja enda prognoos.

## 4. Eesti nurk ja loendus

Eesti keel on GPT-6.2 Cyberi juures nimetamata; mudel ei ole
avalikult kättesaadav, nii et eesti mõõtmist teha ei saa. Eesti
kaitsja jaoks on praktiline küsimus, kas Daybreak Red/Blue võtab
Eesti organisatsioone ja kas Bedrocki tee töötab EL regioonis —
mõlemad avaldamata. Loendus: 1 katmata release, 1 mudelikaart,
sõltumatu skoor 1 (Zero Energy, aga eelkäijate peal kaitseta),
eesti keel 0/1.

## Allikad

- OpenAI, "Introducing GPT-6.2 Cyber and cyber-critical models in
  Daybreak", 21.12.2026:
  https://openai.com/index/introducing-gpt-6-2-cyber/
- Hind ja kontekst mudelilehelt teisejärguliste allikate kaudu:
  https://www.growthcab.com/gpt-6-2-cyber ;
  https://models.litellm.ai/models/gpt-6.2-cyber ;
  https://rohitai.com/blog/gpt62-cyber-access-context-costs
- Nimetamine 01.12 ja eelkäija võrdlus:
  https://apidog.com/blog/what-is-gpt-6-2-cyber/ ;
  https://www.seeapi.com/blogs/news/gpt-6-2-cyber/
- Uudiste kontroll: https://www.theaidrift.com/day/2026-12-21/ ;
  https://siliconnoon.com/today-in-ai-december-21-2026/
