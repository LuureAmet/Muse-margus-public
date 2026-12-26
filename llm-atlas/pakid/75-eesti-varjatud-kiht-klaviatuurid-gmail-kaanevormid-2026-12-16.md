# Pakk 75 — Eesti varjatud kiht: klaviatuurid, Gmaili hall tekst ja käändevormide auk

Kuupäev: 2026-12-16 04:12 EET. Järjekorra teema 54 (pakist 22).
Uudiste kontroll: 16.12 hommiku koondid näitavad samu mudeleid, mis juba
järjekorras (Gemini Decision 2 teema 225, Lyria 4 teema 209, Nemotron
Decision pakk 51, DeepSeek V4.1-Flash-1214 Blackbox teema 230). Uut
järjekorrast väljas olevat kaarti ei lisandunud. Allikad:
https://aibriefs.news/briefing/2026-12-16 ja
https://atlasnote.ai/en/brief/2026-12-16-daily

## 1. Kolm kihti, kolm eri vastust eesti keelele

Varjatud kiht ei ole üks asi. Sama telefonis on kolm eri mudelit:
sõnavara/autoparandus, järgmise sõna ennustus ja lause jätkamine
(hall tekst). Eesti keel võib ühes kihis sees ja teises väljas olla.
See on selle paki peamine leid.

| Kiht | Toode | Firma | Eesti sees? | Silt |
|---|---|---|---|---|
| Klaviatuuri keel + autoparandus | Apple QuickType | Apple, USA | Jah, mõlemas nimekirjas | Fakt |
| Järgmise sõna ennustus | Apple QuickType Predictive Typing | Apple, USA | Ei, nimekirjas puudub | Fakt |
| Hall tekst lause sees | Apple Inline Predictions | Apple, USA | Ei, ainult inglise ja prantsuse variandid + hispaania | Fakt |
| Libistamine (QuickPath) | Apple QuickType | Apple, USA | Ei | Fakt |
| Mitmekeelne tippimine | Apple QuickType | Apple, USA | Ei | Fakt |
| Klaviatuuri ennustus | Gboard iOS | Google, USA | Jah, keelte nimekirjas | Fakt |
| Klaviatuuri ennustus | Microsoft SwiftKey Android | Microsoft, USA | Jah, 700+ keele seas, ka emoji ennustus eesti keeles | Fakt |
| Klaviatuuri ennustus | Samsung Keyboard | Samsung, Korea | Jah, 80+ keele seas (vana kirjeldus) | Tõenäoline |
| Hall tekst e-postis | Gmail Smart Compose | Google, USA | Ei, 5 keelt | Fakt |
| Gemini külgpaneel Workspace'is | Google Workspace | Google, USA | Ei, 29 keele nimekirjas puudub | Fakt |

Allikad: Apple iOS/iPadOS 27 Feature Availability, loetud 2026-12-16
https://www.apple.com/ph/ios/feature-availability/ — QuickType
Autocorrection nimekirjas on Estonian, Predictive Typing nimekirjas
(57 kirjet meie loendusel: araabia variandid kuni vietnami keel)
Estonian puudub, samuti puuduvad soome ja läti, aga leedu on sees.
Inline Predictions nimekirjas on 17 kirjet (inglise 10 varianti,
prantsuse 4, hispaania 3). Gboard iOS keeled:
https://apps.apple.com/au/app/gboard-the-google-keyboard/id1091700242
SwiftKey: https://support.microsoft.com/et-ee/swiftkey-keyboard/what-languages-are-currently-supported-for-microsoft-swiftkey-keyboard
ja emoji ennustus https://support.microsoft.com/et-ee/swiftkey-keyboard/how-can-i-make-emoji-show-up-in-the-prediction-bar
Gmail Smart Compose: https://support.google.com/mail/answer/9116836?hl=en-GB&ref_topic=3395756
(inglise, hispaania, prantsuse, itaalia, portugali).
Workspace Gemini keeled: https://support.google.com/docs/answer/14925782?hl=en
(29 keelt külgpaneelides, soome sees, eesti/läti/leedu väljas;
leedu ja läti ilmuvad ainult Meet kõnetõlkes, eesti mitte sealgi).

**Fakt:** Apple puhul on piir täpne ja avalik: eesti keel saab
autoparanduse, aga mitte järgmise sõna ennustust, mitte halli teksti,
mitte libistamist, mitte mitmekeelset tippimist. See ei ole arvamus,
see on tootja enda nimekirjade vahe.

**Tõenäoline:** Gboard ja SwiftKey eesti ennustus töötab, aga selle
kvaliteeti ei ole keegi avalikult mõõtnud. Nimekiri ütleb "keel on
sees", mitte "mudel on hea". Samsungi kirjeldus on vana (üle 80 keele
loend), praegune seis vajab seadmel kontrolli.

## 2. Miks väike sõnavara eesti keelt eriti lööb

Klaviatuuri närvimudel on väike, sest ta elab telefonis.

**Fakt (Google paberid):** Gboardi järgmise sõna mudel on ühekihiline
CIFG-LSTM, 670 ühikut, sõnavara 10 000 sõna, 1,4 miljonit parameetrit,
kvantiseerituna 1,4 MB. Uuemas versioonis sõnavara 10 000–20 000
järgmise sõna jaoks ja umbes 30 000 ümberjärjestamiseks, parameetreid
2,4M / 4,4M / 6,4M sõnavara järgi. Inglise staatiline 5-gram mudel:
1,25 miljonit n-grammi, 164 000 unigrammi. Allikad:
https://ar5iv.labs.arxiv.org/html/1811.03604 ja
https://aclanthology.org/2023.acl-industry.60.pdf
2023. aastast on kõigil Gboardi järgmise sõna mudelitel
diferentsiaalprivaatsuse garantii ja mudeleid on üle 20, üks keele
ja piirkonna kohta. Eesti keele kohta eraldi rida paberites ei ole.

**Fakt (eesti keel):** Nimivormidel on 14 käänet ainsuses ja mitmuses,
paradigma tüüpiliselt vähemalt 28, sageli üle 40 vormi. 15 miljoni
sõna korpuses on 790 957 erinevat sõnavormi, peaaegu sama palju kui
100 miljoni sõna inglise korpuses (794 771). Uue, varem nägemata
vormi tõenäosus on hinnatud 0,64. Allikas:
https://sites.ualberta.ca/~jarvikiv/images/Whole-word_frequency_and_inflectional_pa.pdf

**Arvutus (meie, meetod näidatud):** 10 000 sõna sõnavara katab
790 957 vormist 1,26 protsenti vormide arvust. See ei tähenda 1,26
protsenti tekstist, sest sagedased vormid katavad suure osa tekstist.
Aga võrdlus inglise keelega on aus: sama 10 000 sõna inglise keeles
katab peaaegu kogu igapäevase sõnavara, eesti keeles katab ta
umbes 350–700 lemma täisparadigmad (10 000 jagatud 28–40 vormiga),
kui sõnavara oleks paradigmade kaupa ehitatud. Päris sõnavara on
sageduse järgi, seega on sees paljude lemmade sagedased vormid ja
väljas samade lemmade harvad käänded.

**Teooria:** Eesti klaviatuurimudeli tüüpiline viga ei ole vale sõna,
vaid vale kääne õigest sõnast: mudel pakub nimetavat või omastavat
seal, kus lause nõuab osastavat, sisseütlevat või kaasaütlevat.
Seda ei näe inglise mõõdik, sest inglise keeles vormi valik peaaegu
puudub. Mõõtmine peab käände eraldi välja tooma, nagu EstLLM
Declension test teeb suurtele mudelitele.

**Teooria:** Autocorrect'i ja ennustuse piir Apple nimekirjas ei ole
juhus. Autoparandus vajab sõnastikku ja redigeerimiskaugust, ennustus
vajab treeningandmeid selle keele kohta ja mudeli hooldust. Väike
keel saab odava kihi, kallis kiht jääb suurtele. Sama muster Gmailis:
Smart Compose 5 keelt, kuigi Gmail ise on kümnetes keeltes ja Gemini
külgpaneel 29 keeles. Hall tekst on kõige kallim kiht ja kõige
kitsama keelevalikuga.

## 3. Mõõtmise protokoll (teema 54 teine pool)

Avalikku eesti klaviatuurimõõtmist ei leitud. See on auk, mitte
tõestus, et keegi pole mõõtnud. Protokoll, millega auk täita:

1. **Testtekst:** 2000 sõna eesti teksti kolmes registris: ametlik
   e-kiri, sõnumirakenduse stiil, foorumikommentaar. Allikas avalik
   korpus, mitte isiklikud sõnumid. Sama tekst inglise keeles
   kontrolliks (tõlge, mitte originaal — silt juurde).
2. **Seadmed ja klaviatuurid:** Gboard Android, SwiftKey Android,
   Samsung Keyboard, Apple QuickType iOS, Gboard iOS. Igaüks puhta
   profiiliga (isiklik sõnastik tühi), siis teine ring pärast
   500 sõna "õpetamist" sama registri tekstiga.
3. **Mõõdikud:**
   - Top-3 tabamus: kas õige järgmine sõna on kolme pakkumise seas.
   - Klahvisääst: mitu klahvivajutust säästab pakkumiste kasutamine
     võrreldes täistippimisega (standardne KSR mõõdik).
   - Käändeviga: pakkumine on õige lemma, vale vorm. Eraldi arv,
     mitte üldvea sees.
   - Autoparanduse kahju: mitu õiget vormi parandatakse valeks
     (eriti nimed, liitsõnad, harvad käänded). See on Marguse
     autocorrect'i kogemuse mõõdik.
   - Hall tekst: Gmailis eesti tekstiga katse, kas hall tekst
     ilmub üldse; inglise kontroll kõrvale.
4. **Võrdluskeeled:** soome (sama perekond, Apple ennustuses samuti
   väljas), leedu (Apple ennustuses sees), läti (väljas). Nii selgub,
   kas eesti tulemus on keele omadus või turu suurus.
5. **Arvud meetodiga:** iga arv koos seadme, klaviatuuri versiooni,
   kuupäeva ja profiili seisuga. Klaviatuur õpib kasutajalt, seega
   ilma profiili seisuta arv ei kehti.

**Tõenäoline:** Suurim praktiline võit ei ole ennustuse tabamus,
vaid autoparanduse kahju mõõtmine. Vale parandus muudab tähendust
ja kasutaja ei märka; puuduv ennustus ainult aeglustab.

## 4. Mudeli kaardid (lühivorm)

| Nimi | Firma | Riik | Aasta | Parameetrid | Juurdepääs | Äpid | Silt |
|---|---|---|---|---|---|---|---|
| Gboard NWP CIFG-LSTM | Google | USA | 2018 paber, 2023 DP | 1,4M–6,4M sõnavara järgi | Kinnine, seadmes | Gboard Android/iOS | Fakt |
| QuickType ennustus | Apple | USA | iOS 27 nimekiri 2026 | Avaldamata | Kinnine, seadmes | iPhone/iPad klaviatuur | Fakt |
| SwiftKey ennustus | Microsoft | USA | 700+ keelt 2026 | Avaldamata | Kinnine, seadmes + Copilot pilv | SwiftKey Android/iOS | Fakt |
| Gmail Smart Compose | Google | USA | 2018, 5 keelt | Avaldamata | Kinnine pilv | Gmail veeb/mobiil | Fakt |

## 5. Järjekorda lisatud

- Eesti klaviatuurimõõtmise jooks protokolli järgi (vajab seadmeid,
  puhtaid profiile ja 2000 sõna testteksti kolmes registris).
- Gboard eesti mudeli olemasolu kontroll: kas eesti keel on üle 20
  DP mudeli seas või töötab ainult n-gram kiht; tõendid APK keelepakkidest.
- Apple ennustuse keelepiir: miks leedu sees, eesti/läti/soome väljas;
  kas piir on andmed, turg või mudeli arhitektuur.
