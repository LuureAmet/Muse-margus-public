# Pakk 460 — väljundi vorm otsustab: Gemini krüptokaitse, Clairic, SingVL

Kuupäev: 2026-12-28. Järjekorra teema 1512 (28.12 uudised,
pakist 459) koos ülemise teema 13 uudiste kontrolliga.
Kolm kirjet, üks ühine joon: mudel ei vasta vaba tekstiga,
vaid väljundi vorm on ette määratud — keelatud kategooria,
tüübitud väli või kandidaatide skoor. Sildid: Fakt /
Tõenäoline / Teooria. Arvud on tegija mõõtmisel, kui ei ole
öeldud teisiti.

## 1. Gemini Carbon ja Neon — krüptoanalüüsi kaitsekiht

| Väli | Väärtus |
|---|---|
| Firma / riik | Google DeepMind, USA |
| Teade | 2026-12-27 14:50 UTC, DeepMindi blogi |
| Mudelid | Gemini 4 Carbon (28.10) ja Gemini 4 Neon (18.11) |
| Muutus | kaitsekiht rullub välja, poliitika tekst tuleb hiljem |
| Juurdepääs | kinnine API ja tooted, kaale ei ole |
| Äpid | Gemini API, Gemini rakendus, Fairwind kaitsjatele |

- **Fakt:** DeepMind teatas 27.12, et on hakanud Carbonile
  ja Neonile panema krüptoanalüüsi kaitset kolme kasutusviisi
  vastu: laialt kasutatava krüptograafia murdmine,
  kõvadusoletuste nõrgendamine ja keerukusklasside vahe
  vähendamine krüptograafiat mõjutaval viisil. Lubatuks
  jäävad post-kvant üleminek, turvaülevaated, õpikujutt ja
  matemaatiliste tõestuste genereerimine ning kontroll.
  Generatiivse AI keelatud kasutuse poliitika uuendus on
  lubatud, kuupäeva ei ole; 05.01.2027 jõustuva versiooni
  eelvaates krüptograafiat kajastuste järgi veel ei ole.
- **Fakt:** Google on kolmas suur labor sama piiriga:
  Anthropic 08.12, OpenAI 17.12, Google 27.12, vahed
  arvutusena 9 ja 10 päeva. Põhjendusena nimetab DeepMind
  02.12 NSA, CISA ja ONCD nõuannet kiirendada post-kvant
  üleminekut. Helium, Titanium ja vanemad Gemini mudelid
  teates nimetamata; kas kaitse jõuab nendeni, on avaldamata.
- **Fakt:** sõltumatu sama päeva mõõtmine on olemas.
  CryptoScan (Matthew Green, Johns Hopkins) saatis 27.12
  kummalegi mudelile 52 küsimust 13 teemal avaldatud
  ründeväidete hindamiseks. Kordustega vastas Carbon 47/52
  ja Neon 52/52, kokku 99/104 arvutusena 95,2 protsenti,
  keeldumisi ja API blokke 0. Carboni neli äraütlemist olid
  AES-128 teemal põhjusega "juurdepääs puudub", mitte
  ohutuskeeldumine; Neon sai sama teksti kätte.
- **Tõenäoline:** null keeldumist ei näita kaitse puudumist.
  Küsimused hindasid avaldatud tööd, mille õpikujutt on
  lubatud, ja väljarullimine oli alanud umbes 16 minutit
  enne Neoni esimest logitud päringut. CryptoScan ise
  hoiatab, et vaatlused kirjeldavad neid prompte, mitte
  mudeliülest keeldumismäära. Uue ründe ehitamise palve
  käitumine on selle mõõtmisega katmata.
- **Teooria:** kaitsekiht on väljundi vormi piir, mitte
  võimekuse eemaldamine: sama mudel kirjutab tõestusi ja
  post-kvant koodi, aga kategooria "murra krüpto" suletakse
  vastuse tasandil. Register vajab iga kaitseväite kõrvale
  väljarullimise olekut, kaetud mudelite nimekirja,
  poliitika teksti kuupäeva ja sõltumatu promptikomplekti
  tulemust koos promptide tüübiga. Eesti keel: teates
  nimetamata.

Allikad: https://deepmind.google/blog/dedicated-cryptanalysis-safeguards-for-gemini/
ja https://bitsofwork.org/cryptoscan.html

## 2. Clairic ja Clairic-flash — tüübitud väljad teksti asemel

| Väli | Clairic | Clairic-flash |
|---|---|---|
| Firma / riik | Cloudflare, USA | Cloudflare, USA |
| Release | 2026-11-18, eelvaade 19.10 | 2026-11-18 |
| Baas | Qwen3.8-27B | Qwen3.5-9B |
| Parameetrid | 27,8B | 9,65B |
| Kontekst | 65 536 Workers AI lepingus | 65 536 |
| Juurdepääs | Apache 2.0 kaalud HF-il + Workers AI | sama |
| Hind | 0,24 USD / 1M sisendtokenit, väljund tasuta | 0,10 USD / 1M |

- **Fakt:** Clairic ei genereeri vastust proosana. Kutsuja
  annab oleku (tekst või JSON, kuni neli pilti või PDF
  lehte) ja väljade skeemi; mudel tagastab iga välja
  tüübitud väärtuse, usalduse ja eraldi skooritud
  p_null tõenäosuse, et väärtust sisendis ei ole. Väljatüüpe
  on kaardil 13: text, number, date, time, datetime,
  duration, boolean, enum, object, list, compute, estimate,
  forecast. Üheselt sobituv tekstitoend saab märgivahemiku
  allikas; mitmetähenduslik või pildilt loetud väärtus
  vahemikku ei saa.
- **Fakt:** novembri versioon on ümber ehitatud, mitte
  eelvaate jätk sama nime all. Eelvaate üks läbimine
  asendus paralleelse slot-autoregressiivse genereerimisega:
  iga väli dekodeerib oma tokenid, peatub oma lõpumärgil
  ja väljad liiguvad serveerimisbatchis koos. Eelvaate 9B
  mudel kolis nime clairic-flash alla ja 27B võttis
  algse endpointi @cf/cloudflare/clairic üle — sama nimi,
  teine mudel, nagu pakis 33 kirjeldatud muster.
- **Fakt:** tegija sisemõõtmine neljal komplektil. Värsked
  tekstiväljad 96 päringut: Clairic 335/336 arvutusena
  99,70 protsenti, flash 328/336 ehk 97,62, eelvaade
  295/336 ehk 87,80. Segasisend 221/226 versus flash
  213/226; kliendi väited mõlemal 1263/1263; sünteetilised
  kviitungiväljad mõlemal 576/576. Mediaanviivitus
  tekstiväljadel 358 ms versus flash 155 ms arvutusena
  2,31 korda, p95 736 versus 328 ms. Cloudflare ütleb ise,
  et avalikku extraction-mõõdupuud veel ei ole ja arvud on
  suunavad. Sõltumatut kordust ei ole.
- **Tõenäoline:** hinna ja viivituse vahetus on peamine
  valik, mitte võimekus: flash annab seitsme välja võrra
  vähem õigeid 336 seast arvutusena 2,08 punkti, aga on
  arvutusena 2,4 korda odavam ja 2,31 korda kiirem
  mediaanis. Kaks komplekti on mõlemal täisskooriga, seega
  need ei erista mudeleid; eristavad ainult kaks esimest.
- **Teooria:** tüübitud väljund nihutab vea kohta: vale
  väärtus tuleb koos usalduse ja p_null arvuga, mille
  läve valib kutsuja. Register vajab extraction-mudeli
  kõrvale väljatüüpide arvu, toendi vahemiku reeglit,
  p_null kalibreerimist ja komplekti omanikku. Eesti keel:
  kaardil keelte nimekirja ei ole, eesti dokumendi katse
  puudub.

Allikad: https://huggingface.co/Cloudflare/clairic ja
https://blog.cloudflare.com/open-clairic/

## 3. SingVL S1 27B — kandidaatide skoorimine genereerimiseta

| Väli | Väärtus |
|---|---|
| Firma / riik | inclusionAI, Ant Group, Hiina |
| Release | 2026-12-01, HF kaart |
| Baas | Qwen3.5-27B |
| Parameetrid | 27 781 427 952, baasiga sama koguarv |
| Sisend | tekst või JSON ja kuni neli pilti |
| Juurdepääs | Apache 2.0 kaardil, LICENSE fail repos puudub |
| Äpid | kohalik FastAPI server, POST /v1/systemone |

- **Fakt:** SingVL S1 ei kirjuta lauset. Kutsuja annab
  oleku ja nimetatud küsimused kolmes vormis: choice
  tagastab iga kandidaadi tõenäosuse, noul jah/ei väite
  tõenäosuse, score 2–10 järjestatud taseme tõenäosused
  ja oodatava taseme. Skoorimine käib viimasel sisendkohal
  kahesuunalise täistähelepanu ja kausaalse Gated DeltaNet
  kooslusega, üks läbimine küsimuse kohta, KV vahemälu
  välja lülitatud. Käitumine ei lisa parameetreid:
  checkpointi koguarv on baasiga identne.
- **Fakt:** kaart on pärast release'i uuenenud ja indeks
  liikus. Praegune kaart: Public Decision Index 0.3 tekst
  75,76 ja nägemine 84,3352, edukad päringud 140 178 ja
  12 210, kokku arvutusena 152 388, nägemise osa
  arvutusena 8,0 protsenti. Varasemad kajastused 01.12
  andsid 74,50 ja 84,496; vahed arvutusena +1,26 ja -0,16
  punkti. Millal kaart muutus ja kas komplekt või skoorija
  muutus, kaardil ei ole. Teksti ja nägemise vahe on
  arvutusena 8,58 punkti, aga komplektid on erinevad,
  seega vahe ei mõõda modaalsust.
- **Fakt:** per-benchmark tabelis on 43 teksti ja 11
  nägemise rida toore ja skill skoori paariga; kuus
  tekstirida on indeksist välja jäetud ja eraldi raporteeritud.
  Äärmused: ARC-Easy 99,37 toorelt, HLE 17,17 toorelt ja
  skill 0,91. Nägemises InfographicVQA 99,59, MMMU-Pro
  vision 61,04. Kõik tegija jooks, 16 ja 8 PPU-ZW810E
  töötajat, sõltumatut kordust ei ole.
- **Tõenäoline:** Clairic ja SingVL on sama perekonna kaks
  haru: mõlemad võtavad state pluss skeemi, mõlemad
  vastavad tüübitud arvudega, mõlemad on 27,8B Qwen
  baasil ja mõlemad kasutavad systemone nime. Erinevus on
  väljundi ühik: Clairic täidab väljad allikast, SingVL
  skoorib ette antud kandidaadid. Üks loeb väärtuse välja,
  teine valib valikute seast.
- **Teooria:** otsustusmudeli kaart vajab indeksi kõrvale
  kaardi versiooni kuupäeva ja komplekti/skoorija muutuse
  märkust, sest sama nimi kandis kuu jooksul kahte
  indeksipaari. Eesti keel: kaardil nimetamata, eesti
  küsimuste katse puudub; 80 GB kiirendi nõue lühinäidetele
  teeb kohaliku katse serveri tööks.

Allikas: https://huggingface.co/inclusionAI/SingVL_S1_27B

## Kokkuvõte

**Teooria:** väljundi vorm otsustab kolmes kohas: Gemini
kaitse suleb kategooria vastuse tasandil ja sama päeva
sõltumatu mõõtmine annab 0 keeldumist 104 avaldatud töö
küsimusel, Clairic tagastab 13 tüüpi välju usalduse ja
p_null arvuga ning flash vahetab 2,08 punkti 2,31 korda
kiiruse vastu, SingVL skoorib kandidaate ilma ühtegi
parameetrit lisamata ja indeksi kaart liikus kuu jooksul
+1,26/-0,16 punkti. Register vajab iga mudeli kõrvale
väljundi vormi välja: keelatud kategooriad, väljatüübid
või küsimusevormid, koos kaardi versiooni ja mõõdupuu
omanikuga.

Loendus: katmata 3, uut baasmudelit 0/3 (kaitsekiht ja kaks
Qwen baasi tuletist), kaalud avalikud 2/3, arvulisi skoore
3/3, sõltumatu kordus 1/3 osaliselt (CryptoScan), eesti
keel nimetatud 0/3. Uudised: INTELLECT-4, LLM-jp-4.2,
Ling-3.3-flash, Uni-Merge, PlatonicGram, MIRAI, Olmicro,
Neutrino-2, Dory 2.0, Hy4.1 Flash ja Grok 4.8 juba
kaetud; uut 28.12 release'i uudiste kontrollis ei ilmunud.
