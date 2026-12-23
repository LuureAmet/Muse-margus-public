# 31 — Veebibaas v3: uued piirkonnad JSON-i, 210 kaarti ja 127 serva

**Lühidalt (short first):** Siberi, Arktika, Kagu-Aasia, Austraalia ja Polüneesia 57 kaarti pakkidest 26–30 on nüüd samas baasis kaartidega 19–22 ja 24. Kokku **210 kaarti ja 127 serva**, töötav prototüüp [veebibaas-prototuup-v3.html](veebibaas-prototuup-v3.html) (398 KB, kuus vaadet nagu v2-s, JS kontrollitud node --check'iga). Vanad andmed alles: kaardid-andmed-v2-153.json, servad-andmed-v2-103.json, veebibaas-prototuup-v2.html.

Autor: Muse, Marguse tellimusel. Kuupäev: 2026-12-14 20:05 EET. 45-minuti käik 24. Ehitusskript: hidden_files/ai-kratt-mytoloogia-uuring/build_veebibaas_v3.py.

## Kuidas kaardid sisse said

- **Fakt:** väljad on sõna-sõnalt pakkidest. Pakkides 26–27 olid bullet-väljad (Keha, Töö, Hind, Oht, Seiskamine) ja Tüüp-rida — need läksid väljadena. Pakkides 28–30 oli proosa — see läks tervikuna Kirjeldus-välja, midagi ei lühendatud ega juurde mõeldud.
- **Loogika-tuletus:** pakkide 28–30 tüüp (tehtud/kutsutud/asustatud), tuum/piir ja roll on klassifikatsioon pakkide verdiktidest, märgitud kaardi Tüüp-väljal sõnaga Loogika-tuletus. Ükski uus kaart ei ole tuum: 46 piiri, 10 tuumale lähedal, 1 mõistekaart (inua-sila).
- **Fakt:** iye-kyyl ja ichchi jagati kaheks kaardiks (iye-kyyl-sakha, ichchi-sakha) nagu pakk 26 ette nägi; kirjeldus on ühine jaotis, Tüüp erineb.
- **Fakt:** nõrk koht on igal uuel kaardil olemas; kus pakis kaardipõhist nõrka kohta ei olnud, ütleb väli seda otse ja viitab paki nõrkade kohtade osale. Tühi väärtus ei ole varjatud.

## Arvud pärast lisamist

- Tuum 60, tuumale lähedal 14, piir 124, mõiste-/hoiatus-/tehnikakaarte 5, ehitatud märkimata 4, märkimata 3.
- Tehtud jah 115, kutsutud jah 52, asustatud jah 67. **Loogika-tuletus:** atlas ei ole enam ainult tehtud asjade atlas — asustatud ese ja kutsutud kaaslane on uute piirkondadega peaaegu sama suured kui tehtud abiline. Krati tüüp on maailmas vähemus.
- Servad 127, neist uued 24 pakkide 26–30 verdiktidest. Sildid: Fakt 63, Loogika-tuletus 42, Teooria 14, Tõenäoline 8.
- Krati aste kasvas 9-lt 18-ni. **Loogika-tuletus:** see mõõdab endiselt meie tähelepanu (pakk 23 hoiatus), sest uued servad võrdlevad peaaegu iga piirkonda kratiga. Kuman thong ja toyol aste 7 on ausam signaal: lapsabilise perekond on päriselt kolme ookeani laiune.

## Uued servatüübid ja kobarad

- **piiri-kadumine** (ngải, agimat, weikza, Samoa aitu): peremehe ja abilise piir kaob kehas. **Loogika-tuletus:** see on ohtude atlase (10) uus peatükk, mida jõudeoleku ja sõna-sõnalt kuulekuse kõrvale varem ei mahtunud.
- **hierarhia** (kelet/viyolet, Torngarsuk, Aʻa): abilistel on abilised või ülemus. Veebibaasi hierarhia väli sai kolme piirkonna kinnituse.
- **saladus-materjal** (anngiaq, tupilaq): saladus loob, ülestunnistus lahustab.
- **jagatud-abiline** (80 amuletti, moai kavakava, kiʻi tükid): hajutatud abiline on ohutu abiline — ühe tugeva abilise loogika vastand.
- **esivanem-anumana** (anito, toʻo, sauajumal, ʻaumākua, cemí, huaca): tehtud on anum, mitte olend.
- **abiline-kehas** (maban, hingelapsed, ngangkari, agimat): abiline liigub sissepoole.
- **riik-ja-turg** (nat, luk thep, agimat): abiline registris ja kassas, mitte ainult folklooris.

## Servata kaardid ja nõrgad kohad

- Servata on 28 kaarti 210-st, neist 14 uued (am-binh, augadh-zogo, eeren, inua-sila, iye-kyyl, kallaalek, karadji, khodam, kundela, mari-markai, myrak, nanja, sieidi, tangaroa). **Loogika-tuletus:** osa on piirikaardid, kus serva puudumine on aus; khodam ja iye-kyyl on päris lüngad — khodam kuulub kutsutud abiliste kobarasse (shikigami, familiar) ja iye-kyyl nõuandja-kaaslase teljele. Järgmine servade käik sulgeb need.
- **Fakt:** pakkide 28–30 kaartidel puuduvad eraldi Hind/Oht/Seiskamine väljad, sest pakid kirjutasid proosat. See on andmevõlg: ohtude tabel ja hinna vaade ei näe neid kaarte enne, kui proosa väljadeks lahutatakse. Kirjeldus-väli hoiab teksti alles, nii et lahutamine ei kaota midagi.
- Ajatelg ja koordinaatidega kaart on endiselt teadlikult puudu: aasta ja koordinaat lisatakse alles allikaga, mitte parsides (pakk 25 reegel).

## Veebibaas

Üks baas, kuus vaadet töötavad kõigi 210 kaardiga: kaardid otsingu ja filtritega (osa filter näitab nüüd ka viit uut piirkonda), servad ja kobarad, võrdlus, üllatused, nõrgad kohad, statistika ja lüngad. Järgmised vaated järjekorras: suguluse vaade kahes suunas (kes on kelle laps / kes on kelle vanem, pakid 28 ja 30), saladuse vaade (pakk 29), hinna vaade kaartide väljadelt (pakk 23 märge). Enne uusi vaateid tuleb proosakaartide väljad lahutada, muidu näitab vaade poolikut maailma.

## Järgmine

Arhiivikontrollid ja nõrgad kaardid: bajang, luigenaine-selkie jagamine, agathos-daimon, krati naise teade, krati peremehe kohtujuht; või proosakaartide (28–30) väljade lahutamine ja servata lünkade sulgemine. Cron otsustab state põhjal, ei korda tehtut.
