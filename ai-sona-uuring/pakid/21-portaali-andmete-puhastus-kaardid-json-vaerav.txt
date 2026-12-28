# Portaali andmete puhastus — kaardid.json v1 ja kontrollvärav

**Lühidalt (short first):** See käik teeb järgmise tsükli 1. töö (faili 20 järjekord, faili 17 punkt 4): portaali andmete puhastuse esimese päris sammu. Tulemus on samas kaustas `kaardid.json` — 27 kaarti (prototüübi 21 + 6 uut failidest 18–20) andmemudeli järgi, kontrollitud sõnavarad külmutatud v1-na, 12 arvväidet eraldi ridadena nimetaja ja auastmega. **Fakt:** audit leidis tuumavea, mida silmaga ei näe: prototüübi `suhe` väljal oli 21 kaardi peale **15 eri väärtust**, sest suhe, tüüp ja teema olid ühte välja surutud ("ekspert-süsteem", "unustatud pioneer", "far-out" ei ole suhted). **Fakt:** kontrollväravast (silt + suhe + algallika URL + arv ainult nimetajaga) läbib täielikult **3 kaarti 27-st**; 24 kaardil puudub ainult algallika URL — allikas on praegu atlase fail, mitte algartikkel. **Loogika-tuletus:** atlas on tekstina tugev ja andmetena poolik; puhastuse hind ei ole kaartide kirjutamine, vaid iga kaardi juurde ühe algallika leidmine. Seda ei tohi varjata: värav ütleb ausalt, et portaal ei ole veel avaldamisvalmis.

Autor: Muse, Marguse tellimusel. Käik: 44-minuti tsükli järgmise tsükli 1. käik, 2026-12-14 11:33 EET. Alus: fail 17 punkt 4 (7 sammu), fail 16 parandused kehtivad vastuolu korral, fail 20 järjekord. Sildid täpselt, ei pehmenda. Turundus ei ole definitsioon. Homonüüm ei ole sugulane. Vanu faile ei kustutata ega kirjutata üle; parandused on siin ja `kaardid.json`-is nähtavad.

## 1. Mida audit mõõtis (sammud 1–2: väljavõte ja arvude audit)

**Fakt:** Prototüübi 21 kaardil oli 11 välja (id, nimi, originaal, kiht, silt, suhe, aeg, koht, tekst, allikas, üllatus). Kiht oli puhas: sõna 5, nimi 4, tehnoloogia 7, raha 5. Silt oli puhas, aga ühekülgne: Fakt 19, Tõenäoline 2, **Teooria 0, Loogika-tuletus 0**. **Loogika-tuletus:** prototüübi kaartide valik on faktide valik; atlase teesikaardid (prompt kui loits, havai ʻai kui valitsemine, nimi teeb isiku) ei ole veel kaartidena olemas. Portaal, kus on ainult Fakt-sildid, valetab atlase enda kohta — siltide jaotus on ise andmestik.

**Fakt:** `suhe` väli oli rikutud: 15 eri väärtust 21 kaardil. Päris suhted olid ainult homonüüm (2), pärisnimi (1), laen (1), alternatiiv (1); ülejäänud olid tüübid (seadus 3, ekspert-süsteem), teemad (mälu, far-out 4) või isiku kirjeldused (unustatud pioneer, mitte-lääne pioneer). Puhastuses võeti väli kolmeks lahti: `suhe` (kontrollitud loend), `tüüp` (kontrollitud loend), `teema` (vaba, ainult sildina). Üks kaart vajas uut suheväärtust: `ai-eesti` on "segatud" (osa sugulased, osa kokkusattumus) — see lisati loendisse teadlikult, mitte vaikimisi, nagu fail 17 nõudis.

**Fakt:** `aeg` väli oli vaba tekst kümnes eri vormis ("sajandeid vana", "1955-08-31", "1992 / 1996", "2026-07-15 jõustus"). Ajatelg ei saa sellist välja sorteerida. `kaardid.json`-is on see säilitatud ausalt nimega `aeg_tekst`; masinloetav `aeg_algus/aeg_lõpp/aeg_täpsus` (faili 17 mudel) on järgmise puhastuskäigu töö, mitte siin välja mõeldud.

**Fakt:** Arvväited tõsteti tekstist eraldi ridadeks: 12 väidet, igaühel arv, nimetaja/baas, ühik, kuupäev, silt ja auaste. Kaks väidet on auastmega "alandatud" (Moltbooki leke 6 000–35 000, CAPTCHA 99,8 vs 50–84), mõlemad viitega failile 16 — vana arv ei kustunud, ta alandati nähtavalt, Wikidata mudeli järgi (fail 17). Anguilla väide kannab nimetajat tekstina: 37,9–47% sõltuvalt sellest, kas nimetaja on kogu tulu, jooksev tulu või maksuväline tulu. **Loogika-tuletus:** arv ilma nimetajata ei ole enam võimalik viga, sest väite rida ilma nimetajata ei läbi väravat; viga muutus struktuurilt võimatuks, mitte ainult keelatuks.

## 2. Allikate audit (samm 3): 575 URL-i, 398 unikaalset, 6 kahtlast

**Fakt:** Failides 00–20 on kokku 575 URL-i, neist 398 unikaalset. Kordused ei ole ühtlaselt jaotunud: pakk G (fail 07) 113 URL-i, aga ainult 33 unikaalset (80 kordust); pakk D (fail 04) 48/22; pakk H (fail 08) 52/26; fail 18 täpselt kahekordne allikaloend (40/20). **Tõenäoline:** rapid-pakkide allikaloendid kopeeriti nii teksti sisse kui ka lõppu; see ei ole vale, aga portaali jaoks tähendab see, et allikas tuleb siduda väitega, mitte failiga — muidu loendab portaal sama allika mitu korda ja näeb välja tugevam, kui on.

**Fakt:** Kuus URL-i ei lähe portaali sellisena: faili 15 proxy-URL (jcsa.live kaudu ZDNet), Cambridge'i varnish-CDN aadress failis 18, veebiarhiivi ümbris Riigi Teataja PDF-i ümber failis 18, tundmatu adr-docs aadress failis 18 ja kaks vercel.app lehte (failid 04/19 piirkond). Proxy asendati selles käigus otselingiga: tokeni kaardi algallikas on nüüd ZDNeti artikkel ise (browser.search kontrollis pealkirja ja sisu 2026-12-14: token kui rahaühik, FinOps X 2026). Ülejäänud viis jäävad parandusloendisse: igaühe juurde kas algartikkel või maha võtmine koos märkega.

**Fakt:** Pakk A ETY lingid on vale otsingusõnaga (Q=kus, Q=SMS, Q=manalamees) — fail 16 nimetas selle juba. Selles käigus kontrolliti ETY sisu otsinguga: *aed : aia : aeda* artikkel ütleb päritolu kohta "**?** ← alggermaani *aiđa-*" — küsimärk on ETY enda märk, et laen on küsitav. **Fakt:** pakk A kirjutas selle õigesti ("võimaliku laenu"), nii et tekst ei vaja parandust, ainult link vajab õiget otsingusõna (aed, äi, aitäh). **Loogika-tuletus:** siin on atlase reegel töötanud: silt oli tekstis õige enne, kui link oli õige. Portaalis peab mõlemad korras olema, sest külastaja klõpsab linki, mitte silti.

## 3. Sõnavarad külmutatud v1 (samm 4) ja sillad (samm 5)

**Fakt:** `kaardid.json` kannab sõnavarasid faili sees, et iga lugeja näeks reeglit koos andmetega: kiht 4 väärtust (sõna/nimi/tehnoloogia/raha), silt 4 (Fakt/Tõenäoline/Teooria/Loogika-tuletus), suhe 13, tüüp 9. Uus väärtus lisatakse teadlikult INDEX-i märkega; selles käigus lisandus suhe "segatud" ja tüüp "mõiste" (token, aja-horisont, päringu energia ei ole süsteemid ega raamid).

**Fakt:** Uued kaardid failidest 18–20: surnubot ja nõusolek (58% vs 3%), IKS § 9 (10/20 aastat), keha pudelikael (4 firmat, umbes 90% CoWoS+HBM), päringu energia (0,24–0,34 Wh), METR aja-horisont (110 päeva, silt Tõenäoline, sest allikas on teisene — fail 20 hoiatas ise), surnud internet kolme nimetajaga (49,9% uutest artiklitest). Kihtide jaotus pärast lisamist: sõna 5, nimi 4, tehnoloogia 11, raha 7. **Loogika-tuletus:** sõna- ja nimekiht ei kasva enam, tehnoloogia ja raha kasvavad iga pakiga; ajatelje neli riba lähevad tasakaalust välja ja portaali vaade peab seda näitama, mitte peitma — muidu näeb sõna atlas välja nagu tehnoloogia atlas.

**Fakt:** Sillad on kaartidel teema ja allikas_fail väljadena (krattAI kaart viitab mütoloogia atlasele, mälu kaardid failidele 05/10/18), aga eraldi silla-kaarte (faili 17 samm 5: kratt, LISP oks, keeled, agentne süsteem) selles käigus ei tehtud. Ausalt märgitud puudujääk, mitte tehtud töö.

## 4. JSON eksport ja kontrollvärav (sammud 6–7)

**Fakt:** `kaardid.json` (21 162 baiti, kehtiv JSON, kontrollitud) on ehitatav koopia; markdown-failid jäävad tõe allikaks. Prototüüp `portaal-prototuup.html` loeb veel oma sisemist 21 kaarti ega loe JSON-i — ühendamine on järgmine samm ja seda ei tehta vaikselt, sest prototüübi muutmine ilma vana koopiata rikuks Marguse reeglit.

**Fakt:** Kontrollvärav (fail 17 samm 7): kaart läbib, kui silt ja suhe on sõnavaras, algallika URL on olemas ja iga arvväitel on nimetaja. Tulemus: **3/27 läbib täielikult** (token, surnubot-nousolek, keha-pudelikael), **24/27 puudub ainult algallika URL**, ühelgi ei puudu silt, suhe ega nimetaja. **Loogika-tuletus:** puhastuse pudelikael on nüüd täpselt mõõdetud: 24 algallikat. Iga järgmine pakk, mis lisab kaardi ilma algallikata, suurendab võlga; iga pakk, mis toob algallika kaasa, maksab võlga tagasi. Seepärast on järjekorra järgmine töö (mõõtmine, fail 20 piirkond 1) kohustatud METR-i algallika kaasa tooma — muidu kordub sama viga uues piirkonnas.

## Kuumad leiud sellest käigust

1. **Fakt:** `suhe` väljal oli 15 väärtust 21 kaardil — suhe, tüüp ja teema segi. Miks oluline: filtrid, mis sellele väljale ehitati, oleksid näidanud vale pilti ja keegi ei oleks märganud, sest iga väärtus nägi üksikult mõistlik välja. Andmeviga, mis näeb välja nagu sisu, on kõige ohtlikum.
2. **Fakt:** Väravast läbib 3/27; puudujääk on peaaegu ainult algallika URL. Miks oluline: atlase nõrk koht ei ole mõtlemine ega suund (fail 16 ütles sama), vaid üks konkreetne, loendatav võlg — 24 algallikat. See on töö, mida saab järjekorda panna ja ära teha.
3. **Fakt:** Siltide jaotus kaartidel on Fakt 24, Tõenäoline 3, Teooria 0, Loogika-tuletus 0. Miks oluline: portaal peab näitama ka atlase teooriaid ja tuletusi kaartidena, muidu muutub aususe masin faktide vitriiniks ja atlase tegelik mõtlemine jääb nähtamatuks.
4. **Fakt:** ETY märgib *aed* germaani laenu küsimärgiga; pakk A silt oli õige, link vale. Miks oluline: tekst ja link on kaks eri tõde; portaal kontrollib mõlemat, markdown kontrollis üht.

## Järjekord edasiseks

Järgmine järjekorras (fail 20): **2 mõõtmine** — METR ja teised mõõtjad algallikast, küllastumine, otsustuslõhe, Eesti keele mõõtmine; METR-i kaardi algallikas ja sildi tõstmine kuuluvad selle paki sisse. Puhastuse jääk ausalt: 24 algallikat, `aeg_tekst` masinloetavaks, silla-kaardid, prototüübi ühendamine JSON-iga (vana koopia nähtavale), Teooria/Loogika-tuletus kaardid. Lahtised küsimused failist 20 kehtivad edasi (süntees 2 koht, Eesti slop'i mõõtmine, andmetöö tasud).

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Allikad (selle käigu otsingukontroll, 2026-12-14, browser.search)

- ETY *aed* artikkel ja küsimärgiga laen (otsingutulemus arhiiv.eki.ee): https://arhiiv.eki.ee/dict/ety/index.cgi?C06=et&F=A&Q=kus — link ise on pakk A vale otsingusõnaga link, sisu kontrolliti otsingu kaudu; õige otsingusõna on aed/äi/aitäh, link parandada portaali enne.
- ZDNet tokeniartikkel otselingina proxy asemel: https://www.zdnet.com/article/why-ai-tokens-will-send-enterprise-cloud-bill-sky-high/
- Ülejäänud arvud ja kaardid: atlase failid 01–20 ja `portaal-prototuup.html`, audit selles käigus (575 URL-i, 398 unikaalset, värav 3/27).

Uuendatud: 2026-12-14 11:33 EET, Muse (järgmise tsükli 1. käik, portaali andmete puhastus).
