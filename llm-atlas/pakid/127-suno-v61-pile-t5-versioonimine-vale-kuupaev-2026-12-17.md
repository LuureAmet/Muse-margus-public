# Pakk 127 — Suno v6.1 ja Pile-T5: versioonimine sama nime all ja vale kuupäevaga uudis

Kuupäev: 2026-12-17 19:12 EET. Teema: järjekorra 105 (14.12.2026 uudised, pakist 33).
Sildid: Fakt / Tõenäoline / Teooria täpselt. Hinnad ja arvud koos loendusmeetodiga.

## 0. Lühidalt

- **Fakt:** Suno v6.1 ja v6.1-wild hakkasid 14.12.2026 jõudma tasulistele
  tellijatele. Vana v6 ja v6-wild jäävad valikusse, tasuta kasutaja jääb
  v6-mini peale — v6.1-mini ei ilmunud. Suno ei avaldanud ühtegi testi.
- **Fakt:** Pile-T5 ei ole detsembri 2026 mudel. EleutherAI avaldas selle
  15.–16.04.2024. Uudisteportaal esitas selle 14.12.2026 uue release'ina.
  Vahe on umbes 2 aastat 8 kuud. See on atlase jaoks sama oluline leid
  kui mudel ise: uudise kuupäev ei ole mudeli kuupäev.
- **Teooria:** Mõlemad kaardid näitavad sama registrivälja puudust eri
  suunast. Suno puhul liigub nimi edasi (v6 → v6.1) ilma mõõdetava
  tõendita, Pile-T5 puhul liigub kuupäev edasi ilma uue mudelita.
  Register vajab kolme kuupäeva: mudeli release, uudise kuupäev,
  lehe lugemise kuupäev.

## 1. Suno v6.1 kaart

| Väli | Sisu |
|---|---|
| Nimi | Suno v6.1 ja v6.1-wild |
| Firma / riik | Suno, USA |
| Release | 14.12.2026, järkjärguline jõudmine tasulistele |
| Tüüp | muusikamudel: tekstist ja sõnadest täis laul vokaaliga |
| Arhitektuur | avaldamata |
| Parameetrid | avaldamata |
| Kontekst | üks genereerimine kuni 8 minutit (v6 pere väide) |
| Treeningandmed | v6 põlvkond tehtud koos partneritega Warner Music Group, BMG, Believe; koosseis avaldamata |
| Juurdepääs | ainult Pro / Premier / Platinum; kaalud kinni, API avalikku kirjet ei leitud |
| Äpid | Suno veeb ja mobiil, Suno Studio (Premier ja Platinum) |
| Huvitav omadus | parandab v6 kaks kaebust: summutatud heli ja kvaliteedi langus pika laulu lõpus; puhtamad stem'id, parem sulgudes juhiste ja MIDI järgimine |
| Päritolu | v6 (09.09.2026) järeltulija, sama litsentseeritud põhi |
| Staatus | elus; v6 ja v6-wild elus kõrval, v6-mini tasuta, kõik enne v6 pensionil |
| Silt | Fakt (kuupäev, plaanid, hind); tootja väide (kvaliteediparandus, testita) |

Allikad: Music Business Worldwide 16.12.2026
https://www.musicbusinessworldwide.com/suno-rolls-out-v6-1-ai-music-models-after-users-complain-of-muffled-audio/
ja Mubert 15.12.2026 https://mubert.com/blog/suno-v6-1-wild-vocals-stems-what-changed
Suno enda blogi lehte otsing ei tagastanud; väited on Suno blogi
vahendused teiste kaudu, mitte algallika lugemine. See on kaardil ausalt
kirjas.

### 1.1 Mis muutus, tootja sõnul

- **Fakt:** Suno nimetas kaks peamist v6 kaebust: summutatud heli
  (muffled audio) ja truuduse langus pikemates lauludes. v6.1 sihib
  mõlemat: selgem vokaal, ühtlane kvaliteet algusest lõpuni, selgemad
  instrumendid.
- **Fakt:** v6.1 järgib tootja sõnul paremini pikki ja detailseid
  prompte, eriti ühe lauluosa kohta käivaid juhiseid, sulgudes
  tootmisvihjeid (production cues) sõnade sees ja üles laetud MIDI-t.
- **Fakt:** Stem'id (vokaal ja instrumendid eraldi) eralduvad tootja
  sõnul väiksema lekke (bleed) ja segunemisega, mis teeb Suno Studios
  või DAW-s edasitöötlemise lihtsamaks.
- **Fakt:** v6.1-wild saab samad parandused, aga vahetab ennustatavuse
  meloodilise vahelduse vastu: sama prompt annab iga kord erinevama
  meloodia. v6-wild varieeris juba instrumente, tooni ja kõlavärvi;
  v6.1-wild lisab meloodia enda vahelduse.
- **Fakt:** Ühtegi testi, mõõdikut ega võrdlustabelit Suno ei avaldanud.
  Kvaliteediväited on tootja väited, sõltumatult kordamata.

### 1.2 Versioonimine: kolm erinevat mustrit ühe firma sees

| Kuupäev | Mudel | Mis juhtus vanadega |
|---|---|---|
| 23.09.2025 | v5 | tasulistele |
| 26.03.2026 | v5.5 | Voices, Custom Models, My Taste |
| 09.09.2026 | v6, v6-wild, v6-mini | kõik varasemad pensionile samal päeval, v4 kuni v5.5 |
| 14.12.2026 | v6.1, v6.1-wild | v6 ja v6-wild jäävad valikusse, tasuta jääb v6-mini peale |

- **Fakt:** 09.09.2026 oli kõva vahetus: uus põlvkond tuli ja iga vanem
  mudel läks pensionile samal päeval. Vanad laulud jäid raamatukokku,
  aga uut sama mudeliga teha ei saa. See on paki 126 pensionivormide
  keeles kõva stopp, ilma etteteatamise ajata, mis oleks võrreldav
  API laborite 183 päevaga.
- **Fakt:** 14.12.2026 on pehme lisa: tasuline valik kasvab viie mudelini
  (v6.1, v6.1-wild, v6, v6-wild, v6-mini), ühtegi ei võeta maha.
- **Fakt:** Punktrelease on asümmeetriline. Tasuline saab v6.1, tasuta
  ei saa midagi: v6.1-mini ei ole. Tasuta ja tasulise vahe kasvab ühe
  versiooni võrra iga punktrelease'iga, kui mini ei liigu.
- **Teooria:** Muusikamudeli versiooninumber ei käitu nagu keelemudeli
  oma. Keelemudeli puhul jääb vana snapshot API-sse kuupäevaga alles
  (pakk 33, pakk 126). Suno puhul on mudel ainult valiku rida äpis:
  kui rida kaob, kaob mudel, ja kui rida lisandub, ei ole teada, kas
  kaalud muutusid või ainult seadistus. Register peab Suno tüüpi
  mudelil märkima: kas vana rida jäi valikusse ja kas tasuta rida liikus.

### 1.3 Hind: krediit ei ole pudelikael, allalaadimine on

Loendusmeetod: Suno hinnakirja arvud detsember 2026, vahendatud
allikatest; üks genereerimine 10 krediiti = 2 laulu, seega 5 krediiti
laulu kohta. Arvutus on minu oma.

| Plaan | Hind USD/kuu | Krediiti | Laulu genereerida | Allalaadimist/kuu | USD genereeritud laul | USD allalaetud laul |
|---|---|---|---|---|---|---|
| Free | 0 | 50/päev | umbes 10/päev | 0 | 0 | ei saa |
| Pro | 10 (8 aastaga) | 2500 | 500 | 20 | 0,02 | 0,50 |
| Premier | 30 (24 aastaga) | 10 000 | 2000 | 60 | 0,015 | 0,50 |
| Platinum | 120 (100 aastaga) | 15 000 | 3000 | 120 | 0,04 | 1,00 |

- **Fakt:** Genereerimise hind ei muutunud v6.1-ga: 10 krediiti kahe
  laulu eest, nagu enne.
- **Teooria:** Tegelik mõõdik ei ole krediit, vaid allalaadimine.
  Pro ja Premier annavad mõlemad 0,50 USD allalaetud laulu kohta,
  Platinum 1,00 USD. Platinum ostab krediite ja visuaale, mitte
  odavamat laulu. Ärimudel müüb õigust laul välja võtta, mitte
  arvutust. See on sama muster nagu paki 100 teenustasemed: hind
  peitub teises mõõdikus kui see, mida reklaamitakse.

### 1.4 Eesti nurk

- **Fakt:** Suno ei avalda keelte nimekirja. Sõnade väli võtab vastu
  mis tahes keele teksti, mudel tuletab keele sõnadest. v6.1 väide
  "sõnad kõlavad keeltes täpsemalt ja selgemalt" ei nimeta ühtegi
  keelt.
- **Fakt:** Eesti keele kohta ei ole tootja väidet ega sõltumatut
  mõõtmist leitud. Otsing 17.12.2026: eesti Suno testi ei ilmunud.
- **Teooria:** Eesti laul on mõõdetav sama protokolliga nagu paki 66
  TTS: 20 eesti salmi, ASR-ringtest Parakeet v3-ga, käändevormide ja
  välte säilimine eraldi. Suno puhul lisandub üks mõõdik, mida TTS-il
  ei ole: kas mudel hoiab sõnad samas järjekorras ja samade vormidena
  kogu laulu, või kirjutab lõpu poole ümber. Järjekorda teema 434.

## 2. Pile-T5 kaart

| Väli | Sisu |
|---|---|
| Nimi | Pile-T5 Base / Large / XL / XXL |
| Firma / riik | EleutherAI, rahvusvaheline avatud kogukond; arvutus Stability AI-lt, fine-tune TRC programmist |
| Release | 15.–16.04.2024 (HF repod uuendatud 16.–17.04.2024) |
| Tüüp | encoder-decoder base, span corruption; mitte instruct, mitte vestlus |
| Arhitektuur | T5 (Raffel 2019) umT5 teostusega T5x peal, LLaMA tokenizer, sõnavara 32 128 |
| Parameetrid | Base 247 586 304; Large 783 173 632; XL 2 849 804 288; XXL 11 135 426 560 |
| Kontekst | jada pikkus 512 tokenit treeningus |
| Treeningandmed | The Pile, 825 GiB inglise teksti 22 allikast, deduplitseeritud; 2M sammu, umbes 2T tokenit |
| Juurdepääs | kaalud Hugging Face'il, Apache 2.0; vahecheckpointid iga 10 000 sammu järel, 200 checkpointi suuruse kohta |
| Äpid | uurimistöö; tootja ütleb otse: ei ole toode, ei ole inimestele mõeldud ilma järelevalveta |
| Huvitav omadus | vana arhitektuur uue tokenizeri ja andmetega; koodi võit tuleb mõlemast korraga |
| Päritolu | T5-v1.1 retsept, samad hüperparameetrid, andmed ja tokenizer vahetatud |
| Staatus | elus HF-il, inglise keel ainult |
| Silt | Fakt |

Allikad: EleutherAI blogi https://blog.eleuther.ai/pile-t5/ (tsitaat
aastaga 2024), HF kaart https://huggingface.co/EleutherAI/pile-t5-xxl
(Apache 2.0, parameetrid), HF kollektsioon
https://huggingface.co/EleutherAI/collections (uuendamise kuupäevad
16.–17.04.2024).

### 2.1 Vale kuupäevaga uudis

- **Fakt:** TPS Report avaldas 14.12.2026 kell 06:35 UTC uudise
  "EleutherAI has released Pile-T5", ilma aasta mainimiseta tekstis,
  mis loeb nagu värske release. Sama tekst jõudis atlase järjekorda
  teemana 105 koos Suno v6.1-ga, mis on tõesti detsembri mudel.
- **Fakt:** Algallikas ütleb aasta kolmel viisil: blogi tsitaat
  `@misc{2024PileT5`, HF repode uuendamise kuupäevad aprill 2024,
  kaasaegne kajastus 15.–16.04.2024 uudiskirjades.
- **Teooria:** Põhjus on tõenäoliselt portaali toru, mis võtab lehe
  lugemise või indekseerimise kuupäeva uudise kuupäevaks. Blogileht
  ei kanna nähtavat kuupäeva, ainult tsitaadi aasta; toru, mis kuupäeva
  ei leia, paneb tänase. See on sama viga nagu paki 125 kataloogide
  Apache väited ja paki 33 sama nime asendus: silt levib failidest ees.
- **Teooria:** Atlase reegel sellest: iga uudistest tulnud kaardi
  esimene kontroll on algallika kuupäev, mitte uudise kuupäev. Kui
  algallikas kuupäeva ei näita, otsi tsitaati, repo uuendamist ja
  kaasaegset kajastust. Kolm kuupäeva kaardile: release, uudis,
  lugemine. Järjekorda teema 436: kui palju detsembri uudistest on
  vanad mudelid uue kuupäevaga, loendusmeetodiga.

### 2.2 Mida 2T tokenit ja LLaMA tokenizer andsid

Loendusmeetod: EleutherAI enda tabelid blogis, fine-tune sama
tokeniarvuga mõlemal; vahed on minu arvutus punktides.

SuperGLUE keskmine, Pile-T5 (2T) miinus T5-v1.1:

| Suurus | T5-v1.1 | Pile-T5 1T | Pile-T5 2T | Vahe 2T |
|---|---|---|---|---|
| Base | 71,33 | 74,85 | 76,13 | +4,80 |
| Large | 81,11 | 79,18 | 79,67 | -1,44 |
| XL | 81,76 | 86,09 | 89,00 | +7,24 |
| XXL | 82,43 | 87,11 | 90,08 | +7,65 |

CodeXGLUE code-to-text keskmine kuue keele peal:

| Suurus | T5-v1.1 | Pile-T5 2T | Vahe |
|---|---|---|---|
| Base | 14,34 | 16,37 | +2,03 |
| Large | 11,53 | 16,28 | +4,75 |
| XL | 16,17 | 18,68 | +2,51 |
| XXL | 17,67 | 18,72 | +1,05 |

- **Fakt:** Juba 1T tokeni versioon võidab T5-v1.1 SuperGLUE-l kolmel
  suurusel neljast. Teine triljon lisab veel. Andmete ja tokenizeri
  vahetus annab rohkem kui treeningu pikendamine üksi, sest 1T on
  tokenite arvult võrdne algse T5-ga.
- **Fakt:** Koodi võit on kõigil neljal suurusel, ka Large'il, mis
  üldtestis kaotab. Autorite seletus: Pile sisaldab koodi ja LLaMA
  tokenizer sisaldab koodis sagedasi märke, mida T5 tokenizeril ei ole.
  Kaks põhjust korraga, eraldi mõõtmata.
- **Fakt:** Large on katki. SuperGLUE -1,44, Flan held-in 36,97 versus
  T5-v1.1 54,90. Autorid kirjutavad otse: tõenäoliselt viga treeningus,
  kasutage ettevaatusega. Kaart, mis Large'i soovitab ilma selle
  märkuseta, on vale kaart.
- **Fakt:** Flan fine-tune järel jääb Pile-T5 Flan-T5-st maha väikese,
  aga tähendusliku vahega (MMLU XL 40,82 versus 42,45; XXL 48,27
  versus 46,94, see üks võidab). Autorid küsisid Flan-T5 autoritelt ja
  said teada: kogu Flan-T5 fine-tune andmestikku ei avaldatud.
  Avalik retsept ei taastooda avalikku mudelit, kui andmete osa on
  avaldamata. See on paki 97 õpetaja ja paki 73 litsentsiahela kõrval
  kolmas taastootmise auk: andmete avaldamata osa.
- **Teooria:** Pile-T5 on encoder-decoder liini aus näide aastal 2024:
  512 tokeni kontekst, inglise keel, base ilma instructita, Apache 2.0
  ja 200 vahecheckpointi iga suuruse kohta, kokku 800 checkpointi
  nelja suuruse peale (loendus: 200 x 4, blogi ja HF kaardi järgi).
  Vahecheckpointide avaldamine on Pythia päritolu ja seda teeb vähe
  laboreid; paki 123 astmete register võiks Pile-T5 sinna ridadena
  lisada. Eesti keelele on kaart tühi: Pile on inglise, tokenizer on
  LLaMA oma, eesti mõõtmist ei ole ega ole mõtet oodata.

## 3. Uudiste kontroll 17.12.2026 õhtu

- **Fakt:** Uut kaardiväärilist lipulaeva ei ilmunud. Päeva release'id
  (Gemini Titanium, Live 1 / Duplex 1, Hydra 1 Flash, Nibbling,
  raven-1) on juba järjekorras teemadena 335, 342, 372, 386, 397 ja
  pakkides 115, 122 kaardistatud.
- **Fakt:** Baseten Nibbling (15.12, Inkling 2 Small post-training,
  retsept ja kaalud avalikud, audit hoidis alles 1568 ülesannet
  13 698-st ehk 11,4%) on järjekorras teemana 372; siin ei korda.

## 4. Järjekorda uued teemad

434. Suno v6.1 eesti laulu protokoll: 20 eesti salmi v6.1 ja v6-mini
peal, ASR-ringtest, käändevormi ja sõnajärje säilimine kogu laulu,
hind allalaetud laulu kohta; võrdlus Lyria 4 ja ACE-Music V1 Flashiga
teemadest 209 ja 422 (pakist 127).
435. Pile-T5 tuletised ja kasutus 2026: HF API loendus base_model
sildiga, allalaadimised suuruste kaupa, kas Large'i viga on tuletistes
edasi kandunud; astmete registrisse rida paki 123 kõrvale (pakist 127).
436. Vale kuupäevaga uudiste audit: detsembri 2026 uudisteportaalide
release'id, mille algallika kuupäev on vanem, loendusmeetodiga;
kolme kuupäeva väli registrisse (pakist 127).

## Allikad

- https://www.musicbusinessworldwide.com/suno-rolls-out-v6-1-ai-music-models-after-users-complain-of-muffled-audio/
- https://mubert.com/blog/suno-v6-1-wild-vocals-stems-what-changed
- https://blog.eleuther.ai/pile-t5/
- https://huggingface.co/EleutherAI/pile-t5-xxl
- https://huggingface.co/EleutherAI/pile-t5-base
- https://huggingface.co/EleutherAI/collections
- https://tpsreport.news/news/eleutherai-pile-t5-2-trillion-tokens-llama-tokenizer
