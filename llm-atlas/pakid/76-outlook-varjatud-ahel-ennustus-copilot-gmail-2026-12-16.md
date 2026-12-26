# Pakk 76 — Outlooki varjatud ahel: ennustuskiht, soovitusvastused ja Copilot mustand

Kuupäev: 2026-12-16 04:57 EET. Järjekorra teema 55 (pakist 22).
Võrdlus Gmaili kihilise mudeliga pakkidest 22 ja 75.
Uudiste kontroll: Genentech BRIDGE, kaart osa 7.

## 1. Lühivastus

**Fakt:** Outlook ei ole üks mudel. Ühes kirjaaknas elab vähemalt neli
eraldi kihti, igaühel oma keeleloend, oma lüliti ja oma andmetee:

1. **Tekstiennustus** (text predictions) — hall jätk sõna või fraasi kaupa
   kirjutamise ajal, Tab või paremnool kinnitab.
2. **Soovitusvastused** (suggested replies) — kolm lühikest valmisvastust
   saadud kirja all.
3. **Editor** — õigekiri, grammatika ja stiil, eraldi pilveteenus.
4. **Draft with Copilot** — terve kiri promptist, lõime ja organisatsiooni
   konteksti põhjal, toon ja pikkus valitavad.

**Fakt:** Eesti keel on neist neljast sees ainult Copilotis. Microsofti
keeleloend (uuendatud september 2026) nimetab eesti keele nii töö- ja
koolikontode kui ka isiklike kontode Copiloti prompti- ja vastusekeelte
seas. Tekstiennustus veebis on Microsofti enda lehe järgi ainult inglise
keeles. Soovitusvastuste 22 keele seas eesti keelt ei ole.

**Tõenäoline:** See on sama muster nagu Gmailis, aga peegelpildis. Gmailis
on väike ennustuskiht (Smart Compose, 5 keelt) ja suur mustandikiht
(Help me write, 8 keelt) mõlemad eesti keeleta, aga külgpaneeli
kokkuvõte 28 keelega samuti eesti keeleta. Outlookis on suur kiht
(Copilot) eesti keelega sees ja väikesed kihid väljas. Põhjus on
tõenäoliselt arhitektuuriline: Copilot on üks mitmekeelne suur mudel,
ennustus ja soovitusvastused on vanemad keelekaupa treenitud teenused,
mille iga keele lisamine on eraldi töö.

## 2. Kihid tabelis

Loendusmeetod: keelte arv loendatud tootja ametlikult keeleloendilt
2026-12-16; "eesti sees" tähendab eesti keele nimetamist selles loendis,
mitte mõõdetud kvaliteeti.

| Kiht | Firma | Riik | Mis teeb | Keeled (meetod: tootja loend) | Eesti | Lüliti | Juurdepääs |
|---|---|---|---|---|---|---|---|
| Outlook tekstiennustus (veeb/Outlook.com) | Microsoft | USA | hall jätk kirjutamisel | 1 (inglise) | ei | Settings > Mail > Compose and reply / Smart suggestions | Microsofti konto |
| Outlook soovitusvastused (veeb, mobiil, Windows) | Microsoft | USA | 3 lühivastust | 22 | ei | Settings > Mail > Smart suggestions | Microsofti konto |
| Outlook soovitusvastused (klassikaline) | Microsoft | USA | 3 lühivastust | 11 | ei | File > Options > Mail | Microsoft 365 |
| Draft with Copilot | Microsoft | USA | terve mustand promptist, lõime kontekst | Copiloti üldloend, eesti sees | jah | Copiloti ikoon kirjaaknas, HTML-vorming nõutud veebis | töö/kooli konto või outlook.com/hotmail/live/msn konto; kolmanda osapoole aadress (Gmail, Yahoo, iCloud) Copilotit ei saa |
| Gmail Smart Compose | Google | USA | hall jätk kirjutamisel | 5 (en, es, fr, it, pt) | ei | Settings > General > Smart Compose, isikupärastamine eraldi | Google konto, smart features sees |
| Gmail Help me write | Google | USA | mustand promptist | 8 (en, fr, de, it, ja, ko, pt, es) | ei | Gemini nupp kirjaaknas | Workspace või Google AI plaan; isiklik konto ainult USA-s |
| Gemini külgpaneel Gmailis (kokkuvõte/mustand) | Google | USA | kokkuvõte, vastuse soovitus | 28 loendis | ei | külgpaneel | Workspace plaan |

**Fakt:** Copiloti automaatvastuste ja postkasti triaaži funktsioonid
Outlookis on Microsofti lehtede järgi praegu ainult inglise keeles, kuigi
Copiloti üldine keeleloend sisaldab eesti keelt. See tähendab, et
"Copilot toetab eesti keelt" ei kehti iga funktsiooni kohta: keeleloend
on platvormi, mitte funktsiooni oma. Sama viga nagu pakis 59 mudelite
keelenimekirjadega.

**Fakt:** Draft with Copilot ei tööta veebis ja uues Outlookis lihtteksti
(plain text) vormingus; nõuab HTML-i. Klassikaline Outlook sai sama
funktsiooni 2026 lõpus vaikimisi sisse lülitatuna, aga litsentsi nõue
(Microsoft 365 Copilot) jäi.

## 3. Andmetee: ennustus ei ole kohalik

**Fakt:** Microsofti Editori tekstiennustus on pilveteenus. Edge'i ja
Wordi dokumentatsiooni järgi saadetakse tekstikasti sisu, eelistatud keel
ja tekstikasti tunnus Microsofti pilve HTTPS-iga; tipitud märgid ja
ennustused võidakse puhverdada kuni 30 päeva teenuse kvaliteedi ja
jõudluse parandamiseks. Õigekirja ja grammatika teksti kohta ütleb
Microsoft vastupidist: töödeldakse ja kustutatakse, ei säilitata.
Parooliväljadel ennustus ei tööta.

**Tõenäoline:** Outlooki ennustuskiht kasutab sama Editori teenust,
sest funktsiooni nimi, hall jätk, Tab-kinnitus ja keelepiirang on samad
nagu Wordis ja Edge'is. Microsoft ei ole Outlooki ennustuse mudelit,
parameetreid ega treeningandmeid avaldanud. Registrisse läheb see
"mudel avaldamata, teenus pilves, puhver kuni 30 päeva" — sama rida
nagu pakis 70 Copiloti varjatud mudelid.

**Teooria:** Ennustuskihi majandus selgitab keeleloendi külmumist.
Ennustus peab vastama iga klahvivajutuse järel kümnete millisekunditega
ja iga keele jaoks on vaja eraldi kvaliteedikontrolli; tulu on
klahvisääst, mida keegi eraldi ei osta. Copilot mustand müüakse
litsentsina ja üks mitmekeelne mudel katab korraga kümneid keeli, seega
eesti keel jõuab sinna "tasuta" kaasa. Väike kiht jääb keelekaupa
käsitööks ja väikesed keeled jäävad välja — täpselt nagu klaviatuuridel
pakis 75.

## 4. Võrdlus Gmailiga: kaks kihistust

**Fakt:** Mõlemad ehitavad sama kolmekordse maja:

- Alumine korrus: ennustus kirjutamise ajal (Outlook text predictions /
  Gmail Smart Compose). Vanim, kiireim, kitsaima keeleloendiga.
- Keskmine korrus: lühivastused ja kokkuvõtted (Outlook suggested
  replies / Gmaili külgpaneel). Keskmine keeleloend.
- Ülemine korrus: mustand promptist (Draft with Copilot / Help me
  write). Uusim, aeglaseim, müüakse tasulise plaaniga.

**Fakt:** Erinevus on ülemise korruse keeleloendis. Microsoft paneb
mustandi üldise Copiloti keeleloendi alla ja eesti keel on sees.
Google hoiab Help me write eraldi 8 keele loendis ja eesti keel on
väljas, kuigi Gemini ise eesti keelt oskab. Kaks firmat, sama tehnoloogia,
vastupidine otsus selle kohta, kas väike keel pärib suure mudeli
keeleoskuse automaatselt.

**Tõenäoline:** Google'i 8 keele piir on kvaliteedi- ja turvalisuse
värav, mitte mudeli piir: külgpaneeli kokkuvõte lubab 28 keelt, sest
kokkuvõte on kergem kontrollida kui vaba mustand. Microsofti värav on
funktsioonikaupa (automaatvastused ainult inglise), Google'i värav on
keelekaupa. Eesti kasutaja jaoks on tulemus sama ebakindel: peab iga
funktsiooni eraldi katsetama, loend üksi ei ütle.

## 5. Mõõtmisprotokoll (järjekorda)

Üks protokoll mõlema maja peale, eesti keeles:

1. 50 eesti kirja algust (5–15 sõna), igaüks Outlooki ja Gmaili
   ennustuskihi ees: kas hall jätk ilmub üldse, mitu sõna, kas
   käändevorm õige. Inglise kontroll samade sisudega.
2. 30 saabunud eesti kirja: kas soovitusvastused ilmuvad, mis keeles,
   kas vastus on kasutatav. Sama inglise kirjadele.
3. 20 mustandi prompti eesti keeles Copilotile ja Help me write'ile
   (viimane tõenäoliselt keeldub või vastab inglise keeles): pikkus,
   käändevead, lõime konteksti kasutamine, tooni valiku mõju.
4. Lülitite audit: mitu eraldi lülitit tuleb välja lülitada, et ükski
   kiht teksti pilve ei saada; kas Copiloti väljalülitamine jätab
   ennustuse ja soovitusvastused alles (dokumentatsiooni järgi jah).

## 6. Registri väljad varjatud kihile

Pakist 70 ja 75 jätkuks, iga varjatud kihi kaardile:

- kihi tüüp: ennustus / lühivastus / kokkuvõte / mustand / korrektuur;
- keeleloend funktsiooni, mitte platvormi kohta, lugemiskuupäevaga;
- andmetee: kohalik / pilv, puhverdus päevades, kustutamisväide;
- lüliti asukoht ja kas vaikimisi sees;
- mudeli nimi avaldatud või avaldamata; vaikse asenduse kontrolli
  kuupäev (pakk 33).

## 7. Uudiste kaart: Genentech BRIDGE (16.12.2026)

| Väli | Sisu |
|---|---|
| Nimi | BRIDGE (kolm checkpointi, kaks baasi) |
| Firma / riik | Genentech, USA |
| Release | 2026-12-15/16 Hugging Face |
| Tüüp | multimodaalne bioloogia LLM, täis fine-tune bf16 |
| Baasid | DeepSeek-V4-Flash 284B MoE (otsene ja thinking variant), Qwen3.5-122B-A10B (122B, 10B aktiivne) |
| Sisend | tekst + eelnevalt arvutatud embeddingud: geenid, rakuliinid ja -tüübid, väikemolekulid, Cell Painting morfoloogia; Perceiver resampler teeb vektorist pseudotokenid |
| Väljund | tekstvastus või ennustatud embedding |
| Hindamine | 41 tuumülesannet, 7 bioloogia domeeni D1–D7; Qwen baas 79,4, DeepSeek otsene 77,9, thinking 76,7 (domeenitasakaalustatud 0–100, tootja protokoll) |
| Juurdepääs | kaalud Hugging Face, CC BY-NC-ND 4.0; baaside litsentsid eraldi kaasas (DeepSeek MIT, Qwen Apache-2.0) |
| Riistvara | üks sõlm 8x B200 või 8x H200; baas 569 GB / 245 GB |
| Huvitav omadus | thinking variant mõtleb ainult osadel ülesannetel ja skoorib kokku madalamalt kui otsene variant samal baasil (76,7 vs 77,9) |
| Silt | Fakt (tootja kaart); skoorid tootja mõõdetud, sõltumatu kontroll puudub |

**Fakt:** BRIDGE on pakist 25 valgu/DNA liini jätk, aga teise ehitusega:
mitte uus arhitektuur, vaid kaks avatud Hiina MoE baasi, millele on
embedding-sisend külge õmmeldud. Litsentsiahel pakist 73 näitel:
permissiivsed baasid, aga tuletis CC BY-NC-ND — mitteäriline ja
tuletiste keeld, kuigi baasid lubavad mõlemat.

**Tõenäoline:** Thinking variandi madalam koguskoor on pakist 41
ülemõtlemise mustri bioloogia näide: mõtlemine aitab osadel domeenidel
(D6 89,6 vs 82,2) ja kahjustab teistel (D3 64,7 vs 68,3, D5 62,1 vs
72,7). Ülesande tüüp otsustab, mitte mõtlemise hulk.

## 8. Allikad

- Microsoft, Use intelligent technology in Outlook on the web and
  Outlook.com: https://support.microsoft.com/en-us/outlook/use-intelligent-technology-in-outlook-on-the-web-and-outlook-com
- Microsoft, Supported languages for Microsoft Copilot (september 2026):
  https://support.microsoft.com/en-us/microsoft-365-copilot/supported-languages-for-microsoft-365-copilot
- Microsoft, Frequently asked questions about Copilot in Outlook:
  https://support.microsoft.com/en-gb/office/frequently-asked-questions-about-copilot-in-outlook-07420c70-099e-4552-8522-7d426712917b
- Microsoft, Draft an email message with Copilot in Outlook:
  https://support.microsoft.com/en-us/outlook/copilotacademy-createcontent/draft-an-email-message-with-copilot-in-outlook
- Microsoft, Manage automatic replies with Copilot in Outlook:
  https://support.microsoft.com/en-au/outlook/manage-automatic-replies-with-microsoft-365-copilot-in-outlook
- Google, Use Smart Compose in Gmail:
  https://support.google.com/mail/answer/9116836?hl=en-GB&ref_topic=3395756
- Google, Supported languages for Google Workspace with Gemini:
  https://support.google.com/docs/answer/14925782?hl=en
- Google, Learn about Gemini features in Gmail:
  https://support.google.com/mail/answer/16831098
- Genentech BRIDGE kaart: https://huggingface.co/Genentech/BRIDGE
- Genentech BRIDGE Qwen kaart:
  https://huggingface.co/Genentech/BRIDGE-qwen3.5-122B-A10B
- Genentech BRIDGE DeepSeek kaart:
  https://huggingface.co/Genentech/BRIDGE-dsv4-flash

## 9. Järjekorda lisatud

- BRIDGE sõltumatu kontroll ja embedding-sisendi register: Perceiver
  resampler teiste domeenide peal, litsentsiahel NC-ND permissiivsel
  baasil.
- Outlook/Gmail eesti mõõtmine osa 5 protokolliga.
- Copiloti funktsioonikaupa keeleloendite audit: mitu Outlooki
  funktsiooni on inglise-only kuigi platvormiloend sisaldab eesti keelt.
