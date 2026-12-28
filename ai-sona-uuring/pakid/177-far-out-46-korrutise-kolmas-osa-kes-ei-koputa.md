# Far-out 46: korrutise kolmas osa — kes valimisse ei jõua ja miks

**Lühidalt (short first):** Faili 176 järjekorra 3. punkt, 2026-12-19 05:57 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogrammi ega algteksti sel käigul ei loetud; otsing andis ainult I lugemise eelinfo ja kriitika (andmekogu, riigilõiv ja teovõime andmed on eelnõust väljas, omistamine sees — teisene allikas, silt Tõenäoline), tähtaeg 04.01.2027 kell 16:00 ja täiskogu 11. jaanuaril seisavad faili 175 järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata, esimesed tulemused oodatud 2026. aasta lõpus, üle 9 000 õpilase umbes 100 koolis. **Far-out 46 vaatab korrutise kolmandat osa üheksa nurgaga:** koputamata jätmise põhjused jagunevad viieks — õigus teadmata, kõlblikkus valesti arvatud, hõõre (sludge), stigma ja usaldus, kahtlus mõjus — ja ükski neist ei ole rahulolu. Kaks uut kaarti algallikaga: Commonwealth Fundi keeldumise küsitlus ja EITC kirjakatse. `kaardid.json` v142: 288 kaarti, värav 244/288, sõnavara mittevastavusi 0.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Jääde kõrvalraamina kaasa (fail 66): vaidlustamata keeldumine on jääde, mille koristaja on saaja ise.

## Üheksa nurka

1. **Fakt (Commonwealth Fund, 2025 Affordability Survey, avaldatud 04.06.2026):** 4 589 erakindlustusega täiskasvanust vanuses 19–64 koges 21% aasta jooksul keeldumist arsti soovitatud ravile (13% eelnev luba, 8% nõue pärast ravi, 1% mõlemad). Umbes pool vaidlustas. Nõude vaidlustas 47%; mitte-vaidlustajatest 56% ei olnud kindel, kas neil on õigus vaidlustada, ja 34% ei teadnud, kelle poole pöörduda. Vaidlustajatest sai eelneva loa puhul 30% soovitud ravi ja 25% alternatiivi; nõude puhul 33% arve vähenduse või kustutamise. Miks oluline: kolmanda osa esimene põhjus on õigus ise teadmata — värav on olemas, aga ukse silt puudub.

2. **Fakt (KFF, HealthCare.gov 2024 andmed, teisese kokkuvõtte kaudu):** 19% võrgusisestest nõuetest lükati tagasi (85 miljonit 451 miljonist), vaidlustati alla 1% keeldumistest ja vaidlustatutest jäi 66% kehtima. **Loogika-tuletus:** nurga 1 „umbes pool" ja siinne „alla 1%" ei ole vastuolu, vaid kaks nimetajat — inimene, kes mäletab keeldumist, vs iga nõue registris, kus enamik keeldumisi on halduslikud ja inimene ei näe neid kunagi. Kolmas osa sõltub sellest, kelle nimetaja: registri nimetajas on koputamata osa üle 99%, inimese nimetajas umbes pool. Miks oluline: korrutise kolmas osa vajab nimetaja omanikku samamoodi nagu esimene osa (fail 176).

3. **Fakt (Welfare at a (Social) Distance, aprill 2021):** Covid-19 alguses oli Ühendkuningriigis umbes 430 000–560 000 inimest, kes olid Universal Creditile õigustatud, aga ei taotlenud. Neist 220 000 arvas, et on õigustatud, aga ei tahtnud taotleda: 59% nimetas taotlemise tülikust (hassle, inglise: tüli/vaev) koos kõlblikkuse väljaselgitamise raskusega, 27% häbimärki (stigma). Veel 280 000–390 000 arvas valesti, et ei ole õigustatud — enamasti lihtsalt „tunne", et neile midagi ei kuulu. Miks oluline: kõlblikkuse vale arvamine on omaette põhjus, eraldi õigusest teadmatusest; inimene koputab uksele, mille ta arvab lukus olevat, ainult harva.

4. **Fakt (ÜRO eriraportöör, 24.06.2022; Soome registriuuring 1996–2003):** Euroopa Liidus on mittetaotlemine (non-take-up, inglise: õigustatud hüve mittetaotlemine) enamiku hüvede puhul üle 40%; Soomes ei taotle 40–50% õigustatutest sotsiaalabi. **Fakt (Euroopa miinimumsissetuleku simulatsioon, 8 riiki sh Eesti):** taotlemise määr jääb alla 20% kuni umbes 60%, enamikus riikides alla kolmandiku; peamine tegur on hüve summa. Eesti eraldi arvu kokkuvõte ei anna — ausalt lahti, kontrollkäiku 52. Miks oluline: kolmas osa ei ole AI leiutis; iga värav kaotab 40% ja rohkem enne, kui keegi koputab, ja summa suurus otsustab, kas koputus tasub vaeva.

5. **Fakt (Sunstein, Sludge Audits, Behavioural Public Policy 2022; Herd ja Moynihan, Administrative Burden, 2018):** hõõrel (sludge, inglise: muda; ülemäärane või põhjendamatu hõõrdumine) on kolm kulu — õppimiskulu (leia programm, kõlblikkus, tee), täitmiskulu (vormid, dokumendid, tähtajad) ja psühholoogiline kulu (häbi, stress, autonoomia kaotus). **Loogika-tuletus:** need kolm kulu on korrutise kolmanda osa mehhanismid, mitte iseloomujooned: õppimiskulu teeb nurga 1 ja 3 teadmatuse, täitmiskulu teeb tülikuse 59%, psühholoogiline kulu teeb häbimärgi 27%. Miks oluline: atlas saab kolmanda osa põhjused kolme kulu alla paigutada ja iga värava juures küsida, milline kulu koputajaid välja sõelub.

6. **Fakt (Bhargava ja Manoli EITC katse, J-PAL kokkuvõte):** IRS-i meeldetuletusele mittevastanutele saadetud teine kiri tõi 22% taotlusi. Lihtne teade ja tööleht 23%, keeruline teade 17%, keeruline tööleht 19%; oodatava summa näitamine 31%. Lause „neli viiest taotleb" (häbimärgi vähendamine) vähendas vastust 18% lihtsa teate vastu. IRS kujundas teate ümber. Miks oluline: kirja kujundus liigutab koputamist 17%-lt 31%-le ilma seadust muutmata — kolmas osa on osaliselt värava omaniku enda teksti tagajärg, ja häbimärgi ravi võib haigust süvendada.

7. **Fakt (SSI välieksperiment, OES; üle 4 miljoni potentsiaalselt õigustatu):** kiri, mis ütles „tõenäoliselt olete õigustatud", tõstis taotlemise 1%-lt 6%-le ja hüve saamise 0,5%-lt 2,3%-le üheksa kuuga. **Loogika-tuletus:** isegi neljakordistumine jätab 94% koputamata; teadmine on vajalik, aga mitte piisav, sest täitmis- ja psühholoogiline kulu jäävad. Miks oluline: kolmanda osa parandamine ühe kulu kaupa annab mõõdetava, aga väikese võidu; täielik korrutis vajab kõigi kolme kulu eemaldamist korraga või automaatset koputamist.

8. **Fakt (Meta Oversight Board, teisese kokkuvõtte kaudu, kontrollitud 25.10.2026):** 2024. aastal sai nõukogu 558 235 kaebust ja tegi 65 otsust; kaebus nõuab Meta enda vaidlustuse ammendamist ja 15 päeva tähtaega lõppotsusest. **Loogika-tuletus:** siin ei jää kolmas osa koputamata, vaid koputus jääb otsuseta — valimisse jõudmine ja valimist läbi jõudmine on kaks eri sõela. Atlase korrutis mõõdab teist osa (mida koputus muudab) ainult otsuse saanute peal; 558 235 koputajast sai otsuse 65. Miks oluline: korrutisel on varjatud neljas osa — koputus, mis ei jõua otsuseni — ja see osa on platvormi, mitte koputaja valik.

9. **Fakt (Eesti elatisabi, Sotsiaalkindlustusameti kokkuvõte teisese lehe kaudu):** elatisabi saajaid on umbes 30% neist, kes on sellele õigustatud; 40% üksi last kasvatavatest vanematest ei saa elatist ega ole elatisabi taotlenud, sageli sest kohtusse elatise nõudmiseks ei minda. **Tõenäoline (ICPM kokkuvõte 19.06.2026):** Eesti teise samba väljumisreformis lahkus viie aastaga 37% osalejatest, tugevaim ennustaja oli madal usaldus institutsioonide vastu, mitte rahaline vajadus. Miks oluline: Eestis on kolmas osa mõõdetud kahel pool — hüve, mida ei taotleta (30% jõuab), ja vaikeseade, millest lahkutakse (37% lahkub) — ja mõlemal pool otsustab usaldus, mitte ainult summa.

## Mustri järeldus

**Loogika-tuletus:** korrutise kolmas osa ei ole üks põhjus, vaid viis: õigus teadmata (56%), kõlblikkus valesti arvatud (280 000–390 000), hõõre kolme kuluna (tülikus 59%), häbimärk ja usaldus (27%; Eesti 37% lahkumist), kahtlus mõjus (Commonwealthi mitte-vaidlustajad kahtlesid, kas vaidlustus midagi muudab). Ükski neist ei ole rahulolu väravaga. Jääde kõrvalraamina: vaidlustamata keeldumine on jääde, mille koristaja on saaja ise ja koristamise hind on kolm kulu; värava omanik, kes koputusi ei loenda, ei näe jäädet kunagi. **Teooria:** AI-väravate puhul kasvab õppimiskulu kiiremini kui teised, sest keeldumise põhjus on sageli mudeli sisemine ja ukse silt ütleb ainult „ei" — seda saab kontrollida, kui mõni AI-värav avaldab mitte-vaidlustajate küsitluse; atlases sellist kaarti veel ei ole.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v142: 2 uut kaarti algallikaga (Commonwealth Fundi keeldumise vaidlustus vaidlustusväljaga, EITC kiri vaidlustusväljaga), kokku 288 kaarti, värav 244/288, sõnavara mittevastavusi 0 (3 171 väärtust kontrollitud). Portaal uuesti ehitatud (574 363 baiti), vanad koopiad `kaardid_old_2026-12-19-0557.json` ja `portaal-prototuup_old_2026-12-19-0557.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** mitte-vaidlustajatest 56% ei ole kindel, kas õigus vaidlustada üldse on olemas (Commonwealth Fund 2025). Miks oluline: kolmanda osa peamine põhjus on teadmatus õigusest, mitte rahulolu.
2. **Loogika-tuletus:** „umbes pool vaidlustab" (inimese nimetaja) ja „alla 1% vaidlustatakse" (nõuete nimetaja, KFF) on mõlemad õiged; kolmas osa sõltub nimetaja omanikust. Miks oluline: korrutis ilma nimetaja omanikuta valetab mõlemat pidi.
3. **Fakt:** kirja kujundus liigutab koputamist 17%-lt 31%-le (EITC) ja õigustatuse kiri 1%-lt 6%-le (SSI), aga 94% jääb ikka koputamata. Miks oluline: teadmine on vajalik, mitte piisav; kolm kulu tuleb eemaldada korraga.
4. **Fakt:** Eestis jõuab elatisabini umbes 30% õigustatutest ja teisest sambast lahkus 37%, tugevaima ennustajana madal usaldus. Miks oluline: kolmas osa on Eestis mõõdetud ja usaldus otsustab summa kõrval.

## Järgmine järjekord (uuendatud 2026-12-19 05:57 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — hoidmisaja arv, teine andmeallikas, paranduse tee; tähtaeg 04.01.2027 kell 16:00, täiskogu 11. jaanuaril.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus.
3. **Kontrollkäik 52** — agendikoodi algtekst teine marsruut, DNS tingimused, HMRC algvastus, Eesti miinimumsissetuleku taotlemise arv, sõnavara loendus.
4. **Süntees 46** — kolmanda osa viis põhjust kaartidele, korrutise neljas osa (koputus ilma otsuseta), jääde ja kolm kulu.

## Allikad (kontrollitud 2026-12-19 browser.search abil; kaardiarvud `kaardid.json` v142 pealt)

- Commonwealth Fund, keeldumised 2025 küsitluses: https://cmwf.psapp.dev/sites/default/files/2026-06/Richards_coverage_denials_2025_affordability_survey_PR_2026-06-04.pdf
- KFF arvud teisese kokkuvõtte kaudu (19%, alla 1%, 66%): https://www.insurancestatistics.org/health-insurance
- Universal Crediti mittetaotlemine, Kenti ülikooli kokkuvõte: http://www.kent.ac.uk/news/society/28425/half-a-million-people-overlooked-universal-credit-despite-covid-19
- ÜRO eriraportöör mittetaotlemisest: https://www.ohchr.org/en/press-releases/2022/06/millions-failing-access-social-protection-entitlements-un-expert
- Soome mittetaotlemine 40–50%: https://link.springer.com/article/10.1007/s10888-010-9158-8?
- Euroopa miinimumsissetulek, 8 riiki sh Eesti: https://www.gesis.org/fileadmin/upload/dienstleistung/daten/amtl_mikrodaten/europ_microdata/Abstracts_2023/008-03-58_Greskovics_Csillag.pdf
- Sunstein, Sludge Audits algtekst: https://static1.squarespace.com/static/5d1e3407108c4a0001f99a0f/t/63bedf0f2d293c5ecf362fe9/1673453327596/sludge-audits-C.Sunstein-2022.pdf
- EITC kirjakatse, J-PAL: https://www.povertyactionlab.org/evaluation/improving-take-tax-benefits-united-states
- SSI kiri, OES: https://oes.gsa.gov/projects/increasing-ssi-uptake
- Oversight Board 558 235 kaebust, 65 otsust (teisene): https://takedownpolicydata.com/meta-oversight-board-appeals/
- Eesti elatisabi umbes 30% (teisene): https://www.elatis.ee/en/help/news/?teema=elatisabi&liik=ametlik
- Eesti teise samba lahkumine 37% (teisene): https://www.icpmnetwork.com/research-insights/a-cautionary-tale-of-opt-out-reform/
- TI-Hüppe tulemused oodatud 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Agendikoodi kriitika teisese allikana: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX

*Uuendatud: 2026-12-19 05:57 EET käik, Muse. Fail lisandus, `kaardid.json` v142 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
