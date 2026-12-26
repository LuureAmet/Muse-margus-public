# Pakk 35 — Firmade arvu otsene loendus Epoch CSV-st 2017–2026

Kuupäev: 2026-12-14 22:12 EET run. Järjekorra teema 14 (pakist 11).
Allikas: Epoch AI "Data on AI models", notable_ai_models.csv ja
all_ai_models.csv, alla laetud ja külmutatud 2026-12-14.
Snapshot: notable 1104 rida, SHA-256 algus 5e0ae390; all-models 3738 rida,
SHA-256 algus ce65b2aa. Failid: `hidden_files/llm-epoch/` goal kaustas.
Epoch notable CSV uuendati nende lehel 2026-12-09, all-models 2026-12-11;
notable viimane mudel kuupäevaga 2026-11-10. Detsembri release'id
(GPT-6.3 Astra, Ergo, DeepSeek-V4.1-Flash-1214) ei ole veel sees.
2026 rida on seega poolik aasta, mitte täisaasta.

## Meetod (ilma selleta arv ei kehti)

- **Fakt:** Epoch notable = mudelid, mis täidavad nende märkimisväärsuse
  kriteeriumid (tipptase, üle 1000 viite, miljon igakuist kasutajat või
  ajalooline tähtsus). See ei ole kõigi mudelite loendus.
- Organisatsiooniväli on komaga eraldatud nimekiri. Loendasin kahel viisil:
  **toores** (iga erinev nimekuju eraldi) ja **ühendatud** (Google DeepMind /
  DeepMind / Google Research / Google Brain / Google AI / Google Cloud =
  Google; Meta AI / Facebook AI Research / Facebook = Meta; Alibaba DAMO =
  Alibaba; Cohere Labs = Cohere jne). Ühendamine on minu otsus, nimekiri
  siin kirjas, et saaks korrata.
- Mitme organisatsiooniga mudel annab igaühele täiskrediidi. Seega
  krediitide summa on suurem kui mudelite arv.
- Keele alamhulk = Domain väljal on "Language" (ka multimodaalsed sees).
- 18 notable real organisatsioon puudub; need on loendusest väljas.

## Tabel 1: mudelid ja organisatsioonid aastati (notable)

| Aasta | Mudeleid | Org toores | Org ühendatud | Keelemudeleid | Keeleorg ühendatud | Mudeleid / aktiivne org |
|---|---|---|---|---|---|---|
| 2017 | 55 | 54 | 49 | 19 | 20 | 1,12 |
| 2018 | 37 | 38 | 35 | 24 | 30 | 1,06 |
| 2019 | 68 | 53 | 48 | 39 | 33 | 1,42 |
| 2020 | 50 | 51 | 47 | 29 | 39 | 1,06 |
| 2021 | 79 | 66 | 57 | 38 | 29 | 1,39 |
| 2022 | 91 | 78 | 74 | 47 | 31 | 1,23 |
| 2023 | 119 | 128 | 121 | 76 | 96 | 0,98 |
| 2024 | 99 | 55 | 53 | 78 | 46 | 1,87 |
| 2025 | 111 | 45 | 44 | 93 | 39 | 2,52 |
| 2026* | 105 | 38 | 37 | 95 | 37 | 2,84 |

*2026 poolik: Epochis kuni 2026-11-10, detsember puudu.

## Kuumad leiud

1. **Fakt:** Organisatsioonide arv notable kihis ei kasva, see kahaneb
   pärast 2023 tippu: 121 ühendatud organisatsiooni 2023, siis 53, 44, 37.
   Mudelite arv samal ajal ei kahane (119, 99, 111, 105). Mudeleid ühe
   aktiivse organisatsiooni kohta: 0,98 (2023) pealt 2,84 peale (2026).
   Tipp koondub ühte mõõdetavasse arvu.
2. **Fakt:** 2023 oli koostöö aasta: 119 mudelit, aga 228 organisatsiooni-
   krediiti ja 121 erinevat organisatsiooni. 84 neist 121-st ei esine
   notable kihis ühtegi korda aastatel 2024–2026. Ülikoolidega seotud
   mudelid: 48 (2023) pealt 15, 7 ja 1 peale (2024, 2025, 2026).
   Ainult tööstus: 69 pealt 82, 102, 103 peale.
3. **Teooria:** Kahanemine on osalt päris (ülikool ei treeni enam tippu,
   väike labor ei pääse notable kriteeriumini) ja osalt kirja panemise
   efekt: Epoch lisab uusi mudeleid kiiremini kui vanu koostöömudeleid
   tagantjärele. 2026 ülikooliarv 1 on kindlasti alaloendus, sest detsember
   ja tagantjärele lisamine puuduvad. Suund on tõenäoline, suurus mitte.
4. **Fakt:** Kogu periood 2017–2026: 288 ühendatud organisatsiooni,
   1230 krediiti, 155 organisatsiooni (54%) ainult ühe notable mudeliga.
   Esikolmik krediitidega: Google 199, Meta 86, OpenAI 79. Keele
   alamhulgas 217 organisatsiooni, Google 92, OpenAI 59, Meta 44.
5. **Fakt:** Kontsentratsioon aastati (krediitide osakaal): top 3
   organisatsiooni 20,6% (2023), 23,3% (2024), 39,1% (2025), 36,6% (2026);
   top 10: 36,8%, 50,4%, 63,3%, 65,2%. 2026 top: OpenAI 19, Anthropic 11,
   Alibaba 11, Google 8.
6. **Fakt:** Esmakordselt notable kihis ilmuvad organisatsioonid aastati:
   29 (2017), 13, 26, 22, 20, 26, 58 (2023), 18, 11, 11 (2026). Uute
   tulijate laine oli 2023, pärast seda 11–18 aastas. 2026 uued: Cognition,
   Cursor, Thinking Machines, StepFun, Xiaomi jt (11 kokku).
7. **Fakt:** Riikide krediidid 2026 (poolik aasta): USA 67, Hiina 35,
   Lõuna-Korea 5, Prantsusmaa 2, Singapur 1. 2025: USA 70, Hiina 43,
   Lõuna-Korea 8. Euroopa notable kiht on peaaegu nähtamatu selles
   loenduses — see on Epoch kriteeriumi, mitte Euroopa töö mõõt
   (võrdle pakk 18: Euroopas 27 projekti).
8. **Fakt:** All-models fail (3738 rida, laiem kriteerium) annab teise
   pildi: 2023 525 mudelit / 329 organisatsiooni, 2024 940 / 585,
   2025 593 / 226, 2026 258 / 60. Laiem kiht paljuneb, notable kiht
   koondub. Mõlemad arvud on tõesed, kumbki ei ole "firmade arv".

## Miks oluline

- "Mitu firmat teeb keelemudeleid" vajab alati kihti: notable 37 aktiivset
  organisatsiooni 2026 (poolik), all-models 60, Hugging Face miljonid
  repod (pakk 11). Ilma kihita arv on vale.
- Ülikoolide kadumine notable kihist on atlase sugupuu küsimus: kes
  treenib järgmise põlvkonna inimesi, kui ülikool mudelit ei tee.
- Eesti nurk: ühtegi Eesti organisatsiooni notable kihis ei ole.
  EstLLM ja TartuNLP elavad all-models ja HF kihis. See on kriteeriumi
  piir, mitte töö puudumine. **Fakt** selle snapshoti kohta.

## Uudiste kontroll (14.12 õhtu)

- **Fakt:** Fish Audio Realtime1-Mini 14.12.2026: full-duplex hääleagent,
  35B kokku / 3B aktiivne, avatud kaalud Fish Audio Community License
  all (ühe trackeri teade). Kaart järjekorda.
- DeepSeek-V4.1-Flash-1214 ja Tencent Hy ASR 3.0 juba järjekorras /
  pakkides 32–34 käsitletud.

## Allikad

- Epoch AI, Data on AI models: https://epoch.ai/data/ai-models
- CSV: https://epoch.ai/data/notable_ai_models.csv ja
  https://epoch.ai/data/all_ai_models.csv (külmutatud 2026-12-14)
- Detsembri release'ide tracker: https://beevr.ai/blog/ai-model-releases-december-2026
- Loendus: minu skript snapshoti peal, meetod ülal.
