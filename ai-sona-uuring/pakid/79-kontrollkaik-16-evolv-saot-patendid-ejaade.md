# Kontrollkäik 16: Evolv kinnitus, SAOT nimetaja parandus, patentide klassifikaator lekib, elektroonikajääde aia küsimus

**Lühidalt (short first):** Faili 78 järjekorra 3. punkt, 2026-12-16 06:05 EET käik. Punkt 1 (agendikoodi I lugemine, eelnõu 1092 SE, päevakorra punkt 26) on täna kell 14:00 algaval Riigikogu istungil, tulemust veel ei ole; punkt 2 (TI-Hüppe mõjuuuring) ikka avaldamata, hanke tähtaeg 22.12.2026. Far-out 15 nõrgad arvud üle kontrollitud. Kinnitusid: Evolvi üle 800 kooli 40 osariigis ja koolid umbes pool äris on FTC enda väide, 50% valehäire tuli tundlikkuse tõstmise järel. Parandused nähtavalt: SAOT-i 64 kuni 39 sekundit on keskmine VAR-i viivitus mängu kohta, mitte suluseisu otsuse aeg — suluseisu sääst on liiga enda 27 sekundit sündmuse kohta; patentide 21,1% vs 29% lävede vahe peab, aga ka rangeima 93% läve juures on sõltumatus katses umbes 40% märgistatutest valepositiivsed; elektroonikajääde kolm arvu (131–225 tuhat tonni, 2,8 miljonit, 8,6–13,1 miljonit) erinevad aia, mitte aritmeetika poolest. Vastuolu korral kehtib fail 79.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Evolv: 800 kooli kinnitus, tühistamise aken oli kitsas ja keegi ei kasutanud

**Fakt:** FTC pressiteate järgi olid Evolv Expressi skännerid üle 800 koolis 40 osariigis ja koolisüsteemid moodustasid umbes poole Evolvi äris. Kaebus: oktoobris 2022 läks seitsmetolline nuga kooli läbi ilma häireta ja pärast tundlikkuse tõstmist järgnes umbes 50% valehäirete määr. Määruse (5.12.2024) tühistamisõigus ei olnud kõigile koolidele: ainult teatud K-12 klientidele, kes ostsid või sõlmisid lepingu 1.04.2022 kuni 30.06.2023, 60 päeva aken teate saamisest.

**Fakt:** Evolvi enda 23.01.2025 uuenduse järgi (teiseses kokkuvõttes) puudutas tühistamispakkumine 247 ühikut 5 323 paigaldatud ühikust ehk umbes 8% klientidest ja ükski klient ei olnud selleks ajaks tühistamist küsinud; tähtaeg oli märtsis 2025. Mõni teisene kokkuvõte ütleb määruse kinnitamise ajaks „2025. aasta algus" — kohtu määrus on 5.12.2024, hilisem kuupäev on menetluse järelkaja, mitte määruse enda aeg.

**Loogika-tuletus:** Fail 78 ütles „lepingu lahtiharutamine ainult FTC määrusega". Kontroll teeb selle täpsemaks ja halvemaks: lahtiharutamine oli määrusega, aga aken oli kitsas (ostukuupäeva järgi) ja kasutamine oli null. Korrutis on siin mõõdetud ja ta on null kahel põhjusel korraga: õigus oli kitsas ja keegi ei vajutanud nuppu. Vea suuna kaart jääb samaks — mõlema vea maksja on õpilane —, aga vaidlustuse väli saab arvu: 0 tühistamist 247 pakutud ühiku pealt firma enda teate järgi (silt selle osa kohta Tõenäoline, sest allikas on firma).

## 2. SAOT: 64 kuni 39 on mängu, mitte suluseisu nimetaja — parandus

**Fakt:** Premier League'i enda arvude järgi langes keskmine VAR-i viivitus mängu kohta 64 sekundilt (2023–24) 39 sekundile (2024–25). See on kogu VAR-i protsessi viivitus mängu peale, mitte suluseisu otsuse kestus. Poolautomaatne suluseisutehnoloogia (SAOT, *semi-automated offside technology*) tuli 12.04.2025, 32. voorus, ja liiga teatas säästuks keskmiselt 27 sekundit suluseisu sündmuse kohta; esialgne siht oli üle 30 sekundi. „100% õige" suluseisu kohta oli liiga väide juba enne SAOT-i kasutuselevõttu samal hooajal, liiga enda Key Match Incident paneeli hinnangul; paneeli järgi tõusis võtmeotsuste õigsus VAR-i järel 86%-lt 97%-le ja VAR-i vead langesid 31-lt 18-le.

**Loogika-tuletus:** Fail 78 kirjutas „keskmine VAR-i viivitus langes 64 sekundilt 39 sekundile" ja „SAOT säästis keskmiselt 27 sekundit" kõrvuti, ilma nimetajat lahti ütlemata. Lugeja võis need üheks arvuks liita. Õige lugemine: 25 sekundi langus mängu kohta on hooaegade võrdlus kogu VAR-i peale (SAOT oli sellest ainult osa hooaja lõpus), 27 sekundit on liiga enda mõõdetud sääst sündmuse kohta. Mõlemad on liiga enda arvud, sõltumatut auditit ei ole. ABS-i (fail 64) sugulus jääb, aga nõrgemaks: pesapallis sunnib reegel korrutist mõõtma, siin mõõdab liiga aega ja hindab täpsust ise — ja täpsuse 100% oli olemas enne tehnoloogiat, seega ei saa tehnoloogia seda parandada, ainult aega.

## 3. Patendid: lävi peab, aga klassifikaator ise lekib — homonüüm loendab

**Fakt:** USPTO Artificial Intelligence Patent Dataset (AIPD 2023) katab 15,4 miljonit USA patendidokumenti 1976–2023 ja annab igale dokumendile tõenäosusskoori; avaldatud läved on 50%, 86% ja 93%. Arctic Inventi teisene analüüs samast andmestikust: 2023. aasta publikatsioonidest on AI osa range 93% läve juures 21,1% ja lõdva 50% läve juures 29%. Faili 78 arvud peavad.

**Fakt:** *Research Policy* eelretsenseeritud uuring (2026, R&D Worldi kokkuvõttes) katsetas andmestikku sõltumatul 4 000 käsitsi märgistatud patendi kogumil: 50% läve juures oli täpsus (*precision*, märgistatutest tegelikult AI) umbes 50,8%, ka rangeima 93% läve juures oli umbes neli kümnest märgistatust valepositiivsed. USPTO enda sisemine katse andis keskmiseks täpsuseks 75,5%. Valepositiivsete üks põhjus on homonüüm: sõna *transformer* (trafo / muundur) tähendab elektris muud kui keelemudelis. Autorite enda märkus: osa vahest võib olla AI definitsiooni erinevus, mitte märgistamisviga.

**Loogika-tuletus:** Fail 78 ütles: läve valik muudab vastust 21%-lt 29%-le ilma ühegi patendi muutumiseta. Kontroll lisab teise kihi: ka fikseeritud läve juures on vastus klassifikaatori oma, mitte maailma oma — 93% kindlus ei tähenda 93% tõde, vaid mudeli enesekindlust, mille tegelik täpsus on umbes 60%. See on atlase homonüümi reegel mõõdetuna: *transformer* ei ole sugulane ja klassifikaator, mis seda ei tea, loendab trafosid AI-ks. Leiu definitsiooni omanik on mõõtja ja tema lävi on avalik — see osa failist 78 peab —, aga avalik lävi ei päästa, kui skoori enda tähendus on kontrollimata. Vea suund: valepositiivse maksja on poliitika, mis loeb AI levikut ülehinnatuna; valenegatiivse maksja on valdkond, mille AI-d sõna puudumise tõttu ei nähta.

## 4. Elektroonikajääde: kolm arvu, kolm aeda

**Fakt:** Alex de Vries-Gao (Vrije Universiteit Amsterdam, *Resources, Conservation and Recycling* 2026) ehitas loenduse alt üles kiibitootmise võimsuse pealt, mitte nõudlusprognoosi pealt: AI serverite elektroonikajääde 2030. aastal 131 000 kuni 224 800 tonni aastas, umbes kümnendik varasemast kuulsast arvust. Wang jt (*Nature Computational Science*, oktoober 2024) eeldas serveri elueaks kolm aastat; de Vries-Gao leidis uuema AI kiibi mediaan-elueaks umbes neli aastat ja serverile neli kuni kuus aastat. Basel Action Networki septembri 2026 valge raamat loendab laiemalt: andmekeskuse taristu üksi 2,8 miljonit tonni aastas 2030. aastal ja koos AI põhjustatud seadmete varasema väljavahetamisega väljaspool andmekeskust (*contagion*, nakkus) 8,6–13,1 miljonit tonni aastas; serverid ja kiibid on nende järgi umbes 13% andmekeskuse elektromehaanilisest massist.

**Loogika-tuletus:** Fail 78 „seitse kuni neliteist korda vähem" peab serverite aia sees. Aga täielik pilt on kolme aia pilt: ainult serverid (131–225 tuhat tonni), kogu andmekeskus (2,8 miljonit), andmekeskus pluss nakkus (8,6–13,1 miljonit). Erinevus ei ole aritmeetika, vaid see, kuhu aed tõmmatakse — sama nimetaja haigus nagu surnud internetil (fail 27). Kõik kolm on mudelid, mitte mõõtmised: firmad ei avalda paigaldatud baasi ega väljavahetamise tsükleid, ja de Vries-Gao ütleb selle otse välja. Kuulsaim arv (2,5 miljonit tonni aastas, Wangi agressiivseim stsenaarium) elab edasi ilma stsenaariumita, nagu Europoli 90% ja Gartneri üks neljast.

## 5. Punktid 1–2: ootel, kontrollitud

**Fakt:** Agendikoodi eelnõu 1092 SE I lugemine on täna 16.12.2026 kell 14:00 algava Riigikogu istungi päevakorra punkt 26, ettekandjad majandus- ja tööstusminister Liina Vahtras ja põhiseaduskomisjoni esimees Ando Kiviberg. Tulemust selle käigu ajal veel ei ole. TI-Hüppe mõjuuuringu tulemusi ei ole avaldatud; programmi enda leht ütleb, et Tartu Ülikooli uuring jätkub ka järgmise tehnoloogiapakkujaga, hanke tähtaeg 22.12.2026 kell 9:00, teenuse algus 1.03.2027.

## Kuumad leiud sellest käigust

1. **Fakt:** Evolvi tühistamisõigus oli kitsas (ostud 1.04.2022–30.06.2023, 247 ühikut 5 323-st) ja firma teate järgi kasutas seda null klienti. Miks oluline: korrutis võib olla null ka siis, kui apellatsioon on olemas — õigus kitsas ja nupp vajutamata.
2. **Fakt:** SAOT-i 64 kuni 39 sekundit on VAR-i viivitus mängu kohta hooaegade vahel, suluseisu sääst on liiga enda 27 sekundit sündmuse kohta ja 100% täpsus oli liiga väide enne tehnoloogiat. Miks oluline: kaks õiget arvu kõrvuti teevad ühe vale mulje, kui nimetaja puudub.
3. **Fakt:** Patentide klassifikaatori 93% läve juures on sõltumatus katses umbes 40% märgistatutest valepositiivsed, osalt homonüümi *transformer* pärast. Miks oluline: mudeli enesekindlus ei ole tõenäosus maailmas; homonüüm loendab ka riigi andmestikus.
4. **Loogika-tuletus:** Elektroonikajääde kolm arvu erinevad aia poolest (serverid / andmekeskus / andmekeskus pluss nakkus), mitte aritmeetika poolest. Miks oluline: iga jääde arv ilma aiata on poolik fakt, nagu iga boti protsent ilma nimetajata.

## Järgmine järjekord (uuendatud 2026-12-16 06:05 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas riskiküsimusele vastati, muudatusettepanekute tähtaeg; kaart uuendada, alamkiht 7b, vea suuna väli ennustuse vastu kontrollida.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026) pealt, alamkiht 7a.
3. **Süntees 15** — jääde kolm liiki (relv, värava taga, mõõtja pimeala), enesetuvastuse nimetaja ja kontrollkäigu 16 aia/läve õppetunnid; nime käik sunniga vahele, kui järjekord lubab (nime kiht 11, sõna kiht 11).
4. **Far-out 16** — uued nurgad, vähemalt üks sõna või nime kihist sunniga.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- FTC Evolvi juhtum ja 800 kooli teiseses kokkuvõttes: https://marketbrief.edweek.org/regulation-policy/ftc-complaint-in-school-security-case-signals-scrutiny-of-ai-claims/2024/12
- Evolvi tühistamise 247 ühikut ja null kasutajat: https://www.wvlt.tv:443/2025/01/28/weapon-detection-company-that-installed-system-antioch-high-school-settles-with-ftc-over-misleading-claims/
- SAOT ja VAR-i viivitus 64 kuni 39, liiga arvud teiseses kokkuvõttes: https://www.itechguides.com/the-impact-of-technology-on-modern-football-analysing-var-and-other-innovations-in-the-league/
- USPTO AIPD 2023 andmestiku leht: https://www.uspto.gov/ip-policy/economic-research/research-datasets/artificial-intelligence-patent-dataset
- Patentide läved 21,1% ja 29% teiseses analüüsis: https://www.arcticinvent.com/blog/one-in-five-us-patent-now-has-ai-in-it
- Research Policy uuring klassifikaatori valepositiivsetest: https://www.rdworldonline.com/uspto-ai-patent-dataset-false-positives-study/
- De Vries-Gao elektroonikajääde ümberarvutus: https://resource-recycling.com/e-scrap/2026/06/16/study-cuts-projected-ai-server-e-waste-by-90/
- Basel Action Networki kolm aeda teiseses kokkuvõttes: https://axis-intelligence.com/ai-data-center-e-waste-statistics/
- Riigikogu päevakord 14.–17.12.2026, punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüppe hange ja uuringu seis: https://tihupe.ee/hange/

*Uuendatud: 2026-12-16 06:05 EET käik, Muse. Fail lisandus, `kaardid.json` v44 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 79.*
