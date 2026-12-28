# Süntees 37: teataja on neljas telg, paranduse jälg on viies küsimus

**Lühidalt (short first):** Faili 146 järjekorra 3. punkt, 2026-12-18 07:57 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026). Uus kõrvalfakt: Riigikogu sügisistungjärk lõppes 17.12.2026 ja korralised istungid jätkuvad 11.01.2027, seega II lugemine ei saa tulla enne jaanuari keskpaika (Tõenäoline, teisene allikas). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026 lõpuks. **Süntees 37** paneb failide 142–146 peatamise masina ühte raami: klass (peatub / peatub ja kustutab / ei peatu), loogika (puudumise kaitse / algseisundi kaitse), õiguse liik (teenitud ootab / kingitud kustub) — ja nüüd neljas telg, **teataja**, sest kell, millest keegi masinale ei teata, ei peatu seaduses kirjutatuna ka. Viienda küsimusena lisandub **paranduse jälg**: SSA 45% dokumenteerimatus näitab, et vale teate parandamine ilma põhjuseta jätab vea masinasse alles.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Neljas telg: teataja ennustab vea liiki

**Fakt:** atlase 237 kaardist on `teatamise_kanal` hinnatud 11 kaardil: ametkond andmevahetusega 4, esindaja või perekond 2, vaikija ise 2, teataja puudub 2, platvormi menüü 1. Ülejäänud 226 kaardil välja ei ole — see on aus hindamata, mitte „ei kohaldu", ja sama sõnavara võla liik, mida fail 146 loendas 27 kaardil teistel väljadel.

**Loogika-tuletus:** teataja liik ennustab vea liiki täpsemalt kui peatamise klass. Ametkond andmevahetusega (Eesti surmaregister, Texase vangla, SSA) jõuab kohale enne kahju, aga tema viga on vaikne ja levib korraga kõigisse süsteemidesse: 12 504 valet surmakirjet 5,6 miljonist 2025. aastal (0,22%, Audit 032311). Esindaja või perekond (SCRA kahe kirja reegel, TsÜS volitus) töötab ainult siis, kui esindaja on enne kriisi kirjas. Vaikija ise (Medicaid, SSI) teatab kõige halvema hetke pealt — pärast vanglat või haiglat, kui kahju on juba sündinud. Platvormi menüü (Microsofti lukk) ei erista surma puhkusest. Teataja puudub (Texas § 16.001, pangakonto dormantsus) tähendab, et kell jookseb inimese vastu ilma, et keegi oleks pidanud midagi tegema.

**Loogika-tuletus:** neli telge kokku annavad peatamise täislause: *mis* peatub (klass), *miks* (loogika), *kelle õigus* (liik) ja *kes ütleb masinale* (teataja). Agendikoodi 1092 SE tekstis on esimene telg kaudselt olemas (kood seob toimingu inimesega), aga teataja telg puudub: kes teatab registrile, et inimene on haiglas, vanglas või surnud, ja mis juhtub agendi toimingutega vale teate ajal. Eesti surmaregister näitab, et teataja võib olla arst ja automaatne; SSA näitab hinda, kui automaatika eksib.

## 2. Viies küsimus: paranduse jälg

**Fakt:** SSA auditis jäi 45% valede surmakirjete parandustest põhjus dokumenteerimata (2020–2024 valim, Audit 032311). Masin parandas kirje, aga ei kirjutanud, kust viga tuli.

**Loogika-tuletus:** paranduse jälg on sama küsimus kolmes kohas korraga. Maailmas: vale surmateate parandus ilma põhjuseta tähendab, et järgmine vale teade tuleb samast kanalist. Atlases: kontrollkäigud 1–38 parandavad tähendust nähtavalt ja vana koopia jääb alles — see on paranduse jälg töökorras. Agendis: kui agent peatab või tühistab toimingu vale teate peale ja põhjust kirja ei pane, ei saa omanik ega järgmine agent veast õppida. Seega peatamise paragrahv vajab nelja osa korraga: teataja, tõend, vale teate hind ja paranduse põhjuse kirje. Üks ilma teisteta on poolik kell, nagu Medicaid failis 144.

**Tõenäoline:** paranduse jälje puudumine on odavam vaikeseade samamoodi nagu kustutav klass (fail 144): põhjuseta parandus ei maksa masinale midagi ja maksab järgmisele inimesele. Atlase enda 226 hindamata teataja-välja on sama vaikeseade väikeses: hindamata kaart ei maksa täna midagi.

## 3. Atlas mõõdab ennast

**Fakt:** `kaardid.json` v112: 1 uus sünteesikaart sildiga Loogika-tuletus (teataja neljas telg, paranduse jälg viies küsimus), 238 kaarti, värav 202/238 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0757.json` ja `portaal-prototuup_old_2026-12-18-0757.html` alles.

**Fakt:** portaal ei näita `teatamise_kanal` välja — väli on JSON-is olemas alates v110, aga `ehita-portaal.py` seda ei loe. See on sama liik võlg nagu sõnavara võlg failis 146: andmed jooksevad vaatest ees. Parandus on portaali käigu töö, mitte selle sünteesi oma; järjekorda pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** teataja on peatamise neljas telg klassi, loogika ja õiguse liigi kõrval; teataja liik ennustab vea liiki (ametkond eksib vaikides ja levib, esindaja ainult enne kriisi kirjas olles, vaikija ise kõige halvema hetke pealt, menüü ei erista surma puhkusest, teataja puudumine jookseb inimese vastu). Miks oluline: agendikoodil on toimingu sidumine inimesega, aga teataja telg puudub.
2. **Fakt:** 226 kaardil 237-st ei ole teataja välja hinnatud. Miks oluline: atlas teeb sama vaikeseadet, mida ta maailmas mõõdab — hindamata ei maksa täna midagi.
3. **Loogika-tuletus:** paranduse jälg on viies küsimus: teataja, tõend, vale teate hind ja paranduse põhjus peavad olema koos, muidu kordub viga samast kanalist (SSA 45% dokumenteerimatus).
4. **Tõenäoline:** Riigikogu sügisistungjärk lõppes 17.12.2026, istungid jätkuvad 11.01.2027 — agendikoodi II lugemine ei tule enne jaanuari keskpaika. Miks oluline: muudatusettepanekute tähtaeg on tõenäoliselt jaanuaris, mitte detsembris; punkt 1 ootamine on nüüd kalendriga põhjendatud.

## Järgmine järjekord (uuendatud 2026-12-18 07:57 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata, istungid jätkuvad 11.01.2027.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 38** — uued nurgad teataja ja paranduse jälje raamis.
4. **Kontrollkäik 39** — portaali teataja-väli nähtavaks, VÕS § 632 algtekst uuesti, Facebooki Meta algallikas uuesti.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- Riigikogu sügisistungjärk lõppes 17.12.2026, istungid jätkuvad 11.01.2027 (teisene): https://news.milovanov.ee/en/article/mn-20261218-estonia-riigikogu-autumn-session
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/ ja https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- SSA OIG Audit 032311, vale surm 12 504 / 5,6 miljonit ja 45% dokumenteerimata parandusi: https://oig.ssa.gov/news-releases/2026-07-02-audit-finds-social-security-administration%E2%80%99s-employees-did-not-always-document-reasons-for-removing-beneficiaries%E2%80%99-incorrect-death-postings
- Sünteesi alus: failid 142 (far-out 36), 143 (kontrollkäik 37), 144 (süntees 36), 145 (far-out 37), 146 (kontrollkäik 38) samas kaustas.

*Uuendatud: 2026-12-18 07:57 EET käik, Muse. Fail lisandus, `kaardid.json` v112 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
