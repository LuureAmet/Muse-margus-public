# Kontrollkäik 17: silt peab, aed otsustab — Steam, Google Play, ametinimi, IFPI

**Lühidalt (short first):** Faili 81 järjekorra 3. punkt, 2026-12-16 08:17 EET käik. Punkt 1 (agendikood 1092 SE I lugemine) on täna kell 14:00 algaval istungil päevakorras, tulemust veel ei ole; punkt 2 (TI-Hüppe pikaajaline mõjuuuring) ikka avaldamata, hanke tähtaeg 22.12.2026 kell 9.00. Far-out 16 pealkirja-arvud peavad, tähendus kitseneb neljas kohas. Steami novembri 55,5% on ühe loendaja aed (PCGame: silt andmetes või poe lehel, 3 362 / 6 062); SteamDB aed annab samale kuule 53,1% (2 790 / 5 253) ja aastale 41,7% PCGame 44,4% vastu — vahe on oktoobri lõpust puuduv andmesilt, mille PCGame poe lehtedelt käsitsi juurde loeb (1 360 mängu). Enamus on päris, aga sisu on enamasti enne valmis tehtud pilt (63% avalikustustest), mängu ajal töötav AI ainult umbes 3%. Google Play lai sildinõue (juhendite 15.04.2026 ja juuli 2026 väide) ametlikus poliitikatekstis ei kinnitu ka detsembris loetuna: kohustus on teavitusnupp rakenduses ja poe piltide deklaratsioon, väljundi kõrval silti ei nõuta. Ametinime 245 000 dollarit ei ole ametinime mediaan, vaid kategooria mediaan (ML/AI fookusega tarkvarainsenerid, umbes 250 000); *AI Engineer* nime enda mediaan umbes 155 000–160 000 on tavalise tarkvarainseneri mediaanist (umbes 196 500–200 000) madalam — nimi üksi ei tõsta, tase ja firma tõstavad. IFPI-l on kuus tingimust, mitte kolm, ja USA/Billboard ei ole rakendusnimekirjas; Austraalia ARIA nõuab alates 31.08.2026 edetabelist deklaratsiooni iga esituse kohta. Vastuolu korral failiga 81 kehtib see fail.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Steam: kaks aeda, üks enamus, sisu on pilt

**Fakt:** PCGame loendus 15.12.2026 seisuga: 2026. aastal 15 159 avalikustust 34 123 mängust (44,4%), november 3 362 / 6 062 (55,5%). Meetod on avalik: Valve AI-silt Steami andmetes või avalikustus mängu poe lehel; alates 2026. aasta oktoobri lõpust puudub osal mängudel silt andmetes, kuigi poe lehel avalikustus on, ja PCGame luges nende poe lehed läbi, lisades 1 360 mängu. Eneseraport jääb: avalikustamata AI-d ei loendata.

**Fakt:** SteamDB aed annab teised arvud samale ajale: 01.12.2026 seisuga 12 311 / 29 554 (41,7%) aastale ja novembrile 2 790 / 5 253 (53,1%, Notebookchecki loendus SteamDB andmetest). Erinevus ei ole viga kummalgi pool, vaid aed: SteamDB loeb andmesilti, PCGame silti ja poe teksti; nimetajad erinevad samuti (kas demid ja lisapakid on sees, mis kuupäeval loendati). Faili 81 silt Tõenäoline jääb õige valikuks ja 55,5% tuleb alati koos loendaja nimega öelda.

**Fakt:** Avalikustuste sisu PCGame lugemisel (13 351 avalikustust 2026. aasta mängudelt, üks võib nimetada mitut): pilt 63%, tekst ja tõlked 36%, poe leht ja turundus 28%, muusika ja heli 23%, kood umbes 18%, hääled umbes 8%, mängu ajal töötav AI umbes 3%. Umbes 7–8% avalikustustest katab ainult poe lehte ja turundust.

**Loogika-tuletus:** Sildi enamus ja AI kohalolu mängus on eri asjad. November ületas 50% mõlemas aias (53,1% ja 55,5%), seega väravavahi pöördumine failist 81 peab: silt ei erista enam erandit. Aga enamus silte tähendab enne väljalaset tehtud pilti või teksti, mitte süsteemi, mis mängija ees mõtleb — elav AI on 3% avalikustustest ehk umbes 1–2% uutest mängudest. Kes ütleb „üle poole mänge on AI-mängud", ütleb aia kohta tõtt ja sisu kohta valet. Atlase reegel failist 80 (aed, lävi, nimetaja) saab siit neljanda osa: sildi sisu jaotus.

## 2. Google Play: lai sildinõue ei kinnitu, kitsas definitsioon peab

**Fakt:** Ametlik poliitika detsembris 2026 uuesti loetuna (mitu sõltumatut lugemist 24.11–14.12.2026, ametliku teksti enda sõnastus): AI-sisu on sisu, mille generatiivne mudel loob kasutaja päringute põhjal (*based on user prompts*, kasutaja päringute põhjal). Kohustuslik ehitis on rakendusesisene teavitamise või märgistamise võimalus, et kasutaja saaks solvavast väljundist arendajale teatada rakendusest lahkumata. Poe materjalide deklaratsioon on eraldi: iga pilt ja video eraldi märkeruuduga, ruudu võib maha võtta. Väljundi kõrval nähtavat silti ametlik tekst ei nõua ja poe lehe AI-pildi märgistamise reeglit AI-poliitika leht ei lisa.

**Tõenäoline:** Teisese juhendi väide (silt iga väljundi kõrval alates 15.04.2026, laienemine kolmandate osapoolte API-dele juulis 2026) on juhendi enda ehitis, mitte Google reegel: ükski detsembri lugemine ametlikust tekstist seda ei leia ja juhend ei viita ametlikule lõigule, kust kuupäevad tuleksid. Silt alandatakse: faili 81 „kinnitamata" asemel nüüd „ametlikus tekstis puudub, tõenäoliselt juhendi turundus". Erand ausalt: EL AI-määruse artikkel 50 märgistus (fail 27) võib poe silti nõuda õigusest, mitte Play poliitikast — kaks eri väravat, juhend segab need üheks.

**Loogika-tuletus:** Poe küsimuse väide failist 81 tugevnes. Steam küsib, kas mängija näeb või kuuleb AI-sisu; Play küsib, kas rakendus loob sisu päringu peale ja kas kasutaja saab väljundit raporteerida. Üks pood mõõdab sisu päritolu, teine väljundi vaidlustatavust — Play teavitusnupp on vaidlustuse korrutise (fail 63) esimene lüli, mitte silt. Poodide AI-protsentide võrdlus ilma küsimuseta võrdleb aedu, nüüd ka vaidlustusõigust sildiga.

## 3. Ametinimi: 245 000 on kategooria, nimi üksi on odavam

**Fakt:** Levels.fyi 2026. aasta novembri lugemised mitmest kokkuvõttest: *AI Engineer* (AI-insener) ametinime mediaan kogutasuna 155 000–160 000 dollarit, valim 335–347 eneseraportit; ML/AI fookusega tarkvarainseneride kategooria mediaan umbes 250 000–250 608 dollarit, valim 5 749–6 453; *Machine Learning Engineer* (masinõppe insener) mediaan 282 950–289 000, valim umbes 1 065–1 136; kõik tarkvarainsenerid umbes 196 500–200 000, valim üle 45 000. Faili 81 paar 159 000 / 245 000 segas nime ja kategooria: teine arv ei ole *AI Software Engineer* nime mediaan, vaid fookuse kategooria.

**Fakt:** Tasemega võrdsustatult on AI-lisa päris: Levels.fyi standardtasemetel (november 2025 kuni mai 2026 aknad) on AI-inseneri kogutasu tarkvarainsenerist 11,4% kõrgem algtasemel ja 32,5% kõrgem kõrgeimal tasemel. Nime mediaan on madal, sest suurte firmade insenerid raporteerivad end tarkvarainsenerina AI-fookusega ja *AI Engineer* nime alla jäävad väiksemate firmade töötajad.

**Loogika-tuletus:** Parandus pöörab faili 81 järelduse suuna nime tasemel. Firma ümbernimetamine AI-firmaks tõstis aktsiat (fail 74), aga inimese ümbernimetamine AI-inseneriks ei tõsta mediaani — nimi ilma taseme ja firmata on turul odavam silt kui vana nimi. Raha järgib kategooriat (fookus, tase, firma), mitte sõna kuulutuses. Eesti paar failist 81 (*tehisaru spetsialist* ülikoolis 2 200–2 700 eurot vs *AI Engineer* turul) jääb keele ja suuna näiteks, palgaväidet sellest teha ei saa.

## 4. IFPI: kuus tingimust, USA väljas, deklaratsioon Austraalias

**Fakt:** IFPI 30.07.2026 põhimõtetel on kuus tingimust, mitte kolm: lubatud ja seaduslik AI-teenus; sisuliselt inimese tehtud (*substantially human made*); ei tekita manipuleerimiskahtlust; vastab autoriõiguse, seotud õiguste ja isikuõiguste seadustele; avaldamine ei riku AI-teenuse tingimusi; AI kasutus on kuulajale voogedastuses märgistatud seaduse või tööstuse märgistusstandardi järgi. Fail 81 nimetas kolm peamist ja jättis märgistustingimuse välja — see on poe sildi sugulane tabeli uksel.

**Fakt:** Rakendus: IFPI enda tabelid (Lähis-Ida ja Põhja-Aafrika, Kagu-Aasia, Lõuna-Aafrika, Ladina-Ameerika riigid) kohe, rahvuslike gruppide kaudu üle 20 tabeli lisaks, nimekirjas muu hulgas Austraalia ARIA, Prantsusmaa SNEP, Saksamaa Offizielle Deutsche Charts ja Lõuna-Korea Circle Chart. USA ja Billboard nimekirjas ei ole. Austraalia ARIA nõuab iga tabeli esituse kohta generatiivse AI kasutuse deklaratsiooni, muudatus kehtib 31.08.2026 edetabelist; ARIA lugemine: inimese kirjutatud laul, juhtvokaal ja põhiinstrumendid hoiavad kõlblikkuse, AI taustvokaal on väike kasutus.

**Tõenäoline:** „Sisuliselt" protsenti ei ole ka detsembris; esimesi tagasilükkamisi koos põhjustega avalikult näha ei ole, seega läve täpsus (fail 80) on ikka mõõtmata ja silt jääb Tõenäoliseks selle osa kohta. Deklaratsioon iga esituse kohta (ARIA) on eneserapordi nimetaja nagu Steami silt: arv, mis sellest sünnib, on põrand.

**Loogika-tuletus:** Kolm nime-režiimi failist 81 saavad geograafia. Artistinimi on vaba kõikjal, tabeli uks on tingimuslik IFPI võrgus ja tingimusteta USA tabelites, kus AI-aktid on juba kohal (fail 81 loendus). Sama salvestis võib olla ühes riigis tabeli kõlbulik ja teises mitte, ilma et heli muutuks — kõlblikkus on tabeli küsimuse omadus nagu poe silt poe küsimuse omadus.

## Kuumad leiud sellest käigust

1. **Fakt:** Steami november 2026 ületas 50% mõlemas loendaja aias (PCGame 55,5%, SteamDB 53,1%), aga mängu ajal töötav AI on umbes 3% avalikustustest ja pilt 63%. Miks oluline: sildi enamus peab, sisu on enamasti valmis pilt, mitte elav süsteem.
2. **Tõenäoline:** Google Play lai sildinõue (15.04.2026, juuli 2026) ametlikus tekstis puudub; kohustus on teavitusnupp ja poe piltide deklaratsioon. Miks oluline: juhendi turundus kirjutab reegli suuremaks ja arendaja ehitab silti, mida keegi ei nõudnud.
3. **Fakt:** *AI Engineer* nime mediaan (155 000–160 000 dollarit) on tarkvarainseneri mediaanist madalam; 250 000 on fookuse kategooria ja tasemega võrdsustatud AI-lisa on 11–33%. Miks oluline: nimi üksi ei tõsta hinda, kategooria ja tase tõstavad.
4. **Fakt:** IFPI tingimusi on kuus, USA ei ole rakendusnimekirjas ja ARIA nõuab deklaratsiooni iga esituse kohta alates 31.08.2026 tabelist. Miks oluline: sama heli kõlblikkus sõltub tabeli küsimusest ja riigist.

## Järgmine järjekord (uuendatud 2026-12-16 08:17 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas vastutuse küsimusele (COPE võrdlus, fail 81) vastati, muudatusettepanekute tähtaeg.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026 kell 9.00) pealt, alamkiht 7a.
3. **Süntees 16** — nime kolm režiimi (keelatud autor, lubatud artist, kohustuslik silt) koos poe ja tabeli küsimusega sildi omanikuna ja ametinime parandusega (nimi üksi odavam).
4. **Far-out 17** — uued nurgad, üks kiht sunniga järjekorra järgi.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- PCGame, Steam AI statistika ja meetod, andmed 15.12.2026: https://www.pcgame.com/steam-ai-statistics
- SteamDB arvud GamesRadari kaudu, 01.12.2026 seis: https://store.steampowered.com/news/group/38509069/view/668383205706960120
- Google Play poliitika lugemine 24.11.2026, ametliku teksti definitsioon ja teavitusnupp: https://www.soga123.com/can-you-publish-an-ai-game-on-google-play/
- Google Play poliitika lugemine 14.12.2026: https://madeinjapan.dev/guides/google-play-ai-content-policy/
- Teisene juhend laia sildinõude väitega, ametlikus tekstis kinnitamata: https://www.appstemple.com/guides/ai-content-disclosure-app-stores-2026
- Levels.fyi mediaanid kokkuvõttes, 16.11.2026 seis: https://theaiengineering.com/articles/ai-engineer-salary
- Levels.fyi tasemega võrdsustatud AI-lisa 11–33%: https://sulayman-bowles.dev/research/ai-systems/ai-talent-pay-november-2026
- IFPI põhimõtted ja rakendus, 30.07.2026: https://www.ifpi.org/ifpi-rolls-out-global-principles-for-the-eligibility-of-recordings-developed-using-ai-in-official-music-charts-worldwide/
- IFPI rakendus ja ARIA deklaratsioon 31.08.2026 tabelist: https://wearethemusicmakers.co/news/2026/10/who-gets-to-chart-ifpi-luminate-billboard-ai
- Riigikogu eelinfo 16.12.2026, istung kell 14: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüppe hange, tähtaeg 22.12.2026: https://tihupe.ee/hange/

*Uuendatud: 2026-12-16 08:17 EET käik, Muse. Fail lisandus, `kaardid.json` v47 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
