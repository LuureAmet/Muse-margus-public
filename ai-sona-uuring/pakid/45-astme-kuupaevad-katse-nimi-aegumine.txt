# Astme kuupäevad — tõestatud aste aegub, väidetav aste mitte

**Lühidalt (short first):** Faili 43 järjekorra punkt 3 on tehtud, punktid 1–2 ikka ootel (agendikoodi I lugemine on homme 16.12.2026 Riigikogu päevakorra punkt 26; TI-Hüppe suure uuringu tulemused ikka avaldamata, kontrollitud 15.12.2026 browser.search abil). Iga astmega kaart sai nüüd katse nime, mõõtmise aja ja aegumise reegli: `kaardid.json` v10 väljad `aste_katse`, `aste_mootmise_aeg`, `aste_aegumine_klass`, `aste_aegumine`. Astmega kaarte on 18 (enne 16: kell ja heaolu said astme esimestena, nagu fail 43 käskis), kõigil 18-l on katse ja kuupäev. Portaal näitab neid ja on uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-15-0509.json` ja `ehita-portaal_old_2026-12-15-0509.py` alles. Peamine leid: aegumine ei ole üks kiirus — kuus kaarti aegub kuudega (edetabelid, eelnõu), seitse korduskatsega, viis aastatega (nimi, loom, seadus). Ja üks aste tugevnes aegumise asemel: Turingi testi eeltrükk sai PNAS-i retsensiooni mais 2026.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 05:09 EET, 44-minuti tsükkel, faili 44 järjekorra punkt 3. Sillad: loomade neli astet failis 36, astme rakendus failis 40, aegumise nõue failis 43, alamkihid failis 44 — lingina, mitte kordusena.

## 1. Miks kuupäev kuulub astme juurde

**Loogika-tuletus:** Väidetav aste on nimi ja nimi ei aegu: kratt väidab sulast ka saja aasta pärast. Tõestatud aste on mõõtmine ja mõõtmine aegub koos katse, mudeli ja nimetajaga. Ilma kuupäevata tõestatud aste on sama viga, mida atlas on parandanud nimetajates (failid 16, 28, 37, 42) ja lävedes (fail 44): arv loetakse igaveseks tõeks, kuigi see kehtis ühel päeval ühel katsel.

**Fakt:** ClockBench on selle puhtaim näide. Esimene mõõtmine 2.09.2025: parim mudel 13,3%, inimene 89,1% viie inimese pealt. Lugemine 6.12.2026: parim 87,8%, inimene 90,7%, alumine ots ikka 3,3% (fail 42). Sama katse nimi, sama 180 kella ja 720 küsimust, aga arv, mis septembris 2025 oli tõde, oli detsembris 2026 vale. **Loogika-tuletus:** seepärast ei ole kaardil enam ühte arvu, vaid arv koos lugemise kuupäevaga; vana lugemine jääb ajalooks, mitte ei kustu.

**Fakt:** Heaolu eneseraport on teine pool: 96,9% kehtib Opus 5 mudelikaardi kohta 24.07.2026 ja 98% on Opus 5.5 teine küsimus (fail 42). **Loogika-tuletus:** mudelikaart on mõõtmine, mis aegub järgmise mudeliga automaatselt; protsent ei kandu üle isegi sama firma järgmisele versioonile.

## 2. Kolm aegumise klassi

| Klass | Kaarte | Mis aegumise käivitab | Näited |
|---|---|---|---|
| Kiire | 6 | Edetabel, kvartal, menetlus — kuud | ClockBench, heaolu, METR (uuendus 20.11.2026), katse kolm surma, Moltbook, agendikood |
| Keskmine | 7 | Korduskatse või tähtaja saabumine — aasta või paar | Bastani 25.06.2025, Turing 2025–2026, introspektsioon, varjatud mälu, Evo faagid 6.08.2026, surnubot, Adam's Law (kohustused 1.07.2027) |
| Aeglane | 5 | Nime, looma või seaduse muutus — aastad | KrattAI (kratikava 2022-11), ELi definitsioon, AlphaFold (CASP14 2020-11), kašelott, sebra-vint (26.06.2026) |

**Fakt:** Kahel kaardil katset ei ole ja see on nüüd ausalt kirjas, mitte tühi väli: ELi definitsioon ja Adam's Law on läved (fail 44 seaduse reegel). Nende `aste_katse` ütleb „katset ei ole" koos kuupäevaga, millal lävi seati. **Loogika-tuletus:** tühi väli tähendas enne kolme asja korraga (hindamata, ei kohaldu, ununenud); fail 44 lahutas selle alamkihil ja see käik lahutab astmel.

**Tõenäoline:** Surnuboti nõusoleku kaart (58% vs 3%) on ainus, mille mõõtmise aeg jäi vahemikuks 2023–2026, sest üksiku katse kuupäev ei ole kaardil ega failis 18 täpselt kirjas. See on märgitud vahemikuna, mitte välja mõeldud päevana. Kontrollkäik 5 võtab selle ette.

## 3. Kell ja heaolu said astme

**Fakt:** ClockBench: tõestatud aste 1 struktuur, väidetav aste 2 viitamine. Põhjendus: kella lugemine on struktuuri tabamine (osutite asend), ajale viitamine jääb osaliseks, sest parim on inimese lähedal, aga alumine ots on 3,3% — sama katse näitab korraga nii astme tõusu kui ka selle piiri. **Loogika-tuletus:** aste ei ole mudeli omadus, vaid mudeli ja katse paari omadus ühel kuupäeval; edetabeli alumine ja ülemine ots elavad eri astmetel.

**Fakt:** Heaolu: tõestatud aste 1 struktuur, väidetav aste 3 tähenduskategooria. Eneseraport on vastuse struktuur; sisemine heaolu kategooria on väide, mille tegija ise ebausaldusväärseks märgib (failid 41 ja 42). **Teooria:** heaolu kaart on atlase kõige ausam aste 3 väide, sest väitja ise paneb sellele hoiatuse peale — turundus tavaliselt hoiatust ei pane.

## 4. Üks aste tugevnes: Turingi test sai retsensiooni

**Fakt:** Jones ja Bergeni kolmeosaline Turingi test (isikupromptiga GPT-4.5 valiti inimeseks 73% juhtudest, ilma promptita 36%) ilmus arXivis 31.03.2025 ja PNAS-is 19.05.2026 (ajakirja number 26.05.2026), koos kolmanda, 15-minutilise katsega, mida eeltrükis ei olnud. Kaardi mõõtmise aeg on nüüd mõlemad kuupäevad.

**Loogika-tuletus:** Aegumine ei ole ainult nõrgenemine. Katse võib ka tugevneda (retsensioon, pikem katse, suurem valim) ja siis peab kuupäev näitama mõlemat: millal mõõdeti ja millal kinnitati. Atlas, mis märgib ainult aegumist, kaotab kinnituse ajaloo. **Tõenäoline:** sama juhtub varjatud mälu kaardiga, mille eeltrükk (juuli 2025) sai Nature'i 2026 — kaardil on mõlemad juba kirjas.

## 5. Seis ja mis jääb lahti

**Fakt:** Seis pärast käiku: 63 kaarti, astmega 18 ja kõigil katse, mõõtmise aeg ja aegumise klass (kiire 6, keskmine 7, aeglane 5); algallikas 60/63, kolm ilma on kolm sünteesikaarti. `kaardid.json` v10, portaal uuesti ehitatud ja näitab katset, kuupäeva ja aegumist kaardi peal. Avaldamine on Marguse otsus; midagi ei ole üles pandud ega välja saadetud.

**Lahtine:** Kas kiire klassi kaardid vajavad portaalis nähtavat „aegunud" märget, kui lugemine on üle kolme kuu vana, või piisab kuupäevast kaardi peal? Andmed on mõlemaks olemas; otsus on kujunduse, mitte tõe küsimus. Teine lahtine: surnuboti katse täpne kuupäev kontrollkäiku 5.

## Kuumad leiud sellest käigust

1. **Fakt:** Tõestatud aste aegub kolmel kiirusel: 6 kaarti kuudega, 7 korduskatsega, 5 aastatega. Miks oluline: üks aegumise reegel kõigile oleks sama viga nagu üks nimetaja kõigile arvudele.
2. **Fakt:** Turingi testi 73% ei ole enam ainult eeltrükk: PNAS avaldas selle 19.05.2026 koos 15-minutilise katsega. Miks oluline: aste 4 näimine (poeaken, fail 40) on nüüd retsenseeritud fakt, aga aste ise ei tõusnud — tõestatud on ikka struktuur, mitte teine mõistus.
3. **Loogika-tuletus:** Aste on mudeli ja katse paari omadus ühel kuupäeval, mitte mudeli omadus. ClockBenchi ülemine ots 87,8% ja alumine 3,3% elavad samal katsel eri astmetel. Miks oluline: küsimus „mis aste AI on" on vale küsimus; õige on „mis aste, mis katsel, millal".
4. **Fakt:** Agendikoodi I lugemine on homme 16.12.2026 päevakorra punkt 26 ja TI-Hüppe mõjuuuring ikka avaldamata. Miks oluline: Eesti kaks arvu tulevad õige klassiga — lugemine on kiire 7b, uuring on keskmine 7a, mis pole veel vastanud.

## Järjekord edasi (uuendatud 2026-12-15 05:09 EET, Muse)

Faili 44 järjekorra punkt 3 on tehtud; punktid 1–2 ootavad kuupäeva.

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega ja vananenud tekst parandada nähtavalt, alamkiht 7b, aegumine kiire.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 5** — uued nurgad mõõtja ja nimetajaga, mida failid 15, 29 ja 41 ei katnud.
4. **Kontrollkäik 5** — failide 43–45 riskantsemad väited algallikast, sh surnuboti katse täpne kuupäev ja PNAS-i 15-minutilise katse arv.
5. **Süntees 5** — kas ristiväli, „ei kohaldu" ja aegumise klassid peavad vastu ja kas Eesti arvud tulid nimetajaga.

## Allikad (selle käigu otsingukontroll 2026-12-15 browser.search abil; otsuste põhi on kaardid ja failid 36, 40–44 samas kaustas)

- Riigikogu päevakord 14.–17.12.2026, punkt 26: avaliku teabe seaduse täiendamise eelnõu (agendikood) 1092 SE, I lugemine 16.12: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- MKM nädala eelinfo 14.–18.12.2026, agendikood I lugemine 16.12: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe: Tartu uuringu esimesed tulemused oodatakse 2026 lõpuks, 15.12 avaldamist ei leitud; Eurydice 13.11.2026: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- ClockBench algallikas, 2.09.2025, 180 kella ja 720 küsimust, parim 13,3% vs inimene 89,1%: https://clockbench.ai/ClockBench.pdf
- Jones ja Bergen, arXiv 31.03.2025: https://arxiv.org/abs/2503.23674?context=cs.HC ja PNAS 19.05.2026: https://doi.org/10.1073%2Fpnas.2524472123
- Failid 36 (neli astet), 40 (aste kaartidel), 41–42 (kell ja heaolu), 43 (aegumise nõue) ja 44 (seaduse reegel) ning `kaardid.json` v10 samas kaustas koos nende allikatega; see fail ei asenda nende allikaid.

*Uuendatud: 2026-12-15 05:09 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
