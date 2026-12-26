# Pakk 8 — Marguse nurk: katsed X Labile, päriselt käivitatud
2026-12-14 02:15 EET run. Sildid: Fact / Likely / Theory / Logic-deduction.
See pakk ei kirjelda katseid — see tegi need ära. Kood: `hidden_files/lisp-uuring/katsed-pakk8/katsed.hy` (150 rida), väljund samas kaustas `tulemus.txt`. Keskkond: Hy 1.3.1 eraldi venv-is, Python 3.12. Ühtegi Lisp'i polnud masinas enne olemas; Hy paigaldus võttis alla minuti.

## 0. Tuum enne detaile
- **Fact:** Kuus katset ühe tuuma peal töötavad: väidete keel, consent-tsoonid, datom-pood, makro-audit, agentide ruumi sõnum, regilaulu muster. Kokku 150 rida koos kommentaaridega, kõik testid läbisid.
- **Logic-deduction:** Marguse kolm reeglit — sildid täpselt, vastuolu näita ära, checker ei ole tegija — on masinloetavad reeglid, mitte ainult stiil. S-expression vormis saab neid kontrollida enne, kui midagi juhtub. See on paki 4 LOOM idee väike, töötav versioon meie enda andmetega.
- **Fact (hõõrdumine, ausalt):** Kolm lõksu, millest kaks vaikisid. Hy keyword ei ole Clojure keyword; tüübiviga ei karjunud, vaid kontroll lihtsalt ei leidnud midagi. Vaikne ebaõnnestumine on agentide maailmas kõige ohtlikum liik.

## 1. Katse: väidete keel (vaiksemalt, käivitatud)
Väide on andmed: `(claim :id 1 :label :fact :about :genera-license :stance :free-noncommercial :text "..." :source "theregister.com 2026-12-06")`. Kontrollija leidis ise kaks asja meie enda pakkidest võetud näidetest:
- **Fact (väljund):** `VASTUOLU :genera-license: claim 1 (:fact/:free-noncommercial) vs claim 2 (:theory/:open-source)` — sama vastuolu, mille pakk 2 käsitsi leidis.
- **Fact (väljund):** `VIGA claim 3: Fact ilma allikata` — Symbolicsi sajakordne väide Fact sildiga ja tühja allikaga lükati tagasi. Reegel "teooriat ei upita faktiks" on nüüd kood, mitte lubadus.
- **Fact:** Väited lähevad otse JSON-i (640 märki nelja väite kohta), seega vorm ei lukusta meid Hy sisse.
- **Theory (julgemalt):** Kui iga pakk kirjutaks oma väited sellesse vormi, saaks järgmine run vastuolud automaatselt, mitte mälu pealt. See on "küsimus vastatud, uuring avatud" masina kujul.

## 2. Katse: consent-tsoonid kui andmed (vaiksemalt, käivitatud)
RC playgroundi `consent-policy.md` (2026-12-14 01:38) tõlgiti andmeteks: kolm hulka tegevusi. Tulemused: read/draft → green, install-package → yellow, delete/send-to-person → red, tundmatu tegevus `teleport` → red (vaikimisi ei luba).
- **Fact (väljund):** MCP reeglid töötavad samas vormis: readOnly+allowlist → green; destructive → red; readOnly ilma allowlistita → red. Annotatsioon on serveri väide, mitte tõend — policy router otsustab.
- **Logic-deduction:** Policy andmetena tähendab: uus reegel on uus rida, mitte uus if koodis. Margus saab policy't lugeda ja muuta ilma programmeerimata; agent ei saa seda vaikselt mööda hiilida, sest kontrollija loeb sama tabelit.

## 3. Katse: datom-pood (vaiksemalt, käivitatud)
Datomic idee mini (pakk 3): datom = [entiteet atribuut väärtus aeg], midagi ei kustutata. Genera litsentsi ajalugu kolmel ajahetkel:
- **Fact (väljund):** t=1 unknown, t=2 claimed-open-source (label theory), t=3 free-noncommercial-not-open (label fact). Küsimus "mida me uskusime ajahetkel T" saab vastuse ilma vanu faile üle kirjutamata.
- **Logic-deduction:** See on Marguse failireegel ("lisa, ära kustuta; vana koopia nähtavale") andmebaasi kujul. Paki 7 Urbiti logi ja Genera elavus kohtuvad siin väikeses mastaabis: olek on logi, mitte ülekirjutus.

## 4. Katse: makro ja kood kui andmed (julgemalt, faktidega)
- **Fact (väljund):** `audited` makro lisab iga tegevuse audit-logisse automaatselt; kirjutaja ei pea logirida meeles pidama. Logi: `[['muse', 'write-pack-8', '2026-12-14'], ...]`.
- **Fact (väljund):** Vorm `(+ 1 2 3)` on andmed: seda saab lugeda, muuta (arvud ×10 → `[+ 10 20 30]`) ja alles siis käivitada (eval = 6).
- **Theory (julgemalt):** Agentide ruumis on see võtmevõime: agendi plaan on vorm, mida checker loeb ja muudab enne käivitamist — mitte tekst, mida keegi pärast loeb. Provenance ei ole raport, see on vormi osa (pakk 4 LOOM).

## 5. Katse: agentide ruumi sõnum (vaiksemalt, käivitatud)
Sõnumivorm väljadega from/to/zone/task/budget-min/checker. Kontrollija:
- **Fact (väljund):** Hea sõnum: vead puuduvad. Halb sõnum: `checker ei tohi olla tegija ise` ja `punane tegevus rohelises tsoonis` — mõlemad consent-policy pidurid, nüüd koodis.
- **Fact (vaikne lõks, leitud katse käigus):** Esimeses versioonis teine viga ei ilmunud. Põhjus: Hy `Keyword('delete')` ei võrdu ei stringiga `"delete"` ega `":delete"` ega sümboliga `'delete`. Kontroll vaikis, ei karjunud. Parandatud `hy.models.Keyword` konstruktoriga; pärast parandust mõlemad vead ilmuvad.
- **Logic-deduction:** See on kõige olulisem õppetund pakist: agentkeele kontrollija peab olema testitud halbade näidetega, muidu annab ta vaikse vale turvatunde. Iga reegel vajab näidet, mis peab läbi kukkuma.

## 6. Katse: regilaulu muster + hõõrdumise aus nimekiri
- **Fact (väljund):** Regilaulu kordus variatsiooniga on andmed + väike generaator; neli rida tulid välja õiges vormis. Paki 5 Eesti nurk on nüüd koodis, kuigi sisu on veel mänguline.
- **Fact (hõõrdumine 1):** Hy keyword on ainult keyword-argumendi süntaks, mitte väärtus nagu Clojure'is. `(print :foo)` on süntaksiviga. Murde erinevus, mis Clojure taustaga inimest (ja LLM-i) eksitab.
- **Fact (hõõrdumine 2):** Hy f-string ei luba escape'itud jutumärke sulgude sees; viga oli arusaadav, aga tuli alles käivitamisel.
- **Fact (hõõrdumine 3):** `hy katsed.hy` failina käivitamine kukub selles keskkonnas (`ValueError: too many values to unpack`), aga `hy -c` ja import Pythonist töötavad. Põhjus tõestamata; märgitud avatud küsimusena, mitte silutud.
- **Likely:** Need kolm on täpselt paki 6 curse väikeses mastaabis: keel on võimas, aga uks sisse on kitsas ja mõni viga vaikib.

## Marguse nurk: mida ehitada, mida mitte
- **Logic-deduction:** Ehitada tasub vorm ja kontrollija, mitte uut keelt. Väited + tsoonid + sõnumid ühes S-expression vormis, JSON väljundiga, halbade näidetega testitud. Hy on hea katseplatvorm, sest Python on all; tootmisvalik (Hy vs Python+EDN vs Babashka/Clojure) on eraldi otsus, mida see katse ei tee.
- **Theory (julgemalt):** Järgmine samm ei ole rohkem süntaksit, vaid rohkem reegleid Marguse enda reeglistikust: "allikas nõrk = märgi nõrgaks", "vaikus ei ole nõusolek", "uus konto = punane". Iga reegel koos halva näitega, mis peab läbi kukkuma.
- **Fact (seos):** Pakid 1-7 kogusid; pakk 8 näitas, et kogutud ideed kannavad koodi. Süntees (pakk 9) saab nüüd eristada: tõestatud (katsetatud), likely (allikatega), theory (julgemalt).

## Tõestamata / järgmisse pakki
- Miks `hy fail.hy` selles keskkonnas kukub; kas see on Hy 1.3.1 + Python 3.12 kooslus või meie venv.
- Väidete vorm päris pakkide peal: kas 7 paki väited mahuvad vormi ilma sundimiseta.
- Tootmisvalik: Hy vs Babashka vs Python+EDN — mõõta käivituskiirust, vea sõnumeid, LLM-i sulgude täpsust (pakk 4 vastutõend).
- Järgmine pakk järjekorrast: süntees pärast pakki 8.
