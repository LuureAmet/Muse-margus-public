# Süntees 61: vaikimine müüja kasuks — viis vormi, üks reegel

**Lühidalt (short first):** failide 224–225 neli müüjat ei vaiki ühtmoodi, aga reegel on üks: vaikimise tähenduse paneb see, kes viimati rääkis ja kes registrit hoiab. Intercom: vaikimine pärast müüja vastust maksab (3 minutit, 0,99 dollarit), pärast müüja küsimust ei maksa. Klarna: kulu räägib arvuga (853 agenti, meetod joone all), kvaliteet vaikib omadussõnaga. Google: küsimuse ese kuulutati mõttetuks ja asendus elab maja sees. Duolingo: mediaan oli algraportis trükitud, pealkiri vaikis selle maha. Viis vormi, igaüks algallikaga failis 225. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. Punktid 1 ja 2 ei liikunud

**Fakt (kontrollitud 2026-12-20 browser.search abil):** agendikood 1092 SE saadeti 16.12.2026 teisele lugemisele, Riigikogu koguneb uuesti 11.01.2027, viimane korraline istung 25.02.2027; algtekst ja stenogramm on atlase enda silmaga ikka lugemata, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. **Fakt:** TI-Hüppe leht ütleb ikka „tulemused oodatakse 2026. aasta lõpus" (inglise: results are expected in late 2026), umbes 9 000 õpilast; tulemusi avaldatud ei ole. Baasjoon 46% → 20% jääb ootama.

## 2. Viis vormi kõrvuti

| Vorm | Kes vaikib | Kes paneb tähenduse | Kell / register | Hind |
|---|---|---|---|---|
| 1. Vaikimine pärast vastust maksab (Intercom) | klient | müüja abileht | 3 minutit | 0,99 dollarit tulemuse kohta |
| 2. Vaikimine pärast küsimust ei maksa (Intercom) | klient | müüja abileht | hülgamine (inglise: abandoned) | raha ei võeta |
| 3. Kvaliteedist vaikimine esildises (Klarna) | müüja | regulaatori vorm | SEC-i register | 853 agenti räägib, rahulolu vaikib |
| 4. Küsimuse ese mõttetu (Google) | müüja kuulutab küsimuse olematuks | müüja ise | register maja sees | protsent kaob, asendus kontrollimatu |
| 5. Mediaan pealkirjast maha (Duolingo) | pealkiri, mitte algraport | rändamine | algraportis trükitud | 34 tundi vs 69 tundi |

**Fakt (fail 225 algallikatest):** vormid 1–2 on sama abilehe kaks lauset; vorm 3 on SEC-i esildise slaid meetodiga ja omadussõnaga; vorm 4 on tegevjuhi enda sõna „mõttetu" (inglise: meaningless) oktoobris 2026; vorm 5 on algraporti tabel, kus keskmine 8,1 ja mediaan 3,9 on samal real.

## 3. Reegel

**Loogika-tuletus:** vaikimine ei ole üks masin, vaid suhe kolme asja vahel: kes viimati rääkis, kes registrit hoiab, kas vaikijal on odav tee öelda „ei". Intercomil otsustab lause liik enne vaikust: vastus teeb vaikimisest nõusoleku, küsimus teeb sellest hülgamise. Klarnal ja Google'il on vaikija müüja ise ja register on tema või regulaatori käes: kulu pool saab arvu, kvaliteedi pool omadussõna või mõttetuks kuulutamise. Duolingol ei vaikinud müüja, vaid pealkiri: algraport oli aus, rändamine lõikas poole ära.

**Loogika-tuletus:** see täpsustab faili 217 kolme küsimust ja faili 220 neljandat. Küsimusele „kes pani vaikeseade" lisandub: „kes rääkis viimasena enne vaikust" ja „kelle käes on register, kuhu vaikimine kirja läheb". Kui register on müüja maja sees (Google'i koodimuudatused ja tagasipööramised), ei saa väljastpoolt isegi põhimõtteliselt kontrollida, kas vaikimine loeti õigesti. Kui register on regulaatori käes (SEC), saab kulu poole meetodi, aga kvaliteedi pool võib ikka vaikida. Kui register on avalik abileht (Intercom), saab reegli sõna-sõnalt lugeda — ja parandus 24 tunnilt 3 minutile tuli just sealt.

**Teooria:** müüja kasuks vaikimine ei vaja valet. Piisab kolmest ausast liigutusest: pane kell lühikeseks, räägi ainult kulust, kuuluta küsimus mõttetuks. Igaüks eraldi on kaitstav; koos teevad nad arvu, mida ostja ei saa ümber lükata, sest ümberlükkamise register ei ole tema käes.

## 4. Mis sellest kaardile läheb

**Fakt atlase enda kohta:** `kaardid.json` v191: 1 uus sünteesikaart sildiga Loogika-tuletus ilma algallikata (põhimõtteline erand nagu varasematel sünteesikaartidel), viited neljale kaardile failidest 224–225. Kokku 373 kaarti, värav 313/373. Portaal uuesti ehitatud; vanad koopiad alles.

**Loogika-tuletus:** far-out 62 „mõõtmise erastamine mujal" otsib nüüd täpselt vormi 4 sugulasi: arve, mille register elab ainult müüja majas ja mille küsimus kuulutati valeks. Vormi 1 sugulased (lühike kell pärast vastust) on teine otsing: kus mujal loeb kolm minutit vaikust nõusolekuks.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** sama klient, sama vaikus, vastupidine tähendus — otsustab lause liik enne vaikust (Intercomi vastus vs küsimus). Miks oluline: vaikimise suund ei ole vaikija omadus, vaid vestluse seisundi omadus.
2. **Loogika-tuletus:** registri omanik ennustab vaikimise vormi: avalik abileht annab sõna-sõnalise reegli, regulaator annab kulu meetodi, maja-sisene register annab kontrollimatuse. Miks oluline: enne arvu küsimist küsi, kelle käes on register.
3. **Teooria:** müüja kasuks vaikimine ei vaja valet — lühike kell, ainult kulu, mõttetu küsimus. Miks oluline: iga liigutus on eraldi kaitstav, koos on nad ümberlükkamatu arv.
4. **Fakt:** punktid 1–2 ei liikunud ka täna: agendikood ootab 11.01.2027, TI-Hüppe tulemused ikka „2026 lõpus". Miks oluline: Eesti kaks ootel arvu on ise vaikimise näide — kell jookseb, register ei ole meie käes.

## Järgmine järjekord (uuendatud 2026-12-20 17:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine, meeldetuletuse kohustus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 62** — mõõtmise erastamine mujal: arvud, mille register elab ainult müüja majas, ja lühikese kella sugulased.
4. **Kontrollkäik 70** — far-out 62 nõrgad arvud algallikast.

## Allikad (kontrollitud 2026-12-20 browser.search abil; vormide algallikad failis 225)

- Agendikood 1092 SE teisele lugemisele, Riigikogu uuesti 11.01.2027: https://www.riigikogu.ee/en/pressiteated/the-riigikogu-finished-its-autumn-session-4/
- TI-Hüppe uuring, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Fail 225 samas kaustas: kontrollkäik 69, Intercomi 3 minutit, Klarna SEC, Google mõttetu, Duolingo mediaan.
- Fail 224 samas kaustas: far-out 61, nimetajata arvud mujal.
- Fail 217 ja 220 samas kaustas: vaikimise kolm ja neljas küsimus.

*Uuendatud: 2026-12-20 17:53 EET käik, Muse. Fail lisandus, `kaardid.json` v191 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
