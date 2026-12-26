# Pakk 13 — avatud küsimused pakkidest 2–8: esmaallikad, dokumenteeritud vaikused, vastuolud

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast: kogumispakk avatud küsimustest (pakid 2, 3, 5, 6), vahelduseks ehituspakkidele 10–12. Seitse nurka. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud. Nõrk allikas on märgitud nõrgaks; dokumenteeritud vaikus on kirjas vaikusena, mitte tõestusena, et midagi ei ole.

## 1. Portable Genera ärilised tingimused (pakk 2 küsimus)

- **Fact:** Ärilist hinda ega tingimusi ei ole avaldatud. Symbolics Technologiesi John C. Mallery ütles The Registerile (6. dets 2026): Portable Genera on beeta-testis, äriline pakkumine tuleb "within the next few months" ja siis pressiteade detailidega. Allikas: https://www.theregister.com/os-platforms/2026/12/06/lisp-machines-refuse-to-stay-consigned-to-the-parentheses-of-history/5314377
- **Fact:** Praegune tee on Friends of Symbolics programm: tasuta litsents mitteäriliseks kasutuseks, kutse ja heakskiidu alusel, ANSI Common Lispi ja Lisp masinate kogemusega inseneridele/uurijatele. Vaba kasutada ei ole vaba tarkvara ega avatud lähtekood — Register kontrollis selle eraldi üle. Allikas: https://www.theregister.com/os-platforms/2026/12/06/lisp-machines-refuse-to-stay-consigned-to-the-parentheses-of-history/5314377
- **Likely (nõrk allikas):** Kolmanda osapoole XL1200 emulaatori lähtekood on MIT litsentsi all, aga Genera 8.3 meedia tuleb eraldi ja emulaator on versioonis 0.2.0. See on teisese kokkuvõtte väide, emulaatori enda repo jäi selles pakis avamata. Allikas: https://joho-todai.com/en/portable-genera-lisp-machine-llm-integration/?lang=en
- **Fact (vastuolu, ei silu):** Wikipedia Genera leht näitab kahte eri seisu eri peeglites: "Portable Genera 2.0.8 / 10 July 2026" ja "2.0.6 / 17 August 2024". Üks neist on aegunud või vale; kumb, ei ole sellest allikast otsustatav. Allikad: https://en.wikipedia.org/wiki/Genera_(software) ja https://en.wikipedia.org/wiki/Open_Genera
- **Logic-deduction:** Marguse jaoks on Genera täna uurimisobjekt, mitte tööriist: äriline tee on lubadus, tasuta tee on kutsepõhine ja mitteäriline. Kui äriline hind tuleb, on see esimene päris number Lisp masina majanduse kohta pärast 1980ndaid — see tasub eraldi paki, mitte joonealuse märkuse.

## 2. Open Dylan: elus, aga tootmiskasutajaid ei leidu (pakk 2 küsimus)

- **Fact:** Open Dylan ilmub regulaarselt: 2025.1 (21. juuni 2025, uus LSP server, tööriist `dylan` nimetati ümber `deft`-iks) ja 2026.1 (veebruar 2026). Hoidjad on vabatahtlikud ("Dylan Hackers"), mitte firma. Allikad: https://opendylan.org/release-notes/2025.1.html ja https://opendylan.org/release-notes/2026.1.html
- **Fact:** Projekti enda kirjeldus: Dylan on Scheme ja CLOS-i otsene järeltulija "without the Lisp syntax", loodud Apple Newtoni jaoks, mudel tõhusa masinkoodi jaoks. Allikas: https://opendylan.org/
- **Fact (dokumenteeritud vaikus):** Nimelisi tootmiskasutajaid (firmasid, tooteid) ei leidnud ükski selle paki otsing. Vaikus ei tõesta, et kasutajaid ei ole; see tõestab, et avalikku kasutajalisti ei ole või see ei ole leitav. See on ise leid: keel, mis eemaldas sulud müügiargumendina, ei kogunud sellega nähtavat tööstust.
- **Theory (julgemalt):** Dylan on kontrollkatse sulgude hüpoteesile: kui sulud oleksid peamine takistus, oleks sulgudeta Lisp pidanud võitma. Ei võitnud. See toetab paki 6 järeldust, et takistus on ökosüsteem ja palkamine, mitte süntaks — aga üks keel on nõrk katse, sest Dylan kaotas ka Apple toetuse ja turuakna korraga.

## 3. Hy tootmiskasutajad: nimekirja ei ole (pakk 3 küsimus)

- **Fact (dokumenteeritud vaikus):** Nimelisi firmasid, kes Hy-d tootmises kasutavad, otsing ei andnud. Leitud on üksikud isiklikud kasutused: Tao of Maci sait jooksis aastaid Hy peal ja autor kolis hiljem vanilla Pythonile ja staatilisele saidile; HN lõimes ütleb üks kasutaja "I use it a lot" ilma firma või tooteta. Allikad: https://taoofmac.com/space/blog/2023/09/03/1800 ja https://gopherkind.com/gopher/hngopher.com/1/archive/2024/2024-09-22/items/41617431
- **Fact:** Hy tervis arvudes on parem kui kasutajalugu: LFX Insights annab health score 81/100, 3 aktiivset hooldajat merge-õigusega, panustajad 13 firmast. Keel on hooldatud, aga tootmislugu on nähtamatu. Allikas: https://insights.linuxfoundation.org/project/hylang-hy
- **Logic-deduction:** Meie enda Hy katsed (pakk 8) ja Hy failikäivituse viga (pakk 10) on ausam tõend kui ükski kasutajalugu: Hy sobib katsetamiseks Pythoni sees, aga tootmisvalikuna ei ole tal avalikku tõendit. Paki 10 otsus (EDN tekst + Python kontrollija) jääb kehtima ja sai sellest nurgast lisatoe.

## 4. Coalton tootmises: kaitse ja kvant, aga alla 1.0 (pakk 6 küsimus)

- **Fact:** Coalton on staatiliselt tüübitud funktsionaalne keel, mis kompileerub Common Lispi ja hoiab REPL töövoo. Projekti väide (teisese kokkuvõtte kaudu, nõrk): kasutatakse tootmises kaitse- ja kvantarvutuse tarkvara ehitamiseks; ei ole jõudnud 1.0-ni; testitud ainult SBCL, Allegro CL ja Clozure CL peal. Allikas: https://hysenlabs.com/projects/coalton-lang-coalton
- **Fact:** Esmaallikas kvandi kohta on olemas: quilc (Rigetti kvantkompilaator, ~50 000 rida Common Lispi) sai uue funktsiooni, discrete compilation, kirjutatuna Coaltonis; projekti postitus on uuendatud 1. juulil 2025. Allikas: https://coalton-lang.github.io/20220906-quantum-compiler/
- **Likely (nõrk allikas):** HN kommentaar väidab, et Coalton on kasutusel "a couple companies" juures ja Bostoni piirkonnas otsiti inimesi autonoomsete reaalajasüsteemide jaoks (mitte kvant). Kommentaar ei ole tõend, aga suund klapib kaitseväitega. Allikas: https://news.ycombinator.com/item?id=43892446
- **Logic-deduction:** Coalton on paki 6 "tüübid saartena" mustri puhtaim näide: tüübid lisatakse sinna, kus viga on kallis (kvantkompilaator, kaitse), ja ülejäänud süsteem jääb dünaamiliseks Lispiks. See on ka meie vormi (pakk 12) loogika: kontroll värava juures, mitte igal real.

## 5. Naughty Dog Racket toolchain: esmaallikas leitud (pakk 5 küsimus)

- **Fact:** Esmaallikas on Dan Liebgoldi (Naughty Dog) RacketCon 2013 slaidid: DC ("data compiler") ehitati Racketis (alguses MzScheme), sest see on hea Lisp, avatud lähtekoodiga ja kvaliteetsete teekidega; DC hindab tüübitud "Racket-ish" koodi, mis genereerib C++ runtime'ile andmeid. Allikas: https://con.racket-lang.org/2013/danl-slides.pdf
- **Fact:** The Last of Us (PS3) arvud samadest slaididest: 16 programmeerijat, 20 disainerit, 100 kunstnikku, 6000 DC faili, 120 MB DC lähtekoodi, 45 MB sihtbinaari, ~5 MB hallatud mälu. Ja aus miinus samas kohas: S-expression keel oli tööstuse programmeerijatele, disaineritele ja mittetehnilistele inimestele raske müüa, eriti koos Emacsiga. Allikas: https://con.racket-lang.org/2013/danl-slides.pdf
- **Likely (nõrk allikas):** Teisene artikkel väidab, et DC on siiani kasutusel ja The Last of Us Part II Remastered sisaldab ligi 8000 DC faili, neist üle 5000 state script'id. Esmaallikat selle kohta ei leitud; väide on usutav, aga kinnitamata. Allikas: https://www.noobfeed.com/articles/naughty-dog-custom-languages-games
- **Logic-deduction:** Naughty Dogi lugu on kolm kihti, mitte üks: GOOL (Crash, Allegro Common Lisp), GOAL (Jak, kompileerus PS2 masinkoodiks, REPL elusasse mängu) ja DC (Uncharted/TLOU, Racket andmekompilaatorina C++ kõrval). Iga kiht vähendas Lispi osa ja hoidis alles selle, mis töötas: andmed nagu kood. See on sama kahanemismuster, mis meie vormil: Lisp-vorm jääb, Lisp-runtime lahkub.

## 6. Extempore litsents: kolm allikat, kolm vastust (pakk 5 küsimus)

- **Fact:** Projekti enda README (raw GitHub) sisaldab BSD 3-clause litsentsiteksti: copyright 2011–2026 Andrew Sorensen, ümberjagamine lubatud tingimustel. Allikas: https://raw.githubusercontent.com/digego/extempore/master/README.md
- **Fact (vastuolu, ei silu):** Teisene kataloog väidab vastupidist: GitHub ei leia repo's litsentsifaili, README ei nimeta litsentsi, äriline kasutus ilma loata ei ole lubatud. Ja vanad ettekandeslaidid ütlevad "Open-source (MIT Licence)". Kolm allikat: BSD-3 (README tekst), MIT (vanad slaidid), litsents puudub (kataloogi automaatne kontroll). Allikad: https://hysenlabs.com/projects/digego-extempore ja https://docslib.org/doc/3638188/disruption-and-creativity-in-live-coding
- **Logic-deduction:** Vastuolu mehhanism on nähtav: litsents on README tekstis, mitte eraldi LICENSE failis, seega automaatne kontroll (GitHub, kataloogid) näeb "litsentsi ei ole". Õppetund meie enda tööle: masinloetav koht loeb rohkem kui õige tekst vales kohas — sama põhjus, miks väite silt peab olema vormis, mitte lauses (pakid 11–12).

## 7. Arvud ja sulud: SO 2026 ning HCI uuringu puudumine (pakk 6 küsimused)

- **Fact:** Stack Overflow Developer Survey 2026 esmaallikas: Lisp desired 3.5%, admired 55.4%; Clojure desired 2.5%, admired 48.7%; Python desired 33.4%, admired 50.6%. Admired tähendab: kasutanutest tahab jätkata. Allikas: https://survey.stackoverflow.co/2026/technology/data/da-language
- **Likely (nõrk allikas):** Kasutusprotsendid teisese kokkuvõtte kaudu: Lisp 2.6%, Clojure 1.3%, n=14 099 keeleküsimusele vastanut. Esmaallika tabel jäi selles pakis avamata, seega number on Likely, mitte Fact. Allikas: https://chandoo.org/forum/threads/most-used-programming-languages.65720/
- **Logic-deduction:** Muster on terav: Lisp on admired 55.4% (üle Pythoni 50.6%), aga desired ainult 3.5% ja kasutus ~2.6%. Kes proovib, jääb; kes ei proovi, ei taha proovida. See on paki 6 "sulud on filter, mitte püsikulu" arvuline kuju ja ühtlasi Lisp Curse mehhanism: rahulolu ei muutu levikuks.
- **Fact (dokumenteeritud vaikus):** Kontrollitud HCI uuringut sulgude loetavuse kohta ei leidnud. Leitud on esseed ja vastuväited: üks väidab, et `(f arg)` asetus on tajuliselt kallim kui `f(arg)` ka võrdse harjumuse korral; vastuväide ütleb, et kogenud Lisp lugeja loeb taanet, mitte sulge, ja kognitiivteadus ei anna tugevat otsust. Mõlemad on Theory, mitte mõõtmine. Allikad: https://hn.jakechampion.name/reader/http://digikar.online/microblog/p/lisp-syntax-rebuttal/ ja https://pages.cs.wisc.edu/~psilord/blog/28.html
- **Theory (julgemalt):** Kui HCI uuringut ei ole 65 aasta jooksul tehtud, ei ole sulgude küsimus kunagi olnud teaduslik küsimus — see on maitse- ja harjumusküsimus, mida korratakse faktina. Meie enda mõõtmine (pakk 10: LLM sulgude täpsus, veasüstimine) on selles nišis haruldane asi: number arvamuse asemel.

## Lisaks: Overtone aktiivsus arvudes (pakk 5 küsimus, lühidalt)

- **Fact:** Overtone elustumine on päris: hooldaja võttis projekti 2023 üle pärast aastaid kestnud vaikust, v0.15.3295 ilmus 24. oktoobril 2024 uue pattern library'ga, ja 2024 Clojure Conjil oli Overtone lightning talk. Allikad: https://clojurians-log.clojureverse.org/overtone/2024-09-24 ja https://Sourceforge.net/projects/overtone.mirror/files/v0.15.3295/
- **Likely (nõrk allikas):** GitHubi tähti ~6242 (dets 2026 teisene edetabel), viimane push jaanuaris 2026. Aktiivsus on olemas, aga õhuke: üks hooldaja kannab. Allikas: https://pato.is-a.dev/top100/languages/clojure.html

## Kokkuvõte

- **Logic-deduction:** Seitse avatud küsimust andsid kolm liiki vastuseid: esmaallikas leitud (Naughty Dog DC, Coalton quilc, SO 2026 admired/desired, Extempore README), dokumenteeritud vaikus (Hy ja Open Dylan tootmiskasutajad, sulgude HCI uuring) ja vastuolu (Genera versiooninumbrid, Extempore kolm litsentsivastust). Vaikused on sama informatiivsed kui leiud: need näitavad, kus Lisp maailm ei dokumenteeri ennast.
- **Theory (julgemalt):** Korduv muster kõigis seitsmes nurgas: Lisp jääb sinna, kus vorm on andmed ja kontroll on väravas (DC andmekompilaator, Coalton tüübivärav, meie evidence vorm), ja kaob sealt, kus ta peab olema kogu süsteem ja kogu meeskond. See ei ole kaotus — see on tema nišš, mõõdetuna kolmes eri tööstuses.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 13 kaart.
- Järgmine järjekorrast: pakist 12 — kontrollija iga paki avaldamise eel (seda pakki ennast kontrollida), 19 run-viite parandus, T0 Fact 41 läbivaatus; või pakist 4 — ASL sõltumatu mõõtmine ja RTFS esmaallikas.
- Tõestamata jäi: Portable Genera äriline hind (ei ole avaldatud), XL1200 emulaatori repo ja litsents esmaallikast, Naughty Dog DC praegune kasutus esmaallikast, SO 2026 kasutusprotsendid esmaallikast, Hy ja Open Dylan tootmiskasutajad (vaikus), sulgude loetavuse kontrollitud uuring (vaikus).
