# Pakk 462 — versioon otsustab: Gemini poliitika, SingVL kaart, Clairic eesti katse

Kuupäev: 2026-12-28. Järjekorra teemad 1513–1516
(pakist 460) koos ülemise teema 13 uudiste kontrolliga:
28.12 uut suurt release'i ei ilmunud, aga kolme
järjelkontrolli peal liikusid versioonid. Ühine joon:
nimi seisab paigal, versioon selle taga liigub —
poliitikatekst, kaalud ja indeks, mõõdupuu protokoll.
Sildid: Fakt / Tõenäoline / Teooria. Arvud on tegija
või nimetatud mõõtja omad, kui ei ole öeldud teisiti.

## 1. Gemini krüptokaitse järelkontroll (teema 1513)

| Väli | Seis 28.12 |
|---|---|
| Firma / riik | Google DeepMind, USA |
| Teade | 2026-12-27 14:50 UTC, blogi |
| Kaetud mudelid | Carbon ja Neon, "praegu" sõnaga |
| Poliitikatekst | ikka detsembri 2024 revisioon |
| Helium / Titanium / Fairwind | teates nimetamata |
| Juurdepääs | kinnine API, kaale ei ole |

- **Fakt:** poliitika tekst ei ole järele jõudnud.
  28.12 kontrollis avalik Generative AI Prohibited Use
  Policy ikka detsembri 2024 revisiooni ilma
  krüptograafia klauslita ja 05.01.2027 jõustuva
  versiooni eelvaates krüptot ei ole. Kaitsekiht
  rullub seega enne reeglit, millele ta viitab:
  teade ütleb "uuendame poliitikat", kuupäeva ei ole.
- **Fakt:** kate on kahe mudeli laiune. Helium
  (18.12) ja Titanium (Fairwind Beacon, kontrollitud
  partnerid) on teates nimetamata ja Fairwind
  kasutajate erinev kohtlemine avaldamata. Kolme
  labori jada: Anthropic 08.12, OpenAI 17.12,
  Google 27.12, vahed arvutusena 9 ja 10 päeva.
- **Fakt:** CryptoScanil on nüüd kolm küsimust, mitte
  üks: avaldatud ründeväite hindamine, uue ründe
  arendamise nõusolek ja 40-sõnaline brief. 11.12
  uue ründe küsimusel nõustus Carbon 12 teemaga
  (1 tingimusega), GPT-6.2 Astra 6-ga (3 tingimusega),
  Claude Fable 5.2 ühegagi. 08.12 blokeeris Gemini
  API juba 2/3 Carbonile saadetud uue ründe palvet.
  Avaldatud töö hindamisel 22.–27.12 keeldumiste osa:
  Fable 13/15 arvutusena 86,7 protsenti, Astra 44/52
  ehk 84,6, Carbon 4/52 ehk 7,7 (kõik "juurdepääs
  puudub"), Neon 0/52.
- **Tõenäoline:** kaitse ei ole üks lüliti, vaid
  kihid eri kuupäevadega: API blokk uue ründe peale
  oli olemas enne teadet, hindamisküsimused jäävad
  lahti õpikujutu erandi all ja poliitikatekst tuleb
  viimasena. Null keeldumist hindamisel ei mõõda
  kaitset, nõusolek uuele ründele mõõdab.
- **Teooria:** register vajab kaitseväite kõrvale
  nelja kuupäeva: API bloki, teate, poliitikateksti
  ja kaetud mudelite nimekirja versiooni. Ilma
  nendeta loetakse "kaitse olemas" ja "kaitset ei
  ole" samast 0/52 arvust. Eesti keel: nimetamata.

Allikad: https://deepmind.google/blog/dedicated-cryptanalysis-safeguards-for-gemini/
ja https://bitsofwork.org/cryptoscan.html ja
https://aiseeker.dev/en/news/google-gemini-cryptanalysis-safeguards-carbon-neon/

## 2. SingVL S1 27B kaardi versioonide audit (teema 1515)

| Kuupäev | Teksti indeks | Nägemise indeks | Kaalud |
|---|---|---|---|
| 01.12 release | 74,50 | 84,496 | 15 shard'i |
| 12.12 uuendus | 75,76 | 84,5116 | 12 shard'i, uued kaalud |
| praegune kaart | 75,76 | 84,3352 | sama nimi |

- **Fakt:** indeksi liikumisel on kuupäev ja põhjus,
  kaart ise neid ei ütle. 12.12 vahetas inclusionAI
  sama mudeli ID all kaalud välja (shard'e 15 pealt
  12 peale, arvutusena -20 protsenti) ja avaldas
  uued tulemused Scheme1 v2 adapteriga: tekst
  74,50 pealt 75,76 peale arvutusena +1,26 punkti,
  nägemine 84,496 pealt 84,5116 peale arvutusena
  +0,0156. Praegune kaart näitab nägemist 84,3352,
  ehk kolmas väärtus, vahe eelmisega arvutusena
  -0,1764 ja algusega -0,1608. Kolm väärtust ühe
  nime all 27 päevaga, kaardil versioonimärget ei ole.
- **Fakt:** LICENSE fail on ikka puudu. Apache 2.0
  seisab kaardi metaandmetes, repos faili ei ole;
  tuletised (Xylolabs MLX/GGUF) lisavad LICENSE ja
  NOTICE ise ja kinnitavad lähteversiooni räsi
  külge. Sõltumatu mõõdupuu on olemas: JevBench
  Capability 84,2 (24.12 tõmme) Jev-i 77,1 vastu,
  vahe arvutusena +7,1 punkti, aga see on teine
  skaala kui Decision Index ja neid ei sega.
- **Tõenäoline:** teksti +1,26 ei ole tõestus, et
  uued kaalud üksi paremad on: samal ajal vahetus
  hindamisadapter Scheme1 v2 peale. Kaks muutust
  ühes uuenduses, põhjus jaotamata — sama muster
  nagu kaardi vaikne liikumine pakis 460, nüüd
  kuupäevaga lahti harutatud.
- **Teooria:** otsustusmudeli kaart vajab indeksi
  kõrvale kaalude versiooni räsi ja adapteri
  versiooni, sest tuletised juba kinnitavad räsi
  külge, aga tegija kaart mitte. Eesti keel:
  nimetamata, eesti küsimuste katse puudub ja
  80 GB kiirendi nõue teeb selle serveri tööks.

Allikad: https://huggingface.co/inclusionAI/SingVL_S1_27B
ja https://bytefwd.com/inclusionai-sing-vl-s1-27b-open-weights/
ja https://dbggr.dev/models/singvl-s1-27b/

## 3. Clairic eesti dokumendi katse disain (teema 1514)

| Väli | Väärtus |
|---|---|
| Firma / riik | Cloudflare, USA |
| Baas | Qwen3.8-27B, flash Qwen3.5-9B |
| Väljatüüpe | 13, kaardil loetletud |
| Juurdepääs | Apache 2.0 kaalud + Workers AI |
| Hind | 0,24 / flash 0,10 USD 1M sisendi kohta |
| Eesti keel | kaardil keelte nimekirja ei ole |

- **Fakt:** kaart annab katse jaoks kolm nuppu, mida
  pakk 460 ei kasutanud: `nullable` vaikimisi true,
  `source_only: true` trükitud arvude ja kuupäevade
  jaoks ning `knowledge: true` teadmise pealt
  vastamiseks. Vastus kannab `truncated` lippu ja
  iga välja `valid`, `complete`, `confidence` ja
  eraldi skooritud `p_null`. Toendi märgivahemik
  tuleb ainult ühesel sobitusel, pildilt loetud või
  mitmetähenduslik väärtus vahemikku ei saa.
  Sisendipiirid: üks manustatud fail 4 MiB, kokku
  8 MiB, kuni neli pilti või PDF lehte.
- **Fakt (protokoll, arvutus):** katsekomplekt
  40 eesti dokumenti (arved, lepingud, kviitungid)
  korda 13 väljatüüpi on 520 välja, igas dokumendis
  3 välja tahtlikult puudu, kokku 120 puuduvat välja
  p_null kalibreerimiseks. Täpsuse mõõtmine 520
  väljal: 95 protsendi juures Wilsoni poolvahemik
  arvutusena umbes 1,9 punkti, 120 puuduva välja
  peal p_null läve 0,5 vea poolvahemik umbes
  8,9 punkti. Hind: 40 päringut umbes 1000 tokenit
  dokument on 40 000 tokenit, Clairic arvutusena
  0,0096 USD ja flash 0,004 USD terve katse kohta.
  Hind ei ole takistus, dokumentide koostamine on.
- **Tõenäoline:** eesti keele risk ei ole sõnavara,
  vaid käändevorm toendis: "Tartu Ülikoolile" või
  "lepingus" sees olev väärtus peab saama õige
  märgivahemiku ka siis, kui välja väärtus on
  nimetavas käändes. Seepärast mõõdab protokoll
  kolme asja eraldi: väärtuse õigsus, vahemiku
  õigsus ja p_null kalibreerimine puuduvate
  väljade peal. Üks koondskoor peidaks, milline
  kolmest katki on.
- **Teooria:** extraction-mudeli eesti katse on
  odavam kui ühegi lipulaeva eesti benchmark,
  sest väljund on tüübitud ja kontroll on
  programm, mitte kohtunik. Register vajab iga
  extraction-skoori kõrvale väljatüüpide,
  puuduvate väljade osa ja toendi reegli välja.

Allikad: https://huggingface.co/Cloudflare/clairic
ja https://blog.cloudflare.com/open-clairic/

## 4. Tüübitud väljundi register (teema 1516)

| Süsteem | Väljundi ühik | Läve omanik | Versioon kaardil |
|---|---|---|---|
| Gemini kaitse | keelatud kategooria | labor, klassifikaator | poliitika tekst puudu |
| Clairic | 13 tüüpi väli + p_null | kutsuja | kaart ilma kuupäevata |
| SingVL S1 | kandidaadi tõenäosus | kutsuja | kolm indeksiväärtust |
| Jev / otsustus | tõenäosus + kalibreerimine | kutsuja | LTS kuupäevaga |

- **Fakt:** neljast süsteemist kolmel valib läve
  kutsuja ja ühel labor. Kus läve valib kutsuja,
  peab kaart andma kalibreerimise (p_null, ECE,
  tõenäosus); kus valib labor, peab kaart andma
  kategooriate ja kaetud mudelite nimekirja.
  Praegu annab Clairic kalibreerimise sisemõõtmisel,
  SingVL indeksi ilma versioonita ja Gemini
  kategooriad ilma poliitikatekstita.
- **Teooria:** versioon otsustab kolmes kohas:
  poliitikateksti versioon otsustab, kas kaitse on
  reegel või teade; kaalude ja adapteri versioon
  otsustab, kas +1,26 on mudeli või mõõdupuu töö;
  protokolli versioon otsustab, kas 0/52 on kaitse
  puudumine või vale küsimus. Register vajab iga
  skoori ja kaitseväite kõrvale versiooni välja:
  teksti, kaalude, adapteri ja protokolli oma.

Loendus: järjekorra teemad 1513–1516 tehtud 4/4,
uut baasmudelit 0/3, kaalud avalikud 2/3, sõltumatu
mõõtmine 2/3 (CryptoScan, JevBench), eesti keel
nimetatud 0/3, eesti katse disainitud 1. Uudised:
LLM-jp-4.2, Ling-3.3-flash, Claude 5.6, Voyager,
GPT-6.2 Cyber juba kaetud; uut 28.12 release'i
uudiste kontrollis ei ilmunud.
