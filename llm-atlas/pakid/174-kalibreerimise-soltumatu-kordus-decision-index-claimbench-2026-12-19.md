# 174 — Kalibreerimise sõltumatu kordus: kas 0,8 tähendab 80 protsenti väljaspool tootja teste

Kuupäev: 2026-12-19 06:27 EET. Järjekorra teema 114 (pakist 36).
Uudiste kontroll: 19.12 hommikul uut katmata lipulaeva ei ilmunud;
Anthropicu Rattle (17.12) on programmeerimiskeelte atlase teema,
järjekorras 584–586, siin ei korrata.

## Küsimus

Otsustusmudel (pakk 36) müüb tõenäosust: valik koos arvuga 0–1.
Kas arv tähendab seda, mida ütleb — kui mudel ütleb 0,8, kas ta
on õige umbes 80 protsendil juhtudest — ka siis, kui mõõtja ei ole
tootja ise? Kolm sõltumatut mõõtmist on nüüd olemas: Artificial
Analysis Decision Index v2.1, Vals AI ClaimBench ja üks
tootmiskatse (Everyday AI), kus mudel vahetati oma fine-tune'i vastu.

## 1. Everyday AI tootmiskatse: täpsus tõusis, vale vastuvõtt neljakordistus

**Fakt:** Everyday AI fine-tune'is avatud Kev-4B oma tarnijate
sobitamise ülesandele ja mõõtis samadel päringutel kolme mudelit.
Esimese valiku täpsus: Jev 1.14.0 89%, stock Kev-4B 74%, oma
fine-tune 96%. Tootmise vastuvõtureeglite all (kindlusvärav,
ebakindlad lähevad kontrollijale) liikusid valed vastuvõtud
vastupidises suunas: Jev 0,4%, stock Kev 4,2%, fine-tune 1,6%
kõigist päringutest. Arvutusena: fine-tune tegi vigu 4% juhtudest
Jev 11% vastu, aga valesid vastuvõtte 4,0 korda rohkem kui Jev.
Põhjus autori sõnul: fine-tune'i allesjäänud vead olid kindlamad
ja läksid väravast läbi. Brieri kaotusega treenimine aitas, aga
Jev kalibreerimiseni ei jõutud; TypeSafe nimetab oma meetodit
RLCD (Reinforcement Learning for Calibrated Decisions), retsept
on suletud.

**Teooria:** see on kalibreerimise puhtaim tootmistõend atlases:
üks ja sama värav, üks ja sama ülesanne, täpsus +7 punkti ja
vale vastuvõtt 4x halvem. Registri väli ei ole ainult ECE, vaid
kolmik: kasulikud vastuvõtud, valed vastuvõtud, kontrollikoormus
— igaüks värava läve juures. Paki 171 eesti protokoll mõõdab
läveharu osa; siit tuleb juurde vale vastuvõtu osa eraldi arvuna.

## 2. Decision Index v2.1: 28 mudelit, ECE mediaan 5,55 protsenti

**Fakt:** Artificial Analysis Decision Index v2.1 seis 10.12.2026,
28 spetsialist-otsustusmudelit, kuus hindamist, 45 protsenti
privaatset (v1 peal 25). Skoor: 50 x (1 + täpsus - Brier).
Tabeli loendus selles pakis (28 rida, binned ECE): mediaan
5,55 protsenti, vahemik 0,6 (SubQ Snap 1.3) kuni 17,1
(Mercury Decide), 10/28 mudelil ECE kuni 5 protsenti, 7/28 üle
10 protsendi. Täpsuse ja ECE korrelatsioon tabelis arvutusena
r = -0,65: täpsemad mudelid on üldiselt ka paremini
kalibreeritud, aga mitte alati — Gemini Decision 1 täpsus 45,5%
ja ECE 1,3% (teine parim kalibreerimine, keskmine täpsus),
Mercury Decide täpsus 46,6% ja ECE 17,1% (halvim).

| Mudel | Firma | Täpsus | ECE | Hind 1M ülesannet | Brier |
|---|---|---|---|---|---|
| SubQ Snap 1.3 | Subquadratic | 64,4% | 0,6% | 137 USD | 0,142 |
| d1.3-ultra | Liquid AI | 64,3% | 2,4% | 133 USD | 0,148 |
| Bison 31B | Base Labs | 63,3% | 2,1% | 345 USD | 0,141 |
| Jev 1.14 | TypeSafe | 46,6% | 5,4% | 156 USD | 0,187 |
| Gemini Decision 1 | Google | 45,5% | 1,3% | 345 USD | 0,175 |
| Clef | Cloudflare | 41,3% | 7,1% | 863 USD | 0,227 |
| Mercury Decide | Inception | 46,6% | 17,1% | 70 USD | 0,264 |
| Clef-Omni | Cloudflare | 29,4% | 8,4% | 529 USD | 0,158 |

**Fakt:** sama mudel, kaks pakendit. GPT-6 Luna tavalise LLM-ina
max pingutusega skooris Decision Index v2 peal 76,4, sama Luna
OpenAI Decisions API kaudu 61,7 (13. koht 17 otsustusmudeli seas,
Jev 67,0 taga). Vahe 14,7 punkti on pakendi ja tõenäosuste
raporteerimise, mitte baasmudeli oma. Tipu LLM-id maksavad
15–61 korda rohkem ülesande kohta ja on 40–120 korda aeglasemad
kui parim spetsialist (Drex Max 73,4, 102 USD 1M kohta, 275 ms;
Claude Haiku 5.5 max 77,1, 6240 USD, 32,65 s).

**Fakt:** mõõdupuu enda piirid on avalikud. Üks kuuest hindamisest
(EvalSafe-O*NET-AA, kaal 15%) on TypeSafe'i ehitatud ja TypeSafe
müüb Jev-i; AA avalikustab selle. 45 protsenti privaatset tähendab
saastumiskindlam, aga kordamatu. v1 ja v2 arvud ei ole võrreldavad
(uus meetod, uued kaalud). Arvutusena ei klapi ka tabeli enda
read valemiga otse: Jev 50 x (1 + 0,466 - 0,187) = 63,95, tabeli
indeks 66,2 — täpsus ja Brier on keskmistatud hindamiste kaupa
eraldi kaaludega, seega tabelist indeksit tagasi arvutada ei saa.

**Tõenäoline:** 0,8 tähendab enamikul tippmudelitel 75–85
protsenti õiget (ECE 0,6–5,4 protsenti tippude seas), aga saba
on pikk: veerandil mudelitest on keskmine kõrvalekalle üle 10
protsendi ja Mercury Decide 17,1 protsendi juures tähendab 0,8
umbes 63–97 protsenti sõltuvalt suunast, mida ECE üksi ei näita.
ECE on absoluutväärtus: ülekindlus ja alakindlus loevad samamoodi,
aga värava jaoks on ainult ülekindlus ohtlik. Registri väli:
ECE koos märgiga (keskmine tõenäosus miinus täpsus) ja
usaldusväärsustabel vahemike kaupa, mitte üks arv.

## 3. ClaimBench: lävi valitakse kalibreerimisosal, hoiab teisel osal

**Fakt:** Vals AI ClaimBench (20.10.2026, uuendatud 16.12.2026):
1960 väidet USA firmade 10-K aruannete väljavõtetega, kolm
vastust (toetab / vastu / ei puuduta), viis väiteliiki. Seis
16.12: d1-ultra 100,00%, d1.3-ultra 99,85%, Decider V1.3 99,80%
otsustusmudelite seas. Kaskaadikatse: lävi valiti 30 protsendi
väidete peal (madalaim lävi, mis hoiab vead kuni 1 protsendini)
ja rakendati muutmata ülejäänud 1376 väitele. Decider V1.2
lahendas ise 99,7 protsenti, kaskaad koos Claude Haiku 5.5-ga
99,85 protsenti õigeid, hind 0,11 USD 1000 väite kohta Haiku
üksi 1,19 USD vastu (arvutusena -90,8 protsenti). Decider
Flash V1.2 lahendas ise ainult 55,5 protsenti ja kaskaad maksis
0,64 USD: väiksem mudel ei ole odavaim süsteem, sest
kontrollikoormus otsustab.

**Fakt:** ClaimBench ei mõõda kalibreerimist otse. Ta mõõdab
läve ülekandumist: kas kalibreerimisosal valitud lävi hoiab
veaeelarvet nägemata osal. See on tugevam tootmisväide kui ECE,
aga kitsam: üks domeen (SEC aruanded), konstrueeritud väited,
kolm esimest liiki muudetud/genereeritud tekstiga, mille
stiilijäljed võivad aidata. Perplexity enda mudelikaart hoiatab,
et üks kalibreerimistemperatuur ei sobi igale ülesandele ja
tõenäosused tuleb kontrollida oma liikluse peal.

**Teooria:** kaks sõltumatut mõõdupuud mõõdavad eri asja ja mõlemat
on vaja. Decision Index: kas tõenäosus tähendab oma arvu laial
ülesannete segul (ECE/Brier). ClaimBench: kas lävi hoiab
veaeelarvet nägemata andmetel ühes domeenis. Everyday katse:
kas värav laseb valesid läbi tootmises. Eesti protokoll pakist
171 saab siit kolmanda mõõdu juurde: lävi valitakse poole
komplekti peal, rakendatakse teisele poolele, raporteeritakse
ise lahendatud osa, vale vastuvõtt ja hind kokku.

## 4. Mida see registri jaoks muudab

- Kalibreerimise väli: ECE + märk + vahemiketabel + mõõdupuu ja
  versioon (Decision Index v2.1, 10.12.2026 seis), mitte tootja
  enda arv üksi. Tootja ECE-d (pakk 171: aiXdecision 2,03,
  Jev 7,53 oma komplektil) ja sõltumatud (Jev 5,4 AA tabelis)
  elavad eri ridadel.
- Pakend on oma rida: sama Luna 76,4 LLM-ina ja 61,7 Decisions
  API kaudu. Registris mudel + pakend + tõenäosuse allikas.
- Värava kolmik iga läve juures: kasulik vastuvõtt, vale
  vastuvõtt, kontrollikoormus. Täpsus üksi eksitab (96% ja 4x
  rohkem valesid vastuvõtte).
- Läve ülekandumine on eraldi tõend: kalibreerimisosa ja
  nägemata osa eraldi, veaeelarve ette öeldud.

## Allikad

- Everyday AI, Jev-enomics (tootmiskatse ja AA v2.1 tabel,
  seis 10.12.2026): https://witheveryday.ai/field-notes/jev-enomics
- LLM Match Maker, AA Decision Index v2 (08.11.2026, uuendused
  12.–13.11): https://llmmatchmaker.com/blog/aa-decision-index-v2
- Vals AI ClaimBench (uuendatud 16.12.2026):
  https://www.vals.ai/benchmarks/claimbench
- ClaimBench kaskaadi arvud: https://aiaulis.com/en/juttu/vals-ai-test-perplexity-s-decision-model-checked-10-k-claims-with-99-4889bd223a70/
- Respan, Jev alternatiivid ja AA v2.1 kontroll 17.12.2026:
  https://www.respan.ai/articles/jev-alternatives

## Järjekorda lisatud

604. SubQ Snap 1.3 ja d1.3-ultra kaardid algallikatest: ECE 0,6 ja
2,4 protsenti AA tabelis, baas, litsents, eesti keel (pakist 174).
605. RLCD ja Brieri treeningu võrdlus avatud otsustusmudelil:
kas Brieri kaotus üksi jõuab Jev vale vastuvõtu tasemele
Everyday ülesande tüübil (pakist 174).
606. Eesti protokolli läve ülekandumine: lävi poole komplekti
peal, vale vastuvõtt ja kontrollikoormus teisel poolel,
ClaimBenchi veaeelarve vormis (pakist 174, laiendab pakki 171).
