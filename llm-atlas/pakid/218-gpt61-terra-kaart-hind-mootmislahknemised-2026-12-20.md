# Pakk 218 — GPT-6.1 Terra kaart: pool hind, mõtlemine välja lülitatav, arvud lahknevad

Kuupäev: 2026-12-20 14:42 EET run. Teema: järjekorra ülemine punkt 13,
viimaste päevade uudiste kontroll. 19.–20.12 lipulaevad on pakkides
140–217 kaetud. Katmata jäi OpenAI keskmine aste GPT-6.1 Terra
(26.10.2026): indeksis oli selle kohta 0 mainimist, kuigi mudel on
kataloogides detsembri uudiste nimekirjas. Keskmine aste on huvitav,
sest seal liigub hind kõige kiiremini ja mõõtmisarvud lahknevad
kõige rohkem.

## Kaart

| Väli | Sisu |
|---|---|
| Nimi | GPT-6.1 Terra (`gpt-6.1-terra`) |
| Firma / riik | OpenAI, USA |
| Release | 2026-10-26, asendab GPT-5.6 Terra (09.07.2026) |
| Tüüp | reasoning-mudel kuue tasemega: Off, Low, Medium (API vaikimisi), High, Xhigh, Max |
| Arhitektuur | avaldamata; parameetreid, MoE või dense, tokenizerit ei avaldata |
| Parameetrid | avaldamata |
| Kontekst | 1 050 000 tokenit kokku, sellest sisend kuni 922 000, vastus kuni 128 000 (tootja mudelileht kolmanda osapoole vahendusel); kataloogid kirjutavad 1,0M / 1,05M / 1,1M |
| Teadmiste piir | 2026-06-01 |
| Sisend / väljund | tekst ja pilt sisse, tekst välja; heli ja video ei ole |
| Juurdepääs / litsents | kinnine API; ChatGPT Work ja Codex Plus/Pro/Enterprise/Edu, tasuta plaanis ei ole; tööriistakutsed ainult Responses API kaudu |
| Hind | 1,00 / 5,00 USD 1M tokeni kohta, vahemälu lugemine 0,05, kirjutamine 1,25 (30 min) / 2,50 (12 h); üle 272 000 sisendtokeni kogu päring 2x sisend ja 1,5x väljund; Batch/Flex -50 protsenti, Priority 2x |
| Äpid / kasutused | ekraani lugemine ja tegutsemine, vormide täitmine, joonisest 3D mudel, dokumentide ja piltide töö, rutiinne kood |
| Huvitav omadus | mõtlemise saab välja lülitada (Off), mida GPT-6.1 Sol ja GPT-6 Astra ei luba; arvamine tundmatu vastuse korral 88 protsendilt 38 protsendile |
| Päritolu | GPT-6 perekond, Soli ja Astra all, Luna kohal; oma süsteemikaarti ei ole, hinnang Astra süsteemikaardi lisas |
| Staatus | elus |
| Silt | Fakt, allikad all; lahknevused eraldi märgitud |

## Hind: pool, aga mitte igal real

Loendusmeetod: tootja hinnakiri kolmanda osapoole vahendusel, kontrollitud
16.–20.12 mitmes kataloogis; ARMES müüb sama mudelit oma hinnaga
1,20 / 6,00 ehk arvutusena 20 protsenti peale.

| Rida (USD / 1M) | GPT-5.6 Terra | GPT-6.1 Terra | Suhe arvutusena | GPT-6.1 Sol | GPT-6 Luna |
|---|---|---|---|---|---|
| Sisend | 2,00 | 1,00 | 0,50x | 2,00 | 0,10 |
| Väljund, mõtlemine sees | 12,00 | 5,00 | 0,42x | 10,00 | 0,50 |
| Vahemälu lugemine | 0,20 | 0,05 | 0,25x | 0,10 | 0,01 |
| Vahemälu kirjutamine 30 min | 2,50 | 1,25 | 0,50x | 2,50 | 0,125 |

**Fakt:** "pool hind" kehtib sisendi kohta. Väljund odavnes rohkem
(0,42x) ja vahemälu lugemine kõige rohkem (0,25x). Keskmise astme
majandus liigub vahemälu suunas: korduv pikk juhis maksab 5 protsenti
sisendi hinnast.

**Fakt (arvutusena):** vahemälu kirjutamine tasub ära teisest
lugemisest: 1,25 + 2 x 0,05 = 1,35 vastu 2 x 1,00 = 2,00. 12 tunni
kirjutamine 2,50 tasub ära kolmandast lugemisest:
2,50 + 3 x 0,05 = 2,65 vastu 3,00. Ühe lugemise korral on kirjutamine
kallim kui otse sisend (1,30 vastu 1,00).

**Fakt:** pikkuse kalju 272 000 tokeni peal kehtib kogu päringule.
Arvutusena: 272 000 tokenit maksab sisendina 0,272 USD, üks token
üle piiri maksab umbes 0,544 USD. 350 000 tokeni arhiiviküsimus
maksab sisendina 0,70 USD standardse 0,35 asemel ja jõuab sama
tasemele mudeliga, kellel kaljut ei ole (Claude Sonnet 5.5 näide
0,72 USD kogu töö kohta). Pikk kontekst on reklaamis 1,05M, aga
odav osa lõpeb 272K peal, arvutusena 26 protsendi peal aknast.

**Tõenäoline:** üks kataloog (ARMES) väidab, et vahemälu
kirjutamise astmed on ainult kolmanda osapoole nimekirjades ja
ametlikus hinnakirjas neid ei ole; teised omistavad need tootja
hinnakirjale. Lahknevus on lahendamata, register märgib mõlemad.

## Mõtlemistase on hind, mitte seade

**Fakt (Artificial Analysis mõõtmine, MultiAI vahendusel):** indeksi
skoor ja ülesande hind taseme kaupa: Off 33 / 0,11 USD, Low 36 /
0,05, Medium 41 / 0,10, High 44 / 0,13, Xhigh 45 / 0,19, Max 48 /
0,40. Off maksab Low-st rohkem ja skoorib vähem, sest vastus on
pikem ilma mõtlemiseta kokkusurumiseta. Uus Terra Medium tasemel
(41, 0,10 USD) peaaegu võrdub vana Terra Max tasemega (42,
1,40 USD) arvutusena neljateistkümnendiku hinnaga.

**Fakt:** tokenimaht kasvab tasemega kiiremini kui skoor. AA jooksus
kirjutas Terra Medium tasemel 14M ja Max tasemel 128M tokenit,
arvutusena 9,1x, skoori vahe 7 punkti. Low pealt Medium peale
annab 5 punkti 5 sendi eest ülesande kohta; Xhigh pealt Max peale
3 punkti 21 sendi eest. Tootja enda tabelis on sama kuju: OSWorld
2.1 Low 53,8, Medium 66,7, Max 74,2 protsenti; Terminal-Bench 4.0
Low 24,8, Max 50,3.

**Teooria:** keskmise astme müük ei ole enam mudel, vaid taseme
valik. Sama kaalude komplekt katab 0,05 kuni 0,40 USD ülesande
kohta ehk 8x hinnavahemiku; register vajab skoori ja hinna rida
taseme kaupa, mitte üht arvu mudeli kohta. See jätkab pakkide 13
ja 100 liini: hind lahenduse kohta sõltub pingutusest rohkem kui
tokenihinnast.

## Arvamine ja faktivead

**Fakt (tootja mõõtmine oma eksitavate promptide komplektil):**
faktiveaga vastuste osakaal Low tasemel 53,6 protsendilt 16,7
protsendile, arvutusena -36,9 punkti ja 0,31x; Medium 51,5 pealt
10,1 peale; Max 22,3 pealt 4,3 peale, Soli 4,4 kõrval. Komplekt on
valitud eksitama, nii et arvud kirjeldavad koormustesti, mitte
igapäevast töökindlust.

**Fakt (AA Omniscience):** tundmatu vastuse korral arvab Terra
38 protsenti ajast, vana Terra 88 protsenti, Sol 54 protsenti.
Omniscience skoor 0 pealt 30 peale, Sol 42. Keskmine aste arvab
nüüd vähem kui lipulaevast järgmine aste; keeldumise ja
tunnistamise käitumine on omaette võime, mida tokenihind ei näita.

**Fakt (tootja tabel, Max):** Agents' Last Exam 60,0 (Sol 58,6,
Astra 59,3, ülesande hind 1,01 vastu Astra 7,24 USD), OSWorld 2.1
74,2 (Sol 78,0), MMMU-Pro 85,5 (Sol 86,3), Terminal-Bench 4.0 50,3
(vana Terra 21,5, Sol 55,9), Terminal-Bench Science 0.1 58,3
(Sol 57,0). AA sõltumatu jooks annab Terminal-Bench 4.0 peal 56
protsenti, Soliga võrdselt; tootja 50,3 ja AA 56 on eri harness,
mitte vastuolu.

## Lahknevad arvud kataloogides

Loendusmeetod: kuus kataloogi ja ülevaadet, kontrollitud 10.–20.12.

- **Fakt:** AA Intelligence Index esineb nelja arvuna: 47,0
  (v5), 48 (MultiAI, Max), 48,1 (Benchmark Heaven), 51,0
  (toolist, Max) ja 38 Medium tasemel. Versioon ja tase on osa
  arvust; ilma nendeta on indeks võrreldamatu, sama muster mis
  pakis 92 ja 147.
- **Fakt:** kiirus esineb nelja arvuna: umbes 53 tok/s (ARMES),
  59,3 (AA Medium), 91 (AA, MultiAI vahendusel), umbes 93
  (ARMES teine rida). Vana Terra 137 tok/s: uus on aeglasem ja
  odavam ülesande kohta, sest kirjutab vähem tokeneid
  (umbes 35 000 vastu Soli 38 000 AA ülesande kohta).
- **Fakt:** kontekst esineb kolme arvuna: 922K sisend, 1,05M
  aken, 1,1M kataloogi ümardus. Register vajab sisendi ja akna
  eraldi välja, nagu pakis 203 n-gram tabeli puhul koguarv ja
  aktiivne osa.
- **Fakt:** Epoch ECI 166,8 (vahemik 164,2–169,7), koht 10/134
  hinnatud mudelist; GPQA Diamond 94,3 ja FrontierMath 90,9
  Epoch vahendusel, aga ARMES ütleb, et täpse variandi GPQA ja
  FrontierMath arve avaldatud ei ole. Kaks registrit ei nõustu,
  milline number kuulub sellele mudelile ja milline on päritud
  perekonnalt.
- **Fakt:** süsteemikaart on Astra kaardi lisa, mitte oma kaart;
  küberrisk Critical, 22 severity-3+ lippu 48 690 simuleeritud
  Codexi ülesande kohta (Sol 24, Astra 26) ARMES vahendusel.

**Teooria:** keskmine aste on registri jaoks raskem kui lipulaev:
sama nimi katab kuut pingutustaset, kolme hinnatasandit
(Flex/Standard/Priority), pikkuse kaljut ja edasimüüjate juurdehindlust
(Bedrock 1,10/5,50 ehk +10 protsenti, Vercel fast 2/10). Mudeli
kaart vajab välju: tase, teenustase, kalju piir ja selle osakaal
aknast, vahemälu tasuvuspunkt lugemiste arvuna, arvamisprotsent
ja indeksi versioon.

## Eesti nurk

**Fakt:** eesti keelt üheski allikas nimetatud ei ole; keelte
nimekirja mudelilehel ei ole. Terra on ekraani- ja dokumendimudel,
nii et eesti küsimus on kahekordne: eesti teksti mõistmine ja
eesti liidese peal tegutsemine (käändevormid nuppudel ja
vormiväljadel). Kumbki mõõtmata.

**Teooria:** Medium tase 0,10 USD ülesande kohta teeb eesti
katse odavaks: EstLLM 8 testi Medium ja Max peal näitab, kas
taseme vahe eesti keeles on sama 7 punkti või suurem, nagu
paki 40 tokenimaks ennustab. Protokoll järjekorda.

## Miks oluline

**Teooria:** Terra näitab keskmise astme uut kuju: hind pool,
viga kolmandik, arvamine alla poole, aga kiirus maas ja arvud
kataloogides lahknevad rohkem kui lipulaeval. Võimekus kolib
kaaludest taseme valikusse ja vahemälu majandusse; kes valib
taseme valesti, maksab 8x sama mudeli eest. Register vajab
taseme, teenustaseme, kalju ja arvamise välju iga mudeli kaardile,
mitte ainult keskmisele astmele.

## Allikad

- MultiAI ülevaade, tootja ja AA arvud taseme kaupa: https://multiai.co/blog/gpt-6-1-terra
- ARMES mudelileht, lahknevused ja süsteemikaardi lisa: https://armes.ai/docs/models/openai/gpt-6.1-terra
- Hinnad ja edasimüüjad: https://models.litellm.ai/models/gpt-6.1-terra ja https://www.aimodel.directory/models/gpt-6-1-terra
- Epoch ECI ja benchmarkid: https://info-agent-ia.com/en/models/gpt-6-1-terra/
- Uudiste kontroll 20.12: https://ai.info/daily/2026-12-20 ja https://nhip.verai.vn/en/2026-12-20
