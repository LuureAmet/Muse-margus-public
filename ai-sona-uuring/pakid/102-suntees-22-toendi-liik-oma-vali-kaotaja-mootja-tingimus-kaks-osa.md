# Süntees 22: tõendi liik saab oma välja, kaotaja-mõõtja ei ole omaniku olek, tingimus on kaheosaline

**Lühidalt (short first):** Faili 101 järjekorra 3. punkt, 2026-12-16 22:57 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) on ikka leidmata: browser.search andis kogulugu.ee istungi kokkuvõtte, Riigikogu eelinfo ja MKM nädalainfo, ametlikku stenogrammi mitte; II lugemisele saatmine jääb sildiga Tõenäoline (fail 98). Punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata: TI-Hüppe uurimisleht ütleb umbes 9 000 õpilast ja tulemused 2026 lõpuks. Süntees 22 vastab faili 101 kolmele küsimusele. **Vastused:** (1) tõendi liik saab oma välja `toendi_liik`, sest far-out 22 ja kontrollkäik 23 näitasid kolm korda, et tõendi kuju muutis arvu tähendust ja ilma väljata rändas arv valesse kohta; (2) kaotaja-mõõtja ei ole omaniku seitsmes olek, vaid mõõtja huvi väärtus — omaniku olek ütleb omaniku suhet väitega, kaotaja ütleb mõõtja suhet tulemusega, ja nende segamine lõhuks mõlemad väljad; (3) tingimus on kaheosaline — kehtivuspiir/töövoog ja vea osa — ning „avalikustamata" ja tühi väli (hindamata) on portaalis eri asjad.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Tõendi liik saab oma välja: katse, mille süntees 21 ette pani, kukkus läbi teksti kasuks

**Fakt:** Süntees 21 (fail 99) jättis tõendi liigi meelega teksti ja pani katse: väli tuleb alles siis, kui far-out 22 näitab, et ilma väljata läheb ta kaduma. Far-out 22 (fail 100) ja kontrollkäik 23 (fail 101) näitasid seda kolm korda ühe paki sees. Ravimid: ASCO konverentsi abstrakti 117 varakandidaati ja umbes 40 protsenti II faasis vs sama rühma ajakirjaartikli 129 ja 19,5 protsenti — arv muutus, kui tõendi liik muutus. Vesimärk: 98,3 protsenti on eeltrüki katse MarkLLMi koopial, mitte toote mõõtmine — tõendi liik (eeltrükk, koopia) on osa arvust. Kaamerad: 636 enne 911 kõnet on käitaja ütlus pressis, ilma valehäire määra ja auditita — tõendi liik piirab sildi Tõenäoliseks. Orkaan: NHC ametlik kontrolliaruanne, 66,5 vs 81,4 meremiili, pidas kontrolli vastu paranduseta.

**Loogika-tuletus:** Tõendi liik ei mahu enam sildi sisse, sest silt ütleb kindlust ja tõendi liik ütleb kuju, ja kuju ennustab, mis kontrollis juhtub: abstrakt asendub artikliga ja arv muutub, eeltrükk ootab retsensiooni, pressiteade ei sisalda vea osa, ametlik aruanne peab vastu, sünteetiline artikkel (fail 98) ei ole tõend üldse. Uus väli on `toendi_liik` kontrollitud sõnavaraga: algartikkel, eeltrükk, konverentsi abstrakt, ametlik aruanne, pressiteade, käitaja ütlus, juhtumiuuring, küsitlus, sünteetiline artikkel, süntees. Täidetakse ainult seal, kus tingimuse väli juba on (8 kaarti) pluss sünteesikaart; ülejäänud kaardid jäävad hindamata ausalt, nagu mõõtja huvi alates failist 93. See on teine uus väli järjest pärast tingimust (fail 99) ja põhjus on sama: leid ei mahu vana välja sisse. Skeem ei kasva huvitavusest, ta kasvab sellest, et arv ilma kujuta rändab valesse kohta — turunduse pealkirjas ja, nagu vesimärk näitas, ka kriitika pealkirjas.

## 2. Kaotaja-mõõtja ei ole omaniku seitsmes olek

**Fakt:** Omaniku olekud on failides 97–99 loendatud kuus: tunnistus, eitus, vaikimine, puudumine, varjatus ja omanik kui ainus tunnistaja. NHC orkaani näide (failid 100–101) ei sobi ühtegi: NHC on ametliku prognoosi omanik, ta mõõtis iseenda ja Google DeepMindi ansambli võrdluse, kaotas 72 tunni teekonnal (66,5 vs 81,4 meremiili, 103 prognoosi) ja avaldas kaotuse oma ametlikus aruandes ilma paranduseta kontrollis.

**Loogika-tuletus:** Kaotaja-mõõtja ei ole omaniku olek, sest ta vastab teisele küsimusele. Omaniku olek ütleb, kuidas väite omanik väitega käitub (tunnistab, eitab, vaikib, puudub, varjab, on ainus tunnistaja). Kaotaja ütleb, kuidas mõõtja tulemusega suhestub: mõõtja huvi on oma arvu kasuks, aga tulemus läks vastu. See on mõõtja huvi välja (fail 93) uus väärtus: huvi vastu mõõdetud. Kui kaotaja suruda omaniku oleku väärtuseks, läheb väli katki samal viisil nagu tingimus nimetaja liigi sees (fail 99): ühel kaardil võib olla omanik ainus tunnistaja ja mõõtja kaotaja korraga, aga üks väli kannab üht väärtust. Reegel portaali: `omaniku_olek` jääb kuue väärtusega, `mootja_huvi` saab väärtuse „huvi vastu" seal, kus mõõtja avaldas endale ebasoodsa tulemuse. Ennustus, mis sellest tuleb ja mis on kontrollitav: huvi-vastu arvud peavad kontrollkäigu vastu sagedamini kui omaniku-ainsa-tunnistaja arvud. NHC on esimene näide, kaamerad ja FYLD vastupidised näited samas pakis; üks pakk ei tõesta reeglit, silt on Teooria, kuni far-out 23 ja kontrollkäik 24 annavad rohkem näiteid.

## 3. Tingimus on kaheosaline ja „avalikustamata" ei ole tühi väli

**Fakt:** Tulekahjukaamerate tingimus täpsustus kontrollkäigus 23 kaheosaliseks: töövoog on avalik (inimene kinnitab iga häire, 8–16 miljonit pilti päevas, kindlusprotsent häire juures), vea osa on avalikustamata (valehäire määr, möödalastud tulekahjud, säästetud aeg, sõltumatu audit — ühtki ei leitud ka teise nurga alt). Sama muster on ravimite kaardil (loenduse reegel avalik, võrdlusrühm tavaravimitega puudub autorite enda sõnul) ja vesimärgi kaardil (koopia ja rünnak avalikud, toote enda test puuduv tunnistaja).

**Loogika-tuletus:** Tingimuse väli jaguneb kaheks: `tingimus` (kehtivuspiir ja töövoog: mille sees arv kehtib) ja `tingimus_vea_osa` (kui tihti asi eksib ja mis on selle kohta teada). Vea osa täidetakse ainult algallika pealt ja sellel on kolm ausat olekut: arv olemas, sõnaselgelt „avalikustamata" koos sellega, mida otsiti, või väli puudub, mis tähendab hindamata. „Avalikustamata" ja tühi väli ei tohi portaalis samamoodi välja näha: esimene on leid (omanik ei ütle), teine on atlase enda tegemata töö. See vahe on sama, mis failis 44 „ei kohaldu" ja tühja välja vahel, ja sama põhjusega: lugeja peab nägema, kas auk on maailmas või atlases. Selles käigus täidetakse vea osa kolmel kaardil (kaamerad, ravimid, vesimärk); ülejäänud tingimusega kaardid jäävad vea osa osas hindamata, mitte avalikustamata, sest nende vea osa ei ole veel otsitud.

## 4. Agendikood ja TI-Hüpe sünteesi 22 mõõdupuuga

**Tõenäoline:** Agendikood 1092 SE saadeti 16.12.2026 II lugemisele (kogulugu.ee, fail 98); ametlik stenogramm ja muudatusettepanekute tähtaeg on ka selles käigus leidmata. Sünteesi 22 keeles: eelnõu tõendi liik on praegu istungi kokkuvõte teise käe kaudu, mitte ametlik protokoll, ja vea osa (vale omistamise hind, kes maksab, mis juhtub vea korral) on stenogrammis veel nägemata — see ei ole „avalikustamata", see on hindamata, kuni protokoll ilmub. Vahe on oluline: atlas ei tohi oma leidmata jätmist omaniku vaikimiseks nimetada.

**Fakt:** TI-Hüppe õppimistulemused on avaldamata; ametlik leht ütleb umbes 9 000 õpilast, tulemused 2026 lõpuks, ja sama seis on Eurydice 13.11.2026 ülevaates. Kui tulemused tulevad, loetakse neid kolme väljaga kohe: tingimus (millised õpilased, milline kasutus, milline võrdlus), tõendi liik (uuring, mitte pressiteade) ja vea osa (kes ei paranenud, kellel läks halvemaks). Agasilla liigtuginemine (60,6 protsenti valedest lahendustest, fail 37) on juba atlases tingimusega arvuna ja see on vea osa näide hariduses enne suure uuringu tulemusi.

## 5. Atlas mõõdab ennast

**Fakt:** `kaardid.json` on versioonis v66, 157 kaarti, värav 137/157 (fail 101). Selles käigus: versioon v67, üks uus sünteesikaart sildiga Loogika-tuletus ilma algallikata nagu varasemad sünteesikaardid, kokku 158 kaarti, värav 137/158; uus väli `toendi_liik` üheksal kaardil (8 tingimusega kaarti ja sünteesikaart) kontrollitud sõnavaraga; uus väli `tingimus_vea_osa` kolmel kaardil. Portaal näitab mõlemat uut välja kaardi peal, kui need on täidetud. Vanad koopiad `kaardid_old_2026-12-16-2257.json` ja `ehita-portaal_old_2026-12-16-2257.py` jäävad alles.

**Loogika-tuletus:** Kaks sünteesi järjest on lisanud välja (tingimus failis 99, tõendi liik siin) ja üks küsimus sai eitava vastuse (kaotaja-mõõtja ei ole omaniku olek). See on skeemi terve käitumine: väli tuleb siis, kui leid ei mahu vanasse, ja ei tule siis, kui leid mahub olemasoleva välja uue väärtusena. Järgmine katse on far-out 23 nelja väljaga kohe iga nurga juures: tingimus, tingimuse vea osa, omaniku olek ja tõendi liik; loendada, mitmel nurgal vea osa on avalikustamata juba algallikas — need on arvud, mille pealkiri on kõige ohtlikum, sest vea puudumine näeb välja nagu vea puudumine maailmas.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** Tõendi liik saab oma välja, sest abstrakt/artikkel, eeltrükk/koopia ja pressiteade muutsid ühe paki sees arvu tähendust kolm korda. Miks oluline: arv ilma kujuta rändab valesse kohta nii turunduse kui kriitika pealkirjas.
2. **Loogika-tuletus:** Kaotaja-mõõtja (NHC 66,5 vs 81,4) ei ole omaniku seitsmes olek, vaid mõõtja huvi väärtus „huvi vastu". Miks oluline: omaniku olek ja mõõtja huvi vastavad eri küsimusele ja nende segamine lõhuks mõlemad väljad.
3. **Teooria:** Huvi-vastu arvud peavad kontrollkäigu vastu sagedamini kui omaniku-ainsa-tunnistaja arvud. Miks oluline: see on ennustus, mida far-out 23 ja kontrollkäik 24 saavad ümber lükata, mitte maitseasi.
4. **Loogika-tuletus:** „Avalikustamata" ja tühi väli on eri asjad: esimene on leid maailma kohta, teine atlase tegemata töö. Miks oluline: agendikoodi stenogrammi puudumine on praegu hindamata, mitte omaniku vaikimine, ja portaal peab vahet näitama.

## Järgmine järjekord (uuendatud 2026-12-16 22:57 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa ja maksja kohta küsiti.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: tingimus, vea osa, omaniku olek ja tõendi liik kohe.
3. **Far-out 23** — uued nurgad nelja väljaga kohe (tingimus / vea osa / omaniku olek / tõendi liik); loendada avalikustamata vea osad.
4. **Kontrollkäik 24** — far-out 23 nõrgad arvud ja huvi-vastu ennustuse esimene kontroll.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Agendikood: kogulugu.ee istungi kokkuvõte, Riigikogu eelinfo ja MKM nädalainfo; ametlik stenogramm leidmata: https://kogulugu.ee/en ja https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/ ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe: umbes 9 000 õpilast, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/ ja https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Failid 93, 97–101 samas kaustas: mõõtja huvi, omaniku olekud, tingimus, far-out 22 ja kontrollkäik 23 parandustega. Vastuolu korral kehtib fail 101 faktide osas ja see fail skeemi osas.

*Uuendatud: 2026-12-16 22:57 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
