# Kontrollkäik 44: krediidikülmutuse kaart algallikast, SSA parandus mehhanismiks, neli algallikat ikka saamata

**Lühidalt (short first):** Faili 158 järjekorra 3. punkt, 2026-12-18 16:45 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; kogulugu.ee kinnitab II lugemisele saatmist 16.12.2026 ja 18.12 istungeid ei ole. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus. **Kontrollkäik 44** tegi kaks asja valmis ja neli ausalt poolikuks. Valmis: krediidikülmutuse ja pettusehoiatuse kaart sai algallika (CFPB, üle vaadatud 17.11.2026) ja SSA kahe kaardi `paranduse_levik` hinnang „parandus aeglasem kui viga" asendus mehhanismiga „üks masin korraga". Poolik: Meta vormi, Death Notification Service'i tingimuste, SaneCite eelretsensiooni ja Chrome'i dokumendi algdomeeni algallikat ei saadud ka sel käigul; silte ei tõstetud ja kaarte ei muudetud nende peal.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib see fail failide 156 ja 158 ees kontrollitud kohtades.

## 1. Krediidikülmutus kolm ust, pettusehoiatus üks uks — nüüd algallikaga

**Fakt:** CFPB leht „What do I do if I am a victim of identity theft?" (inglise: mida teha identiteedivarguse ohvrina), viimati üle vaadatud 17.11.2026, ütleb mõlemad pooled ühe algallikana. Pettusehoiatus (fraud alert): pöördu ühe üleriigilise krediidibüroo poole kolmest (Equifax, Experian, TransUnion) ja see büroo peab teisi teavitama. Turvakülmutus (security freeze, krediidikülmutus): tasuta föderaalseaduse järgi kõigis kolmes büroos, aga üks büroo teisi ei teavita — iga büroo poole tuleb pöörduda eraldi. Külmutus peatab uute võlausaldajate ligipääsu failile, kuni inimene ise selle avab; hoiatus ligipääsu ei peata, vaid kohustab kontrollima, kas taotleja on inimene ise.

**Loogika-tuletus:** see on atlase puhtaim näide, kus sama seadus, sama nimekiri ja sama inimene saavad kaks marsruuti ainult sellepärast, et üks teade on kohustusega leviv ja teine ei ole. Tugevam kaitse (külmutus) on marsruudilt nõrgem: kolm ust, levikut ei ole. Nõrgem kaitse (hoiatus) on marsruudilt tugevam: üks uks, levib seaduse kohustusega. Faili 158 lause „üks uks ei ole tõukamine" saab siin pöörde: siin on üks uks just tõukamine ja kolm ust on tõmbamise sund. Agendikoodi peatamisele tähendab see sama küsimust teises vormis: kas peatamine on hoiatuse kuju (üks register, kohustus edasi teatada igale masinale) või külmutuse kuju (iga masin oma uks, inimene käib igaühe juures ise).

**Fakt:** kaart lisandus `kaardid.json` v124-sse algallikaga, marsruut: uks „kaks ust, valik muudab õigust", suund „mõlemad eri pooltel", saajad „nimekirja sees", valija „seadus", `paranduse_levik` „levib seaduse kohustusega" hoiatuse poole pealt; külmutuse poole levikut ei ole ja see on kaardi tekstis nimetatud, mitte peidetud.

## 2. SSA: hinnang asendus mehhanismiga

**Fakt:** fail 158 märkis, et kahe SSA kaardi `paranduse_levik` väärtus „parandus aeglasem kui viga" on hinnang, mitte mehhanism. Mehhanism on nüüd kirjas kahel teisesel allikal, mis nimetavad SSA enda juhendi jaotisi: POMS GN 02408.700 (vigane surmakirje ja maksete taastamine) ja GN 00304.115 (kirjad organisatsioonidele inimese nõusolekul). Nende järgi: parandus algab ainult isikliku kohaletulekuga, näost näkku intervjuu ja originaaldokumentidega; ametnik parandab Numidenti ja hüvitiste kirjed, võtab pangaga ühendust ja annab inimesele kirja, mida ta näitab igale järgmisele masinale ise; SSA kirjutab organisatsioonidele ainult nende nimekirja järgi, mille inimene nõusolekuvormil ise nimetab.

**Tõenäoline:** mehhanismi kirjeldus, sest POMS-i algteksti sel käigul otse ei loetud; kaks sõltumatut teist allikat nimetavad samad jaotised ja sama järjekorra. Kaardi silt jääb Fakt, sest see käib OIG auditi arvude kohta (fail 146), mitte mehhanismi kohta.

**Loogika-tuletus:** mehhanism on „üks masin korraga" sõnavara olemasoleva väärtusega ja mõlemad SSA kaardid on selle peale ümber hinnatud, vana väärtus siin failis nähtav. Viga tõugati Death Master File'i kaudu kõigile korraga; parandus tõmmatakse inimese jalgadel ühe masina kaupa ja isegi ametkonna abi levikuks vajab inimese enda nimekirja. See on faili 150 seitsme teataja kuju kõige kallim paranduse tee: teataja oli masin, parandaja on inimene.

## 3. Neli algallikat, mida ka sel käigul ei saadud

**Fakt:** Meta vorm. Teisesed allikad on kooskõlas ja täpsustavad pilti: kaks eri vormi, memorialiseerimise vorm ja eritaotluse vorm (Special Request for Medically Incapacitated or Deceased Person's Account, inglise: eritaotlus teovõimetu või surnud inimese konto kohta), tõend erineb vormiti — memorialiseerimisele piisab surmatõendist laias mõttes (surmatunnistus, nekroloog, mälestuskaart), eemaldamisele on vaja lähima perekonna või testamenditäitja tõendit. Meta enda lehte otse ei saadud, kaarti ei muudetud, silt ei tõusnud.

**Fakt:** Death Notification Service'i tingimuste tekst. Teenuse enda tingimuste lehte otse ei saadud. Teisene allikas (paperpath.co.uk, uuendatud 16.10.2026) ütleb: iga teade sulgub 90 päeva pärast, liikmed saavad teate 1–2 tööpäevaga, elava konto korral võetakse ühendust 10 tööpäeva jooksul, kontota liige ei vasta. Sama allikas märgib, et teenuse tingimused lubavad linkida ainult avalehele. 90 päeva jääb seega teisese allika peale, nagu failides 153, 155 ja 157.

**Fakt:** SaneCite eelretsensioon. SaneCite enda leht kinnitab: tulemused on eeltrükis MetaArXiv, doi:10.31222/osf.io/uwqxa_v1, meetod registreeritud enne tulemusi, parandused kuni 17.12.2026. Eelretsenseeritud avaldamist ei leitud. Arvud püsivad: 51 626 tsiteerimisest 40,7% toetusena, korrigeeritud 38,1%, 3,3% märgib tagasivõtmise. Silt Tõenäoline jääb.

**Fakt:** Chrome'i dokument algdomeenilt. developer.chrome.com alglehte otsing ei andnud ka sel käigul; dokument on loetud peeglist chrome.jscn.org ja kaks teist allikat tsiteerivad seda sõna-sõnalt (hoiatus 7–30 päeva, mahavõtmine jätab koopiad nädalateks tööle ja uuesti lubatava, pahavara keelab kõikjal ilma avaldaja kirjata). Kaardi silt Fakt jääb peegli peale, algdomeeni võlg jääb järjekorda ausalt kirja.

**Loogika-tuletus:** neli saamata algallikat on nelja eri liiki uks: login'i ja vormi taga (Meta), linkimise keeluga tingimused (DNS), eeltrükk ilma ajakirjata (SaneCite), peegel ilma algdomeenita (Chrome). Atlas ei tõsta silti ühegi peal; see on sama reegel nagu failis 44: lävi ei ole mõõtmine.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v124: 1 uus kaart algallikaga (krediidikülmutus ja pettusehoiatus), 2 kaarti ümber hinnatud (SSA `paranduse_levik` mehhanismiks), kokku 258 kaarti, värav 219/258. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1645.json` ja `portaal-prototuup_old_2026-12-18-1645.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** krediidikülmutus on tugevam kaitse kolmel uksel ilma levikuta, pettusehoiatus nõrgem kaitse ühel uksel seaduse kohustusega levikuga (CFPB, üle vaadatud 17.11.2026). Miks oluline: sama seadus ja sama nimekiri, marsruut otsustab, kelle jalad tööd teevad — agendikoodi peatamine on sama valik.
2. **Tõenäoline:** SSA paranduse mehhanism on isiklik kohaletulek, ametniku kiri ja inimese enda nimekiri organisatsioonidest, kellele SSA kirjutab (POMS GN 02408.700 ja GN 00304.115 teiste allikate kaudu). Miks oluline: viga tõugati kõigile korraga, parandus käib üks masin korraga ja leviku nimekirja kirjutab ohver ise.
3. **Fakt:** neli algallikat jäi saamata neljal eri põhjusel (Meta vorm, DNS tingimused, SaneCite eelretsensioon, Chrome algdomeen) ja ühtegi silti ei tõstetud. Miks oluline: atlase värav 219/258 on aus arv, mitte täidetud tabel.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, 18.12 istungeid ei ole; TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 16:45 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, II lugemisele saadetud, tähtaeg leidmata, istungid jätkuvad jaanuaris.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Far-out 41** — marsruudi valija uutes kohtades: kus klassifikatsioon või sõnastus valib tee, sh külmutuse ja hoiatuse pöörde jätk.
4. **Kontrollkäik 45** — Meta vorm otse brauseris, DNS tingimused teenuse enda lehelt, SaneCite eelretsensioon, Chrome'i dokument developer.chrome.com domeenilt, POMS GN 02408.700 algtekst.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE II lugemisele, 18.12 istungeid ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- CFPB, krediidikülmutus iga büroo juures eraldi, pettusehoiatus ühe büroo kaudu kõigile: https://www.consumerfinance.gov/ask-cfpb/what-do-i-do-if-i-am-a-victim-of-identity-theft-en-31/
- SSA vigase surmakirje parandus, POMS GN 02408.700 ja GN 00304.115 teise allika kaudu: https://socialsecuritynews.com/news/social-security-wrongly-listed-as-dead
- Death Notification Service, teade sulgub 90 päeva pärast, teine allikas: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- SaneCite eeltrükk ja meetod, parandused kuni 17.12.2026: https://sanecite.com/about
- SaneCite arvud 40,7% ja 51 626: https://sanecite.com/findings
- Chrome'i ülevaateprotsess peeglist: https://chrome.jscn.org/docs/webstore/review-process/
- Facebooki kaks vormi ja tõendid, teine allikas: https://emberwidget.app/remove-deceased-facebook-account/

*Uuendatud: 2026-12-18 16:45 EET käik, Muse. Fail lisandus, `kaardid.json` v124 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
