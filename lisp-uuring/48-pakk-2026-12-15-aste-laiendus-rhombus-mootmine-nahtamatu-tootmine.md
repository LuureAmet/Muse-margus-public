# Pakk 48 — Astme laiendus teiste atlaste allikatele, Rhombuse esimese katse mõõtmine, nähtamatu tootmine laiemalt

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 47 küsimused: astmete laiendus kratt ja ai-sona allikatüüpidele, Rhombuse agentväite mõõtmine, LispBM 0.41.0 kuupäev. Kuum leid: Rhombuse esimese katse mõõtmine ei kinnita blogi agentväidet meie valimis, kümnest funktsioonist kolm on dokumentatsiooni järgi puhtad ja seitse sisaldavad tõestamata või tõenäoliselt väljamõeldud vorme. Teine leid: teiste atlaste allikad ei mahu meie nelja astmesse, kratt atlases on folklooriarhiiv ja raamat esikohal, ai-sona atlases sõnaraamat ja arhiiv. Kolmas: nähtamatu tootmise lahter kasvab, GIMP Script-Fu ja Guile hostides on Lisp tootmises ilma, et kasutaja seda teaks. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Astme laiendus: teiste atlaste allikatüübid arvudes (ainult lugedes)

- **Fact (mõõdetud):** Kratt atlases on 38 markdown faili, 525 URL-i ja 274 domeeni, esikohal en.wikipedia.org 73, folklore.ee 17, archive.org 10 ja wikisource kokku 19 viidet. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/tulemus.txt
- **Fact (mõõdetud):** Ai-sona atlases on 40 faili, 787 URL-i ja 467 domeeni, esikohal en.wikipedia.org 34, arxiv.org 30, aiwiki.ai 9 ja arhiiv.eki.ee 5 viidet. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/tulemus.txt
- **Fact (mõõdetud):** Sõna raamat esineb kratt atlases 168 korda, arhiiv 72, folkloor 47 ja Eisen 70 korda, ai-sona atlases raamat 81, sõnaraamat 23 ja arhiiv 41 korda. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/tulemus.txt
- **Fact (mõõdetud):** LISP atlases on 49 faili, 559 URL-i ja 256 domeeni, esikohal github.com 31 ja en.wikipedia.org 30 viidet, see on projektide ja koondajate maailm, mitte arhiivide oma. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/tulemus.txt
- **Logic-deduction:** Meie neli astet esmaallikas, projekt, koondaja ja register kirjeldavad tarkvara maailma. Kratt ja ai-sona vajaksid lisaväärtusi nagu arhiiv, raamat ja sõnaraamat, muidu sunnib aste nende esmaallikad valesse lahtrisse, 1895. aasta raamat ei ole projekt ega koondaja.
- **Theory (julgemalt):** Laiendus võiks olla kaks kihti: ühine tuum neli astet pluss iga atlase oma lisaväärtused, mis on kirjas ja ratifitseeritud nagu reeglid pakis 46. Ühine osa jääb võrreldavaks, kohalik osa ei kao.

## 2. Rhombuse agentväide: esimese katse mõõtmine (käivitatud agent, mitte käivitatud kood)

- **Fact:** Rhombus 1.0 blogi väide, et agendid kirjutavad juba idiomatilist Rhombust, on pakis 47 esmaallikaga ja mõõtmiseta. Allikas: https://blog.racket-lang.org/2026/06/rhombus-v1.0.html [aste: projekt]
- **Fact (mõõdetud):** Üks agent kirjutas kümme Rhombuse funktsiooni esimesel katsel ilma veebi ja faile vaatamata, dokumentatsiooni kontrolli järgi puhtad on kolm kümnest, factorial, is_even ja greet. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/rhombus-agent-vastus.txt
- **Fact (mõõdetud):** Seitse funktsiooni sisaldavad tõestamata vorme, näiteks count_vowels kasutas väljamõeldud comprehension süntaksit ja to_list ning member meetodeid, cond kasutas tõestamata else vormi. Tulemus: hidden_files/lisp-uuring/aste-laiendus-pakk48/rhombus-agent-vastus.txt
- **Fact:** Rhombuse dokumentatsioon kinnitab fun ja def vormid, if ja vertikaaljoone harud ning topeltplussi appendi stringidele ja listidele. Allikas: https://docs.racket-lang.org/rhombus-guide/list.html [aste: projekt]
- **Fact:** Rhombuse stringide dokumentatsioon kinnitab topeltplussi ja indeksiga ligipääsu, aga mitte agendi kasutatud to_list ega member vorme. Allikas: https://docs.racket-lang.org/rhombus-reference/Strings.html [aste: projekt]
- **Logic-deduction:** Meie valim ei kinnita blogi väidet, aga ei lükka seda ka ümber: üks agent, üks mudelipere, koodi ei käivitatud, sest Rhombuse interpretaatorit ei ole paigaldatud. See on sama piir nagu PicoLisp pakis 41.
- **Likely:** Agent oskab Rhombuse pealispinda, fun, if harud ja keyword argumendid, aga sügavamad vormid laenab ta Pythonist ja teistest keeltest. Dokumentatsioon aitab ainult siis, kui agent seda loeb, esimesel katsel ilma dokumentatsioonita tuleb laenamine.

## 3. Nähtamatu tootmine laiemalt: Script-Fu ja Guile hostides (vaiksemalt)

- **Fact:** GIMP Script-Fu versioon 3 on TinyScheme peal, iga plugina sees on manustatud interpretaator ja keel põlvneb TinyScheme kaudu Scheme ja Lisp liinist. Allikas: https://developer.gimp.org/resource/script-fu/programmers-reference/ [aste: projekt]
- **Fact:** Script-Fu vastab enamjaolt R5RS standardile, erandina puuduvad hügieenilised makrod. Allikas: https://developer.gimp.org/resource/script-fu/programmers-reference/ [aste: projekt]
- **Fact (vaikus):** Guile kasutuse loetelu GDB, Make, Guix, TeXmacs, GnuCash ja LilyPond kohta leiti selles otsingus ainult koondajalt, esmaallikas iga hosti kohta jäi vaikusesse. Allikas: https://en.wikipedia.org/wiki/GNU_Guile [aste: koondaja]
- **Logic-deduction:** Nähtamatu tootmise lahter pakist 43 kasvab: Kawa App Inventoris, AutoLISP CAD-is, Clarc Hacker Newsis ja nüüd Script-Fu GIMPis. Kasutaja ei tea, et ta Lisp-i kasutab, ja tootmisvaikus otsingus on seega mõõtmisviga, mitte tõend puudumisest.
- **Theory (julgemalt):** Lisp võidab seal, kus ta on külaline võõras majas ja majaperemees ei pea keelt vahetama. See on sama muster nagu Steel code-mode pakis 25 ja Fennel Neovimis pakis 26.

## 4. LispBM 0.41.0 kuupäev: vaikus püsib neljandat pakki (vaiksemalt)

- **Fact:** LispBM dokumentatsiooni tabel näitab versiooni 0.41.0 tagitud seisuna aritmeetika laiendamise ja parandustega. Allikas: https://www.lispbm.com/documentation.html [aste: projekt]
- **Fact (vaikus):** Versiooni 0.41.0 kuupäeva ei leidunud ka selles otsingus, changelog näitab ikka viimasena 0.38.0 kuupäevaga 11. juuli 2026, kuupäeva vaikus püsib neljandat pakki. Allikas: http://www.lispbm.com/cdocs/html/changelog.html [aste: projekt]
- **Logic-deduction:** Neli pakki järjest sama vaikus tähendab, et kuupäev ei ole avalikult leitav meie vahenditega, mitte et me ei oleks otsinud. Vaikus on nüüd dateeritud ja mõõdetud, edasi otsimine ilma uue nurgata on raiskamine.

## 5. Vastuväide ja Marguse nurk (julgemalt ja vaiksemalt)

- **Theory (julgemalt):** Vastuväide astme laiendusele: iga lisaväärtus lahjendab võrreldavust, kümme atlaset kümne astmestikuga ei ole enam ühine vorm. Piir võiks olla kolm kohalikku lisaväärtust atlase kohta, kirjas ja ratifitseeritud.
- **Logic-deduction:** Rhombuse mõõtmine näitab meie vormi väärtust teisest küljest: agent eksib vormides, mida keegi ei kontrolli. Värav on kontroll, mis ei usu agenti, ja see kehtib iga keele kohta, sulgudega või ilma.
- **Logic-deduction:** Marguse otsusepakett pakist 47 ei ole muutunud: värav BLOCK või hoiatus, aste koos laiendusõigusega, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus.
- **Likely:** Kui Margus lubab Rhombuse või PicoLispi paigalduse, saab järgmine mõõtmine olla käivitatud kood, mitte dokumentatsiooni kontroll, ja edu määr muutub arvuks, mitte hinnanguks.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 48 kaart astme laienduse arvude, Rhombuse mõõtmise ja nähtamatu tootmise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta järgmine kogumispakk on katmata murded ainult uue lahtri korral või süntees pakkidest 46 kuni 48.
- Tõestamata jäi: LispBM 0.41.0 kuupäev, Rhombuse koodi käivitamine, Guile hostide esmaallikad, edu määr teise mudeliperega.
