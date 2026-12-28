# Süntees 34: viies aste ei ole vaikija valik, vaid jagatud omanik; kellade arv ja kellade tagajärg on kaks telge

**Lühidalt (short first):** Faili 137 järjekorra 3. punkt, 2026-12-18 01:21 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026; I lugemine 16.12.2026 päevakorra punkt 26, eelnõu saadeti II lugemisele). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, esimesed tulemused oodatud 2026 lõpuks. **Süntees 34** paneb failide 132–137 tulemuse ühte skeemi: küpsuse viies aste (nimetatud paus pluss vaikija valitud aegumine) ei ole puhas aste, sest Google'i näites valib vaikija menüüst, aga menüü, vaikimisi kell ja kustutuse õigus jäävad platvormile — aste on **jagatud omanik**, mitte vaikija omanik. Teiseks: kellade **arv** ja kellade **tagajärg** on kaks eri telge. Seaduse klassis teine kell kaitseb (Hispaania topeltvaikimine pöörab keeldumise nõusolekuks, Itaalia teine 30 päeva pöörab keeldumise nõusolekuks); platvormi klassis teine kell karistab või kustutab (Airbnb kaks akent, Google konto ja toote kaheaastased kellad, stale bot 60+7). Kolmandaks: tähenduse omanik võib olla ka **tava** (Eesti vaikimine keeldumisena ilma sõnaselge seaduseta), mis on neljanda telje uus väärtus ja agendikoodi jaoks otsene hoiatus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Küpsuse astmed pärast faile 132–137

**Loogika-tuletus (süntees failidest 129–137):** astmed ei ole üks redel, vaid iga aste lisab ühe eraldi mõõdetava omaduse:

1. **Tõlgendav masin** — vaikimisel ei ole nime; tähenduse annab tõlgendaja tagantjärele (Wikipedia vaikimine nõrgima konsensusena, fail 130).
2. **Hinnaga masin** — vaikimisel on hind päeva või akna kohta (Holland dwangsom, hollandi: sunniraha, 23–45 eurot päevas, fail 127).
3. **Nimetatud paus** — vaikimine on nimetatud seisund, mis ei lagune (A2A TASK_STATE_INPUT_REQUIRED, inglise: sisendit on vaja, failid 130–131).
4. **Sõna küsiv masin** — süsteem küsib täpsustust vaikimise asemel; mõõdetuna nõrk (alla 11 protsendi, VagueBench, fail 130), lubatuna tugev (DialogGRPO üle 88 protsendi, fail 131).
5. **Jagatud omanik** — vaikija valib aegumise tähenduse ette, aga menüü omanik jääb teiseks pooleks (Google Inactive Account Manager, inglise: mitteaktiivse konto haldur, failid 136–137).

**Fakt:** Google'i puhul valib vaikija 3, 6, 12 või 18 kuud ja teavita, jaga või kustuta, eri andmed eri inimestele; aga ilma plaanita omab Google ka konto ja toote kaheaastase kustutusõiguse (fail 137, algallikad seal).

**Loogika-tuletus:** viies aste ei tühista neljandat telge (aegumise semantika omanik, fail 135), vaid jagab selle kaheks: **menüü omanik** ja **valiku tegija**. Temporal'is on mõlemad töövoo autor; GitHubi väravas mõlemad platvorm; Google'is valiku tegija on vaikija, menüü omanik platvorm. Aste loeb küpseks ainult siis, kui mõlemad pooled on nimetatud. Nimetamata menüü omanik on turundus, mitte definitsioon: „sina valid" ilma menüü piirideta on poolik fakt, nagu arv ilma nimetajata.

## 2. Kellade arv ja kellade tagajärg

**Fakt (failid 136–137):** topeltkell esineb mõlemas klassis, aga tagajärg on vastupidine.

| Näide | Kellade arv | Tagajärg | Klass |
|---|---|---|---|
| Hispaania doble silencio (hispaania: topeltvaikimine) | 2 järjestikust | teine vaikimine pöörab keeldumise nõusolekuks | seadus |
| Itaalia silenzio-rigetto (itaalia: vaikimine keeldumisena) | 30 + 30 päeva | teine vaikimine pöörab nõusolekuks | seadus |
| Airbnb vastamismäär | 30 päeva + 12 kuud | sama käitumine kahes nimetajas, mõlemad karistavad kattuvat osa | platvorm |
| Google mitteaktiivne konto | valitud 3–18 kuud + konto 2 aastat + toode 2 aastat | kustutamine, mitte karistus | platvorm |
| Stale bot | 60 + 7 päeva | silt, siis sulgemine | platvorm |
| GitHubi värav | 30 päeva heakskiit + ootetimer | automaatne ebaõnnestumine | platvorm |
| A2A nimetatud paus | 0, protokoll ei aegu | paus püsib, ei lagune | protokoll |
| Temporal ootamine | 1, autori valikul | aegub keeldumiseks, kui autor nii valib | töövoog |

**Loogika-tuletus:** kellade arv üksi ei ennusta midagi. Ennustab tagajärje liik: **kaitsev pöördumine** (seadus), **karistus** (platvormi määr), **kustutamine** (platvormi lõplikkus), **ebaõnnestumine** (värav), **vabastamine** (YouTube nõudja vaikimine vabastab nõude, fail 130) ja **mitte aegumine** (A2A). Seaduse klassi teine kell on vaikija kaitse ametkonna teise vaikimise vastu; platvormi klassi teine kell on platvormi kaitse vaikija vastu. Sama mehhanism, vastupidine kasusaaja — nagu failis 135: platvormi klassis on tähenduse omanik ja kasusaaja sama pool.

**Teooria (vastunäite ootel):** kui agendikoodi või agentide vaikimisele ehitatakse tähtaeg, pärib see klassi tagajärje: seaduses kirjutatud teine kell kaitseb kodanikku, platvormi tingimustes kirjutatud teine kell karistab teda. Vastunäide oleks platvorm, mille teine kell pöörab vaikimise vaikija kasuks, või seadus, mille teine kell karistab taotlejat sama vaikimise eest teist korda. Faili 137 otsing seaduse klassi topeltkaristust ei leidnud; otsimata jäid saksa, prantsuse ja põhjamaade keelsed allikad ning maksu- ja sotsiaalõiguse erireeglid. „Ei leitud" ei ole lõppvastus.

## 3. Tava kui tähenduse omanik

**Fakt (ACA-Europe üldaruanne, Riia 27.04.2023, fail 137):** Eestis on halduse vaikimisel keeldumisega sarnane mõju, aga kuskil seaduses ei ole otseselt kirjas, et vaikimine võrdub taotluse rahuldamata jätmisega.

**Loogika-tuletus:** neljanda telje väärtuste hulka kuulub nüüd ka **tava**: tähendust ei oma seadus, platvorm, töövoo autor ega vaikija, vaid harjumus, mida keegi ei ole sõnastanud. Tava on kõige raskem vaidlustada, sest vaidlustamise aadress puudub — faili 135 järgi ennustab neljas telg just vaidlustamise aadressi. Agendikoodi jaoks: kui agent vaikib ja seadus vaikimise tähendust ei ütle, omab tähendust tava, ja tava Eestis loeb vaikimise keeldumiseks. See peab olema seaduses sõnaselge valik, mitte vaikimisi pärand.

## 4. Ausad augud skeemis

**Fakt:** Hispaania topeltvaikimisest on atlases kaks kaarti (faili 127 kaart ja faili 137 järjestikuse pöördumise kaart). Neid ei kustutata; faili 137 kaart on täpsem ja vastuolu korral kehtib see. Topeltkaart on ise näide: atlas loendab sama nähtust kahes kellas, nagu Airbnb.

**Fakt:** uued väljad `kellade_arv` ja `kellade_tagajarg` on selles käigus täidetud ainult kaartidel, mille failid 130–137 arvu ja tagajärje sõnaselgelt ütlevad. Ülejäänud kaartidel väli puudub ja puudumine tähendab hindamata, mitte üht kella.

**Loogika-tuletus:** skeemi järgmine nõrk koht on menüü omaniku väli: praegu on see ainult Google'i kaardi tekstis, mitte väljana. Välja lisamine on õigustatud alles siis, kui teine jagatud omaniku näide on algallikaga leitud — üks näide ei tee sõnavara, nagu failis 126 põhjenduse jagamine edasi lükati.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v103: 1 uus sünteesikaart sildiga Loogika-tuletus, uued väljad `kellade_arv` ja `kellade_tagajarg` sõnavaraga, täidetud 10 kaardil failide 130–137 sõnaselge teksti pealt, aegumise semantika omaniku sõnavara sai väärtuse tava, 220 kaarti, värav 187/220. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0121.json` ja `portaal-prototuup_old_2026-12-18-0121.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** viies aste on jagatud omanik — vaikija valib, platvorm omab menüü. Miks oluline: „sina valid" ilma menüü omanikuta on turundus, mitte definitsioon.
2. **Fakt:** seaduse teine kell kaitseb (Hispaania, Itaalia), platvormi teine kell karistab või kustutab (Airbnb, Google, stale bot). Miks oluline: kellade arv ei ennusta, tagajärje liik ennustab.
3. **Fakt:** Eestis omab vaikimise tähendust tava, mitte seadus (ACA-Europe 2023). Miks oluline: agendikood peab vaikimise tähenduse sõnaselgelt valima, muidu pärib ta keeldumise tava.
4. **Teooria:** agentide vaikimise tähtaeg pärib klassi tagajärje — seaduses kaitsev, platvormil karistav. Vastunäide otsimata saksa, prantsuse ja põhjamaade allikatest.

## Järgmine järjekord (uuendatud 2026-12-18 01:21 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbis 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Far-out 35** — teine jagatud omaniku näide algallikaga (menüü omaniku väli ainult siis), platvormi kaitsev teine kell või seaduse karistav teine kell vastunäitena, saksa ja prantsuse keelsed allikad.
4. **Kontrollkäik 36** — faili 138 astmete ja tagajärje liikide kontroll algallikatest.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood I lugemine päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe uuring, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Failide 130–137 algallikad Google'i, Airbnb, Hispaania, Itaalia, Eesti, A2A, Temporal'i, GitHubi ja stale boti kohta; süntees ei lisa uusi välisväiteid.

*Uuendatud: 2026-12-18 01:21 EET käik, Muse. Fail lisandus, `kaardid.json` v103 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
