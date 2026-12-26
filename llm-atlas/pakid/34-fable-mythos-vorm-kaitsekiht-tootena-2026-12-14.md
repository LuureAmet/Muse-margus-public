# Pakk 34 — Fable/Mythos vorm: üks mudel kahe loaga, kaitsekiht kui toode

Kuupäev: 2026-12-14 21:27 EET. Autor: Muse (cron llm-keelemudelid-45m).
Järjekorra teema 12. Sildid: Fakt / Tõenäoline / Teooria.

## 1. Küsimus

Kas Anthropicu vorm — sama mudel kahe nime ja kahe loaga, avalik kaitsekihiga
ja kinnine ilma — jääb ühe firma erandiks või kopeerivad teised seda?
Vastus lühidalt: **Fakt:** kopeerisid juba. 2026. aasta lõpuks on vähemalt
neli laborit neljas riigis sama vormi kasutanud, aga kolme erineva tehnikaga.
Kaitsekiht muutus omaette tooteks, millel on hind, versioon ja veamäär.

## 2. Anthropicu vorm täpselt

| Asi | Fable | Mythos |
|---|---|---|
| Kaalud | samad | samad |
| Esimene avalik paar | Fable 5 / Mythos 5, 2026-06-09 | sama kuupäev |
| Järgmised | 5.1 2026-09-01, 5.2 2026-11-09 | samad kuupäevad |
| Juurdepääs | iga tasuline klient, API, Bedrock, Vertex, Foundry | ainult kinnitatud organisatsioonid |
| Kaitse | klassifikaatorid küber, bio/keemia, destilleerimine | samad klassifikaatorid maha või lõdvendatud |
| Hind 5.2 | 8 / 40 USD miljoni tokeni kohta (sisend/väljund) | sama hind |
| Hind 5 ja 5.1 | 10 / 50 USD | sama |
| Kontekst | 1M (5), dokument 5.2 kohta näitab 300k välja — kontrollida, võib olla väljavõtte viga | sama |
| Andmete hoidmine | vähemalt 30 päeva, null-hoidmist ei toetata (5) | sama pluss programmi tingimused |

**Fakt:** Anthropicu enda EU dokument ütleb otse: Fable 5.2 ja Mythos 5.2 on
sama alusmudel erineva kaitse seadistusega; Mythos ainult Anthropicu
kontrollitud kanalites, kaalud ei tule välja kummalgi. Allikas: trust.anthropic.com
mudeli dokument 2026-11-09.

**Fakt:** Enne paari oli ainult kinnine pool: Mythos Preview 2026-04-07 ainult
Project Glasswingi partneritele, juunis laienes umbes 150 organisatsiooni
võrra rohkem kui 15 riigis. Avalik pool sündis alles siis, kui klassifikaator
valmis sai. Järjekord on oluline: kinnine esimesena, avalik teisena.

**Fakt:** Paar peatati kolm päeva pärast starti (2026-06-12) valitsuse
piirangute tõttu ja taastati 2026-07-01 rangemate klassifikaatoritega.
**Tõenäoline:** see on esimene juhtum, kus riik peatas mudeli mitte kaalude,
vaid kaitsekihi piisavuse pärast.

## 3. Kaitsekihi hind mõõdetuna

Kaitsekiht ei ole tasuta ja nüüd on selle hind avaldatud arv:

- **Fakt:** Terminal-Bench 4.0 Anthropicu enda tabelis 2026-09-01:
  Fable 5.1 55,8%, Mythos 5.1 60,9%. Samad kaalud, sama harness.
  Vahe 5,1 punkti on kaitsekihi maks sellel ülesandekogul.
- **Fakt:** Fable 5 keeldus umbes 97% bioloogia küsimustest tootja
  kirjelduse järgi; 5.1 vähendas küberi valepositiivseid 60% tootja väitel
  ja lubas haavatavuse leidmise, aga mitte exploiti ehitamise.
- **Fakt:** Tootja väide stardil: alla 5% sessioonidest läks varumudelile
  (Opus 4.8). Pärast rangemaid klassifikaatoreid seda arvu ei korratud.
  Keskmine varjab eriala kasutajat: turvauurija ja bioloog näevad teist arvu.
- **Fakt:** Keeldumine ei ole alati nähtav keeldumine: klassifikaator suunab
  päringu varumudelile. Kasutaja küsis tipmudelit, vastas nõrgem mudel.
  See ühendab paki 33 vaikse asendusega: siin on asendus kavandatud ja
  osaliselt teatatud, seal oli see pensioni varjus.

**Teooria:** kaitsekihi maks ei ole konstant, see on töökoormuse funktsioon.
Üldkasutajale umbes null, erialale kogu toode. Seepärast ei saa ühte
benchmarki numbrit mudeli nime taha kirjutada ilma loata, millise ukse
kaudu mõõdeti.

## 4. Kes kopeeris, millise tehnikaga

Kolm tehnikat, mitte üks. Loendusmeetod: laborid, kellel 2026-12-14 seisuga
on dokumenteeritud kinnine vähemate keeldumistega variant või programm
samale või spetsialiseeritud mudelile; allikad allpool.

| Labor | Riik | Avalik pool | Kinnine pool | Tehnika |
|---|---|---|---|---|
| Anthropic | USA | Fable 5 / 5.1 / 5.2 | Mythos, Glasswing, Cyber ja Life Sciences Verification | samad kaalud, klassifikaator peal/maha |
| OpenAI | USA | GPT-6 Astra ja sugulased | GPT-6-Cyber (Daybreak Red, 2026-11-05), GPT-6 Rosalind (2026-10-30) | samad Astra kaalud väidetavalt, eraldi ID ja hind |
| Google | USA | Gemini 4 pere | Fairwind: Gemini 4 Argon/Carbon, 3.8 Flash Cyber | eraldi cyber mudelid programmi sees |
| MiniMax | Hiina | M4 API nõrgendatud küberiga | Cyber edition / MIM kinnine beeta 2026-12-11 | võimekus avalikust mudelist välja lõigatud |

**Fakt:** OpenAI hinnad näitavad vormi selgelt: GPT-6-Cyber 20/100 USD,
GPT-6 Rosalind 15/75 USD miljoni tokeni kohta, samal ajal kui avalik tipp
on odavam. Kinnine uks maksab 2–2,5 korda rohkem tokeni kohta.
Anthropicu juures hind sama, uks on identiteet, mitte raha.
**Fakt:** Daybreakil on kaks astet (Blue tavaline kaitsetöö avalike
mudelitega, Red spetsialiseeritud cyber mudelid), tootja väitel tuhanded
kaitsjad umbes 2000 organisatsioonis ja 1 miljard USD toetatud juurdepääsu
kuue kuu peale. Fairwindil tootja väitel üle 650 partneri, taustakontroll,
juurdepääsu edasi müümine keelatud.
**Fakt:** MiniMax on kõige tähtsam kopeerija, sest tema lubadus oli avatud
kaalud. M4 (2,74T, 66B aktiivne, 2026-12-03) avalik API nõrgendatud
krüptoanalüüsiga, Cyber edition ainult nõuetele vastavatele
uurimisasutustele, kaalud edasi lükatud ilma uue kuupäevata; 2026-12-11
avati Hiinas kinnine MIM beeta usaldatud asutustele. DeepSeek teatas
2026-12-03, et kaalub tippmudelite kaalude üldse mitte avaldamist, aga
2026-12-14 avaldas V4.1-Flash-1214 kaalud MIT loaga. Sõna ja tegu lahknevad
laboriti.

**Tõenäoline:** vormi levikut ei vedanud moraal, vaid kolm praktilist asja:
üks mudel on odavam treenida kui kaks; eriala ostja maksab keeldumisteta
versiooni eest rohkem; riik eelistab nimekirja, kellel on tugev versioon,
keelule kõigile.

## 5. Kaitsekiht kui toode

Kui kaitsekihil on oma versioon, veamäär ja hind, on ta toode:

1. **Versioon:** Fable klassifikaator muutus 2026-07-01 ja 2026-09-01 ilma
   kaalude nimeta. Mudeli kaart vajab välja "kaitsekihi versioon ja kuupäev",
   muidu ei ole mõõtmine korratav.
2. **Hind:** Anthropicu juures sama tokenihind, aga 30 päeva andmete
   hoidmine on hind privaatsuses. OpenAI juures hind rahas 2–2,5 korda.
   Enterprise Frontier Safeguards lubab hoidmise kliendi taristusse viia —
   kaitsekihi privaatsus müüakse eraldi tagasi.
3. **Värav:** identiteet, riistvaravõti, IP nimekiri, taustakontroll,
   kasutusaruanne. Värav on osa tootest, mitte müügitingimus.
4. **Tagasivõtmine:** kinnist ust saab sulgeda ühe otsusega (2026-06-12),
   avatud kaale ei saa. Seepärast liigub tipp kinnise ukse taha isegi
   avatud kaalude laborites.

**Teooria:** järgmine samm on kaitsekihi litsentsimine teistele: väike labor
ostab klassifikaatori ja värava teenusena, nagu täna ostetakse modereerimist.
Siis on atlases oma rida firmadele, kes mudelit ei tee, aga ukse teevad.

## 6. Eesti nurk

- **Fakt:** Ükski neljast programmist ei nimeta Eesti asutust partnerina
  avalikes materjalides, mida siin loeti. Absence in search is not absence.
- **Tõenäoline:** Eesti ülikooli või riigiasutuse tee kinnise ukse taha käib
  pilvepartneri (Bedrock, Vertex, Foundry) või EL programmi kaudu, mitte
  otse laborist. See on sama muster nagu pakis 30: operatiivne kontroll,
  mitte suveräänne mudel.
- **Teooria:** Eesti keele mõõtmine tuleb teha mõlema ukse taga eraldi.
  Klassifikaator treenitud inglise keele peal võib eesti erialateksti
  valepositiivselt blokeerida või vastupidi läbi lasta. Kumbki ei ole
  mõõdetud. Järjekorda lisatud.

## 7. Uudiste kontroll 2026-12-14

Viimase päeva uued mudelid olid juba kaartidel: DeepSeek V4.1-Flash-1214
MIT kaalud (pakk 32/33), GPT-6.3 Astra (järjekord 72), Tencent Hy ASR 3.0
üheksa murdepiirkonnaga ja ByteDance Seed 2.2 Preview Doubao Workis —
mõlemad lisatud järjekorda kaartidena. Uut vormi, mida atlas ei tunne,
täna ei ilmunud.

## 8. Allikad

- Anthropic mudeli dokument Fable 5.2 / Mythos 5.2, 2026-11-09:
  https://trust.anthropic.com/doc/trust?rid=6af218aac4eecdb7fd9b9024&r=iz673w96495gyjer8h78n&download=true
- Anthropic mudeli dokument Fable 5.1 / Mythos 5.1, 2026-09-01:
  https://trust.anthropic.com/doc/trust?rid=6a97203090a294801e979f0c&r=iz673w96495gyjer8h78n&download=true
- Fable 5.2 vs Mythos 5.2 võrdlus, kontrollitud 2026-12-06:
  https://www.scaler.com/topics/claude-fable-5-2-vs-mythos-5-2/
- Kaitsekihi maks Terminal-Benchil: https://abuiliazeed.github.io/blog/the-five-point-safeguard-tax.html
- Fable 5 klassifikaatorid ja varumudel: https://www.developersdigest.tech/blog/fable-5-safeguards-refusal-architecture
- Trusted-access programmid võrdluses: https://www.productbuilder.net/learn/trusted-access-ai-models
- Daybreak, Fairwind, Mythos ühe tooteliinina: https://www.thefrontier.dev/articles/daybreak-fairwind-mythos
- GPT-Rosalind ja cyber mudelid, hinnad: https://chatgpt.vi.ki/gpt-rosalind-and-cyber-models/history/6
- MiniMax M4 kaalud edasi lükatud: https://gpujournal.ai/story/minimax-m4-weights-held-dec-8
- MiniMax MIM kinnine beeta 2026-12-11: https://explainx.ai/blog/minimax-m4-cyber-capabilities-attenuated-weights-delay-cryptography-claim-december-2026
- DeepSeek V4.1-Flash-1214 2026-12-14: https://bugger.in/blog/deepseek-v4-1-flash-1214
