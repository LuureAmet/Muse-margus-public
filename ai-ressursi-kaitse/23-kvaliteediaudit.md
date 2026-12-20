# Kvaliteediaudit — ai-ressursi-kaitse 01–22 + index.html

2026-12-20. Audit ei kirjuta faile ümber; iga leid on fail +
rida + soovitatud parandussõnastus. Kontrollitud: keel ja
sildid, allikate olemasolu ja tugevus, korduvad väited
konfliktsete numbritega, vastupidi loetavad laused (Nutti
vea klass: silt esitatud oma hinnanguna), vastasargumendi
puudumine tugeva väite juures.

## Top 15

### 1. KRIITILINE — Nutti-klassi viga koondfailis endas
`02-neli-perspektiivi-koond.md:124` — "AI on ~0,5% heitest ja
~1,5% elektrist (kõik andmekeskused, AI osa murdosa sellest)".
Lause esimene pool paneb andmekeskuste arve AI kaela — täpselt
siltide trikk, mille vastu kogu töö on. Sulg ei päästa, sest
kiire lugeja loeb esimest poolt.
Parandus: "Kõik andmekeskused kokku on ~0,5% heitest ja ~1,5%
elektrist; AI osa sellest on murdosa (~15%)."

### 2. KRIITILINE — sisemine matemaatikavastuolu
`04-inimliigi-elukulu-toostused.md:60` — samas lõigus "reklaam
on ~2,5 korda suurem kui andmekeskuste elektriarve" ja
"Täpsemalt: umbes 25 korda". 1 trln / 40 mld = 25. 2,5 on vale.
Parandus: kustuta 2,5x lause, jäta 25x oma arvutuse sildiga.

### 3. index.html — null allika-URL-i kogu lehel
`index.html` (319 rida, 51 Fact silti) ei sisalda ühtegi
välist URL-i. Avalik uks on kõige loetavam kiht ja ainuke,
kus lugeja ei saa ühtegi numbrit kontrollida. Expand-plokid
nimetavad asutuse, aga linki ei ole.
Parandus: iga expand-plokk saab 1 otselingi (IEA, FAO, WHO,
Nutt) ja iga sektsiooni lõppu "fail NN" link on juba olemas —
lisa allikate rida expandi sisse.

### 4. Kolm faili ilma ühegi URL-ita
`02` (koond), `06` (populism), `20` (token) — 0 URL-i.
Koond ja populism on tsiteerimisfailid; ilma viiteta harufailile
iga numbri juures muutuvad need allikata väideteks, kui keegi
neid eraldi jagab.
Parandus: iga numbri taha sulgudesse (fail 01/03/04/05) —
06 teeb seda osaliselt lõpus, 02 ja 20 mitte.

### 5. Sildid kahes keeles segamini
254x `**Fact`, 37x `**Fakt`, 49x `**Likely`, 7x `**Tõenäoline`,
33x `**Theory`, 2x `**Teooria`, pluss `Logic-deduction` /
`Loogika-järeldus` / `Loogika` kolm vormi. Failid 01 ja 04
kasutavad eesti silte, ülejäänud inglise. Lugeja ei tea, kas
Fakt ja Fact on sama tase.
Parandus: üks standard — Fact / Likely / Theory /
Logic-deduction — ja eesti failidesse märkus esimesel real,
et silt on inglise keeles tahtlikult.

### 6. AI osa: 60 vs 62 TWh, jahutusega või ilma
`01:46` ~60–62 TWh ilma jahutuseta; `03:15` ~60; `04:17` ~62;
`14` ~62; `02:14` ~60; index ~60. Vahe on väike, aga
"ilma jahutuseta" täpsustus on ainult failis 01 — mujal
esitatakse sama arvu koguarvuna.
Parandus: standardlause kõikjale: "~60–62 TWh kiirendatud
servereid, jahutuseta; koos jahutusega rohkem, IEA puhast
AI arvu ei avalda."

### 7. Bitcoin kolm erinevat arvu
`01:162` 138 / 159 / 189 TWh (2024 keskpaik / 2024 / 2025);
`14` 138–183 TWh 2024. `01:163` "andmekeskused 2,6x
Bitcoinist" kehtib ainult 159 juures. Vastane võtab suurima,
meie väikseima — mõlemad samast kaustast.
Parandus: üks ankur koos kuupäevaga: "159 TWh 2024 parim
hinnang (Cambridge), vahemik lai" ja kordajad selle pealt.

### 8. Nõrgad allikad tugevate Fact siltide all
`03:24` Newzoo number notebookcheck.net kaudu; `03:31` MIDiA
games.mxdwn.com kaudu; `03:81` IEA 2014 ooterežiim
platform.test.zdnet.com kaudu (test-domeen, 302); `05:26`
DeepMind scihub101.com kaudu (agregeerija); `04:16`
globechart.com; `22:21,35,50` globechart-com.pages.dev kolm
korda. Number võib õige olla, aga Fact silt nõrga allika
all on koht, kust vastane sisse murrab.
Parandus: asenda primaarallikaga või alanda silt
Likely (vahendatult) ja kirjuta vahendaja nimi juurde.

### 9. Wikipedia 10 korda, sh koormavates kohtades
`03:101` Katar >220 mld; `12:186` põlevkivi; `12:361`
Semipalatinsk; `12:375` Tšernobõl; `11:31` väljasuremine.
Wikipedia on hea uks, halb tõend.
Parandus: iga koormav number saab primaarallika (FIFA,
IAEA, IPBES) või sildi Likely (Wikipedia kaudu).

### 10. Liha: 12% vs 14,5%, maa 77% vs 83%
`04` FAO 12% ja 77% põllumaast; `17` Poore & Nemecek 83%
põllumaast; vanem FAO 14,5% esineb taustana. Mõlemad on
õiged eri metoodikaga, aga failid ei ütle seda üksteise
juures — lugeja näeb vastuolu.
Parandus: standardlause: "12% (FAO 2023, ilma maakasutuse
muutuseta) kuni 14,5% (FAO 2013 metoodika); maa 77–83%
definitsiooni järgi."

### 11. Päring ja pilt: piirivahe esitatud eri arvudena
Päring 0,10 Wh (kitsas piir, `16`) vs 0,24–0,34 Wh (lai,
`01`, index). Pilt 0,63 Wh (SD3) vs 2,9 Wh (keskmine) vs
11,5 Wh (halvim). Index kasutab väikseimat ilma piirita.
Parandus: indexi inimlik kiht saab vahemiku: "pilt 0,6–3 Wh
mudeli järgi, 39 pilti = tass teed parima mudeliga."

### 12. Tugev väide ilma vastasargumendita samas kohas
`06:85` "mõtlemine on ainuke asi, mis need ahelad lahti
harutab"; `02:128` "AI toodab mõtlemist, mis likvideerib osa
neist ahelatest" — Logic-deduction sildiga, aga mehhanism
ja vastaspool (rebound, junk-kasutus) on teistes failides.
`20` tokeni kohustus: vastaspool (sunnitud kasutus =
sunnitud junk) puudub täielikult.
Parandus: iga "ainuke" saab samasse lõiku ühe lause
vastaspoolt või sildi Theory.

### 13. INDEKS on vananenud
`INDEKS.md` loetleb failid kuni 06 + kutse; 07–22 puuduvad.
Avalik uks viitab INDEKSile kui "alusta siit" — uus lugeja
ei leia poolt tööst.
Parandus: täienda INDEKS 07–23 ja superküsimuste rida.

### 14. Keel: inglise sõnad eesti lauses ilma vajaduseta
"junk" (16 korda koos slop/ajupesu/propakanda), "streaming",
"inference", "rebound", "expand", "case-002". Osa on Marguse
enda sõnavara ja jääb; osa on workerite laiskus, kus eesti
sõna on olemas (voogedastus on failis 01 kasutusel, mujal
streaming). Ebajärjekindlus on probleem, mitte laen ise.
Parandus: sõnastik INDEKSisse: streaming = voogedastus,
inference = järeldus, rebound = tagasilöök; junk/slop jäävad
Marguse terminiteks koos seletusega esimesel kasutusel.

### 15. Nutti parandus on õige, aga üks lause on ikka laetud
`index.html:243` — "Samad inimesed, kes MDMA-d narkoks
sõimavad, ei puutu sellega ausalt kokku" esitab Marguse
hinnangu faktina ilma sildita. See on tema seisukoht ja
tohib lehel olla, aga silt peab peal olema, muidu on see
sama klassi viga vastassuunas.
Parandus: lisa "(Marguse seisukoht)" või Theory silt.

## Muud leiud

- `09` Theory silte 0 — 17 haru, ükski väide ei ole Theory.
  Ebatõenäoline; vähemalt kuldsed kulud (varjatud kahju)
  on mudelid, mitte mõõtmised. Alanda osa Likely peale.
- `18` ainult 7 URL-i 20 Fact sildi kohta — kõige õhem
  allikakate teadusfailidest.
- Sport 2,3 trln (kogu majandus) vs 463–515 mld (tuum)
  esineb `03`, `15`, indexis ilma definitsioonita samas
  lauses; `15` seletab, index mitte.
- TV: 737 mln inim-aastat (`03`) ja 28 600 tundi elu
  jooksul (`18`) on kooskõlas, aga kumbki ei viita teisele.
- `08` Allari mustand kasutab 0,5%/1,5% ilma "kõik
  andmekeskused" täpsustuseta samas lauses (rida 46) —
  Allar on täpne inimene, see lause saab vastuse.
- Otsingulogid on olemas enamikus harudes; `02`, `06`, `20`
  ilma — koondfailidele sobib, aga märgi see INDEKSis.
- Ühtegi surnud linki valimis ei leitud (zdnet test 302,
  ülejäänud 200), aga täielikku linkide kontrolli ei tehtud —
  see on järgmine samm, mitte tehtud töö.

## Kokkuvõte

Sisu on tugev ja aus vastupool on enamasti sees. Kolm
parandust annavad 80% kasust: (1) `02:124` lause, (2)
indexi allikalingid expand-plokkidesse, (3) üks sildistandard
ja üks ankrunumbrite standardlause (415 / 60–62 / 945 /
0,5%) igasse faili samas sõnastuses.
