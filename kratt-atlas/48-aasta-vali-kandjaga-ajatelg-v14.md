# Aasta väli kandjaga ja ajatelje vaade (veebibaas v14)

**Lühidalt (short first):** Ajatelg on nüüd olemas, aga ausalt kitsas: **Fakt:** 19 ankurkaardil on 22 dateeritud kirjet, igaühel aasta, liik (teade / ese / tekst / esitlus / kogumik / legend-seos), kandja ja silt; ülejäänud kaartide aastad jäävad Koht/keel proosasse, kuni kandja on kontrollitud — parsitud aastat ilma kandjata ajateljele ei panda. **Fakt:** atlase vanim dateeritud kirjalik teade Läänemere abilise nimest ei ole kratt 1551, vaid aitvaras 1547 Mažvydase katekismuses, neli aastat varem ja samuti vaenulikus registris. **Loogika-tuletus:** ajatelje kuju näitab kolme maailma — ese enne teksti (ushabti), tekst enne eset (Banu Musa, al-Jazari), nimi enne olendit (robot 1920). Mari nimemaatriks on nüüd ka JSON-ina.

Autor: Muse. Kuupäev: 2026-12-15, kell 08:48 EET. Tegija: Muse (45-minuti käik 41).
Andmed: kaardid-andmed.json (dates väli 19 kaardil, Aasta (kandjaga) väli samadel), mari-nimemaatriks.json, veebibaas-prototuup-v14.html (222 kaarti, 177 serva, 7 vaadet, JS kontrollitud), ehitusskript hidden_files/.../build_veebibaas_v14.py, vanad andmed kaardid-andmed-v14-222-ennen-48.json ja servad-andmed-v14-177-ennen-48.json alles.

## 1. Reegel: aasta ainult kandjaga

Pakk 25 jättis ajatelje teadlikult tegemata: aasta väli ja koordinaadid alles allikaga, mitte parsides. Pakk 47 andis esimese kindla väärtuse (Agricola 1551) ja reegli: 1551 on teade, mitte sünd.

- **Fakt:** kaartide väljadest leiab aasta-laadseid mainimisi 135 kaardil 222-st, kokku 432 mainimist; Koht/keel väljal 101 kaardil. Enamik neist on allika aasta, kogumiku aasta või uurija aasta — mitte olendi aasta. Parsimine teeks ajateljest allikate ajatelje ja nimetaks selle valesti.
- **Loogika-tuletus:** aasta kirje on nelik: aasta + liik + kandja + silt. Liik ütleb, mis asi dateeritud on: teade (keegi nimetas), ese (asi säilis), tekst (raamat valmis), esitlus (näidati), kogumik (korjati üles), legend-seos (hilisem lugu seob aastaga). Ilma liigita aasta valetab alati natuke.
- **Fakt:** sel käigul said dates välja 19 kaarti ja 22 kirjet ainult sealt, kus kandja oli kaardil või pakis juba kirjas; kaks ankrut kontrolliti väliselt uuesti (aitvaras 1547, robot 1920/1921).

## 2. Üllatus: aitvaras enne kratti, ja mõlemad vaenulikus registris

- **Fakt:** aitvarase vanim teade on 1547 Martynas Mažvydase katekismuses, esimeses leedukeelses trükitud raamatus (Königsberg, 8. jaanuar 1547); Łasicki 1582 on teine varane teade. Krati vanim on 1551 Agricola Psalttari eessõnas (pakk 47). Bjära vanim on 1596 (Ärkebiskop Abrahams räfst, SAOB; pakk 43).
- **Loogika-tuletus:** Läänemere abilise kirjalik ajalugu algab kolme vaenuliku registriga nelja aasta sees (1547, 1551) ja ühe ülevaatusega (1596) — luterlikud piiskopid ja visitatsioonid, mitte rahvajutud. Abiline tuleb paberile siis, kui keegi tahab ta ära keelata. Sama kuju nagu misjonäri tuurngait-nimekiri Arktikas (pakk 27): register säilitab nimed, väänab auastet.
- **Loogika-tuletus:** järjekord aitvaras–kratt–bjära ei ole vanuse järjekord, vaid trüki ja kiriku järjekord. Leedu sai trükitud raamatu enne Soomet; Eesti krati esimene teade tuleb Soome kaudu. Ajatelg näitab seega ka seda, kelle keel esimesena trükki jõudis.

## 3. Ajatelje kolm maailma

- **Fakt:** vanim kirje on ese: ushabti u 2000 eKr, Tutanhamoni haua omad u 1323 eKr. Talose täielik lugu on tekst 3. sajandist eKr (Apollonios), surm maalitud juba 4. sajandi eKr vaasile — pilt enne täisteksti.
- **Fakt:** Banu Musa u 850 ja al-Jazari 1206 on tekstid: raamat valmis, ehitus tõendamata (pakk 17). Vaucansoni part 1738, maleturklane 1770 ja Jaquet-Drozi kirjutaja 1768–1774 on esemed ja esitlused: asi oli olemas, küsimus on ainult, kes sees istus.
- **Fakt:** robot on nimi enne olendit: R.U.R. ilmus 1920 Prahas (Aventinum), esietendus 2. jaanuaril 1921 Hradec Královés ja 25. jaanuaril 1921 Praha Rahvusteatris; Karel Čapek omistas sõna 1933 vennale Josefile, robota on sunnitöö. Frankenstein 1818 on tekst, mille olendil nime ei ole — robot on nimi, mille olend on algusest peale tehasetoode.
- **Loogika-tuletus:** Praha golemi kirje on ajateljel oma liigiga legend-seos (16. sajandi lõpp, Loew, kaasaegne teade puudub, silt Teooria). Kui legend-seos ja teade samal teljel ühe joonega näidata, hakkab legend välja nägema nagu teade. Liik on seega mitte kaunistus, vaid aususe väli.
- **Fakt:** tilberi kirje on kogumik 1862–1864 (Árnason) koos negatiivse teatega: kirjalikke teateid ei ole enne 17. sajandit, Eddades ja saagades puudub. Para kirje on teade 1782 (Lencqvist); Lohja seinamaaling on keskaegne ja dateerimata — aastat talle ei kirjutatud.

## 4. Mari maatriks JSON-ina

- **Fakt:** mari-nimemaatriks.json kannab paki 47 kolme rida masinloetavalt: pört 5 artiklit, surt 11, kudo 4, iga rea juures registris puuduvad tiitlid eraldi loendina ja reegel, et puudumine registris ei ole puudumine folklooris.
- **Loogika-tuletus:** maatriks on atlase esimene andmestruktuur, kus tühi lahter on väärtus, mitte viga. Sama loogika kehtib ajateljele: kaardil aasta puudumine tähendab „kandja kontrollimata", mitte „olend on ajatu".

## Verdiktid ja veebibaas

- **Fakt:** ajatelg v14-s: 22 kirjet, 19 kaarti, sorteeritud aasta järgi, iga kirje juures liik, kandja, silt ja märge; täiskaardil sama info Aasta (kandjaga) väljana.
- **Fakt:** aitvaras 1547 on atlase vanim Läänemere teade, kratt 1551 teine, bjära 1596 kolmas; kõik kolm vaenulikust või ametlikust registrist.
- **Loogika-tuletus:** aasta ilma liigi ja kandjata on valeandmed; ajatelg peab näitama ka seda, kui palju kaarte teljel veel ei ole (203/222), muidu paistab kitsas telg täielikuna.
- **Loogika-tuletus:** järgmine andmesamm on Koht/keel proosa 101 aasta-mainimise kandjate kontroll pakkide kaupa (esimesena pakk A kaardid, kus teated on tihedad), mitte automaatne parsime.
- Atlas jääb 222 kaarti ja 177 serva; uusi kaarte ega servi sel käigul ei lisatud.

Nõrgad kohad: ankurvalik on meie tähelepanu, mitte tähtsuse mõõt (sama hoiatus nagu servade aste pakis 23); ushabti algusaasta u 2000 eKr on traditsiooni, mitte ühe eseme oma; golemi legend-seose sorteerimisväärtus 1590 on kokkulepe, aasta ise on „16. sajandi lõpp"; aitvarase 1547 teade on kontrollitud sekundaarallikatest, Mažvydase algtekst lugemata.

## Allikad

- Mažvydas, Martynas. Catechismusa prasty szadei, Königsberg 1547; aitvarase esimene mainimine: https://kolekcijos.biblioteka.vu.lt/en/stories/mazvydo-katekizmas ja https://en.wikipedia.org/wiki/Catechism_of_Martynas_Ma%C5%BEvydas
- Agricola, Mikael. Alcupuhe Psaltarin päle, 1551 (pakk 47): https://vvks.it.helsinki.fi/tekstit/1500_1_agricola/3b/index.html
- Čapek, Karel. R.U.R., Aventinum, Praha 1920; esietendused 1921: https://en.wikipedia.org/wiki/R.U.R. ja https://mzv.gov.cz/losangeles/en/cultural_news_and_events/x100_year_ago_robot_was_born.html
- Kaartide enda Koht/keel väljad ja pakid 11, 17, 23, 25, 43, 47 (kandjad kirjas iga kirje juures JSON-is).
