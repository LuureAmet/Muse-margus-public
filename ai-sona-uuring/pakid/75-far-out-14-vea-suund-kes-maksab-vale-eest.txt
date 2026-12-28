# Far-out 14: vea suund — kes maksab, kui masin eksib

**Lühidalt (short first):** Faili 74 järjekorra 3. punkt, 2026-12-16 03:09 EET käik. Punkt 1 (agendikoodi I lugemine) on täna kell 14:00 algaval istungil, tulemust veel ei ole; punkt 2 (TI-Hüppe pikaajaline mõjuuuring) ikka avaldamata, esimesi tulemusi oodatakse 2026 lõpuks. Seega far-out 14, vea suund veeruna ja jääde kõrvalraamina kaasa (failid 66, 72). Üheksa uut nurka, ühel küsimusel: kui süsteem eksib, kelle poole viga kukub ja kes koristab. Muster on tugev: viga kukub peaaegu alati nõrgema poole — toetusesaaja, lapsevanema, õpilase, üürniku, kahtlusaluse — ja koristamine võtab aastaid ning maksab rohkem kui süsteem ise. Kaks erandit õpetavad sama: IVF-i embrüovalikus ja ShotSpotteris on vea hind mõõdetud mõlemale poole, ja just seal on väide nõrgemaks jäänud. Robodebt ei olnud AI ja Ofquali mudel ei olnud AI; mõlemad on atlases, sest sõna "algoritm" tegi nende puhul sama töö, mida täna teeb sõna "AI": number sai fakti kaalu ja inimene pidi selle ümber lükkama.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Robodebt: aritmeetika, mis pööras tõendamise ümber

**Fakt:** Austraalia Robodebt (2016–2019) võttis maksuregistri aastatulu, jagas selle 26 võrdseks kahe nädala osaks (income averaging, sissetuleku keskmistamine) ja võrdles toetusesaaja enda teatatud summadega. Vahe loeti ülemaksmiseks ja võlg nõuti sisse. Kuninglik komisjon (Royal Commission, 07.07.2023) leidis meetodi ebaseadusliku, sest toetus sõltub tegelikust sissetulekust igas perioodis, mitte keskmisest. Ebaseaduslikult tõstetud võlad olid umbes 1,73 miljardit Austraalia dollarit umbes 433 000 inimese vastu; umbes 746–751 miljonit oli umbes 381 000 inimeselt juba tagasi nõutud. Teine kokkulepe 548,5 miljonit dollarit kinnitati föderaalkohtus 23.06.2026.

**Fakt:** Robodebt ei kasutanud masinõpet; see oli andmete sobitamine ja jagamine. Tõendamise koorem pöörati ümber: inimene pidi kuni seitsme aasta vanuste palgatõenditega näitama, et võlga ei ole. Võlateated kasvasid meedia hinnangul umbes 20 000-lt aastas umbes 20 000-le nädalas.

**Loogika-tuletus:** Vea suund oli siin disainitud, mitte juhuslik. Keskmistamine eksib alati ühepoolselt nende kahjuks, kelle sissetulek kõigub — juhu- ja hooajatöölised — ja vaikimine loeti nõustumiseks. Jääde kõrvalraamis (fail 66) on koristaja siin riik ise, aga koristamine algas alles kohtuasjast, mitte järelevalvest. Atlase korrutis (fail 63) puudus aastaid põhjusel, mida nimekirjas veel ei ole: vaidlustamine oli formaalselt olemas, aga tõend oli inimesel, kellel seda ei olnud. See on seitsmes põhjus — tõendi asukoht.

## 2. Toeslagenaffaire: süsteem valis, kelle toimik avatakse

**Fakt:** Hollandi lastetoetuse skandaalis (toeslagenaffaire, 2013–2020) valis maksuameti riskiklassifikatsiooni mudel (risicoclassificatiemodel) välja, keda pettuse kahtlusega uurida; sisendite seas oli kodakondsus. Umbes 26 000 perekonda süüdistati alusetult, nõuded olid sageli kümned tuhanded eurod ja maksmine nõuti korraga, ilma maksegraafikuta. Valitsus astus tagasi 15.01.2021. Andmekaitseamet trahvis maksuametit 2,75 miljonit eurot kodakondsusandmete töötlemise eest ja 3,7 miljonit eurot salajase musta nimekirja eest. Lapsi, kes peredest ära võeti, loendatakse eri nimetajatega: 1 115 (CBS, 2015–2020) kuni vähemalt 3 532 (2025. aasta komitee).

**Tõenäoline:** Parlamendi uurimine ei pannud süüd ainult mudelile: reegel "kõik või mitte midagi" (alles of niets) nõudis kogu aasta toetuse tagasinõudmist ka väikese vormivea eest ja kohtud kinnitasid otsuseid aastaid, sest iga üksik otsus oli reegli järgi õige. Mudel valis, kelle toimik avatakse; reegel otsustas, mis edasi saab.

**Loogika-tuletus:** See on väravavahi (fail 51) varjatud vorm: värav ei olnud keeld, vaid valik uurimiseks. Vea suund on nähtamatu, sest valimata jäetud inimesi ei loendata kunagi. Atlases on see mõõtmise auk: iga riskiskoor vajab nimetajat ka nende kohta, keda ei valitud.

## 3. Ofqual 2020: mudel hindas kooli, hinne läks õpilasele

**Fakt:** Inglismaal 2020. aastal, eksamid tühistatud, sobitas Ofquali mudel õpetajate hinnatud hinded (Centre Assessment Grades) iga kooli 2017–2019 tulemuste jaotusse. 39,1% 718 276 õpetaja hinnatud A-leveli hindest alandati (35,6% ühe, 3,3% kahe, 0,2% kolme või enama astme võrra), 2,2% tõsteti. Väikeste rühmade erand (alla 5 kirje täielikult, 5–15 osaliselt õpetaja hinne) soosis väikeseid rühmi: A ja kõrgema hinde osa kasvas erakoolides 4,7 protsendipunkti, tavakoolides 2,0 ja kolledžites 0,3. Alandamise määr oli erakoolides 33,8% ja edasiõppe kolledžites 45,6%. 17.08.2020, neli päeva pärast tulemusi, mudel hüljati ja kehtima jäi kõrgem hinne kahest.

**Loogika-tuletus:** Mudel täitis oma eesmärgi täpselt: riiklik jaotus püsis eelmiste aastate lähedal. Viga ei olnud arvutuses, vaid üksuses: mõõdeti kooli, otsustati õpilase üle. See on nimetaja viga otsuse kujul ja atlase kontrollkäikude seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) töötab ka siin — 39,1% on hinnete, mitte õpilaste osa.

## 4. SafeRent: skoor, millest ei saa apelleerida

**Fakt:** SafeRenti üürniku hindamise skoor (Registry ScorePLUS) kaalus krediidiajalugu ja muud võlga, aga ei arvestanud eluasemetoetuse vautšerit, mis tagab suure osa üürist. Hagejad Mary Louis ja Monica Douglas lükati tagasi; haldusfirma vastus oli, et apellatsioone ei võeta ja tulemust üle kirjutada ei saa. Kohus lükkas tagasi kaitse, et SafeRent ei tee otsust, vaid annab ainult skoori: kui üürileandja toetub peamiselt kolmanda osapoole skoorile, on skoori tegija otsuseahela osa. Kokkulepe novembris 2024: 2,275 miljonit dollarit, viis aastat keeldu anda vautšeriomanikele automaatset heakskiidu/keeldumise soovitust ilma sõltumatu õigluse valideerimiseta. Süüd ei tunnistatud.

**Loogika-tuletus:** Vaidlustamise korrutis (fail 63) oli siin täpselt null ja põhjus oli kirjas vastuses endas: apellatsiooni ei ole. Koristaja oli kohtuasi, mis võttis kaks ja pool aastat. Vea hind maksis üürnik kodu kaotusega, skoori tegija maksis alles kokkuleppes.

## 5. Näotuvastus: kaks mõõtmist, kaks vea suunda

**Fakt:** Essex Police peatas elava näotuvastuse pärast Cambridge'i uuringut (jaanuar–juuni 2025): 188 vabatahtliku katses tundis süsteem ära umbes pooled nimekirjas olijatest; läve 55 juures tunti mustanahalisi osalejaid ära 14,2 protsendipunkti sagedamini kui valgeid. Operatiivkasutuses 41 lähetust, august 2024 – veebruar 2025: 1,3 miljonit skaneeritud nägu, 123 sekkumist, 48 vahistamist, üks kinnitatud valepositiivne. Riiklik füüsikalabor NPL mõõtis sama algoritmi teise nimetajaga: 89% tõenäosus nimekirjas olija äratundmiseks ja halvimal juhul 1 valehäire 6 000 kohta 10 000 pildi nimekirja juures, demograafilist erinevust ei leitud.

**Loogika-tuletus:** Mõlemad mõõtmised võivad korraga õiged olla, sest nad mõõdavad eri vigu: NPL mõõdab valehäiret, Cambridge mõõdab äratundmise jaotust. Vea suund sõltub sellest, kumba viga loendatakse. Valesti vahistatud inimeste loendus USA-s on põrand, sest ohver ei pruugi teada, et näotuvastust kasutati — teadmatus korrutise puudumise põhjusena (fail 65) kehtib ka siin.

## 6. ShotSpotter: 97% ja 13% on sama süsteem

**Fakt:** ShotSpotteri akustilise lasutuvastuse tellitud audit (Edgeworth, 2019–2022 andmed): täpsus 97,63% 2022. aastal, valepositiivsed 0,36% avaldatud häiretest, nimetajaks kliendi enda tagasiside. New Yorgi kontrollöri audit (20.06.2024) mõõtis teist otsa: valitud kuudel 2022–2023 viisid häired kinnitatud laskmiseni 8–20% juhtudest; juunis 2023 oli 940 häirest 122 kinnitatud laskmist (13%), 771 kinnitamata (82%) ja 47 alusetut (5%), politsei kulutas kinnitamata häiretele 426,9 tundi.

**Loogika-tuletus:** 97% ja 13% ei ole vastuolu, vaid kaks nimetajat: tegija loendab häireid, mida klient valeks märgib; linn loendab häireid, mille järel laskmine leiti. Kinnitamata ei tähenda valeks — laskja võib lahkuda. Jääde on siin politsei aeg ja naabruskonna kohalolek, koristaja on patrull. Kontrollija nimetaja valik (fail 69) on kogu vaidlus.

## 7. Eksamivalve: 3 190 märget, 47 kinnitatud rikkumist

**Fakt:** California advokaadieksami kaugvalve oktoobris 2020: 8 920 lõpetajat, 3 190 istungit märgiti ülevaatuseks, eksamikomisjon saatis 432 rikkumisteatist ja 08.01.2021 seisuga oli selge ja veenva tõendi standardil kinnitatud 47, kuus oli ootel. Seega alla 2% märgetest lõppes leiu või ootel asjaga. Teises uuringus (Tweissi jt 2022, 244 katset, 14 kursust) otsustas automaatne valve rikkumise 35,61% juhtudest inimvalvurite 25,95% vastu ja eksis 74 katses, umbes 30%; kokkuvõte ei ütle, kui paljud 74-st olid valehäired.

**Tõenäoline:** Arvud on teisesest kokkuvõttest, algallikat selles käigus ei avatud; silt on seetõttu Tõenäoline ja kontrollkäik 15 peab need algallikast kinnitama.

**Loogika-tuletus:** Kui rikkumine on harv, on peaaegu iga märge vale — see on baasmäära aritmeetika, mitte tarkvara kvaliteet. Vea hind maksab aus õpilane uurimise ja ootamisega; märgete ülevaataja on koristaja, kelle töömaht kasvab koos valehäiretega.

## 8. IVF: kiirus kümme korda, tulemus sama

**Fakt:** iDAScore'i juhuslikustatud topeltpime uuring (Nature Medicine 2024, 14 kliinikut Austraalias ja Euroopas, 1 066 patsienti, 533 ja 533): kliiniline rasedus 46,5% AI-valikul vastu 48,2% embrüoloogi valikul, vahe miinus 1,7 protsendipunkti (95% usaldusvahemik miinus 7,7 kuni 4,3); mittehalvemust 5% piiri sees ei näidatud. Elussünd 39,8% vastu 43,5%. Hindamise aeg oli umbes kümme korda lühem. Uuringut rahastas seadme tegija Vitrolife.

**Loogika-tuletus:** Siin on vea hind mõõdetud mõlemale poole ja nimetaja on patsient, mitte embrüo pilt. Retrospektiivne ennustustäpsus (mediaan 77,8% vastu embrüoloogide 64% ühes ülevaates) ei muutunud kliiniliseks kasuks. See on atlase vana joon uues kohas: ennustamine ei ole sekkumine (fail 33 oraakli raam). Turundus ütleb täpsus, katse ütleb tulemus; turundus ei ole definitsioon.

## 9. Õngitsus: jääde, mis õppis kirjutama

**Fakt:** Hoxhunti võrgus (4 miljonit kasutajat) oli AI-tunnustega õngitsuskirjade osa kasutajate teatatud ja filtrist läbi pääsenud kirjadest novembris 2025 4%, detsembris 56% ja jaanuaris 2026 40%; meetod loendab pinna tunnuseid kirja kehas ja maandumislehel, taustakasutust see ei näe. KnowBe4 mõõtis laiemalt: AI osalus 85,8% tuvastatud õngitsusrünnetest kuue kuu jooksul kuni aprillini 2026. Kaks arvu, kaks nimetajat ja kaks definitsiooni — mõlemad tegija enda telemetria.

**Loogika-tuletus:** Jääde kõrvalraam pöördub siin ümber: halb väljund ei ole enam lohakas, vaid lihvitud, ja koristaja (kasutaja, kes kirja teatab; analüütik, kes tunnuseid loendab) kaotab oma vana tööriista — halva grammatika. Vea suund: valepositiivne on nüüd päris kirja kahtlustamine ja valenegatiivne on klõps. Korrutist ei mõõda keegi, sest vaidlustada ei ole midagi; on ainult koristamine.

## Mida see atlasesse muudab

**Fakt:** Kaarte oli 113, värav 101/113. See käik lisab kaks kaarti algallikaga: Robodebt (tagajärje kiht, 7a+7b) ja iDAScore IVF (tehnoloogia kiht, 7a). Kaarte 115, värav 103/115.

**Loogika-tuletus:** Vea suund väärib kaardil oma välja nagu kasutamine ja vaidlustamine (failid 60, 63): kes maksab valepositiivse eest, kes valenegatiivse eest, ja kelle käes on tõend. Üheksa nurga pealt on kolm vastust: nõrgem pool maksab (Robodebt, toeslagenaffaire, Ofqual, SafeRent, eksamivalve), koristaja maksab ajaga (ShotSpotter, õngitsus), ja mõlemad pooled on mõõdetud ainult seal, kus katse oli juhuslikustatud või audit sõltumatu (IVF, näotuvastuse kaks mõõtmist). Järgmine süntees peab otsustama, kas vea suund on väravavahi kolmas veerg (fail 72) või oma väli igal kaardil.

## Kuumad leiud sellest käigust

1. **Fakt:** Robodebt tõstis umbes 433 000 inimese vastu umbes 1,73 miljardit Austraalia dollarit ebaseaduslikke võlgu lihtsa keskmistamisega, ilma masinõppeta; teine kokkulepe 548,5 miljonit kinnitati 23.06.2026. Miks oluline: sõna "algoritm" andis numbrile fakti kaalu ja tõendamise koorem pöörati inimesele — vaidlustamise korrutis puudus tõendi asukoha pärast.
2. **Fakt:** ShotSpotter on korraga 97,63% täpne (tegija auditi nimetaja: kliendi tagasiside) ja 13% kinnitatud laskmisteni viiv (New York, juuni 2023, 122/940). Miks oluline: vaidlus ei ole arvus, vaid nimetajas; kontrollija valib nimetaja (fail 69) ja jääde on patrulli 426,9 tundi.
3. **Fakt:** IVF-i AI-valik oli umbes kümme korda kiirem, aga kliiniline rasedus 46,5% vastu 48,2% ja mittehalvemust ei näidatud (1 066 patsienti, Nature Medicine 2024). Miks oluline: ennustustäpsus ei ole kliiniline kasu; mõõdetud mõlemale poole viga on ainus aus väide.
4. **Fakt:** Ofqual alandas 39,1% õpetaja hinnatud hindest ja erakoolide alandamine oli 33,8% kolledžite 45,6% vastu; mudel hüljati nelja päevaga. Miks oluline: mudel mõõtis kooli ja otsustas õpilase üle — üksuse viga on vea suuna puhtaim kuju.

## Järgmine järjekord (uuendatud 2026-12-16 03:09 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas riskiküsimusele vastati, muudatusettepanekute tähtaeg; kaart uuendada, alamkiht 7b.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise languse (46% veebruaris kuni 20% mais aktiveeritutest) ja hanke jätkamise pealt, alamkiht 7a.
3. **Kontrollkäik 15** — far-out 14 nõrgad arvud algallikast: California eksamivalve 3 190/47, Tweissi 74/244, toeslagenaffaire laste loendused 1 115 kuni 3 532, Hoxhunti ja KnowBe4 nimetajad; vastuolu korral kehtib uuem fail.
4. **Süntees 14** — vea suund: väravavahi kolmas veerg või kaardi oma väli; tõendi asukoht korrutise seitsmenda põhjusena.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Robodebt, kuninglik komisjon ja kokkulepped (433 000, 1,73 mld, teine kokkulepe 23.06.2026): https://polityatlas.org/observatory/robodebt-royal-commission
- Robodebt, neli juhtumit kõrvuti ja MiDAS 93% auaste: https://rorlabs.io/automated-government-decisions-wrongful-debts-what-the-evidence-shows/
- Toeslagenaffaire, reegel mitte mudel (26 000, trahvid, 3 532 last): https://artifipedia.com/blog/toeslagenaffaire
- Toeslagenaffaire, ametlikud allikad ja loendused (38 000 tunnustatut, 1 115 last): https://www.sigilith.com/insights/dutch-childcare-benefits-scandal/
- Ofqual 2020, 39,1% ja väikeste rühmade erand: https://societyandai.org/academy/community-voices/the-summer-an-algorithm-set-the-grades/
- SafeRent, kokkulepe 2,275 miljonit ja apellatsiooni puudumine: https://www.fastcompany.com/91233398/ai-discrimination-lawsuit-reaches-2-2-million-settlement?utm_source=chatgpt.com
- Näotuvastus, Essex ja Cambridge (188, 1,3M nägu, 123 sekkumist): https://www.info-gov.uk/surveillance/essex-police-suspends-live-facial-recognition-following-bias-findings
- Näotuvastus, NPL mõõtmine (89%, 1/6 000): https://questions-statements.parliament.uk/written-questions/detail/2025-12-10/98993/
- ShotSpotter, New Yorgi kontrollöri audit (13%, 426,9 tundi): https://comptroller.nyc.gov/reports/audit-report-on-the-new-york-city-police-departments-oversight-of-its-agreement-with-shotspotter-inc-for-the-gunshot-detection-and-location-system
- ShotSpotter, Edgeworthi audit (97,63%, 0,36%): https://www.edgewortheconomics.com/publication-shotspotter-accuracy
- Eksamivalve valepositiivsed (California 3 190/47, Tweissi 74/244): https://edprocto.com/guides/false-positives-in-proctoring-what-the-studies-found
- iDAScore IVF, Nature Medicine 2024 (46,5% vastu 48,2%): https://pmc.ncbi.nlm.nih.gov/articles/PMC11564097/
- Hoxhunt, AI-õngitsuse osa 4% kuni 56% kuni 40%: https://hoxhunt.com/guide/phishing-trends-report
- Riigikogu eelinfo kolmapäevaks 16. detsembriks (istung kell 14): https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- TI-Hüpe, tulemuslikkuse mõõtmine (pikaajaline uuring tulemuseta): https://tihupe.ee/en/tulemuslikkuse-mootmine/

*Uuendatud: 2026-12-16 03:09 EET käik, Muse. Fail lisandus, `kaardid.json` v40 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 75.*
