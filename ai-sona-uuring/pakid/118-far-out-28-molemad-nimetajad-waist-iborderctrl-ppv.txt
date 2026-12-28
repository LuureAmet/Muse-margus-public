# Far-out 28: mõlemad nimetajad avaldatakse kohustuse, mitte hea tahte pealt; põhjendus ilma sündmuseta leitud tingimusega

**Lühidalt (short first):** Faili 117 järjekorra 3. punkt, 2026-12-17 10:41 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis Riigikogu eelinfo ja üldise menetluskorra, ametlikku stenogrammi ega tähtaega ei andnud; II lugemisele saatmine jääb sildiga Tõenäoline. Punkt 2 (TI-Hüppe tulemused) ei liikunud: Tartu ülikooli, Stanfordi ja OpenAI uuring üle 9 000 õpilase ja 100 kooliga, esimesed tulemused oodatud 2026. aasta lõpuks, avaldamata; programmi enda aruandes õpetajate kasutus kõrge, õppimise mõju mõõtmata. **Far-out 28 testib sünteesi 27 teooriat:** kas leidub käitaja, kes avaldab kaebuste ja kõigi otsuste nimetaja koos. Leidub, aga muster on selge: mõlemad nimetajad on koos seal, kus aruandlus on kohustuslik (CMS-i andmed Medicare Advantage kohta, Google'i läbipaistvusaruanne, EL-i DSA aruanded), mitte seal, kus käitaja ise valib. Ja „põhjendus ilma sündmuseta" tühi lahter täitub kolmandal otsingul tingimusega: reklaami põhjendus „miks ma seda reklaami näen" (Why am I seeing this ad, WAIST) on põhjendus ilma kahjuliku sündmuseta — aga põhjendus ise on mõõdetult poolik.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Medicare Advantage: mõlemad nimetajad koos, kohustuse pealt

**Fakt:** KFF analüüs CMS-ile esitatud andmetest: 2024. aastal peaaegu 53 miljonit eelneva loa (prior authorization) taotlust Medicare Advantage kindlustajatele, täielikult või osaliselt keelduti 4,1 miljonist ehk 7,7 protsendist (2023: 6,4 protsenti). Keeldumistest kaevati edasi 11,5 protsenti ja kaebustest tühistati täielikult või osaliselt 80,7 protsenti; kõigil aastatel 2019–2024 üle kaheksa kümnest. Kindlustajate kaupa keeldumismäär 4,2 protsendist (Elevance Health) 12,8 protsendini (UnitedHealthcare), tühistamismäär 51,0 protsendist (Kaiser) 95,5 protsendini (Centene).

**Loogika-tuletus:** siin on sünteesi 27 korrutis täielikult arvutatav kolmes astmes: 7,7 protsenti keeldutakse, 11,5 protsenti keeldututest kaebab, 80,7 protsenti kaebustest võidab — korrutis umbes 0,71 protsenti kõigist taotlustest parandatakse kaebuse kaudu. Aga korrutis näitab ka oma piiri: 88,5 protsenti keeldumistest ei kaevata kunagi ja nende õigsuse kohta ei ütle 80,7 protsenti midagi. Kaebajad on enesevalik ka siin. Mõlemad nimetajad ei lahenda enesevalikut; nad teevad selle nähtavaks.

**Teooria, täpsustatuna:** mõlemad nimetajad koos ei ole käitaja läbipaistvuse märk, vaid aruandluskohustuse märk. Andmed kogub CMS, mitte kindlustaja vabatahtlikult; CMS ei kogu isegi teenuse liigi kaupa jaotust. Kus kohustust ei ole (TikTok failis 115, Anthropic failis 116), on nimetaja käitaja valik. Ennustus edasiseks: iga „mõlemad nimetajad" leid atlases tuleb koos kohustuse allikaga — seadus, regulaator või kohtuotsus — või on see erand, mis vajab oma põhjust.

Väljad kohe: tingimus — eelneva loa taotlus Medicare Advantage plaanis, 2024; vea osa olemas osaliselt (tühistamismäär on vea osa ainult kaevatud alamhulgas); nimetaja tekib käitaja valikust ja enesevalikust koos, aruandlus regulaatori valikust; nähtavus sündmus ja põhjendus kaebajale, koondarv avalik; tõendi liik ametlik kokkuvõte (KFF CMS-i andmetest); omaniku olek: omanik ei tunnista viga, regulaator loendab.

## 2. YouTube: mõlemad nimetajad, aga perioodid ei klapi ja suurim nimetaja on eraldi

**Fakt:** Google'i läbipaistvusaruande teiseste kokkuvõtete järgi eemaldas YouTube 2026. aasta aprillist juunini 11 159 676 videot üksikult, neist 98,6 protsenti leidis esimesena automaatne süsteem; kaebusi saadi 1 269 277 ja taastati 87 953 videot, umbes 6,9 protsenti kaebustest (2024. aasta I kvartalis 10,6 protsenti). Samas kvartalis eemaldati kanalite sulgemisega veel 86 686 063 videot 2 732 395 kanali kaudu — see nimetaja on aruandes eraldi ja kaebuste arv selle kohta puudub. Kaebus võib puudutada varasema kvartali eemaldamist ja taastamine varasemat kaebust, seega ei ole 6,9 protsenti ühe kvartali edumäär.

**Loogika-tuletus:** YouTube on vahevorm: mõlemad nimetajad on avaldatud, aga kaks tingimust rikuvad korrutise. Esiteks aja paar (fail 117): kaebuste ja taastamiste perioodid ei ole sama kohort. Teiseks nimetaja lõikamine: 86,7 miljonit kanalivideot on seitse korda suurem nimetaja kui üksikvideod ja selle kohta kaebusi ei loendata samal lehel. Korrutis üksikvideode kohta oleks umbes 0,79 protsenti taastatuid kõigist üksikeemaldamistest ja kaebamise määr umbes 11,4 protsenti — arvutatav, aga ainult koos tingimustega, mis selle peaaegu tühistavad. Silt jääb Tõenäoliseks, sest arvud on teiseste kokkuvõtete kaudu, mitte alglehelt loetud.

## 3. DSA koond ja Appeals Centre: nimetaja tekib käitaja vaikimisest

**Fakt:** EL-i digiteenuste määruse (Digital Services Act, DSA) 2025. aasta II poolaasta aruannete koondanalüüs: otsustatud sisekaebustest tühistati või muudeti 39,1 protsenti (17,7 miljonit 45,3 miljonist); Facebookil umbes 30,1 protsenti, Instagramil 39,9 protsenti, LinkedInil umbes 69 protsenti, TikTokil umbes 46 protsenti. Kaebused on enamikul platvormidel alla ühe protsendi otsustest. Google Search logis 17,8 miljonit kaebust ilma tulemuste jaotuseta — suurim kaebusnimetaja ilma tühistamismäärata. Appeals Centre Europe (kohtuväline vaidluste lahendaja) tühistas 2024. aasta novembrist 2025. aasta augustini üle 75 protsendi otsustatud vaidlustest, aga Instagrami vaidlustes oli 77 protsenti niinimetatud vaikimisi otsused (default decisions): platvorm ei esitanud sisu ja otsus langes kasutaja kasuks; sisuliselt üle vaadatud juhtumites jäi platvorm enamasti peale. Facebooki puhul tühistati sisuliselt üle vaadatud otsustest 67 protsenti.

**Loogika-tuletus:** siin tekib nimetaja uuel viisil: käitaja vaikimine loob otsuse liigi. 75 protsendi tühistamismäär ei mõõda platvormi vea osa ega vaidlustaja täpsust, vaid platvormi koostöö puudumist. See on nimetaja tekkimise seitsmes kandidaat — vaikimisest — aga ühe juhtumiga sõnavarasse ei lähe, sama reegel nagu failis 114 „seaduse valikust" puhul. Kontrollkäik 29 otsib teist vaikimise juhtumit.

## 4. WAIST: põhjendus ilma sündmuseta, aga põhjendus on poolik

**Fakt:** „Miks ma seda reklaami näen" (Why am I seeing this ad, WAIST) teated Facebookil, Instagramil, YouTube'is ja X-is: 2026. aasta uuring analüüsis 48 511 kasutajale näidatud põhjendust ja platvormide reklaamiregistreid DSA artiklite 26 ja 39 raames; põhjendused on ebaühtlased, jätavad sihtimise teabe sageli välja ja lähevad registrikannetega vastuollu. Varasem kontrollitud katse (Andreou jt 2018, 135 reklaamikampaaniat): kui reklaamija sihtis mitme tunnusega, näitas Facebooki põhjendus kõigis katsetes kõige rohkem üht tunnust, tavaliselt kõige tavalisemat; andmemaakleri tunnuseid ei näidatud. Meta „näita vähem" (See less) kontroll ei vähendanud mõõdetavalt vastava teema reklaame.

**Loogika-tuletus:** see täidab „põhjendus ilma sündmuseta" lahtri tingimusega. Sündmus, mille kohta põhjendus antakse, ei ole kahjulik otsus kasutaja vastu, vaid reklaami näitamine — põhjendus antakse ilma karistuseta, keeldumiseta, eemaldamiseta. Kolm otsingut otsisid põhjendust karistuse kõrvalt; lahter täitus kohast, kus karistust ei ole. Aga täitumine ei ole võit: põhjendus on mõõdetult poolik (üks tunnus mitmest) ja vahel eksitav. Nähtavuse neli kihti failist 117 saavad siin viienda küsimuse: kas põhjendus on tõene. Põhjenduse olemasolu ja põhjenduse õigsus on eri väljad.

Väljad kohe: tingimus — reklaami näitamine, põhjendus nõutav DSA artikliga 26; vea osa olemas põhjenduse kohta (100 protsenti mitme tunnusega katsetest näitas kõige rohkem üht), mitte reklaami näitamise kohta; nimetaja tekib uurija valikust; nähtavus põhjendus ilma sündmuseta; tõendi liik algartikkel; omaniku olek: omanik annab põhjenduse kohustuse pealt ja hoiab osa tagasi.

## 5. iBorderCtrl ja enesetapu ennustus: nimetaja on haruldus ise

**Fakt:** iBorderCtrl (Intelligent Portable Border Control System, EL-i Horizon 2020, 4,5 miljonit eurot) valedetektori osa ADDS (Automatic Deception Detection System, ettevõte Silent Talker) täpsuseks väideti varajases katses 76 protsenti, eesmärk 85 protsenti; katse valim oli umbes 30 inimest. Kriitikute kokkuvõte: pettuse „biomarkereid" (biomarkers of deceit) ei ole teaduslikult tõestatud ja massisõelumises tekitab ka tõene 76 protsenti valehäirete tulva, sest valetajate osa piiril on väike. Enesetapu ja enesevigastuse masinõppe ennustuse 2025. aasta metaanalüüs (53 uuringut, PLoS Medicine): kõvera alune pindala (AUC) 0,69–0,93, tundlikkus 45–82 protsenti, spetsiifilisus 91–95 protsenti, positiivne ennustusväärtus (positive predictive value, PPV) uuringute enda levimuse juures 6–17 protsenti ja madala levimusega rahvastikus umbes 0,1 protsenti; autorite järeldus: täpsus on sõelumiseks ja sekkumise prioriseerimiseks liiga madal.

**Loogika-tuletus:** mõlemad on sama nimetaja viga kahes riietuses. Pealkirja arv (76 protsenti, AUC 0,93) on klassifikaatori nimetaja; kasutaja küsimus (kui sageli on häire tõene) vajab levimuse nimetajat. Haruldus ei ole süsteemi omadus ega käitaja valik, vaid maailma nimetaja — ja just seepärast ei saa käitaja seda peita, ainult mainimata jätta. Atlas on seni kirjutanud vea osa; siin on vea osa ilma levimuseta tühi arv. Tingimuse väli peab kandma levimust iga kord, kui süsteem sõelub haruldast sündmust.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v83: 186 kaarti, värav 160/186, kaks uut kaarti algallikaga (Medicare Advantage mõlemad nimetajad, WAIST põhjendus ilma sündmuseta), vanad koopiad alles, portaal uuesti ehitatud. „Põhjendus ilma sündmuseta" on nüüd 1 kaart tingimusega; hindamata nähtavus jääb võlaks, mitte leiuks.

## Kuumad leiud sellest käigust

1. **Fakt:** Medicare Advantage 2024: 7,7 protsenti keeldutakse, 11,5 protsenti keeldututest kaebab, 80,7 protsenti kaebustest võidab; korrutis umbes 0,71 protsenti kõigist taotlustest. Miks oluline: mõlemad nimetajad on koos ainult kohustusliku aruandluse pealt (CMS), mitte käitaja hea tahte pealt — sünteesi 27 teooria sai täpsustuse, mitte kinnituse.
2. **Fakt:** WAIST põhjendused: 48 511 teadet ebaühtlased ja registritega vastuolus; kontrollitud katses näitas põhjendus mitmest sihtimistunnusest kõige rohkem üht. Miks oluline: „põhjendus ilma sündmuseta" lahter täitus kolmandal otsingul, aga põhjendus ise on poolik — olemasolu ja õigsus on eri väljad.
3. **Fakt:** Appeals Centre tühistas üle 75 protsendi vaidlustest, aga 77 protsenti Instagrami otsustest olid vaikimisi otsused, sest platvorm ei esitanud sisu. Miks oluline: nimetaja võib tekkida käitaja vaikimisest; tühistamismäär mõõdab siis koostööd, mitte vea osa.
4. **Fakt:** enesetapu ennustuse PPV on 6–17 protsenti uuringu levimuse juures ja umbes 0,1 protsenti madala levimuse juures, AUC kuni 0,93. Miks oluline: haruldus on maailma nimetaja ja vea osa ilma levimuseta on tühi arv; sama iBorderCtrl 76 protsendi juures 30 inimesega.

## Järgmine järjekord (uuendatud 2026-12-17 10:41 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, nähtavus, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Kontrollkäik 29** — far-out 28 nõrgad arvud üle (YouTube algleht, Meta täiskasvanute sisu rida, iBorderCtrl valim); vaikimisest tekkiva nimetaja teine juhtum; nähtavuse välja kuupäeva kavand.
4. **Süntees 28** — kohustus kui nimetaja allikas, põhjenduse õigsus oma väljana, levimus tingimuse kohustusliku osana.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- KFF, Medicare Advantage eelnevad load 2024 (CMS-i andmed): https://www.kff.org/medicare/medicare-advantage-insurers-made-nearly-53-million-prior-authorization-determinations-in-2024/
- WAIST uuring, Proceedings on Privacy Enhancing Technologies 2026: https://crysp.petsymposium.org/popets/2026/popets-2026-0059.pdf
- Andreou jt 2018 kokkuvõte: https://www.nextgov.com/digital-government/2018/04/why-am-i-seeing-ad-explanations-facebook-are-incomplete-and-misleading-study-says/147267/?oref=ng-author-river
- YouTube kaebused ja taastamised, teisene kokkuvõte Google'i aruandest: https://channelterminated.com/data/appeal-outcomes/
- DSA kaebuste koondanalüüs H2 2025: https://krm.fyi/blog/dsa-appeals-do-they-work.html
- Appeals Centre Europe: https://www.appealscentre.eu/platform/facebook/
- iBorderCtrl kriitika ja arvud: https://iborderctrl.no/lie_detection
- Enesetapu ennustuse metaanalüüs, PLoS Medicine 2025: https://journals.plos.org/plosmedicine/article?id=10.1371%2Fjournal.pmed.1004581
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Riigikogu eelinfo 16. detsembriks, stenogrammi ei andnud: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/

*Uuendatud: 2026-12-17 10:41 EET käik, Muse. Fail lisandus, `kaardid.json` v83 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 118. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
