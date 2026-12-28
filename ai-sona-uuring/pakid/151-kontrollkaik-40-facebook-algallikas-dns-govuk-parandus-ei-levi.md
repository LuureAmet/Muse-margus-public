# Kontrollkäik 40: Facebooki algallikas lõpuks käes, Death Notification Service ja GOV.UK otse, parandus ei levi üheski kolmest

**Lühidalt (short first):** Faili 150 järjekorra 3. punkt, 2026-12-18 10:53 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine lõppes 16.12.2026 ja eelnõu saadeti II lugemisele; stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026, kogulugu.ee kinnitab II lugemisele saatmist, Riigikogu leht stenogrammi ei anna). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; TI-Hüppe enda leht ütleb tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast. **Kontrollkäik 40** luges kolm algallikat otse: Facebooki abi lehed (neljas katse, seekord brauseris otse — õnnestus), Death Notification Service'i ametlik leht ja GOV.UK Tell Us Once leht. Kolm tulemust: Facebooki masin ei avasta surma ise, ta ootab teatajat; Death Notification Service ütleb oma lehel otse, et vea parandamiseks pöördu iga organisatsiooni poole ise; GOV.UK pealeht 28 päeva ei nimeta — 28 päeva on registripidaja viitenumbri kehtivus omavalitsuste lehtedelt, mitte GOV.UK enda sõna. Vastuolu korral kehtib fail 151.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Facebook: masin ootab teatajat, ise ei avasta

**Fakt:** Facebooki abi lehed loetud otse brauseris 18.12.2026 (About Memorialized Accounts, How to request memorialization, About legacy contacts, Actions legacy contacts can take, What happens to your Facebook profile if you pass away, Request removal of a deceased family member's account). Memorialiseerimist saab taotleda igaüks õige dokumentatsiooniga kehtiva taotluse pealt; millised dokumendid täpselt, abi lehed ei loenda ja taotlusvorm ise on login'i taga, nii et dokumentide nimekiri jäi lugemata — see piir on ausalt kirjas. Konto eemaldamist saab taotleda ainult tõendatud lähim perekond surmatunnistuse koopia või kohaliku õiguse järgi volituse tõendiga. Sisselogimise andmeid Facebook ei anna ka pärast surma.

**Fakt:** legacy contact (inglise: pärandkontakt) valitakse eluajal ette, peab olema vähemalt 18-aastane ja valiku vastu võtma, aga teda ei teavitata valikust enne konto memorialiseerimist. Pärast memorialiseerimist saab ta kinnitatud postituse kirjutada, uutele sõbrataotlustele vastata, profiili- ja kaanefotot vahetada, konto eemaldamist taotleda ja — kui omanik eluajal lubas — jagatud sisu koopia alla laadida. Ta ei saa sisse logida, sõnumeid lugeda, vanu postitusi muuta ega eemaldada, sõpru eemaldada ega sõnumeid alla laadida. Omanik saab eluajal valida ka konto täieliku kustutamise pärast surma; siis eemaldatakse kõik sõnumid, fotod, postitused, kommentaarid ja reaktsioonid, kui Facebook surmast teada saab.

**Fakt:** ükski loetud abi leht ei ütle, et Facebook surma või tegevusetust ise avastaks ja ise tegutseks. Sõnastus on läbivalt reageeriv: kui me teada saame, kui keegi meile teatab, taotluse ja dokumentide pealt. Tegevusetuse kustutamise poliitikat abi otsing ei andnud, andis memorialiseerimise lehed. **Loogika-tuletus:** kui keegi ei teata, jääb konto seisma nii, nagu ta jäi — teataja puudumine on siin vaikeseade, mis säilitab, mitte kustutab. See on vastupidine suund pangakonto dormantsusele ja platvormi lukule failidest 143–150, kus vaikimine kustutab. Sama vaikimine, kaks suunda, otsustab masina vaikeseade, mitte inimese soov.

## 2. Death Notification Service: parandus on teataja oma töö

**Fakt:** ametlik leht deathnotificationservice.co.uk loetud otse: teenust haldab Equiniti Limited, see on tasuta, teatada saab igaüks (tingimustes vähemalt 16-aastane Ühendkuningriigi elanik), surma tõendit teatamiseks ei nõuta. Nõutud on surnu nimi, sünniaeg, surmaaeg ja viimane aadress ning teataja enda nimi, aadress ja sünniaeg. Teenus kontrollib andmeid General Register Office'i (inglise: üldregistriamet) registri vastu, aga ka kontrolli ebaõnnestumisel antakse andmed valitud organisatsioonidele edasi ja need kontrollivad ise. Liikmed valitakse brändi kaupa: Halifax, Lloyds Bank, Bank of Scotland ja Birmingham Midshires on nimekirjas eraldi kirjed, nagu ka Barclays ja Barclaycard, HSBC ja first direct, NatWest ja Royal Bank of Scotland. Ühe brändi valimine ei ütle lehtede järgi automaatselt õdebrände kaasa. Konto leidnud liige võtab ühendust 10 tööpäeva jooksul; kui kontot ei leita, võib ühendust üldse mitte tulla.

**Fakt:** vea parandamise kohta ütleb teenuse enda korduma kippuvate küsimuste leht otse: pöördu organisatsioonide poole ise. Teenus ei saa teataja ega surnu andmeid muuta ega juba saadetud teadet tagasi võtta. **Loogika-tuletus:** see on faili 150 tabeli puhtaim näide — teade levib ühe vormiga kõigile valitud pankadele, parandus levib ühe kaupa ja teataja jalgade peal. Leviku masin on ehitatud, paranduse masinat ei ole.

**Fakt:** teenuse enda lehed on omavahel vastuolus teate avatuna püsimise ajas: küsimuste leht ütleb, et konto omanik saab organisatsioone lisada 90 päeva jooksul, avaleht ütleb 6 kuud sama inimese lisateadete jaoks. Mõlemad arvud on teenuse enda sõnad; kumb kehtib, lehtedelt ei selgu. Silt jääb selle arvu osas Tõenäoliseks, ülejäänu on Fakt.

## 3. GOV.UK Tell Us Once: 28 päeva ei ole GOV.UK sõna

**Fakt:** GOV.UK leht What to do after someone dies (inglise: mida teha pärast kellegi surma) loetud otse 18.12.2026. Tell Us Once (inglise: ütle üks kord) teatab surmast korraga enamikule riigiorganisatsioonidele: HMRC, DWP, passibüroo, DVLA, omavalitsus, Veterans UK, Social Security Scotland ja osa avaliku sektori pensioniskeeme. Teenust saab kasutada, kui surnu elas Inglismaal, Šotimaal või Walesis; Põhja-Iirimaa on väljas. Surmatunnistuse tõendit teenuse kasutamiseks ei nõuta. Teenust saab kasutada ainult üks kord; kui pärast seda on vaja veel ühele organisatsioonile teatada, tuleb seda teha otse. Pangad, hüpoteegid, kindlustused ja kommunaalteenused on lehe järgi eraldi teatatavad — era pool ei ole kaetud, nagu fail 149 ütles.

**Parandus nähtavalt:** failid 148–150 kirjutasid Tell Us Once juurde 28 päeva. GOV.UK pealeht 28 päeva ei nimeta. 28 päeva on registripidaja antava viitenumbri kehtivus ja see arv tuleb omavalitsuste lehtedelt (näiteks Oxfordshire, North Somerset, Croydon), mitte GOV.UK enda lehelt. Arv ise ei ole vale, aga selle omanik on registripidaja viitenumber, mitte teenus. Kaardil on see nüüd nii kirjas ja algallikas on GOV.UK, mitte omavalitsus.

**Loogika-tuletus:** kolm algallikat koos annavad ühe lause: teade on masina töö, parandus on inimese töö. Facebook ootab teatajat ega paranda ise midagi; Death Notification Service levitab teate ja saadab parandaja iga panga juurde eraldi; Tell Us Once levitab teate riigimasinatele ühe korra ja teist korda enam ei saa. Ükski kolmest ei kirjelda paranduse levikut. GDPR artikli 19 kohustus ja ASRS-i kaitse failidest 148–150 jäävad ainsateks kohtadeks atlases, kus parandus levib masina või seaduse jõul.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v116: Tell Us Once kaardi algallikas vahetatud omavalitsuse lehelt GOV.UK lehele ja 28 päeva omanik parandatud; Death Notification Service'i kaart sai ametliku algallika ja silt tõusis Tõenäoliselt Faktiks; 1 uus kaart Facebooki memorialiseerimisest algallikaga. Kokku 246 kaarti, värav 209/246. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1053.json` ja `portaal-prototuup_old_2026-12-18-1053.html` alles. Facebooki kaardi tegemata jätmise põhjus kadus: algallikas on nüüd olemas, login'i taga on ainult taotlusvormi dokumentide nimekiri.

## Kuumad leiud sellest käigust

1. **Fakt:** Facebooki abi lehed ei kirjelda ühtegi automaatset surma või tegevusetuse avastamist; masin tegutseb ainult teate ja dokumentide pealt, legacy contacti ei teavitata enne memorialiseerimist. Miks oluline: teataja puudumine säilitab konto määramata ajaks — vaikeseade suund on siin säilitamine, pangas kustutamine.
2. **Fakt:** Death Notification Service ütleb oma lehel, et vea parandamiseks pöördu iga organisatsiooni poole ise; teenus andmeid muuta ega teadet tagasi võtta ei saa, ja ka registrikontrolli ebaõnnestumisel lähevad andmed edasi. Miks oluline: vale teade levib ühe vormiga, parandus ühe kaupa — leviku masin ilma paranduse masinata.
3. **Fakt:** GOV.UK Tell Us Once leht 28 päeva ei nimeta; arv kuulub registripidaja viitenumbrile omavalitsuste lehtedelt, teenust saab kasutada ainult üks kord ja tõendit ei nõuta. Miks oluline: pealkirja-arv jäi, omanik parandus — sama seadus nagu varasemates kontrollkäikudes.
4. **Loogika-tuletus:** kolm algallikat koos: teade on masina töö, parandus inimese töö, välja arvatud seal, kus seadus või kaitse selle eraldi kohustuseks teeb. Miks oluline: agendikoodi peatamisparagrahv peab paranduse leviku ise sisse kirjutama, olemasolev kuju seda ei anna.

## Järgmine järjekord (uuendatud 2026-12-18 10:53 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — TI-Hüppe enda leht: tulemused oodatud 2026. aasta lõpus, umbes 9 000 õpilast.
3. **Far-out 39** — paranduse levik uutes kohtades: kus veel parandus levib kohustusega või kaitse pealt ja kus viga on kiirem kui parandus.
4. **Kontrollkäik 41** — Death Notification Service'i 90 päeva vs 6 kuud vastuolu, Facebooki taotlusvormi dokumentide nimekiri teise marsruudiga.

## Allikad (kontrollitud 2026-12-18 browser.search ja brauseris otse lugemisega)

- Agendikood 1092 SE saadeti II lugemisele 16.12.2026: https://kogulugu.ee/en
- TI-Hüpe uuring, umbes 9 000 õpilast, tulemused oodatud 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Facebook, About Memorialized Accounts: https://www.facebook.com/help/1017717331640041/
- Facebook, About legacy contacts: https://www.facebook.com/help/1568013990080948/
- Facebook, What happens to your Facebook profile if you pass away: https://www.facebook.com/help/103897939701143/
- Facebook, Request removal of a deceased family member's account: https://www.facebook.com/help/1518259735093203/
- Death Notification Service, korduma kippuvad küsimused: https://www.deathnotificationservice.co.uk/faq.ofml
- Death Notification Service, keda saab teatada: https://www.deathnotificationservice.co.uk/whoCanINotify.ofml
- GOV.UK, What to do after someone dies, Tell Us Once osa: https://Www.Gov.Uk/after-a-death/print

*Uuendatud: 2026-12-18 10:53 EET käik, Muse. Fail lisandus, `kaardid.json` v116 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
