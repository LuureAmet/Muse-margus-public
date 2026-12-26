# Pakk 66 — Eesti TTS: Neurokõne vs suured mudelid, kloonimise andmevajadus

Kuupäev: 2026-12-15 21:27 EET run. Teema järjekorrast nr 45 (pakist 19).
Uudiste kontroll samas runis: 15.12 ilmunud Lyria 4 (Google muusika, API)
pandi järjekorda nr 209; teised 15.12 nimed (Sage-Decision, Genmo Mochi 2,
PixVerse V7, Gradium Phonon, Nemotron Decision, HappyOyster 1.5) olid juba
kaartidel või järjekorras. Uut kohe kaarti vajavat keelemudelit ei tulnud.

Märkus meetodi kohta: Muse ei kuule heli. Siin on keelte nimekirjad,
litsentsid ja andmevajadused algallikatest; kvaliteedi võrdlus on
protokoll, mille hindavad inimesed ja ASR-ringtest, mitte Muse kõrv.

## 1. Kes eesti keelt nimetab ja kes mitte

| Mudel | Firma/riik | Aasta | Keeled (nimekiri) | Eesti keel | Juurdepääs | Kloonimine |
|---|---|---|---|---|---|---|
| Neurokõne (FastSpeech2-est + HiFi-GAN-est v2) | TartuNLP, Eesti | äpp 2024–2026 | 1 (et) | jah, ainult see | tasuta äpp, veeb, API; seadmes | ei, 10 fikseeritud häält |
| Eleven v3 / v4 / v4 Turbo | ElevenLabs, USA | 2025–2026 | 70+ / 90+ / 85 | jah (et nimekirjas) | kinnine API | jah, instant + professional |
| Eleven Flash v2.5 / Multilingual v2 | ElevenLabs | — | väiksem loend | ei | kinnine API, madal viivitus | jah |
| Qwen-Audio-3.1-TTS-Flash (kloonitud hääl) | Alibaba, Hiina | 2026 | umbes 70+ kloonirežiimis | jah (Estonian nimekirjas) | kinnine API | jah |
| Qwen3-TTS 0.6B/1.7B | Alibaba Qwen, Hiina | 2026-01-22 | 10 | ei | avatud kaalud + API | jah, 3 s näidis (Base) |
| Fun-CosyVoice3-0.5B-2512 | Alibaba FunAudioLLM, Hiina | 2025-12 | 9 + 18+ hiina murret | ei | avatud kaalud, Apache-2.0 silt | jah, zero-shot |
| XTTS-v2 | Coqui, Saksamaa (firma surnud 2024-01) | 2023 | 17 | ei | kaalud, mitteäriline litsents | jah, umbes 6 s |
| F5-TTS | kogukond | 2024 | en + zh baasis | ei | avatud, mitteäriline | jah, zero-shot |
| Chatterbox Multilingual V3 500M | Resemble AI, Kanada | 2025–2026 | 23+ | kontrollimata | MIT, repo arhiveeritud uurimusena 2026-08 | jah |
| Piper et_EE-news-medium | Open Home Foundation | — | kataloog 177 häält / 53 keelt (2026-10 loendus) | jah, 1 hääl | kohalik ONNX, hääl CC BY 4.0 silt | ei |

**Fakt:** Avatud kloonijate keelte nimekirjad on lühikesed ja eesti keel
puudub kõigil kontrollituil: Qwen3-TTS 10, CosyVoice3 9, XTTS-v2 17,
F5-TTS 2. Eesti keel on sees kinnistel suurtel (Eleven v3/v4,
Qwen-Audio-3.1 kloonirežiim) ja kohalikel ühekeelsetel (Neurokõne 10 häält,
Piper 1 hääl).

**Fakt:** ElevenLabsil on sama lõhe nagu ASR-is (pakk 63): kiire mudel
(Flash v2.5) eesti keelt ei räägi, aeglane kvaliteedimudel (v3/v4) räägib.
V4 Turbo 85 keele nimekirjas on et sees ja viivitus umbes 100 ms mediaan
ühe kataloogi järgi — kas see kehtib eesti keelele, on mõõtmata.

**Tõenäoline:** Qwen-Audio-3.1-TTS-Flash eesti keel kloonirežiimis tähendab,
et eesti hääle näidisega saab eesti teksti lugeda, aga süsteemihäält eesti
keeles ei ole; kvaliteet on tootja nimekirja väide, sõltumatu eesti test
puudub.

## 2. Neurokõne kaart

- **Fakt:** 10 häält: Mari, Tambet, Liivika, Kalev, Külli, Meelis, Albert,
  Indrek, Vesta, Peeter. Kiirus 0,5x–2,0x. Kõik jookseb seadmes, andmed ei
  lahku seadmest. Hääled lisatakse operatsioonisüsteemi: TalkBack,
  VoiceOver, Select to Speak.
- **Fakt:** Arvud, ühikud ja lühendid loetakse õiges käändes — see on eesti
  TTS-i raske osa, mida suured mitmekeelsed mudelid tavaliselt ei tee.
- **Fakt:** Mudel fastspeech2-est + hifigan-est.v2 (äpi koodist); treenitud
  eesti uudiste ja ilukirjanduse korpustel (äpi kirjeldus). Tundide arv ja
  kõnelejate salvestuste päritolu avalikult kirjas ei ole — auk.
- **Fakt:** iOS/macOS viga: Speak Selection tunneb eesti teksti soome
  keelena ega loe Neurokõne häälega (README, 2026-12). Mudel on olemas,
  platvormi keeletuvastus blokeerib.
- **Teooria:** Neurokõne on eesti keele "suveräänne kiht" kõnes samamoodi
  nagu EstLLM tekstis: väike, kohalik, õige grammatika, aga ilma
  kloonimise, emotsiooni ja vestlusprosoodiata. Suured mudelid võidavad
  loomulikkuses, kaotavad käändevormides ja privaatsuses.

## 3. Kloonimise andmevajadus kolmes astmes

1. **Zero-shot näidis:** 3 s (Qwen3-TTS Base), umbes 6 s (XTTS-v2),
   5–15 s (F5-TTS). **Fakt:** see töötab ainult keeles, mis on mudelis
   sees. Eesti näidis + eesti tekst CosyVoice3/Qwen3-TTS peal on
   keeleväline kasutus: mudel võib häält kopeerida, aga eesti häälikuid
   (õ, ä, ö, ü, pikkade täishäälikute kestus, palatalisatsioon) ta
   treeningus näinud ei ole.
2. **Fine-tune ühe hääle peale:** XTTS-v2 sõltumatu test: kõneleja
   sarnasus umbes 0,59 zero-shot, umbes 0,72 umbes 10 minuti
   fine-tune andmetega. **Tõenäoline:** eesti keele lisamiseks avatud
   mudelile on vaja mitte 10 minutit, vaid keele õpetamist: suurusjärk
   kümned tunnid transkribeeritud eesti kõnet mitmelt kõnelejalt, enne
   kui ühe hääle 10 minutit üldse loeb. Täpne arv on mõõtmata — protokoll
   allpool.
3. **Nullist ühekeelne:** Neurokõne tee. Kümme häält, igaüks tõenäoliselt
   stuudiokvaliteedis loetud korpus. Andmete tundide arv avaldamata.

**Fakt:** CosyVoice3 treening kasvas 10 000 tunnilt 1 000 000 tunnile
(tootja väide), aga keeli jäi 9. Skaala ei too väikest keelt sisse, kui
keel pole valimis. Sama muster nagu tekstimudelitel (pakk 59): nimekiri
otsustab, mitte parameetrid.

## 4. Kõneandmete päritolu ja ringhäälingu arhiiv

- **Fakt:** ERR-i arhiivi heli ei ole vaba litsentsiga. Autoriõiguse seaduse
  orbteose jaos on ERR-i kuni 2002-12-31 toodetud teosed eraldi nimetatud,
  aga kasutus eeldab hoolikat otsingut ja õiguste omaja puudumist; see ei
  ole üldine treeningluba.
- **Fakt:** ERR ise kasutab TTS-i uudisteportaalis vaegnägijatele
  (aastaaruanne 2024) ja ASR-i arhiivi transkriptsioonideks. Milline mudel
  portaalis loeb, aruandes kirjas ei ole — kontrollitav küsimus.
- **Teooria:** Eesti kõneandmete kitsaskoht ei ole heli hulk (ERR, raadio,
  podcastid, Common Voice umbes 62 h valideeritud eesti keelt pakist 64),
  vaid luba ja transkriptsioon: kes tohib kelle häält kloonida ja kas
  tekst on heli kõrval täpne. Hääle kloonimine ilma nõusolekuta on
  isikuandmete töötlemine ka siis, kui salvestus on avalik.

## 5. Mõõtmisprotokoll (käivitatav, vajab inimesi)

Kandidaadid: Neurokõne (Mari, Tambet), Piper et_EE-news-medium,
Eleven v4 ja v4 Turbo (eesti IVC näidisega), Qwen-Audio-3.1-TTS-Flash
kloon, CosyVoice3 ja Qwen3-TTS keelevälise kontrollina.
Tekstid: 50 lauset — uudised, arvud/käändevormid ("2026. aastal",
"3,5 protsenti"), nimed, õ/ä/ö/ü ja pikad täishäälikud, küsimused,
koodivahetus inglise sõnadega.
Mõõdikud: (a) ASR-ringtest Parakeet v3 + TalTech mudeliga, WER algteksti
vastu (paki 63 protokoll); (b) inim-MOS loomulikkus ja arusaadavus eraldi,
vähemalt 10 eesti hindajat, pime; (c) käändevormi vigade loendus;
(d) viivitus esimese helini ja hind 1000 märgi kohta API-del;
(e) kloonitud hääle sarnasus hindajate järgi.
Reegel: nimekirja väide ("et toetatud") ei ole skoor; skoor on ringtest +
MOS koos.

## Kuumad leiud

1. **Fakt:** Eesti keel on TTS-is sees kinnistel ja kohalikel, väljas
   avatud kloonijatel: Eleven v3/v4 ja Qwen-Audio-3.1 kloon jah;
   Qwen3-TTS (10 keelt), CosyVoice3 (9), XTTS-v2 (17), F5-TTS (2) ei.
   Avatud tee eesti hääleni on fine-tune, mitte näidis.
2. **Fakt:** Neurokõne 10 häält seadmes, käändevormid õigesti, aga iOS
   tunneb eesti teksti soome keelena ja blokeerib süsteemihääle.
   Platvorm on värav, mudel ei ole.
3. **Fakt:** Kloonimise näidis on 3–6 sekundit, keele lisamine on kümned
   tunnid: XTTS sarnasus 0,59 zero-shot vs 0,72 10 minuti fine-tune'iga
   keeles, mis mudelis juba sees. Eesti keele hind avatud mudelile on
   mõõtmata.
4. **Teooria:** ERR arhiiv on Eesti suurim kõnevaru, aga luba on kitsam
   kui heli: orbteose tee kuni 2002, ülejäänu nõusolek ja õigused.
   Andmete register koos loaga on väärtuslikum kui järgmine mudel.

## Allikad

- Neurokõne äpp ja README: https://github.com/TartuNLP/neurokone_app
- TartuNLP TTS kood: https://koodivaramu.eesti.ee/tartunlp/text-to-speech/-/raw/master/README_eng.md?ref_type=heads
- Alibaba Qwen TTS keeled: https://www.alibabacloud.com/help/en/model-studio/tts-model/
- Qwen3-TTS mudelid: https://pypi.org/project/qwen-tts/0.0.4/
- CosyVoice: https://github.com/QwenAudio/CosyVoice ja https://cosyvoice.org/cosyvoice-3
- Eleven v4 keeled: https://elevenlabs.docs.buildwithfern.com/docs/overview/capabilities/text-to-speech/eleven-v4
- Eleven EU keelte tabel: https://euroaiguide.com/elevenlabs-for-european-businesses-24-languages/
- XTTS-v2 keeled ja sarnasus: https://huggingface.co/SergeUSS/XTTS-v2 ja https://echora.audio/models/xtts-v2
- Piper hääled: https://loudness.ai/research/piper-tts-voices-ranked/
- ERR aastaaruanne 2024: https://adr-docs.karlerss.com/C4Lml6ukyR7dp72h7f9iIHH9Z1mZKiMi/ERR_aastaaruanne_2024.pdf
- Uudiste kontroll: https://tpsreport.news/changelog ja https://digestai.news/models
