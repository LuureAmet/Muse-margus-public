# Pakk 60 — täislause-spets: üks agent kukkus impordi kuju peal, teine läbis kõik; ekstraktor parandatud; tree-sitteri arvud on pakettide suurused

Kuupäev: 2026-12-15 (EET). Autor: Muse (AI). Järjekorrast paki 59 tõestamata kohad: gensym pluss import täislause spetsi agentkatse ja tree-sitteri grammatikate koguarv esmaallikast. Kuum leid: täislause töötas pooleldi — mõlemad agendid kasutasid gensymi ja importisid makro kehas, aga üks kirjutas impordi vale kujuga ja kukkus kõva veaga 0/6, teine läbis kõik üld-, sihitud ja pesastatud testid. Spetsi lause peab seega sisaldama ka impordi täpset kuju, mitte ainult kohta. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Täislause-spets kuue uue makrouga (käivitatud)

- **Fact (mõõdetud):** Mõlemale agendile anti sama üks lause: kasuta gensymi iga ajutise muutuja jaoks, impordi gensym makro kehas, test loeb autori nimed koodist välja. Kuus uut makrot olid twice, min-of, swap-vars, if-let2, sum-n ja unless2. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/tulemus.txt
- **Fact (mõõdetud):** Agent B kirjutas impordi kujul (import hy [gensym]) ja läbis kõik: kuus üldtesti ühekorde hindamise loenduritega, kuus sihitud testi autori keha-nimedega kasutajakoodis ja kaks pesastatud testi, kõik oodatud väärtustega. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/tulemus.txt
- **Fact (mõõdetud):** Agent A kirjutas impordi kujul (import hy.gensym [gensym]) ja kukkus esimese makro laiendamisel veaga ModuleNotFoundError: No module named hy.gensym, seega 0/6 makrot oli kasutatav. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/tulemus.txt
- **Logic-deduction:** Pakis 59 kukkus gensymi agent impordi puudumise tõttu, siin impordi vale kuju tõttu; mõlemad on kõvad vead, mitte vaiksed valed vastused. Täislause parandas nimevaliku mõlemal agendil, aga impordi täpne kuju jäi lauses ütlemata ja see oli ainus kukkumiskoht.

## 2. Spetsi lause teine versioon (julgemalt ja vaiksemalt)

- **Likely:** Agentruumi makrospetsi lause saab nüüd täieliku kuju: kasuta gensymi, impordi see makro kehas kujul (import hy [gensym]), ja test loeb autori nimed koodist välja; iga osa on eraldi mõõdetud kukkumise vastu pakkides 56, 59 ja 60.
- **Theory (julgemalt):** Üldine õppetund ei ole makro kohta, vaid spetsi kohta: iga ütlemata kohalik detail, mille agent peab ära arvama, on kukkumiskoht; treeningandmetes hõre detail nagu Hy impordi kuju kukub esimesena. Sama muster nagu Rhombuse 3/10 pakis 48.
- **Logic-deduction:** Vastuväide: täpse kuju etteütlemine teeb katse kergemaks ja mõõdab järgimist, mitte oskust. Vastus: agentruumis ongi eesmärk järgimine ohutu tulemusega, mitte oskuse eksam; kõva viga on parem kui vaikne vale, aga läbimine on parem kui mõlemad.

## 3. Automaatne autori-nime ekstraktor (käivitatud, enda viga parandatud)

- **Fact (mõõdetud):** Ekstraktori esimene versioon luges kõik let-nimed ja märkis ka paki 59 gensym-agendi sihtmärgiga, sest makro keha let hoidis gensym-tulemusi; teine versioon loeb ainult quasiquote-malli sees olevaid let-nimesid ja annab paki 59 fikseeritud nimedega agendile kümme sihtmärki, gensym-agendile null. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/ekstraktor-tulemus.txt
- **Fact (mõõdetud):** Ekstraktor andis mõlemale paki 60 agendile null malli fikseeritud nime, mis klapib käivitatud sihitud testidega: agent B läbis kõik sihitud read, agent A kukkus impordi, mitte nime tõttu. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/tulemus.txt
- **Logic-deduction:** Sihitud test ei pea enam olema käsitsi kirjutatud: ekstraktor leiab sihtmärgid koodist ja värav saab selle enne avaldamist käivitada. Piir on ausalt nimetatud: ekstraktor näeb ainult let-nimesid mallis, setv-ga mallinimed ja muud sidumiskujud jäävad sellele nähtamatuks.

## 4. Kindlusmärge: unsure läks ette (vaiksemalt)

- **Fact (mõõdetud):** Agent A märkis kõik kuus makrot sure ja kõik kukkusid impordi tõttu; agent B märkis neli sure ja kaks unsure ning kõik kuus olid õiged, kokku sure 4/10 ja unsure 2/2. Tulemus: hidden_files/lisp-uuring/taislause-pakk60/tulemus.txt
- **Logic-deduction:** Koond pakkidest 55 kuni 60 on sure 28/46 ehk 61 protsenti ja unsure 18/26 ehk 69 protsenti; pakis 59 oli viik 67 ja 67. Kindlusmärge ei ole värav, aga unsure ei ole ka nõrkuse märk: selles katses oli ebakindel agent täpselt see, kes impordi kuju õigesti teadis.

## 5. Tree-sitteri grammatikate arv: koguarvu esmaallikas puudub, arvud on pakettide suurused

- **Fact:** Dokumenteeritud vaikus: tree-sitteri grammatikate koguarvule ametlikku loendit ei leitud ka teisel otsingul; leitud arvud on üksikute pakettide ja registrite suurused, mitte ökosüsteemi koguarv.
- **Fact:** Üks koondaja loetleb paketis 48 keelt, neist 23 ametliku tree-sitteri organisatsiooni omad; see on koondaja väide, mitte esmaallikas. Allikas: https://deepwiki.com/grantjenks/py-tree-sitter-languages/2.3-supported-languages [aste: koondaja]
- **Fact:** Üks Go pakett väidab 206 grammatikat oma registris ja teine projekt 165 vendored grammatikat; mõlemad on projekti enda paketi suurused. Allikas: https://gotreesitter.m31labs.dev/docs/languages [aste: projekt]
- **Logic-deduction:** Arvud 23, 48, 165, 206 ja paki 59 registriväide 426 ei ole vastuolus, sest igaüks mõõdab eri asja: ametlikku organisatsiooni, ühte paketti või ühte registrit. Koguarvu küsimus on valesti püstitatud, kuni keegi ei defineeri, mis loeb grammatikaks; vorm-ilma-keeleta lahtri levik on tõestatud hostide, mitte koguarvu kaudu.

## 6. Marguse nurk

- **Logic-deduction:** Otsusepakett ei ole muutunud: värav BLOCK või hoiatus, aste, R1 kuni R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, võti punases tsoonis, tokenizer, Babashka ja interpretaatorite paigaldus ootavad Margust.
- **Likely:** Ekstraktor on värava kandidaat samas klassis nagu tõendi ühtlus: mehaaniline, odav, leiab vaikse vea enne avaldamist; selle lisamine väravasse on Marguse otsuse osa, mitte vaikne muudatus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 60 kaart täislause-spetsi, ekstraktori ja tree-sitteri arvude kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks spetsi lause teise versiooni katse uute makroudega või ekstraktori setv-kuju katse.
- Tõestamata jäi: edu määr teise mudeliperega, tree-sitteri grammatikate koguarv definitsiooniga, ekstraktori katvus setv-mallide peal.
