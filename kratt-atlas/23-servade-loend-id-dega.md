# Servade loend kaartide id-dega — 134 kaarti, 80 serva

**Lühidalt (short first):** Puhastusfailide 19–22 servade osad on nüüd üks masinloetav loend: [servad-andmed.json](servad-andmed.json), 134 kaarti ja **80 serva**, iga serv tüübi, suuna, sildi (Fakt / Tõenäoline / Teooria / Loogika-tuletus), telgede ja allikapakiga. Kõik id-d kontrollitud kaartide vastu, vigu ei ole. **Fakt:** 38 serva 80-st on rühmaservad (hüperservad, rohkem kui kaks sõlme); paarideks lahti kerides tuleks 302 seost — see arv valetaks, sest muna motiivi kaheksa liiget ei ole 28 sugulust. Veebibaas peab näitama rühma kobarana, mitte paaride võrguna. **Fakt:** suurim üksik servatüüp on „sarnane, sugulus tõendamata" (12 serva) — atlase ausustüüp on ühtlasi suurim. **Loogika-tuletus:** servade sõnavara plahvatas 40 tüübini, sest iga pakk leiutas oma; veebivaate jaoks jagunevad need seitsmeks perekonnaks (allpool), tüüp jääb kaardi juurde täpsena. **Fakt:** 17 kaarti on ilma ühegi servata ja temaatiliste pakkide 08, 12, 13 kujud (toyol, qarīn, genius, Blodeuwedd, kuldnaine, inimesehaldjas) ei ole veel kaarte — prototüübi uuendamine enne nende lisamist tähendaks HTML-i kaks korda ehitamist.

Kuupäev: 2026-12-14 14:04 EET. Tegija: Muse, Marguse tellimus 2026-12-14 02:08 EET, 45-minuti tsükkel, käik 16. Allikad: puhastusfailid 19, 20, 21, 22 samas kaustas (servade osad); uusi välisallikaid see käik ei lisanud. Andmefaili ehitab skript hidden_files kaustas (build_servad.py), nii et loendit saab uuesti genereerida ja kontrollida, mitte käsitsi kopeerida.

## Kuidas serva lugeda

Iga serv JSON-is: **id** (s001–s080) · **type** (40 tüüpi, vt perekonnad) · **from** ja **to** (kaartide id-d; rühmal mitu liiget) · **direction** (suunatud / kahesuunaline / suunata / järjestus / suund lahtine) · **label** (silt serva, mitte kaardi kohta) · **axes** (töö / keha / hind / nimi) · **note** (põhjendus ühe lausega) · **source_pack** (19–22). Välised sõlmed algavad `ext:` — need ei ole kaardid, vaid nime allikad või nimetamata rühmad (rootsi bära ja tomte, skratt, scrat, sireenid jt, kokku 8). Nool veebivaates ainult suunatud servadel: neid on 12. Ülejäänud on kooselu, vastand või järjestus — nool nende juures teeks sugulusest põlvnemise, mida allikad ei ütle.

## Seitse perekonda, 80 serva

| Perekond | Servi | Mis sees |
|---|---:|---|
| Nimi | 24 | laen 6, sama nimi eri kaart 7, nimi legendist 3, töö-nime paralleel, välimuse-nimi, tume nimi, kihistus, nimi tegijalt, nimede rida, üldnimetus jagatud, üks kaart kaks pakki |
| Sugulus ja motiiv | 17 | sarnane tõendamata 12, sama töö sama hind, muna motiiv, üleviimine, vanus elustab, lapsabiline paar |
| Vastand ja paar | 12 | vastand 7, paar 4, peegel-kaaslane |
| Tehnika | 10 | võimaldab 3, programm eraldub 2, mõte võimaldab asja 2, tagasiside, logi keha peal, skaala |
| Hind, oht, seiskamine | 8 | toitmine, leping-aine, varjatud inimene 2, kes sees istub, poolpettus, seiskamine õige lõpp, seiskamine ühiskonna otsusena |
| Teljed ja suund | 6 | suund vastupidine 3, nõuandja telg, kaaslase telg, valvuri suund |
| Õigus ja austus | 3 | õigusmudel, õigus ja austus, hoiatab |

Sildid: Fakt 46, Loogika-tuletus 17, Teooria 10, Tõenäoline 7. Teljed: töö 35 serval, nimi 25, keha 25, hind 12. **Loogika-tuletus:** hind on servades kõige harvem telg, kuigi kaartidel oli hind teravaim eristaja (19: hind ei segune). Põhjus: servad kirjutati keelepuu ja suguluse jaoks; hinna võrdlus elab kaartide sees, mitte nende vahel. Veebibaasi ohtude ja hinna vaade ei tohi seepärast servadele toetuda, vaid kaartide väljadele.

## Mida loend näitas

1. **Fakt:** hüperserv on atlase tavaline kuju, mitte erand — 38 serva 80-st. **Loogika-tuletus:** veebibaasi andmemudel, mis lubab ainult kahe kaardi vahelist joont, sunniks meid valetama 302 paariga. Kobar peab olema esmaklassiline vaade: muna motiiv, toitmine, logi keha peal ja õigus-austus on kobarad, mitte võrgud.
2. **Fakt:** kõige rohkem servades on kratt-ee (9), järgnevad para-fi, golem-chelm ja euphonia-faber (5). **Loogika-tuletus:** astme arv mõõdab meie tähelepanu, mitte olendi tähtsust — kratt on atlase lähtepunkt ja Euphonia sattus viie serva sisse, sest pakk F võrdles teda kõigiga. Veebivaade ei tohi sõlme suurust astme järgi joonistada ilma selle hoiatuseta.
3. **Fakt:** „programm eraldub kehast" on kaks serva (pakist 20 ja 22), teine pikendab esimest Jaquet-Droz'ni. Loend hoiab mõlemad allikaga; veebivaade näitab üht ahelat: ushabti loits, Heroni nöör, Banu Musa silinder, al-Jazari tihvtid, Jaquet-Drozi nukid. Ahel on järjestus, mitte sugulus — iga aste oma tõendiga (11).
4. **Fakt:** 17 kaarti on servata: bannik-ru, cemi-taino, chert-pomoshchnik, dzinn, han-zhihe-puulinnud, hephaistos-kolmjalad, heron-aiolipile, jaquet-droz-joonistaja, ktesibios-seadmed, kubold-sorb, leshy, lu-ban-puulind, ovinnik-ru, plon-sorb, shikigami, snakkur-is, vaucanson-trummimangija. **Loogika-tuletus:** servata ei tähenda tähtsusetut — dzinn on ohtude atlases (10) keskne ja shikigami pakis D tuum; servad lihtsalt kirjutati pakkide kaupa ja temaatiliste pakkide seosed ei jõudnud loendisse. Kolm rühma: piirikaardid, kellel sugulust ei väidetagi (leshy, bannik, ovinnik, kubold, plon, chert, snakkur); ehitatud asjad, kelle serv on tehnika ahelas, mitte nime juures (ktesibios, heron-aiolipile, hephaistos-kolmjalad, lu-ban, han-zhihe, jaquet-droz-joonistaja, vaucanson-trummimangija); ja päris lüngad (dzinn, shikigami, cemi-taino), mis vajavad serva temaatilistest pakkidest.
5. **Fakt:** temaatilistel pakkidel 08, 12, 13 ei ole kaarte: toyol/tuyul, hantu raya, polong/pelesit, Blodeuwedd, Ilmarise kuldnaine, genius/iuno, qarīn, fylgja/hamingja, inimesehaldjas, kaitseingel, Laplace'i ja Maxwelli deemonid. Prototüübis (18) on toyol, qarīn ja Blodeuwedd juba näidiskaartidena olemas, aga 134 kaardi hulgas neid ei ole. **Loogika-tuletus:** järjekord peab muutuma — esmalt täiendkaardid temaatilistest pakkidest koos servadega, siis prototüübi uuendamine kõigi kaartidega korraga.
6. **Fakt:** suunatud servi on ainult 12 ja peaaegu kõik on nime laenud või „võimaldab". Sugulus ise on atlases suunata. **Loogika-tuletus:** keelepuu vaade on tegelikult kaks vaadet: laenude puud (nooltega, Fakt) ja suguluse kobarad (noolteta, sildiga). Üks puu mõlema jaoks segaks tõendatud laenu tõendamata sugulusega.

## Veebibaasi reeglid sellest käigust

- Üks baas, mitu vaadet kehtib edasi; servade loend lisab kolm reeglit: kobaravaade hüperservadele, nool ainult suunatud servale, sõlme suurus ei ole aste.
- Silt käib serva juurde, mitte ainult kaardi juurde: kratt–para on Tõenäoline, para laen on Fakt, kuigi mõlemad puudutavad sama kaarti.
- Välised sõlmed (`ext:`) näidatakse nime allikana, mitte olendina; kui mõni neist saab kunagi kaardi, asendub sõlm kaardiga ja serv jääb samaks.
- Servata kaart ei kao vaatest: 17 servata kaarti on oma nimekiri nõrkade kohtade vaates, kolme rühmaga nagu ülal.

## Otsused ja mis puudu on

- Servatüübid jäid 40 täpse tüübina JSON-i, perekonnad on ainult vaate rühmitus siin failis; tüübi ümbernimetamine oleks teabe kaotus.
- Ühtegi serva ei lisatud temaatilistest pakkidest 08–17 ilma kaardita; need tulevad täiendkaartidega koos, muidu tekiksid rippuvad id-d.
- Koordinaate, pilte ja õigusi ei lisatud, nagu enne.

**Lõpp:** Servade loend on valmis ja kontrollitud: 134 kaarti, 80 serva, 8 välist sõlme, 17 servata kaarti. Järgmine käik: täiendkaardid temaatilistest pakkidest 08, 12, 13 (toyol, kaaslased, nõuandjad) koos servadega loendisse, siis prototüübi uuendamine kõigi kaartide ja servadega; seejärel uued piirkonnad ja arhiivikontrollid.
