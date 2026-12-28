# Süntees 27: tühi lahter on struktuur, kaebusnimetaja on enesevalik, mõõtja viga on oma kiht, nähtavus on kihiline

**Lühidalt (short first):** Faili 116 järjekorra 3. punkt, 2026-12-17 09:57 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis eelnõu tausta, kriitika ja 16.12.2026 päevakorra, ametlikku stenogrammi ega tähtaega ei andnud; II lugemisele saatmine jääb sildiga Tõenäoline. Punkt 2 (TI-Hüppe tulemused) ei liikunud: Tartu ülikooli, Stanfordi ja OpenAI uuring üle 9 000 õpilasega, esimesed tulemused oodatud 2026. aasta lõpuks, avaldamata. **Süntees:** atlas on jõudnud kohani, kus tühjad lahtrid ütlevad sama palju kui täidetud. Kolm tühja liiki tuleb lahus hoida: põhimõtteline tühi (sünteesikaardil algallikat ei ole), otsitud ja leidmata („põhjendus ilma sündmuseta" ikka 0 kaarti, võrgu valiku kolmas mõõdetud juhtum leidmata) ja hindamata (vea nähtavus on hinnatud ainult 14 kaardil 183-st). Kaebusnimetaja on enesevalik: tühistamismäär kaebajate seas ei ole vea osa kõigi otsuste seas, ja korrutis kaebamise määr korda tühistamismäär on ainus aus sild kahe nimetaja vahel. Mõõtja viga on oma kiht: Instacarti nimetaja, audiitori sihipaar ja Anthropicu tekstikiht näitavad, et iga arv kannab ka mõõtja enda vea. Nähtavus on kihiline: sündmus, põhjendus, koondarv ja tekstikiht on neli eri nähtavust, mitte üks omadus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Tühi lahter kolmes liigis

**Fakt:** `kaardid.json` v81-s on 183 kaarti. Vea nähtavus on hinnatud 14 kaardil (sündmus ilma põhjenduseta 5, kumbki mitte 2, sündmus ja põhjendus 1, süntees 6), hindamata 169 kaardil. Nimetaja tekkimine on täidetud 28 kaardil, tõendi liik 34 kaardil. Sõnavara väärtus „põhjendus ilma sündmuseta" on olemas alates failist 114 ja kaarte selle väärtusega on ikka 0. Tõendi liik „käitaja tunnistus" oli sõnavaras ilma kaardita, kuni fail 116 lisas esimese (Instacart).

**Loogika-tuletus:** need kolm tühjust ei ole üks asi. Põhimõtteline tühi on otsus: sünteesikaardil ei ole algallikat, sest väide on atlase enda tuletus, ja värav 158/183 loendab seda ausalt. Otsitud ja leidmata on leid: „põhjendus ilma sündmuseta" puudumine kahe far-out käigu otsingu järel ütleb midagi maailma kohta — põhjendusi antakse peaaegu alati koos sündmusega või üldse mitte. Hindamata on võlg: 169 kaarti ootab nähtavuse hindamist ja see arv ei ütle maailma kohta midagi, ainult atlase kohta. Kui kolm liiki ühte lahtrisse panna, loeb lugeja võlga leiuks ja leidu võlaks.

**Loogika-tuletus:** reegel edasiseks: iga uus sõnavara väärtus saab sünnikuupäeva ja iga tühi lahter saab liigi. Sõnavara väärtus ilma kaardita on lubadus otsida, mitte leid; selle väärtus muutub leiuks alles siis, kui otsing on tehtud ja tulemus on null — nagu „põhjendus ilma sündmuseta" praegu on. See on sama joon nagu „ei ole" uurimise reegel: puudumine on vastus ainult koos otsingu logiga.

## 2. Kaebusnimetaja: enesevalik ja korrutis

**Fakt:** atlases on kaks kaebusnimetaja kaarti. TikTok EL-is: AI-sisu kaebustest tühistati 87,6 protsenti (32 783/37 409), nimetaja on kaebused, mitte kõik eemaldamised (fail 115). Anthropic: teiseste allikate järgi 398 000 kaebust 11,4 miljoni keelatud konto kohta ja 42 000 tühistamist, ehk 10,6 protsenti kaebustest ja 0,37 protsenti keeludest, silt Tõenäoline (fail 116). Faili 115 Medicare'i näide: 11,5 protsenti kaebab ja 80,7 protsenti kaebustest tühistatakse.

**Loogika-tuletus:** kaebajad valivad ennast ise nimetajasse. Seepärast ei ole tühistamismäär vea osa: 87,6 protsenti ei ütle, et 87,6 protsenti eemaldamistest on valed, ja 10,6 protsenti ei ütle, et 89,4 protsenti keeldudest on õiged. Aus sild kahe nimetaja vahel on korrutis, sama mis faili 63 vaidlustuse korrutis: kaebamise määr korda tühistamismäär võrdub parandatud otsuste osa kõigist otsustest. Anthropicu puhul on korrutis arvutatav (3,5 protsenti kaebab, 10,6 protsenti tühistatakse, korrutis 0,37 protsenti keeludest parandatakse). TikToki puhul korrutis ei ole arvutatav, sest eemaldamiste koguarv kaebuste kõrval puudub — ja see puudumine on käitaja valik, mitte juhus.

**Teooria:** kaebusnimetaja on käitajale kõige mugavam nimetaja: see näitab parandamist ilma vea osa näitamata. Kõrge tühistamismäär kõlab enesekriitikana ja madal kõlab täpsusena, mõlemad ilma kõigi otsuste nimetajata. Seda ei tõesta kaks kaarti; see on ennustus, mida far-out 28 saab otsida: kas leidub käitaja, kes avaldab mõlemad nimetajad koos.

## 3. Mõõtja viga on oma kiht

**Fakt:** kolm kontrollkäigu 28 parandust olid kõik mõõtja, mitte mõõdetava kohta. Instacarti nimetaja oli 193 analüüsitud esitust, mitte umbes 400 värvatut. AI-audiitori parim mudel vahetub sihi järgi: 99 protsendi tabamissihi juures 15,1 protsenti valehäiret ühel mudelil ja 81 protsenti teisel, 95 protsendi sihi juures alla 4 protsendi kolmandal järjestusel. Anthropicu arvud puuduvad ametliku lehe tekstikihist, kuigi leht on uuendatud.

**Loogika-tuletus:** iga atlase arv on kahe vea summa: süsteemi vea osa ja mõõtja vea osa. Seni on atlas kirjutanud esimest ja parandanud teist kontrollkäikudes. Süntees 27 ütleb selle välja: kontrollkäik ei ole koristus, vaid mõõtja vea mõõtmine. 28 kontrollkäiku on andnud ühe seaduse (pealkirja-arv jääb, tähendus parandatakse) ja see seadus ongi mõõtja vea jaotus: nimetaja, põhjus, mudeli nimi, loendamisreegel, küsimus, auaste, kuupäev, piiride arv.

**Loogika-tuletus:** tunnistus ja mõõtmine ei ole vastandid. Instacarti puhul toetasid uuringu regressioonid ettevõtte randomiseerituse tunnistust. Faili 114 järjekord tunnistus, tingimuslik turundusarv, kohustusega vea osa on seega järjestus tõendi tugevuse, mitte liigi järgi: tunnistus, mida mõõtmine kontrollib, on tugevam kui mõõtmine, mida keegi ei kontrolli.

## 4. Nähtavuse kihilisus

**Fakt:** nähtavuse väljal on praegu kaks mõõdet: sündmus ja põhjendus. Fail 116 lisas kolmanda ja neljanda kihi ilma välja muutmata: koondarvude nähtavus (kas käitaja avaldab kaebuste ja tühistamiste arvu) ja tekstikihi nähtavus (kas arv on lehe tekstis loetav või ainult pildikihis). Variban on kumbki mitte: sündmust ei teatata ja põhjendust ei anta (fail 115). Instacarti hinnavahe oli sündmus ilma põhjenduseta, kuni uuring põhjenduse avalikustas.

**Loogika-tuletus:** nähtavus ei ole kaardi omadus, vaid kaardi ja aja paar: Instacarti nähtavus muutus uuringu avaldamisega, Anthropicu oma võib muutuda lehe parandusega. Seepärast vajab nähtavuse väli kuupäeva samamoodi nagu definitsiooni aste sai kuupäeva failis 45. Ilma kuupäevata nähtavus aegub vaikselt ja atlas ei tea, milline kaart on vananenud.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v82: 184 kaarti, värav 158/184, üks uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (põhimõtteline tühi, loendatud), vana koopia alles, portaal uuesti ehitatud. Vea nähtavus hinnatud 15 kaardil 184-st sünteesikaardiga koos; hindamata 169 jääb võlaks, mitte leiuks.

## Kuumad leiud sellest käigust

1. **Fakt:** vea nähtavus on hinnatud 14 kaardil 183-st ja „põhjendus ilma sündmuseta" on ikka 0 kaarti kahe otsingu järel. Miks oluline: tühi lahter on kolme liiki — põhimõtteline, otsitud ja leidmata, hindamata — ja ainult teine on leid maailma kohta.
2. **Loogika-tuletus:** kaebusnimetaja tühistamismäär ei ole vea osa; aus sild on korrutis kaebamise määr korda tühistamismäär, Anthropicul 0,37 protsenti, TikTokil arvutamatu, sest kogunimetaja puudub. Miks oluline: käitaja valib nimetaja, mis näitab parandamist vea osa näitamata.
3. **Fakt:** kontrollkäigu 28 kolm parandust olid kõik mõõtja kohta (nimetaja 193, sihipaar, tekstikiht). Miks oluline: iga arv kannab süsteemi vea ja mõõtja vea; kontrollkäik mõõdab teist.
4. **Loogika-tuletus:** nähtavus on neli kihti (sündmus, põhjendus, koondarv, tekstikiht) ja kaardi ning aja paar. Miks oluline: ilma kuupäevata nähtavus aegub vaikselt nagu definitsiooni aste enne faili 45.

## Järgmine järjekord (uuendatud 2026-12-17 09:57 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, nähtavus, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 28** — uued nurgad väljadega kohe; otsida käitajat, kes avaldab kaebuste ja kõigi otsuste nimetaja koos (sünteesi 27 teooria test), ja „põhjendus ilma sündmuseta" kolmas otsing.
4. **Kontrollkäik 29** — far-out 28 nõrgad arvud üle; nähtavuse välja kuupäeva kavand.

## Allikad (kontrollitud 2026-12-17 browser.search abil; ülejäänud failidest 112–116)

- Agendikoodi taust ja kriitika, stenogrammi ei andnud: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe, tulemused 2026 lõpuks, avaldamata: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- Anthropicu ametlik leht: https://www.anthropic.com/transparency/system-trust-reporting
- Instacarti uuring: https://groundworkcollaborative.org/work/instacart/

*Uuendatud: 2026-12-17 09:57 EET käik, Muse. Fail lisandus, `kaardid.json` v82 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 117. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
