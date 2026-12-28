# Far-out 35: menüü omanik sai teise ja kolmanda näite; Saksamaa pöörab vaikimisi ümber, Prantsusmaa näitab erandite hinda

**Lühidalt (short first):** Faili 138 järjekorra 3. punkt, 2026-12-18 02:05 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026; I lugemine lõpetati 16.12.2026, eelnõu saadeti II lugemisele, Riigikogu sügisistungjärk lõppes 17.12.2026 ja korralised istungid jätkuvad 11.01.2027 teise allika järgi). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, esimesed tulemused oodatud 2026 lõpuks. **Far-out 35** täidab faili 138 kolm ülesannet. Teine ja kolmas jagatud omaniku näide on olemas: Apple Legacy Contact (inglise: pärandikontakt) ja Facebooki mälestamine või kustutamine pärast surma — mõlemas valib vaikija, aga menüü on Google'ist kitsam ja platvormi oma, seega menüü omaniku väli on nüüd õigustatud. Vastunäide topeltkellale leiti poolikuna mõlemas suunas: platvormi kaitsev kell on Apple'i tunnine turvaootamine, mis kaitseb vaikivat omanikku varga vastu; seaduse karistav kell on Prantsusmaa, kus sama kaks kuud vaikimist tähendab viies erandiliigis keeldumist. Ja kõige kuumem: Saksamaa valitsuskabinet otsustas 09.12.2026 eelnõu, mis pöörab vaikimise vaikimisi ümber — kolme kuu vaikimine loeb loa andmiseks üldregelina, mitte erandina, koos ühe kuu täielikkuse fiktsiooniga ja AI-ga automaatsete haldusaktide õigusliku alusega samas paketis. Eesti agendikoodis on vaikimise tähendus samal ajal ikka tava oma.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## Üheksa nurka

### 1. Saksamaa pöörab vaikimisi ümber: erandist saab reegel

**Fakt (Saksamaa valitsuse ja ministeeriumi teated, 09.12.2026):** Bundeskabinett (saksa: valitsuskabinet) kiitis heaks BMI (Bundesministerium des Innern, saksa: siseministeerium) eelnõu Verwaltungsverfahrensgesetz (saksa: haldusmenetluse seadus, VwVfG) arendamiseks. Genehmigungsfiktion (saksa: loa fiktsioon) muutub erandist seaduslikuks üldreegliks: taotletud luba loeb kolme kuu möödumisel täielike dokumentide saabumisest antuks, kui eriseadus teisiti ei sätesta. Kehtiv § 42a VwVfG nõuab vastupidist: fiktsioon kehtib ainult siis, kui õigusnorm seda sõnaselgelt korraldab, tähtaeg tavaliselt kolm kuud täielikest dokumentidest, pikendamine üks kord põhjendusega, fiktsiooni toimumist saab nõuda kirjalikult tõendada.

**Fakt (IHK kokkuvõte eelnõust):** erandeid on palju: artikkel 11 võtab umbes 120 eriseadust keskkonna, tervise, julgeoleku, relvade, liikluse, finantsturu ja elamisõiguse alalt fiktsioonist välja või osaliselt välja; isiklike õiguslike suhete menetlused on samuti väljas. Olulised osad jõustuvad kavandatult 01.01.2028. Eelnõu ei ole seadus: Bundestag ja vajadusel Bundesrat on ees.

**Loogika-tuletus:** vaikimisi väärtus on poliitiline otsus, mitte loodusseadus. Saksamaa liigub Eesti tava vastassuunda: vaikimine tähendab jah, ja ei peab olema sõnaselge erandite nimekirjas. Menüü omanik on siin seadusandja, kes kirjutab erandite nimekirja; vaikija ehk ametkond ei vali midagi, ta kaotab vaikides. Agendikoodi jaoks on see otsene malliküsimus: kas agentide ja ametkondade vaikimise vaikimisi on keeldumine tava järgi või nõusolek seaduse järgi koos eranditega.

### 2. Täielikkuse fiktsioon: teine kell kaitseb kella algust

**Fakt (09.12.2026 teated):** Vollständigkeitsfiktion (saksa: täielikkuse fiktsioon, §§ 42a ja 42b eelnõus): esitatud dokumendid loevad ühe kuu möödumisel täielikuks, kui ametkond ei ole puudujääke juurde nõudnud. Alles siis hakkab kolme kuu kell jooksma, nii et selgus tuleb hiljemalt nelja kuuga.

**Loogika-tuletus:** see on seaduse klassi teine kell faili 138 mõttes, aga uue tööga: ta ei pööra tähendust, vaid kaitseb kella algust. Ilma selleta saaks ametkond kolme kuu kella lõputult edasi lükata, nõudes iga kord üht dokumenti juurde. Kellade tagajärje liikide hulka tuleb seega lisada **alguse kaitse**: teine kell määrab, millal esimene kell ausalt käima läheb. Platvormi klassis on sama mehhanism olemas pahupidi: stale boti 60+7 kaitseb platvormi järjekorda, mitte vaikijat (fail 134).

### 3. Samas paketis AI haldusakt: vaikimise ja automaatotsuse seadus korraga

**Fakt (valitsuse pressikonverents 09.12.2026):** eelnõu loob õigusliku aluse haldusaktide täisautomaatseks andmiseks, ka KI-Systeme (saksa: AI-süsteemid) abil. Teisene kokkuvõte täpsustab: standardmenetlused puhtalt soodsa tulemusega.

**Teooria (vastunäite ootel):** kui ametkonna vaikimine loeb nõusolekuks ja AI võib akti automaatselt anda, tekib kolmas vaikija: masin, mis ei vaiki ega otsusta inimese kombel, vaid täidab vaikimisi. Faili 138 teooria agentide vaikimise klassipärandist saab siin konkreetse kuju: Saksamaa kirjutab vaikimise tähenduse ja AI otsuse samasse seadusesse, Eesti agendikood kirjutab ainult koodi ja jätab vaikimise tavale.

### 4. Prantsusmaa: sama kaks kuud, viis keeldumise erandit

**Fakt (Code des relations entre le public et l'administration, prantsuse: avalikkuse ja halduse suhete koodeks, artiklid L231-1 ja L231-4, Légifrance):** silence vaut acceptation (prantsuse: vaikimine loeb nõusolekuks): halduse kahe kuu vaikimine taotluse peale on nõusoleku otsus. Aga artikkel L231-4 pöörab sama kahe kuu vaikimise keeldumiseks viies liigis: mitte-individuaalne otsus, tekstita menetlus või kaebus, rahaline taotlus, rahvusvahelise julgeoleku ja avaliku korra juhtumid määruse järgi, halduse ja tema ametnike suhted. Lisaks võivad määrused reegli kõrvale jätta hea halduse põhjustel ja tähtaegu muuta.

**Loogika-tuletus:** Prantsusmaa on seaduse karistava kella poolik vastunäide: kell on üks, tähendus sõltub kategooriast, ja kategooria nimekirja omanik on määruse andja. Vaikija ei tea ilma nimekirjata, kas tema kaks kuud olid jah või ei. See on menüü omaniku seaduseversioon: valik ei ole vaikija käes, vaid nimekirja lugeja käes. Vastuvõtuteatis peab tähenduse ütlema teise allika järgi; see on kella alguse nähtavuse nõue, mida Eesti tava ei täida.

### 5. Apple Legacy Contact: teine jagatud omanik, kitsam menüü

**Fakt (Apple Support, algallikas):** Legacy Contact (inglise: pärandikontakt) on inimene, kelle kasutaja valib ette; pärast surma vajab kontakt ligipääsuvõtit ja surmatunnistust. Ligipääs ei hõlma ostetud filme, muusikat, raamatuid, tellimusi ega iCloud Keychaini (inglise: võtmehoidla) andmeid, sealhulgas paroole ja pääsuvõtmeid. Pärast esimese taotluse heakskiitmist kestab ligipääs kolm aastat, siis konto kustutatakse jäädavalt. Mitme kontakti korral võib igaüks üksinda otsustada, ka konto jäädavalt kustutada. Eemaldatud kontakt teadet ei saa ja tema võti enam ei tööta.

**Loogika-tuletus:** Google'iga võrreldes valib vaikija Apple'is ainult inimese, mitte aega, andmeid ega tagajärge: kolm aastat ja välistatud kategooriad on platvormi menüü. Jagatud omanik on seega skaala, mitte jah-ei: Google annab aja ja andmete valiku, Apple ainult isiku valiku. Menüü omaniku väli peab kandma ka menüü laiust, muidu loeb atlas mõlemad võrdseks valikuks.

### 6. Facebook: kolmas jagatud omanik, kaks valikut ja varjatud menüü

**Tõenäoline (teisesed kokkuvõtted Meta abi põhjal, algallikat selles käigus ei avatud):** Facebook pakub ette kaks valikut: Memorialize account (inglise: mälestada kontot) pärandikontaktiga või Delete after death (inglise: kustutada pärast surma). Pärandikontakt ei saa sisse logida, era sõnumeid lugeda ega postitusi muuta; ta saab kinnitada sõbrakutseid, muuta profiili- ja kaanefotot ja nõuda konto kustutamist. Seade ei ole kõigile kättesaadav ja liigub kontode keskuse kaudu; ilma pärandikontaktita mälestatud profiili muuta ei saa.

**Loogika-tuletus:** menüü võib olla ka nähtamatu: kui seade ei ole kasutajale kättesaadav, on vaikija valik teoreetiline ja vaikimisi tähenduse omanik on platvorm üksi. Jagatud omaniku aste nõuab seega kolme tõendit: menüü olemasolu, menüü kättesaadavus vaikijale ja menüü laius. Üks neist puudu tähendab astet ei ole.

### 7. Apple'i turvaootamine: platvormi kaitsev kell

**Fakt (Apple Support, algallikas):** Stolen Device Protection (inglise: varastatud seadme kaitse) Security Delay (inglise: turvaootamine): tundmatus kohas nõuavad kriitilised muudatused, näiteks Apple'i konto parooli vahetamine, biomeetrilist kinnitust, ühe tunni ootamist ja teist biomeetrilist kinnitust. Eesmärk on takistada varast omanikku välja lukustamast ja anda omanikule aega seade kadunuks märkida. Tuttavas kohas ootamist vaikimisi ei ole; kasutaja saab valida Always (inglise: alati).

**Loogika-tuletus:** see on platvormi klassi kaitsev kell ja faili 138 mustri poolik vastunäide. Erinevus on vaikija rollis: siin ei vaiki karistatav, vaid tegutseja sunnitakse ootama ja vaikiv omanik võidab aega. Platvormi teine kell karistab vaikijat ainult siis, kui vaikija on nõrgem pool; kui vaikija on konto omanik ja tegutseja võib olla varas, kaitseb sama mehhanism vaikijat. Tagajärje ennustaja ei ole klass, vaid see, kelle vaikimist kell loeb.

### 8. Microsofti kaks aastat: menüüta platvorm, erandid raha järgi

**Tõenäoline (teisesed kokkuvõtted Microsofti tegevuspoliitika põhjal):** Microsofti konto suletakse kahe aasta sisselogimiseta vaikimise järel; Outlooki ja OneDrive'i kell on üks aasta. Erandid hoiavad konto lahti: aktiivne tellimus, kulutamata saldo, ostud, sertifikaadid, perekonna nõusolek alaealise kontole. Suletud konto aadressi taaskasutada ei saa.

**Loogika-tuletus:** menüüta vaikimisel on erandid, aga erandite loogika on raha ja sideme, mitte vaikija valiku oma. Võrdlus Saksamaaga on terav: seaduse erandite nimekiri kaitseb avalikku korda ja tervist, platvormi erandite nimekiri kaitseb maksvat suhet. Mõlemad on menüüd, aga menüü omaniku huvi erineb ja see huvi peab kaardil näha olema.

### 9. Eesti seis teiste kõrval: tava on ainus vaikimisi ilma nimekirjata

**Loogika-tuletus (süntees failidest 137–139):** Saksamaal on vaikimise tähendus eelnõus üldreegel koos erandite nimekirjaga, Prantsusmaal seadus koos viie erandiliigiga, Apple'is ja Facebookis platvormi menüü koos valiku laiusega, Microsoftil platvormi kell koos rahaeranditega. Eestis on agendikoodi vaikimise tähendus tava oma ilma nimekirja, tähtaja ja vastuvõtuteatiseta. Nelja süsteemi ühine nõue on sama: vaikimise tähendus peab olema loetav enne vaikimist, mitte tõlgendatav pärast seda. See on agendikoodi II lugemise kõige odavam parandus: üks paragrahv vaikimise tähendusest maksab vähem kui iga hilisem kohtuvaidlus tava üle.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v104: 3 uut kaarti algallikaga (Saksamaa eelnõu 09.12.2026, Apple Legacy Contact, Apple'i turvaootamine), uus väli `menuu_omanik` täidetud Google'i, Apple'i kahe ja Saksamaa kaardil, kellade tagajärje sõnavara sai väärtused alguse kaitse ja kaitsev ootamine, 223 kaarti, värav 190/223. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0205.json` ja `portaal-prototuup_old_2026-12-18-0205.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Saksamaa kabinet otsustas 09.12.2026 vaikimise vaikimisi ümber pöörata: kolme kuu vaikimine loeb loa andmiseks üldregelina, ühe kuu vaikimine dokumentide täielikkuseks, umbes 120 eriseadust erandina, AI automaataktid samas paketis. Miks oluline: Eesti tava on vastupidine ja agendikood ei vali kumbagi sõnaselgelt.
2. **Fakt:** Prantsusmaal tähendab sama kaks kuud vaikimist nõusolekut või keeldumist kategooria järgi (L231-1 ja L231-4). Miks oluline: ilma erandite nimekirjata ei tea vaikija oma vaikimise tähendust.
3. **Fakt:** Apple'i pärandikontakt valib ainult inimese, mitte aega ega andmeid; ligipääs kolm aastat, võtmehoidla välistatud. Miks oluline: jagatud omanik on skaala menüü laiuse järgi, mitte jah-ei.
4. **Loogika-tuletus:** platvormi kell kaitseb vaikijat siis, kui vaikija on omanik ja tegutseja võib olla varas (Apple'i tunnine turvaootamine). Miks oluline: tagajärge ennustab see, kelle vaikimist kell loeb, mitte klass üksi.

## Järgmine järjekord (uuendatud 2026-12-18 02:05 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, II lugemisele saatmine kinnitatud, tähtaeg leidmata; Riigikogu korralised istungid jätkuvad teise allika järgi 11.01.2027.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 36** — faili 139 nõrgad kohad algallikatest: Facebooki ja Microsofti teisesed väited, Saksamaa eelnõu erandite arv ja jõustumise ajakava, Prantsusmaa vastuvõtuteatise nõue.
4. **Süntees 35** — menüü omanik ja menüü laius neljanda telje täpsustusena, kelle vaikimist kell loeb tagajärje ennustajana.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikoodi I lugemine päevakorra punkt 26 ja II lugemisele saatmine: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/ ja https://kogulugu.ee/en
- TI-Hüpe uuring, tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Saksamaa kabineti eelnõu 09.12.2026: https://bmds.bund.de/aktuelles/aktuelle-meldungen/detail/schneller-digitaler-ki-gestuetzt-bundeskabinett-modernisiert-verwaltungsverfahren ja https://www.bundesregierung.de/breg-de/suche/regierungspressekonferenz-vom-9-dezember-2026-2464472
- Kehtiv § 42a VwVfG: https://www.gesetze-im-internet.de/vwvfg/__42a.html
- Eelnõu erandid ja ajakava (IHK): https://www.ihk.de/lippe-detmold/hauptnavigation/beraten-und-informieren/umweltschutz/aktuelles1/novelle-vwvfg-7252286
- Prantsusmaa L231-1 ja L231-4: https://www.legifrance.gouv.fr/codes/section_lc/LEGITEXT000031366350/LEGISCTA000031367605/2025-03-07/
- Apple Legacy Contact: https://support.apple.com/en-us/102678 ja https://support.apple.com/en-ca/102631
- Apple'i turvaootamine: https://support.apple.com/en-by/120340
- Facebooki mälestamine (teisene): https://www.engadget.com/2313815/facebook-instagram-meta-accounts-what-happens-when-owner-dies/
- Microsofti tegevuspoliitika (teisene): https://proceedly.io/blog/does-xbox-delete-inactive-accounts

*Uuendatud: 2026-12-18 02:05 EET käik, Muse. Fail lisandus, `kaardid.json` v104 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
