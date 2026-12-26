# Pakk 37 — Aliaste katse LLM atlasel: tõlge töötab, aga allika ulatus otsustab kõik ja faili ulatus ei erista midagi

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 36 küsimus: aliaste ja allika ulatuse katse ühel teise atlase pakil ainult lugedes, ja kas kaardi all olev allikas on sama tugev. Katsematerjal: LLM atlase pakk 27 (vaikivad laborid, valmis 2026-12-14 16:12 EET) pluss kogu LLM atlas koondina ja LISP atlas sama mõõdupuuga võrdluseks. Teist atlaset loeti ainult, ühtegi selle faili ei muudetud. Kuum leid: allika ulatuse valik on binaarne lüliti, mitte mõõteriist. Sektsiooni ulatus blokeerib paki 27 kõik 19 Fakt väidet, faili ulatus laseb läbi 683 732-st ehk 93 protsenti kogu atlasel. Ükski ulatus ei erista tugevat nõrgast, selleks on vaja allika astet, mida kummalgi atlasel vormis ei ole. Arvud failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ega teist atlaset ei muudetud, päris võtit ei loodud.

## 1. Aliaste tõlge: silt tuleb üle, kirjapilt ei tule (vaiksemalt)

- **Fact (mõõdetud):** Inglise siltidega värav näeb LLM paki 27 peal 0 väidet, aliaste tabeliga (Fakt, Tõenäoline, Teooria, Loogika-tuletus) näeb 27 väidet: Fakt 19, Tõenäoline 1, Teooria 7, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** LLM atlasel ei ole ühtegi Loogika-tuletus silti, jaotus on Fakt 732, Tõenäoline 113, Teooria 160 kanonilises vormis, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** Kanonilise vormi kõrval on umbes 130 mittekanonilist sildikuju: 44 definitsiooni kujul, 26 koma-täpsustusega kujul nagu Fakt, tootja ja Teooria, tõestamata, ülejäänud segakujud, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Logic-deduction:** Aliaste tabel üksi ei piisa, vaja on ka kirjapildi variante. Koma-täpsustus kannab tõendi liiki sildi sees (tootja mõõtmine, sõltumatu test, arvutus), see on rikkam kui meie sulgudes täpsustus mõnes kohas ja vaesem teises, sest täpsustuste sõnavara on vaba.
- **Theory (julgemalt):** Sildi puudumine (Loogika-tuletus) ei ole distsipliini puudumine, vaid teine jaotus: LLM atlas paneb järelduse Teooria või Tõenäoline alla. Ühine vorm peab lubama tühja lahtrit, mitte nõudma kõiki nelja igas pakis.

## 2. Allika ulatus: kolm ulatust, kolm erinevat vastust (vaiksemalt)

- **Fact (mõõdetud):** LLM paki 27 kõik 17 URL-i on lõpus Allikad sektsioonis, ühtegi URL-i ei ole väite real ega väite sektsioonis, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** Kogu LLM atlasel on Fakt väiteid 732, neist URL samal real 36, URL ainult samas sektsioonis 337 ja sektsioonis URL-i ei ole 359 korral, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** Faili ulatuses, kus piisab ühest URL-ist kogu failis, läbib LLM atlasel 683 Fakt väidet 732-st ehk 93 protsenti ja LISP atlasel 588 väidet 618-st ehk 95 protsenti, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** LISP atlasel sama mõõdupuuga on URL samal real 354 Fakt väitel 618-st ehk 57 protsenti, sektsiooni ulatus lisab 60, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Logic-deduction:** Ulatus on lüliti, mitte skaala. Rea ulatus blokeerib LLM atlasel 95 protsenti Fakt väidetest, faili ulatus laseb läbi 93 protsenti. Mõlemad vastused on vormi kohta tõesed ja sisu kohta kasutud, sest kumbki ei ütle, kas allikas toetab just seda väidet.
- **Logic-deduction:** Paki 36 lootus, et kaardi ulatus on keskmine tee, ei pea paika paki 27 peal, sest seal ei ole kaarte, on sektsioonid ja üks allikate nimekiri lõpus. Kaart on meie atlase üksus, mitte ühine üksus.

## 3. Kas kaardi all olev allikas on sama tugev: domeenide aste (vaiksemalt)

- **Fact (mõõdetud):** LLM atlase 839 URL-i ja 376 domeeni seas on esimesed en.wikipedia.org 39, arxiv.org 38, huggingface.co 37 ja aiwiki.ai 36 korral, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Fact (mõõdetud):** Paki 27 17 allikast on aiwiki.ai 3, arxiv.org 2 ja ülejäänud üksikud, nende seas amazon.science ja aclanthology.org esmaallikana, tulemus failis hidden_files/lisp-uuring/alias-pakk37/tulemus.txt
- **Logic-deduction:** Allikate nimekiri lõpus segab esmaallika ja koondaja ühte ritta ilma astmeta. Lugeja ei näe väite juurest, kas selle taga on paber, tootja leht või wiki kokkuvõte. See on sama auk, mis meil oli enne evidence tüüpi pakis 12, ainult teises kohas.
- **Theory (julgemalt):** Tugevus ei ela ulatuses, vaid astmes: esmaallikas, tootja, koondaja, kuulujutt. Kui ühine vorm üldse teha, siis aste on kohustuslik väli ja ulatus vaba, mitte vastupidi.

## 4. Vastuväide: tõlge võib tekitada vale ühtluse (julgemalt)

- **Theory (julgemalt):** Aliaste tabel teeb kaks atlaset võrreldavaks arvudes, aga mitte tähenduses. Fakt LLM atlasel tähendab allikaga kinnitatud nende definitsiooni järgi, meie Fact tähendab tõend real. Sama sõna pärast tõlget ei ole sama lubadus.
- **Logic-deduction:** Kui värav rakendada teisele atlasele ilma selle atlase autori nõusolekuta, mõõdab värav meie vormi, mitte nende tõde. Pakis 36 pakutud pakkumine, mitte pealesurumine, jääb kehtima ja see katse on pakkumise materjal, mitte otsus.
- **Likely:** Teise atlase autor võtaks tõenäolisemalt vastu astme välja (esmaallikas, tootja, koondaja) kui rea ulatuse nõude, sest aste ei nõua pakkide ümberkirjutamist ja annab lugejale kohe kasu. See on ennustus, mitte mõõtmine.

## 5. Marguse nurk: ühine vorm on aste pluss silt, mitte süntaks (julgemalt ja vaiksemalt)

- **Logic-deduction:** Kolme paki jada (35 süntees, 36 võrdlus, 37 katse) annab ühe ehitusotsuse: ühine vorm on neli silti aliastega, tõendi aste kohustuslik, ulatus ja kirjapilt kohalik. See on väiksem ja ausam kui ühine värav.
- **Theory (julgemalt):** Lisp paralleel püsib: murded jäävad peremehe sisse, ühine on tähendus. EDN ei nõua, et iga murre kirjutaks samamoodi, ta nõuab, et andmed loetaks samamoodi. Astme väli on see lugemisreegel.
- **Logic-deduction:** Marguse otsused ootavad ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekiht koos Likely nimekirjaga pakist 36, R1 kuni R5, päris võti punases tsoonis, tokenizer, Babashka. Uus pakkumine otsustele: kas astme väli pakkuda teistele atlastele või hoida ainult LISP atlasel.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 37 kaart aliaste katse, ulatuse lüliti ja astme ettepanekuga.
- Järgmine järjekorrast: edu määr teise mudeliperega kui võimalik, astme välja katse meie enda pakkidel tagasiulatuvalt, või sisu nurk (Steel benchmark, Carp, Hy tootmine); Marguse otsused ootavad ikka.
- Tõestamata jäi: kas astme väli muudab lugeja otsust, kas teise atlase autor võtab pakkumise vastu, Rhombuse agentide väide mõõdetuna, WalMarti Clojure 2026 staatus, teise mudelipere edu määr.
