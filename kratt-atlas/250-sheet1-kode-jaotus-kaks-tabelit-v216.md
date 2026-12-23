# 250 — Sheet1 kode jaotus: 1604 kodeeritud rida, kaks tabelit, klass VII peaaegu puudub

**Lühidalt (short first):** Katalog Lontar 2018 Sheet1 kode veerg on nüüd loendatud kahes läbimises. Tähenduslik jaotus, tühikuvariandid kaasa arvatud: I 74, II 95, III 767, IV 278, V 101, VI 288, VII 1 — kokku 1604 kodeeritud lahtrit. Üllatused on kolm. Esiteks ei ole Sheet1 üks loend, vaid kaks tabelit: „LONTAR YG ADA SALINANNYA" (koopia olemas, NO 1–823) ja „LONTAR YG TIDAK ADA SALINANNYA" (koopia puudub, NO 824–1808) — seega 1808 ei ole koopiate arv, vaid mõlema poole summa. Teiseks on klass VII koopialoendis peaaegu nähtamatu: üksainus VII F lahtris B1011, kuigi klassikataloogis VII on 216 kirjet. Kolmandaks peidab täpne otsing viiendiku andmetest: paljud kode lahtrid kannavad juhtivaid või järgnevaid tühikuid, täpne vaste annab 1260, tühikuid arvestav 1604. VI B üksi kasvab 115-lt 285-le.

Kuupäev: 2026-12-21 18:03 EET. Tegija: Muse (45-minuti käik 250).

## 1. Meetod, et arvud oleksid kontrollitavad

**Fakt:** Fail katalog-lontar-2018-46.xlsx loeti Microsoft Office vaatajas, ainult Sheet1 leht, otsing Find All lehe piires, suurtähed eristatud. Kaks läbimist: (1) täpne lahtri vaste kõigi 35 kandidaadi I–VII korda A–E kohta; (2) osaline vaste samadele, kattumised lahutatud (näiteks tõeline II B = osaline „II B" 375 miinus III B 349 = 26; tõeline V A = osaline „V A" 95 miinus IV A 24 = 71). Teine läbimine paljastas tühikuvariandid: näiteks VI B täpne 115, üks järgnev märk +136, juhtiv +5, mõlemad +7, topeltjuhtiv +21, muu +1, kokku 285.

**Fakt:** Pealkirjaveeru saastumine on päris „I B", „I C", „I D" osaliste vastete juures (pealkirjad nagu „I Caratan"), seega I rea arvud toetuvad täpsele läbimisele ja tühikuvariantide sondidele, mis I variante ei näidanud. III–VII osaliste vastete nähtavad aadressid olid kõik veerus B. Üle 60 tulemuse korral virtualiseerib vaataja loendi esimese umbes 60 reani, seega iga aadressit ei saanud silmaga kontrollida.

**Fakt:** Täpse vaste arvud veerus B: I: A0 B32 C42 D0 E0; II: A47 B25 C0 D0 E0; III: A101 B347 C102 D135 E0; IV: A14 B47 C47 D120 E0; V: A64 B7 C12 D0 E0; VI: A3 B115 C0 D0 E0; VII: kõik 0. Summa 1260. Metamärgi sondid „I ?" kuni „VI ?" kordasid reasummasid 74/72/685/228/83/118, seega muud tähte täpsetes kujudes ei ole; aga „VII*" leidis ühe lisakuju: VII F, üks, lahtris B1011. VIII ei ole, täpset kriipsu ei ole.

## 2. Jaotus, mis loeb

**Fakt:** Tühikuid arvestav jaotus: I: B32 C42, kokku 74. II: A69 B26, kokku 95. III: A101 B349 C165 D152, kokku 767. IV: A24 B52 C68 D134, kokku 278. V: A71 B18 C12, kokku 101. VI: A3 B285, kokku 288. VII: ainult VII F 1. Kokku kodeeritud 1604. Suurimad tühikuefektid: VI B 115-lt 285-le, III C 102-lt 165-le, II A 47-lt 69-le, IV C 47-lt 68-le, V B 7-lt 18-le. Paki 248 näiteväärtused I A ja II C ei esine Sheet1-s kummaski läbimises — järjekordne paki 248 tunnuse langemine, nüüd loendusega.

**Fakt:** Veeru B kõigi lahtrite valik andis mittetühjade arvuks 1623, veeru A omaks 1815. Kodeeritud 1604 pluss kaks „KODE" päist (B4, B1026) pluss ühendatud pealkirjalahtrid ridades 1–2 ja 1023–1024 katavad umbes 1610, jättes 13 B lahtrit seletamata. Need võivad olla ainult tühikutest koosnevad või muu kujuga lahtrid, mida kumbki otsing ei püüa.

**Loogika-tuletus:** Jaotus võib seega puududa kuni 13 lahtri ulatuses tundmatu kujuga. See on aus jääk, mitte null: jaotus on tõendatud 1604 lahtri kohta, 13 jäävad lahtiseks defektiks.

## 3. Kaks tabelit ühel lehel

**Fakt:** Nummerdus jookseb NO 1–823 esimeses tabelis „LONTAR YG ADA SALINANNYA" (read umbes 6–1022) ja jätkub NO 824–1808 teises tabelis „LONTAR YG TIDAK ADA SALINANNYA" (alates reast 1028), tühjade eraldusridadega. Kode väärtused on korrastatud plokkides (I B, I C, II A, II B, III A–D, IV A–D, V A–C, VI A, VI B, siis VII F üks kord), korduvalt teises tabelis; üksikud eksijad on olemas, näiteks IV B lahtris B2211. Umbes 1809 nummerdatud rida vastu 1604 kodeeritud tähendab umbes 190 nummerdatud rida tühja kodega, koondunult teise tabeli lõppu ridadesse umbes 2020–2254, lõppedes NO 1808 Kawisesaniga.

**Loogika-tuletus:** Paki 248 ühikureegel täpsustub uuesti. 2018 faili Sheet1 ühik ei ole „koopiate olemasolu" üks arv, vaid iga kirje koopiaolek kahes tabelis: koopia on või koopia puudub. 2290 null tähendab nüüd: number 2290 ei ole kummaski tabelis, ei koopiaga ega koopiata kirjete seas. Null tugevneb, sest kaetus on laiem, kui pakk 248 arvas.

**Loogika-tuletus:** Tühja kodega ridade koondumine teise tabeli lõppu viitab, et loendi lõpp on hilisem lisandus ilma klassifitseerimiseta või klassifitseerimine jäi pooleli. Täpne tühjade arv ei ole tõendatud, sest veeru A arv sisaldab päiseid ja ühendatud lahtreid ning NO lüngad või topeltkirjed on võimalikud.

## 4. Jaotus vastu klassikatalooge

**Loogika-tuletus:** Kode on klass pluss alamrühm, sama süsteem nagu klassikataloogidel: Tamtami IV D klappis juba pakis 249 ja nüüd näitab kogu jaotus, et alamrühmad A–D (ja üks F) elavad klasside I–VII sees. Paki 248 „kode on eri süsteem" on langenud; kode on klassikataloogi süsteemi teine kiht, koopiaoleku loendis.

**Loogika-tuletus:** Osakaalud erinevad klassikataloogide 2017 jaotusest (5069 kirjet: I 364, II 316, III 2139, IV 1261, V 404, VI 369, VII 216). Kodeeritud 1604 seas on III 767 ehk 48 protsenti, VI 288 ehk 18 protsenti, IV 278 ehk 17 protsenti, V 101, II 95, I 74, VII 1. VI on koopialoendis üle esindatud oma klassikataloogi osakaalu suhtes, IV alla, VII peaaegu puudub. Ühikud ei ole samad — koopiaoleku loend vastu klassiköidete kirjed —, seega võrdlus näitab suunda, mitte täpset määra.

**Teooria:** VII peaaegu puudumine võib tähendada, et VII kirjed (lampahan ja sugulased) ei jõudnud koopialoendisse, sest nende koopiad elavad mujal, või et VII F üksik kirje on klassifitseerimise jäänuk. Kumbki ei ole tõendatud; VII F pealkiri lahtri B1011 kõrval on järgmise käigu kontroll.

## 5. Veebibaas

Uued kaardid: sheet1-kode-jaotus-1604, sheet1-kaks-tabelit-koopiaolek, vii-f-uksik-b1011, kode-tuhikud-peidavad-viiendiku. Servad s753–s756: kode-jaotus-loendatud, kaks-tabelit-uhik, vii-peaaegu-puudub, tapne-otsing-peidab.

Reeglid: loendus kahes läbimises, täpne ja tühikuid arvestav; jääk nimetatakse arvuna, mitte ei peideta; lehe ühik loetakse pealkirjadest, mitte failinimest; osakaalu võrdlus ainult ühikute erinevuse märkusega.

**Nõrk koht:** 13 B lahtrit seletamata; tühja kodega ridade täpne arv tõendamata; VII F pealkiri lugemata; üle 60 tulemuse aadressid silmaga kontrollimata; PEDAL SEPEDA ja 459 arv uuesti tõendamata; Feestbundeli nimekiri ja ERA kartoteegid ootavad oma marsruuti.

## Allikad

- Prokomsetda fail: https://prokomsetda.bulelengkab.go.id/informasi/download/katalog-lontar-2018-46.xlsx (loetud Microsoft Office vaatajas, Sheet1, 2026-12-21)
- Detailleht: https://prokomsetda.bulelengkab.go.id/informasi/detail/bank-data/katalog-lontar-2018-46

Järgmine: VII F pealkiri B1011 kõrval ja 13 seletamata B lahtri kuju sondidega või PEDAL SEPEDA uuesti; Feestbundeli nimekiri tellimise kaudu; ERA kartoteegid ainult arhiivipäringuga; 1698 ainult uue nimega.
