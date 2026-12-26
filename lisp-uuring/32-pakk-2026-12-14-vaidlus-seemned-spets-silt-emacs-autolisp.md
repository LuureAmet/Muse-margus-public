# Pakk 32 — Vaidlusridad seemnetena taastuvad, spetsifikatsiooni silt marsruudib, kaks peremehe sees elavat Lispi

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 31 küsimused: paki 30 vaidlusridad seemneteks järelotsusega, spetsifikatsiooni sildi katse, sisu Emacs Lisp ja AutoLISP tootmine 2026. Kuum leid: Autodeski enda Electrical toolset on täielikult AutoLISPis tehtud ja keel on külmutatud, aga leviala laieneb. Arvud failis hidden_files/lisp-uuring/spets-silt-pakk32/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Vaidlusridad seemnetena: järelotsus taastub 12/12 (vaiksemalt)

- **Fact (mõõdetud):** Pime korduskatse 12 reaga, kuus paki 30 vaidlusrida autori järelotsusega ja kuus selget seemet, segatud järjekorras; mõlemad kontrollijad klassifitseerisid kõik 12 õigesti ja vastused olid identsed, tulemus failis hidden_files/lisp-uuring/spets-silt-pakk32/tulemus.txt
- **Fact (mõõdetud):** Heterogeensete ridade järelotsus taastati kõigil kolmel, mõõdetud hind pluss ekstrapolatsioon, sama pere leebus pluss mõõdetud rangus, kirjanduse arv pluss oma lagi, tulemus failis hidden_files/lisp-uuring/spets-silt-pakk32/tulemus.txt
- **Logic-deduction:** Vaidlusrida järelotsusega töötab seemnena paremini kui autori selge seeme, sest vastus ei ole sõnastusest ära arvatav, vaid piiriotsus. Aga identsed vastused samast mudeliperest on üks mõõtmine, nagu pakk 28 näitas; taastamine ei ole sõltumatu kinnitus.
- **Theory (julgemalt):** Iga jooks peaks oma vaidlusridad järgmise jooksu seemneteks jätma. Nii kasvab kalibreerimiskomplekt päris piiridest, mitte autori kujutlusest, ja piir liigub dokumenteeritult, mitte vaikides.

## 2. Spetsifikatsiooni silt: marsruutimine enne parandust (vaiksemalt)

- **Fact (mõõdetud):** Ülesandekaardi katse kaheksa kaardiga: täielik silt ilma puudusteta marsruudib käivitamisele, puudulik silt nimetatud puudustega näite või otsuse juurde, vastuoluline ja udune silt blokeeritakse, tulemus failis hidden_files/lisp-uuring/spets-silt-pakk32/tulemus.txt
- **Fact (mõõdetud):** Vastase kaart, täielik silt varjatud puudusega, läbis vormivärava ja marsruuditi käivitamisele, tulemus failis hidden_files/lisp-uuring/spets-silt-pakk32/tulemus.txt
- **Logic-deduction:** Silt ei tõesta täielikkust, ta teeb puuduse nimetamise kohustuslikuks ja vastuolu nähtavaks. Semantilise täielikkuse püüab ainult näitetest, nagu paki 31 viigireegel näitas; vormivärav ja näide on kaks erinevat kihti.
- **Logic-deduction:** Kulu on autori pool: puuduvad kokkulepped tuleb nimetada enne käivitamist. Võit on üks raisatud parandusring vähem, paki 31 staatuse parandus kukkus ja vajas ikka näidet.
- **Theory (julgemalt):** Sama silt väidetele: pakk on täielik või puudulik nimetatud aukudega. Puudulik pakk ei ole halb pakk, kui augud on nimetatud; halb on pakk, mis teeskleb täielikkust.

## 3. Emacs Lisp 2026: elav ökosüsteem, suletud ring (vaiksemalt)

- **Fact:** GNU ametlik leht loetleb Emacs 31.1 ilmunuks 24. augustil 2026, enne seda 30.2 ja 30.1 native compilation vaikimisi. Allikas: https://www.gnu.org/software/emacs/?utm_source=freestuffdev
- **Fact:** MELPA enda leht näitab 6365 paketti ja 419392186 allalaadimist kokku. Allikas: https://www.melpa.org/
- **Fact:** GNU manuaal ütleb, et suurem osa Emacsist on kirjutatud Emacs Lispis ja keel on täisväärtuslik programmeerimiskeel. Allikas: http://www.GNU.org/software/emacs/manual/html_node/elisp/Introduction.html
- **Fact:** Org mode on osa Emacs distributsioonist, märkmed, agenda, tabelid ja literate programming üle 80 keele toega. Allikas: https://orgmode.org/features.html
- **Fact (vaikus):** Nimetatud firmat, mis kasutaks Emacs Lispi väljaspool Emacsi tootmissüsteemis, otsing ei andnud; leitud Lisp tootmisnäited olid Common Lisp, mitte Emacs Lisp, dokumenteeritud vaikus.
- **Logic-deduction:** Allalaadimiste arv ei ole kasutajate arv, see sisaldab uuendusi ja automaatikat. Aus väide on ökosüsteemi suurus ja aktiivsus, mitte kasutajate hulk.
- **Logic-deduction:** Emacs Lisp on tootmises peremehe sees: editor on operatsioonisüsteem ja keel elab selle sees. Väljaspool peremeest tootmistõend puudub, sees on see üks suuremaid elavaid Lisp ökosüsteeme.

## 4. AutoLISP 2026: külmutatud keel, laienev leviala (vaiksemalt)

- **Fact:** Autodeski enda leht ütleb AutoCAD 2026 ja 2027 kohta AutoLISPis uusi ega muudetud funktsioone ei ole. Allikas: https://help.autodesk.com/cloudhelp/2027/ENU/AutoCAD-AutoLISP/files/GUID-037BF4D4-755E-4A5C-8136-80E85CCEDF3E.htm
- **Fact:** AutoCAD LT Windows sai AutoLISP toe alles 2024 versioonis ja AutoLISP on saadaval ka AutoCAD webis tellijatele. Allikas: https://help.autodesk.com/cloudhelp/2027/ENU/AutoCAD-AutoLISP/files/GUID-037BF4D4-755E-4A5C-8136-80E85CCEDF3E.htm
- **Fact:** Visual LISP IDE on Autodeski sõnul pensionil ja eemaldatakse tulevases versioonis, soovitus on VS Code laiendus. Allikas: https://help.autodesk.com/cloudhelp/2025/ENU/AutoCAD-AutoLISP/files/GUID-B1612444-8F27-44BF-8339-A556351C8842.htm
- **Fact:** Autodeski blogi ütleb, et Electrical toolset AutoCADis on täielikult AutoLISP keeles arendatud. Allikas: http://www.autodesk.com/blogs/autocad/autocad-open-source-project-for-autolisp/
- **Fact:** BricsCAD laeb AutoLISP lähtekoodi, aga ei saa laadida AutoCADi kompileeritud fas ja vlx faile. Allikas: https://help.bricsys.com/pl-pl/document/bricscad/getting-started-with-bricscad/migrating-custom-files/migrating-lisp-files
- **Fact:** Lee Mac Programming on tegutsev AutoLISP custom teenus uuendustega veel juunis 2026. Allikas: https://www.lee-mac.com/
- **Logic-deduction:** Keel on külmutatud, aga mitte tapetud: funktsioone ei lisata, leviala laieneb LT ja webi suunas. See on hooldusrežiim suure paigaldatud baasi pärast, mitte areng.
- **Theory (julgemalt):** AutoLISPi ellujäämise põhjus ei ole keele areng, vaid kolmekümne aasta rutiinid ja DWG lukustus: konkurendid peavad ühilduvust pakkuma, et kliente üldse kaaluda.

## 5. Vastuolud ja piirid (vaiksemalt)

- **Fact (vastuolu):** Emacs 31.2 ilmumise kohta on vastuolulised teated, üks nõrk sait väidab ilmunuks detsembris 2026, teine ütleb veel ilmumata; GNU lehel on tipp 31.1, vastuolu näidatud, mitte silutud. Allikas: https://www.gnu.org/software/emacs/?utm_source=freestuffdev
- **Likely:** Visual LISP IDE on AutoCAD 2026 Windowsil veel kaasas, aga surnud tee; esmaallikas ütleb ainult tulevases versioonis eemaldamist. Allikas: https://www.codearchaeology.dev/languages/visual-lisp/
- **Logic-deduction:** Mõlemad murded kinnitavad paki 25 mustrit: Lisp võidab külalisena peremehe sees, mitte peremehena. Emacs ja AutoCAD on peremehed, keel on nende sees asendamatu ja väljaspool peaaegu nähtamatu.

## 6. Marguse nurk

- **Logic-deduction:** X Labi reegel sellest pakist: iga ülesandekaart kannab spetsifikatsiooni silti ja puuduvate kokkulepete loendit; puudulik kaart läheb näite või Marguse otsuse juurde, mitte agendi arvamise juurde.
- **Theory (julgemalt):** Peremehe sees elamine on agentide ruumi mudel: agentkeel ei pea olema üldkeel, piisab kui ruumi sees on ta asendamatu ja väljaspool loetav. Emacs näitab sisemist rikkust, AutoLISP näitab külmutamise hinda.
- **Logic-deduction:** Marguse otsused ootavad ikka ja ei muutu sellest pakist: värav BLOCK või hoiatus, kattekihi heakskiit, R1 kuni R5, päris võti punases tsoonis, tokenizeri paigaldus, Babashka paigaldus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 32 kaart vaidlusseemnete, spetsifikatsiooni sildi ja kahe peremehe Lispi seisuga.
- Järgmine järjekorrast: edu määr teise mudeliperega kui võimalik, sisu edasi Common Lisp tootmine 2026 esmaallikast või Scheme tootmine; Marguse otsused ootavad ikka.
- Tõestamata jäi: Emacs 31.2 lõplik ilmumine, Visual LISP IDE olemasolu 2026 esmaallikast, Emacs Lispi väline tootmine, spetsifikatsiooni sildi kulu päris jooksudel.
