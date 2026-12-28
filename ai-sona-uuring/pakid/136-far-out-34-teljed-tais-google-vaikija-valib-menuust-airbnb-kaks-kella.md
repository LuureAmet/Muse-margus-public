# Far-out 34: teljed vanadel kaartidel täis — Google'i vaikija valib tähenduse platvormi menüüst, Airbnb vaikimine loeb kahes kellas

**Lühidalt (short first):** Faili 135 järjekorra 3. punkt, 2026-12-17 23:53 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 17.12.2026; I lugemine 16.12.2026 päevakorra punkt 26, eelnõu saadeti II lugemisele). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, tulemused oodatud 2026 lõpuks. **Far-out 34** täidab neli telge vanadel vaikimiskaartidel enne uusi nurki, nagu süntees 33 nõudis, ja testib kahte kandidaati. Tulemus: sünteesi 33 vastunäide leiti poolikuna — Google Inactive Account Manager (mitteaktiivse konto haldur) laseb vaikijal endal valida aegumise tähenduse (3/6/12/18 kuud, teavita/jaga/kustuta, kuni 10 inimest), aga valikute menüü, piirid ja eraldi kaheaastane kustutusreegel kuuluvad platvormile. Airbnb vaikimine loeb korraga kahes kellas: 30 päeva vastamismäär ja 12 kuu Superhosti 90 protsenti; keeldumine on vastus mõlemas.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Teljed täis: ostja ja maksja seaduse klassi kaartidele

**Fakt (atlas ise):** enne käiku oli `vaikimise_ostja` 11 kaardil ja `aegumise_semantika_omanik` 16 kaardil 215-st; seaduse klassi kaheksal kaardil ostja puudus, maksja puudus kõigil vaikimiskaartidel. Selle käiguga sai ostja juurde väärtuse **otsus** (Hispaania kodakondsus, Itaalia silenzio-rigetto ehk vaikimine keeldumisena, Bulgaaria PIN-keeldumine: riik ostab otsuse asemel vaikimise, taotleja maksab aasta või kuude ootamisega), Brasiilia/Portugali ja Hispaania topeltvaikimise ostja on nõusolek, Saksamaa eelnõu ja agendikoodi kooskõlastuse ostja on heakskiit, Appeals Centre'i ostja on sisend (platvorm ei esitanud sisu, umbes 10 000 menetluslikku otsust kasutaja kasuks). `hinna_maksja` täideti vaba tekstina ainult seal, kus kaart ise maksja ütleb: taotleja ootamisega, ametkond kaebusega, platvorm kaotusega, majutaja vastamismääraga, müüja nõusoleku fiktsiooniga.

**Loogika-tuletus:** ostja sõnavara vajas otsust, sest seaduse klassi vaikimine ei osta vastust ega nõusolekut, vaid vabastab ametkonna otsustamisest. See on ostja telje esimene parandus vanade kaartide pealt: platvorm ostab vastust, riik ostab otsuse puudumist. Nelja telje täielik rida (alguse omanik, maksja, ostja, aegumise omanik) kasvas kahelt kaardilt kuueteistkümnele; mudelikaartidel (AbstentionBench, VagueBench) kella ikka ei ole ja väljad jäävad ausalt tühjaks.

## 2. Google: vastunäide poolik — vaikija valib, platvorm omab menüüd

**Fakt (Google'i enda kirjeldus):** Inactive Account Manager laseb kasutajal valida kolm asja: millal konto loetakse mitteaktiivseks (3, 6, 12 või 18 kuud vaikimist), keda teavitatakse (kuni 10 inimest, kellele võib anda valitud andmete allalaadimise kolmeks kuuks) ja kas konto kustutatakse. Google hoiatab kuu aega enne tähtaega telefoni ja e-postiga; sisselogimine peatab plaani. Ilma plaanita võib Google kustutada vähemalt kaks aastat mitteaktiivse konto oma reegli järgi.

**Loogika-tuletus:** süntees 33 otsis platvormimasinat, kus vaikija saab aegumise tähenduse ise valida; Google on see masin, aga valik on menüü, mitte vabadus. Aegumise semantika omanik jaguneb kaheks: tähenduse valib vaikija ise, valikute hulga ja piirid (mitte alla kolme kuu, mitte üle kümne inimese, mitte eri aeg eri inimesele) omab platvorm. Uus sõnavara väärtus **vaikija ise** on seega aus ainult koos märkusega platvormi menüüst. Agendikoodi jaoks on see täpne mall: inimene valib agendi vaikimise tähenduse ette, seadus annab menüü, platvorm ei muuda tähendust ühepoolselt. **Teooria:** nimetatud paus pluss vaikija valitud aegumine on küpse masina viies aste sünteesi 32 järjestuses.

## 3. Airbnb: sama vaikimine, kaks kella, kaks nimetajat

**Fakt (Airbnb abi algallikast):** vastamismäär on uute päringute ja taotluste osa, millele vastati 24 tunni jooksul viimase 30 päeva jooksul; vastuseks loeb vastuvõtmine, eelheakskiit, keeldumine, sõnum ja eripakkumine; taotluse aeguda laskmine loeb mittevastamiseks. Superhosti (ülmajutaja) määr arvutatakse teisiti: esimene vastus igale uuele lõimele viimase 12 kuu jooksul, hinnatakse kord kvartalis, lävi 90 protsenti.

**Loogika-tuletus:** faili 133 küsimus vastamismäära kohta sai vastuse ja üllatuse: üks vaikimine karistatakse kahes nimetajas korraga, 30 päeva aknas kiiresti ja 12 kuu aknas kaua. Keeldumine on ainus odav väljapääs mõlemast. See on kella omaniku telje laiendus: platvorm ei oma ainult kella algust ja aegumise tähendust, vaid ka seda, mitmes kellas sama vaikimine loeb. Kontrollkäik 35 peab otsima, kas seaduse klassis on samuti topeltkell (Hispaania topeltvaikimine on tähenduse pöördumine, mitte topeltloendamine).

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v101: 2 uut kaarti algallikaga (Google mitteaktiivse konto haldur, Airbnb kaks kella), ostja sõnavara sai väärtuse otsus, aegumise omaniku sõnavara sai väärtuse vaikija ise, ostja täidetud 21 kaardil, maksja 16 vaikimiskaardil, täielik nelja telje rida 16 kaardil, 217 kaarti, värav 185/217. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2353.json` ja `portaal-prototuup_old_2026-12-17-2353.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Google laseb vaikijal valida aegumise tähenduse (3/6/12/18 kuud, teavita/jaga/kustuta), aga menüü ja piirid on platvormi omad. Miks oluline: sünteesi 33 vastunäide on poolik ja annab agendikoodile malli — inimene valib ette, seadus annab menüü.
2. **Loogika-tuletus:** riik ostab vaikimisega otsuse puudumist, platvorm vastust; ostja sõnavara vajas uut väärtust otsus. Miks oluline: ostja telg parandati vanade kaartide pealt, mitte uue nurga pealt.
3. **Fakt:** Airbnb sama vaikimine loeb kahes kellas (30 päeva määr ja 12 kuu Superhosti 90 protsenti), keeldumine päästab mõlemast. Miks oluline: platvorm omab ka kellade arvu, mitte ainult algust ja tähendust.
4. **Fakt:** täielik nelja telje rida kasvas 2 kaardilt 16-le; mudelikaartidel kella ei ole. Miks oluline: muster sai nimetaja, nagu süntees 33 nõudis.

## Järgmine järjekord (uuendatud 2026-12-17 23:53 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbis 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 35** — far-out 34 nõrgad kohad: Google'i menüü piirid algallikast (eri aeg eri inimesele, kaheaastane reegel), Airbnb topeltkella piir, seaduse klassi topeltloendamine.
4. **Süntees 34** — küpsuse viies aste (nimetatud paus pluss vaikija valitud aegumine) ja kellade arv teljena.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Google Inactive Account Manager, Google'i enda kirjeldus: https://security.googleblog.com/2021/10/google-protects-your-accounts-even-when.html
- Airbnb vastamismäär ja Superhosti määr, abi algallikas: https://www.airbnb.ie/help/article/430
- Airbnb 24 tunni reegel: https://www.airbnb.ae/help/article/2414
- Vanade kaartide algallikad failides 119–135.

*Uuendatud: 2026-12-17 23:53 EET käik, Muse. Fail lisandus, `kaardid.json` v101 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
