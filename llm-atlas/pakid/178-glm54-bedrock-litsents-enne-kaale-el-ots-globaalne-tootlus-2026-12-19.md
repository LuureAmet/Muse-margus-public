# Pakk 178 — GLM-5.4 Amazon Bedrockis: litsents enne kaale, EL ots aga globaalne töötlus

Kuupäev: 2026-12-19 09:27 EET. Teema: uudiste kontroll leidis 19.12 hommiku
kokkuvõtetest GLM 5.4 Bedrocki kirje; algallikas näitab, et tegu ei ole uue
release'iga (Bedrock GA 04.12.2026), vaid katmata jaotusvormiga. Järjekorra
teema 163 (GLM-5.4 kaalud ja loop-mootorid) osaline täitmine: kaalude seis
kontrollitud, mootorite osa jääb järjekorda.
Sildid: Fakt / Tõenäoline / Teooria.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | GLM-5.4 (Bedrockis GLM 5.4) |
| Firma / riik | Z.ai (endine Zhipu AI), Hiina |
| Release | 23.11.2026 GLM Coding Planis; avalik API 02.12.2026; Amazon Bedrock GA 04.12.2026 |
| Tüüp | reasoning alati sees, effort low/high/max, vaikimisi max |
| Arhitektuur | Loop Transformer: GLM-5 baasi 28 kihti kaks korda, 78 füüsilist kihti, 106 kihikülastust tokeni kohta (arvutus 26+28+28+24) |
| Parameetrid | umbes 750B skaala, täpne arv ja aktiivne osa avaldamata |
| Kontekst / väljund | 1M tokenit / kuni 128K tokenit |
| Modaliteedid | tekst, pilt, video, fail sisse; tekst välja (Bedrocki kaart: audio ei) |
| Juurdepääs | API ja Bedrock; kaalud avaldamata 19.12 seisuga, kuupäeva ei ole |
| Litsents | oma litsents avaldamata; Bedrocki kaardi järgi kehtib seni GLM 5.3 litsents |
| Äpid | GLM Coding Plan, ZCode, Z.ai Chat, Bedrocki Agents/Flows/Guardrails |
| Huvitav omadus | litsents enne kaale ja EL ots globaalse töötlusega |
| Päritolu | GLM-5 baasi jätkutreening, loop lisab sügavust parameetreid lisamata |
| Staatus | elus, gated GA Bedrockis, kaalud ootel |

Allikad: AWS Bedrocki mudelikaart (loetud 19.12.2026),
https://docs.aws.amazon.com/bedrock/latest/userguide/model-card-zai-glm-5-4.html ;
kaalude seis https://qdna.fr/en/blog/glm-5-4-glm-5-3-flash-comparatif
(uuendatud 12.12.2026) ja https://www.chels.ai/blog/glm-5-4-release-weights-status
(HF kontroll 08.12.2026).

## 2. Kuum leid 1: litsents kehtib enne, kui kaalud olemas on

**Fakt:** AWS-i mudelikaart ütleb sõna-sõnalt: kuni GLM 5.4 litsents on
Hugging Face'is avaldamata, kehtib GLM 5.3 litsents. Kaalude repo
`zai-org` all puudub vähemalt 12.12 kontrollini ja 19.12 uudistes kaalude
ilmumist ei ole; release'ist 23.11 on möödunud 26 päeva, API-st 02.12
17 päeva, Bedrockist 04.12 15 päeva (arvutus kuupäevadest). Võrdluseks:
GLM-5.3 kaalud tulid OpenRouteri API-st 9–10 päeva hiljem
(https://developerscodex.com/china-open-weight-models-licenses/, 11.12.2026).

**Fakt:** GLM 5.3 litsents ei ole MIT. See lubab kasutuse, muutmise,
levitamise ja müügi nagu MIT, aga lisab tingimuse: kui litsentsisaaja või
tema sidusettevõtted peavad Model-as-a-Service äri ja nende 12 kuu käive
ületab 10 miljardit USD, peab enne ärilist kasutust läbima Z.ai
turvaülevaatuse (litsentsiteksti luges senn-tech 25.11.2026,
https://senn-tech.com/en/blog/glm-5-4-loop-transformer-without-open-weights).

**Teooria:** AWS on MaaS pakkuja, mille käive ületab 10 miljardi piiri
mitmekordselt, seega kas turvaülevaatus tehti eraldi kokkuleppena ära või
kehtib Bedrocki jaotusele eraldi leping, mida kaart ei näita. Kaardi
sõnastus "juurdepääs piiratud sobivatele klientidele, võta ühendust AWS-i
kontotiimiga" on selle ahela nähtav ots: litsentsi värav liigub edasi
lõppkliendile sobivuse kontrollina. Miks oluline: registrisse tuleb uus
väli "litsents enne kaale" — avatuse redelil on nüüd aste, kus õiguslik
raam on avalik, aga failid ei ole, ja suurim jaotaja töötab selle raami
sees eraldi väravaga.

## 3. Kuum leid 2: Euroopa ots ei tähenda Euroopa töötlust

**Fakt:** Bedrockis ei ole GLM 5.4-l ühtegi in-region valikut. Kutsuda saab
ainult kahe profiiliga: `us.zai.glm-5.4` (geo, marsruut USA sees) ja
`global.zai.glm-5.4` (marsruut üle maailma). Kaardi regioonitabeli loendus
meetodiga (tabeli read, loetud 19.12.2026): kokku 31 lähteregiooni, neist
geo profiiliga 4 (kõik USA), ainult global profiiliga 27. Euroopa
lähteregioone on 8 (Frankfurt, Zürich, Stockholm, Milano, Hispaania,
Iirimaa, London, Pariis) ja kõigil kaheksal on geo "ei", global "jah".

**Fakt:** hinnavahe on andmepaiknemise hind arvuna: global 1,40/4,40 USD
1M tokeni kohta, US geo 1,54/4,84 ehk arvutusena täpselt +10 protsenti
mõlemal suunal. Vahemälu lugemine 0,26 on arvutusena 18,6 protsenti
sisendhinnast, kirjutamine 1,75 ehk 1,25x sisend. Z.ai oma API hind on
sama mis Bedrock global (1,40/0,26/4,40), seega Bedrocki lisatasu ei ole
mudeli, vaid marsruudi ja konto eest.

**Tõenäoline:** Eesti avaliku sektori või EL andmepaiknemise nõudega
kasutaja jaoks on GLM-5.4 Bedrockis kasutamiskõlbmatu ka siis, kui ta
kutsub Frankfurdi otsa: päring siseneb Euroopas, töötlus võib toimuda
ükskõik kus 31 regiooni hulgas. Kontrast pakiga 112 (Bürokratt, Azure
tenant Riigipilve kaudu) ja pakiga 113 (UK MoD operatiivne suveräänsus
lahtiühendamise testina): siin on suveräänsuse test läbikukkunud juba
marsruudi tasemel, enne mudeli enda küsimust. Registri väli: lähteregioon
ja töötlusregioon eraldi, mitte üks "saadavus Euroopas" linnuke.

## 4. Kuum leid 3: kvoodi põletamine ja effort'i hind

**Fakt:** Bedrocki kaardi järgi põletab 1 väljundtoken 10 tokenit konto
kvoodist (burndown rate 10x). Reasoning on alati sees ja vaikimisi max,
välja lülitada ei saa; effort low/high/max on ainus pidur.

**Fakt:** Artificial Analysisi mõõtmisel (14.12.2026, indeksi v5) on
GLM-5.4 skoor ja hind ülesande kohta: Max 42 ja 5,08 USD, High 36 ja
3,30 USD, Low 31 ja 2,71 USD
(https://www.numbericle.com/news/glm-54s-140440-price-works-out-to-271-to-508-per-task-and-the-weights-arent-out-3157/).
Arvutusena: Max maksab Low'st 1,87x rohkem ja annab +11 punkti; High
annab Maxist -6 punkti 35 protsenti odavamalt. Vaikimisi max tähendab,
et vaikimisi ostetakse kalleim rida.

**Teooria:** 10x kvoodipõletamine koos alati-sees reasoninguga teeb
kvoodist tegeliku hinna: konto limiit saab otsa väljundtokenite, mitte
sisendi pealt, ja max vaikimisi kiirendab seda. Miks oluline: hinna
registrisse tuleb kvoodi kordaja oma veeruna tokenihinna kõrvale, muidu
näeb 1,40/4,40 odavam välja kui kasutus tegelikult lubab.

## 5. Eesti nurk

**Fakt:** eesti keelt GLM-5.4 kaardil ega Z.ai dokumentides nimetatud ei
ole; keelte nimekirja ei ole avaldatud. Eesti number puudub, nagu pakis 59
Qwen4/DeepSeek/Kimi puhul. Mõõtmine on võimalik API kaudu sama protokolliga,
aga Bedrocki tee on sobivuse värava taga ja global marsruudiga; Z.ai oma
API või OpenRouter on mõõtmiseks otsem tee. Konto loomine on Marguse
otsus, selles pakis kontot ei loodud.

## 6. Arvud koos loendusmeetodiga

- Regioonid: 31 lähteregiooni AWS kaardi tabelist ridade loendusena
  (19.12.2026): geo 4, ainult global 27, in-region 0; Euroopa otsi 8,
  neist geo 0.
- Päevad kaaludeta: release 23.11 → 19.12 = 26 päeva; API 02.12 → 17;
  Bedrock 04.12 → 15 (kuupäevade vahe). Eelmine põlvkond GLM-5.3: kaalud
  9–10 päeva pärast API-d (developerscodex 11.12 mõõtmine).
- Hind: global 1,40/4,40, US geo 1,54/4,84 (+10 protsenti arvutusena),
  vahemälu lugemine 0,26 (18,6 protsenti sisendist), kirjutamine 1,75.
- Effort: AA indeks 42/36/31 ja hind ülesande kohta 5,08/3,30/2,71 USD
  (Max/High/Low, AA mõõtmine 14.12.2026).
- Kvoot: väljundtoken põletab 10 kvooditokenit (AWS kaart).

## 7. Järjekorda lisatud

- GLM-5.4 kaalude ilmumine: kuupäev, litsentsi tekst versus GLM 5.3
  ajutine kehtivus, kas MaaS 10 mld turvaülevaatus jääb; loop-mootorite
  tugi llama.cpp/SGLang/vLLM (teema 163 jätk).
- Litsents-enne-kaale mustri loendus registris: mitmel detsembri mudelil
  on õiguslik raam avalik enne faile ja milline värav liigub lõppkliendile.
- Lähteregioon versus töötlusregioon: Bedrocki mudelite loendus, kus EL
  ots on ainult global profiiliga, meetodiga kaardi tabelist.
