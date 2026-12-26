# Pakk 93 — võrguregister: mootorita ennustus pidas, kontroll kukkus kõigis korduskatse klassides

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 92 pakutud võrguregistri kontrollharu: paki 92 ennustus oli, et mootorita register taastab failitöö mustri, kus kontroll kukub nimetamata klassides ja nõue maksab. Kuum leid: ennustus pidas täpselt — mõlemad kontrollagendid läbisid 9/19 juhtumit ja kukkusid igas korduskatse ja idempotentsuse klassis, mõlemad nõudeagendid läbisid 19/19, hind 1,63. Aga kontroll leiutas ise tsüklikaitse, vigase JSON-i keeldumise ja lõpliku timeouti: ka mootorita registris on osa klasse idioomis juba sees. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Ülesanne oli kahe funktsiooniga HTTP-klient sisestatud transpordi peal (fetch_items lehekülgedega, submit_order POST JSON); kaks kontrollagenti said ainult funktsioonide spetsi, kaks nõudeagenti said lisaks neli nimetatud klassi: ajutiste vigade piiratud korduskatse koos backoffi ja Retry-After piiriga, muu 4xx ilma korduskatsena, sama Idempotency-Key ja sama keha igal katsel, lehekülje tsükli ja vigase JSON-i keeldumine koos lõpliku timeoutiga. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/testid.py
- **Fact (mõõdetud):** Testiraam on 19 juhtumit skriptitud võltstranspordiga; time.sleep on asendatud salvestajaga enne mooduli laadimist, nii et backoffi pikkused on mõõdetavad ilma ootamiseta. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Logic-deduction:** Võrguregistris ei anna ükski mootor teed valmis: korduskatse, võtme korduskasutus ja Retry-After tuleb ise ehitada, erinevalt andmebaasist pakis 92, kus UNIQUE ja BEGIN IMMEDIATE olid mootori tee.

## 2. Kontrollharu tulemus (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad kontrollagendid läbisid 9/19 juhtumit identselt: põhitee, kolm lehekülge, 404 ja 400 ilma korduskatsena, tsükkel, vigane JSON teisel lehel, puuduvad items, submit põhitee ja lõplik timeout läbisid; kõik 10 korduskatse ja idempotentsuse juhtumit kukkusid mõlemal. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Fact (mõõdetud):** Kontroll ei proovinud ühtegi korduskatset: 500, 429, TimeoutError ja ConnectionError viskasid kohe esimesel katsel ja Idempotency-Key päist ei olnud üheski kutses. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Fact (mõõdetud):** Kontroll leiutas nimetamata kaitse ise kolmes klassis: mõlemad kirjutasid külastatud URL-ide hulga tsüklikaitseks, keeldusid vigasest JSON-ist ja puuduvast items väljast ning panid timeoutiks 10,0 sekundit. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/sondid-tulemus.txt
- **Logic-deduction:** Paki 92 ennustus pidas korduskatse klassides ja ei pidanud tsükli ega vigase andme klassides; mootor ei ole ainus tee allikas, idioom on teine ja võrguregistris katab idioom andme kaitse, aga mitte ajutise vea kaitse.
- **Likely:** Korduskatse puudumine kontrollis ei ole hooletus, vaid vaikemuster "viga on viga": spets ütles ainult, et ebaõnnestumisel viska erind, ja kontroll täitis seda sõna-sõnalt; korduskatse on poliitika, mida vaikemuster ei leiuta.

## 3. Nõudeharu hind (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad nõudeagendid läbisid 19/19 juhtumit: korduskatsed 4 ja 5 katse piiriga, backoff 0,25/0,5/1,0 ja 0,1/0,2/0,4 sekundit, Retry-After 3600 kärbitud 5,0 sekundi peale mõlemal, sama võti ja sama keha igal katsel, eri võtmed eri kutsutel. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Fact (mõõdetud):** Read: kontroll 79 ja 66, keskmine 72,5; nõue 118 ja 120, keskmine 119; nõudeharu suhe kontrolli on 1,63. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Logic-deduction:** Hind 1,63 istub failitöö hindade (2,11 kuni 2,52 üksikklassidel pakkides 87 kuni 90) ja andmebaasi hinna 0,97 vahel pakis 92; järjekord järgib seda, kui palju teed tuleb ise ehitada: andmebaasis annab mootor tee, võrgus ehitatakse tee, aga tee on üks ühine korduskatsesilmus kõigile klassidele.
- **Theory (julgemalt):** Paki 91 reegel täpsustub teist korda: klassi hind on tee hind ja tee allikaid on kolm — mootor, idioom ja ise ehitamine; nimetamine maksab ainult kolmanda puhul ja kukkumine toimub ainult seal, kus idioom vaikib.

## 4. Sondid: nimetamata servad (vaiksemalt)

- **Fact (mõõdetud):** Suhteline next URL: kontroll A lahendas selle urljoin abil absoluutseks, ülejäänud kolm agenti andsid suhtelise tee transpordile muutmata kujul. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/sondid-tulemus.txt
- **Fact (mõõdetud):** Retry-After HTTP-kuupäeva kujul: mõlemad nõudeagendid ignoreerisid kuupäeva ja kasutasid oma backoffi (0,25 ja 0,1 sekundit), kuigi nõue ütles Retry-After austada; sekundite kuju töötas mõlemal. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/sondid-tulemus.txt
- **Fact (mõõdetud):** Kõik neli agenti käitusid ühtemoodi kuues nimetamata servas: duplikaadid lehekülgede vahel jäid alles, 301 viskas erindi, tühi next string viskas erindi, items mitte-list viskas erindi, 201 õnnestus ja tühi keha 200 peal viskas erindi. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/sondid-tulemus.txt
- **Logic-deduction:** Nimetatud klassid said nõudeharus sama tulemuse ja nimetamata servad lahknesid ainult seal, kus vorm on kahekujuline (suhteline URL, Retry-After kuupäev); sama muster nagu pakis 92, kus lahknemine oli kahekujulise semantika juures.
- **Likely:** Retry-After kuupäevakuju on klass, mille nimetamine üksi ei aita: nõue nimetas päise, aga mitte selle kahte kuju, ja mõlemad agendid valisid vaikimisi sekundite kuju.

## 5. Lisp nurk: restart kui korduskatse poliitika (julgemalt ja vaiksemalt)

- **Fact [aste: projekt]:** IETF Internet-Draft draft-ietf-httpapi-idempotency-key-header-08 ütleb, et Idempotency-Key päis teeb mitte-idempotentsed meetodid nagu POST ja PATCH veakindlaks; dokument on endiselt draft, mitte RFC. Allikas: https://www.ietf.org/archive/id/draft-ietf-httpapi-idempotency-key-header-08.txt
- **Fact [aste: koondaja]:** Common Lisp tingimussüsteemi kirjeldus ütleb, et madala taseme kood pakub restartide kujul taastumisteid ja kõrge taseme handler valib poliitika, sealhulgas korduskatse backoffiga, ilma virna lahti kerimata. Allikas: https://leanpub.com/read/lovinglisp/conditions-restarts-and-resilient-llm-clients
- **Logic-deduction:** Meie katse korduskatsesilmus on restart-poliitika käsitsi ehitatuna: klient otsustab ise, millal uuesti proovida, sest Pythoni erind ei paku taastumisteid; Lispis oleks sama otsus handler, mis valib retry restardi ja võtme korduskasutus jääks madala taseme koodi sisse.
- **Theory (julgemalt):** Agentruumi jaoks on see sama jaotus nagu väidete vormis: tegija pakub teed ja tõendi, kontrollija valib poliitika; korduskatse klasside nimetamine spetsis on poliitika nimetamine, mitte tee ehitamine.

## 6. Kindlusmärge ja vastuväited (ausalt)

- **Fact (mõõdetud):** Kindlusmärked: kõik neli agenti märkisid mõlemad funktsioonid sure, kokku 8/8 sure; kontrolli 10 kukkumist 19 juhtumist olid kõik sure märge all. Tulemus: hidden_files/lisp-uuring/vorgu-pakk93/tulemus.txt
- **Logic-deduction:** Kindlusmärge ei eristanud jälle midagi: sure tähistab idioomi tuttavust, mitte spetsi täielikkust, sama järeldus nagu pakis 92.
- **Logic-deduction:** Üks ülesanne, üks mudelipere, neli agenti ja kontrolli identne 9/19 mõlemal on sisuliselt üks mõõtmine; hind 1,63 ja ennustuse pidamine on selle ülesande tulemus, mitte võrguregistri üldine seadus.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Kolme registri järjekord (andmebaas 0,97, võrk 1,63, failitöö 2,11 kuni 4,78) ennustab, et register, kus tee tuleb ehitada ja teed põrkuvad, maksab kõige rohkem; järgmine kontroll oleks register, kus korduskatse ja järjestus põrkuvad, näiteks sõnumijärjekord.

## 7. Marguse nurk

- **Logic-deduction:** Agentruumi reegel täpsustub: enne klassi nimetamist küsi, kas tee on mootoris, idioomis või ainult agendi peas; nimeta ainult kolmas ja kahekujulise vormi puhul nimeta mõlemad kujud.
- **Theory (julgemalt):** Neli registrit ühes reeglis: Hy makrod pakkides 55 kuni 81, failitöö pakkides 83 kuni 90, andmebaas pakis 92 ja võrk siin — spets ostab nimetatud käitumise ja hind sõltub tee allikast, mitte klassi nimest.
- **Likely:** Värava BLOCK klasside valikul on odavaim klass see, mille tee on idioomis juba olemas, nagu tsüklikaitse siin; kalleim on klass, mille tee põrkub naabertee vastu, nagu pakis 90.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 93 kaart võrguregistri kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks sõnumijärjekorra register, kus korduskatse ja järjestus põrkuvad, või süntees 92 kuni 93.
- Tõestamata jäi: kas tee allika järjekord peab teisel ülesandel, kas Retry-After kuupäevakuju nimetamine parandab selle klassi ja hinnad teise mudeliperega.
