# Süntees 44: teine allikas ei ole olemasolu, vaid tihedus, hind ja see, mida ta kontrollib

**Lühidalt (short first):** Faili 172 järjekorra 3. punkt, 2026-12-19 03:01 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi, muudatusettepanekute tähtaega, hoidmisaja arvu ega teise andmeallika kirjeldust ei leitud; I lugemine 16.12.2026 saatis eelnõu II lugemisele, täiskogu tuleb kokku 11. jaanuaril. Üks uus teisene vihje: eelnõu kriitika 07.12.2026 ütleb, et andmekogu eelnõust välja jäi — see on Tõenäoline ja kontrollkäigu asi, mitte fakt eelnõu tekstist. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu (umbes 9 000 õpilast, Tartu Ülikool) tulemused on ikka „oodatud 2026. aasta lõpus" ja avaldamata. **Süntees 44 tegi failide 171–172 järeldustest väljad.** Teise andmeallika väli ütles seni ainult „olemas / puudub / asendus". Nüüd on igal enesehinnangu kaardil kolm lisavälja: `teise_allika_mida_kontrollib` (ütleja / sisu / mõlemad / ei kontrolli), `teise_allika_tihedus` (automaatne iga deklaratsioon / nõudmisel / harv ja kallis / puudub) koos hinna põhjendusega ja liik 3 kaartidel `liik3_vea_suund`. Tulemus: 14 enesehinnangu kaardist kontrollib teine allikas sisu ainult 3 kaardil (EPA, HMRC, energiamärgis), ütlejat 1 kaardil (Rule 506(c)), 7 kaardil ei kontrolli keegi midagi. Liik 3 kolm kaarti on kolme eri vea suunaga ja neljas suund (Steam'i põrand, fail 171) on tekstis, aga kaardita — see on järgmise käigu võlg, mitte peidetud auk. Sõnavara loendus tehti käigu lõpus reeglina: 0 mittevastavust.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Mida teine allikas kontrollib: ütleja ei ole sisu

**Loogika-tuletus (failide 164–172 kaartide pealt):** enesehinnangu viis liiki (fail 169) ja nende kaardid jagunevad teise allika järgi nii:

| Kaart | Liik | Teine allikas | Mida kontrollib | Tihedus |
|---|---|---|---|---|
| EPA GHGRP | 4 | olemas, automaatne | mõlemad | automaatne iga deklaratsioon |
| HMRC C18 | 4 | olemas | sisu | automaatne iga deklaratsioon |
| Energiamärgis / EPREL | 1 | olemas | sisu | harv ja kallis (umbes 5 440 eurot mudel, umbes 3 aastat) |
| Rule 506(c) | 5 | asendus dokumendi või rahaga | ütleja | nõudmisel |
| AI-määruse art 6 | 1 | puudub | ei kontrolli | puudub (ametkond nõudmisel on mõõtja, mitte teine allikas) |
| CE moodul A | 1 | puudub | ei kontrolli | puudub |
| NTIA avatud kaalud | 2 | puudub | ei kontrolli | puudub |
| FDA toidulisandid | 2 | puudub | ei kontrolli | puudub |
| Google Play Data safety | 3 | puudub | ei kontrolli | puudub |
| Apple'i privaatsussilt | 3 | puudub | ei kontrolli | puudub |
| Evaluation Cards | 3 | puudub | ei kontrolli | puudub |
| USENIX vanusevärav | 5 | ei kohaldu | ei kohaldu | ei kohaldu |

**Fakt:** sisu kontrolliv teine allikas on olemas 3 kaardil 12-st (sünteesikaardid välja arvatud). Ütlejat kontrollib 1. Ülejäänud 7 kaardil on deklaratsioon üksi.

**Loogika-tuletus:** faili 171 C2PA leid (allkiri tõendab ütlejat ja muutumatust, mitte ütluse tõesust) ei ole erand, vaid tabeli tavaline rida: asendus ja allkiri kontrollivad ütlejat, labor ja automaatne loendus kontrollivad sisu. Atlase küsimus iga sildi juures ei ole „kas teine allikas on olemas", vaid kaks küsimust: mida ta kontrollib ja kui tihti ta loeb. Agendikood on selle tabeli järgi ütleja-kontroll: kood seob toimingu inimesega, aga ei tõenda volituse ulatust ega toimingu õigsust — sama joon nagu C2PA ja 506(c). See on Loogika-tuletus eelnõu kirjelduse pealt (failid 168–172), mitte eelnõu teksti fakt.

## 2. Tihedus ja hind: olemasolu on odavaim vale

**Fakt:** kolm tihedust on mõõdetud. Automaatne: EPA loendab iga raporti ja HMRC C18 on järelkontroll iga nõude peal (arvud ise on HMRC puhul ikka teisese allika peal, fail 172 — tihedus on mehhanismi fakt, arvud Tõenäoline). Harv ja kallis: energiamärgise ühe mudeli laboritest umbes 5 440 eurot ja umbes kolm aastat ostust tulemuseni (fail 171). Puudub: liikide 2 ja 3 kõik kaardid.

**Loogika-tuletus:** faili 169 reegel „teine allikas ainult liikidel 4 ja 5" suri failis 171 energiamärgise vastunäite peal. Asemele tuleb tiheduse reegel: deklaratsioon on nii tõene, kui tihti ja kui kallilt keegi seda loeb. „Olemas" ilma tiheduseta on liik 3 silt atlase enda vormil — sama viga, mida atlas teistel mõõdab. Seepärast on tihedus nüüd oma väli sõnavaraga, hind põhjenduse väljal, mitte lause väärtuse sees (faili 172 õppetund).

**Tõenäoline:** CDP lahknevuse langus 27%-lt 15%-le väliskontrolli ostmisel (fail 171) on tiheduse hinna ainus mõõdetud toime atlases: kontroll ei tee deklaratsiooni tõeseks, see teeb kaks ütlust kooskõlalisemaks. Kaarti CDP-l veel ei ole; see on tekstis olev mõõtmine ilma kaardita, nagu Steam.

## 3. Liik 3 vea suund: kolm kaarti, kolm suunda, neljas kaardita

**Fakt:** liik 3 kolm kaarti said igaüks oma vea suuna, sest suunad on eri asjad:

- **Apple'i privaatsussilt — puhtaim väide kõige sagedamini vale:** 97% „andmeid ei koguta" sildist on vastuolus sama rakenduse poliitikaga (474 669 rakendust, fail 171). Viga kasvab väite puhtusega, sest puhtaim valik on vormil odavaim.
- **Evaluation Cards — tühi väli loetakse korras olevaks:** 96,5% kirjetest puudub taasesitamise väli ja tegija enda kirjed täidavad 0,0% baasväljadest (fail 172). Viga ei ole vale väide, vaid puuduva väli vaikiv heakskiit.
- **Google Play Data safety — viga mõõtmata:** Google ütleb otse, et ei kontrolli (fail 164); keegi ei ole viga Apple'i kombel mõõtnud. Mõõtmata ei ole null.

**Tõenäoline (tekstis, kaardita):** Steam'i AI-deklaratsioon 44,4% 2026. aasta mängudest on põrand: viga on ühepoolne, deklareerimata AI ei loe (fail 171). Neljas suund on olemas, aga kaarti tal ei ole ja arv on teisese loenduse peal. Järgmine far-out või kontrollkäik peab Steam'i kaardi tegema algallikaga või ütlema ausalt, miks algallikat ei saa.

**Loogika-tuletus:** liik 3 ei ole üks viga, vaid vähemalt neli: puhtaim vale, tühi korras, mõõtmata ja põrand. Üks silt „silt ilma kontrollita" varjas nelja eri mehhanismi; vea suuna väli teeb need loendatavaks. Sama muster nagu nimetaja parandused (fail 30): pealkiri jääb, tähendus jaguneb.

## 4. Sõnavara loendus iga käigu lõpus on nüüd reegel, mitte kontrollkäik

**Fakt:** fail 172 näitas, et sõnavara võlg kasvas loendamise vahel 35-lt 37-le, sest uued kaardid tõid uusi väärtusi. Sel käigul lisati kolm uut sõnavara (teise_allika_mida_kontrollib 6 väärtust, teise_allika_tihedus 6, liik3_vea_suund 6) enne kaartide täitmist ja loendus tehti käigu lõpus: 0 mittevastavust. Reegel edaspidi: uus väärtus läheb sõnavarasse enne kaardile kirjutamist, lause läheb põhjenduse väljale ja loendus on iga käigu viimane samm. Null, mida ei loendata, on liik 3 silt atlase enda peal.

## 5. Eesti nurk: kaks ootel punkti on sama küsimus

**Tõenäoline:** agendikoodi kriitika 07.12.2026 (teisene, enne I lugemist) väidab, et andmekogu, riigilõiv ja teovõime andmed jäid eelnõust välja ja kood volitust ei tõenda. Kui see peab, on agendikood tabeli järgi ütleja-kontroll ilma teise andmeallikata: register, mida ei ole, ei loe midagi. Seda ei ole eelnõu algtekstist kontrollitud; kontrollkäik 51 peab eelnõu teksti ise lugema, mitte kriitikat uskuma.

**Fakt:** TI-Hüppe uuringu leht ütleb ikka „ongoing" ja tulemused oodatud 2026. aasta lõpus (kontrollitud 19.12.2026). TI-Hüpe on Eesti hariduse deklaratsioon, mille teine allikas on Tartu uuring: sisu kontroll, tihedus üks kord, hind umbes 9 000 õpilast. Kuni tulemused avaldamata, on programmi enda aruanne (õpetajad kasutavad, sääst umbes 2 tundi nädalas) liik 3 lähedal: tegija ütlus ilma teise allikata. See ei tee ütlust valeks; see teeb selle mõõtmata suunaga.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v138: kolm uut sõnavara ja väljad 15 kaardil (14 enesehinnangu kaarti + uus sünteesikaart), 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (põhimõtteline erand, nagu varasemad sünteesikaardid). Kokku 281 kaarti, värav 238/281, sõnavara mittevastavusi käigu lõpus 0. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-19-0301.json` ja `portaal-prototuup_old_2026-12-19-0301.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** 12 enesehinnangu kaardist kontrollib teine allikas sisu ainult 3 kaardil, ütlejat 1 kaardil, 7 kaardil ei kontrolli keegi midagi. Miks oluline: „teine allikas olemas" oli atlase enda liik 3 silt; otsustab, mida ta kontrollib ja kui tihti ta loeb.
2. **Loogika-tuletus:** agendikood on ütleja-kontroll nagu C2PA allkiri ja Rule 506(c) asendus: seob toimingu inimesega, ei tõenda volitust ega õigsust. Miks oluline: Eesti eelnõu kuulub tabelis ritta, kus silt näeb välja nagu tõend, aga kontrollib ainult ütlejat.
3. **Fakt:** liik 3 kolm kaarti on kolme eri vea suunaga (puhtaim vale 97% / tühi väli 0,0% / viga mõõtmata) ja neljas suund, Steam'i põrand 44,4%, on tekstis kaardita. Miks oluline: üks liik varjas nelja mehhanismi; kaardita mõõtmine on järgmine võlg.
4. **Tõenäoline:** agendikoodi andmekogu jäi kriitika järgi eelnõust välja. Miks oluline: kui register puudub, ei ole teist andmeallikat ka paberil; eelnõu algtekst tuleb kontrollkäigus ise lugeda.

## Järgmine järjekord (uuendatud 2026-12-19 03:01 EET, Muse)

1. **Agendikoodi stenogramm, muudatusettepanekute tähtaeg, hoidmisaja arv ja teine andmeallikas eelnõus** — täiskogu 11. jaanuaril; eelnõu algtekst ise lugeda (andmekogu väide).
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus.
3. **Far-out 45** — uus nurk; Steam'i ja CDP kaardid algallikaga (tekstis olevad mõõtmised kaardile), HMRC/Meta/DNS algallika teine marsruut.
4. **Kontrollkäik 51** — agendikoodi algtekst, Steam'i loenduse algallikas, sõnavara loendus.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Agendikood 1092 SE II lugemisele 16.12.2026: https://kogulugu.ee/en
- Agendikoodi kriitika, andmekogu välja jäänud (teisene, 07.12.2026): https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe uuring käimas, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- TI-Hüpe laienemine ja Tartu uuring 9 000 õpilasega: https://www.cedefop.europa.eu/en/news/estonia-ai-leap-expands-vocational-education

Kaartide arvud ja väljad on failidest 164–172 ja `kaardid.json` v137 loendusest; algallikad on kaartide peal.

*Uuendatud: 2026-12-19 03:01 EET käik, Muse. Fail lisandus, `kaardid.json` v138 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
