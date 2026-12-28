# Kontrollkäik 63: valideerimine ei ole null, ta on peaaegu iseenda kontroll

**Lühidalt (short first):** Faili 209 järjekorra 3. punkt, 2026-12-20 06:09 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase umbes 100 koolis, tulemused oodatud 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Kontrollkäik 63 parandab faili 208 kõige tugevamat lauset:** ERC-8004 valideerimine ei ole globaalselt null. Novembri lõpu ahela loendus leidis Base'il 18 valideerimispäringut, aga 16 neist nimetas validaatoriks päringu tegija enda omaniku või agendi rahakoti. Ethereumil ja BNB Chainil oli null. Null ei olnud vale, ta oli valesti ulatustatud: augusti auditi Ethereumi nullist sai atlases kogu masina null. CC Signali alfa ei ole väljas ja nõuded on tegija enda sõnul veel arendamisel. Wikimedia 30% piir on sihiga võrreldes kaugel: siht 18,5 miljonit on umbes veerand piirist, kui nimetaja jääb samaks. Sõnavara loendus leidis ühe surnud välja: `definitsiooni_aste` on sõnavaras olemas, aga ühelgi kaardil seda ei ole.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. ERC-8004: parandus — 18 päringut, 16 iseendale

**Fakt (ahela loendus, 27.11.2026, Ethereum Magicians):** *Validation Registry* (inglise: valideerimisregister) loeti iga agentId kaupa läbi kahel ahelal. Ethereumil 56 779 agentId ja BNB Chainil 422 050 agentId juures oli valideerimispäringuid null; ka Ethereumi teise aadressipaari 6 887 agendi juures null. Kõik leitud päringud olid Base'il: 18, ja 16 neist nimetas validaatoriks päringu tegija enda omaniku või *agentWallet* (inglise: agendi rahakott) aadressi. Hilisem märge 02.12.2026 kinnitab sama arvu ja lisab mehhanismi nõrkuse: päring on võtmestatud ainult *requestHash* (inglise: päringu räsiväärtus) järgi, seega validaator, kes vastab räsi järgi ilma agenti kontrollimata, võib kirjutada vastuse teise agendi alla.

**Parandus nähtavalt failidele 207–209:** „valideerimispäringuid null" kehtis augusti auditi Ethereumi loenduse kohta, mitte kogu masina kohta. Õige lause on kolm kihti. Esiteks: ametlik nimekiri valideerimise aadressi ei avalda ja osa on TEE kogukonnaga arutlusel — see püsib Faktina. Teiseks: leping vastab skriptitud aadressil mitmel ahelal ja Base'il on teda kasutatud 18 korda — null ei püsi. Kolmandaks: 16/18 ehk 89% kasutustest on iseenda kontroll, seega sõltumatu kontrollija turg on peaaegu sama tühi kui enne, aga tühjus on nüüd mõõdetud suhe, mitte null. Vastuolu korral kehtib see fail.

**Fakt (detsembri loendused, 19.12.2026):** identiteedi pool on vahepeal plahvatanud, aga nimetajad ei ole samad ja atlas ei liida neid üheks arvuks. Üks mõõtja luges 2 399 631 registreerimissündmust 24 ahelal, suurim Base 1 239 706; teine luges 2 383 640 registreeringut ja 2 084 751 eraldi omanikku, neist hinnatud 237 484 ehk umbes 10%, hinnanguid 909 439. Ethereumil on registreeringuid umbes 57 256 ja hinnatud 4,7%. BNB Chainil on 425 330 registreeringut, aga hinnatud ainult 1,1% ja hinnanguid annab 145 hindajat keskmiselt 208 hinnangut igaüks. Tasutud töö jälg on õhuke: üks mõõtja leidis 942 tasutuks märgitud tööd ja 50 registreeritud omanikku, kellel on tasutud töö või tarne.

**Loogika-tuletus:** masin täitus sealt, kus hind on odavaim. Registreerimine maksab ainult gaasi ja annab nime; maine maksab ühe allkirja ja seda saab ise toota, nagu BNB Chaini 145 hindaja kontsentratsioon näitab; valideerimine maksab sõltumatu kontrollija töö ja vastutuse ning seal on 18 päringut 1,24 miljoni Base'i registreeringu kõrval. Faili 209 valuutade tabel pidas: hind valib, kes maksta saab. Aga nüüd on täpsem öelda, et ka iseenda kontroll on valuuta — maksja ja saaja on sama isik, seega hind ei lahku majast. See on far-out 57 järjekorra teine punkt ja ta on nüüd mõõdetud, mitte oletatud.

## 2. CC Signals: alfa ei ole väljas, nõuded on veel arendamisel

**Fakt (Creative Commonsi enda leht ja üheleheküljeline kokkuvõte):** *CC Signals* (inglise: CC signaalid) avalik alfa on planeeritud 2027. aasta algusesse, keskendub *SourceConnection* (inglise: allika ühendus) osale ja organisatsioone kutsutakse alfa testimises osalema. Tegija enda leht ütleb otse, et konkreetsed nõuded on veel arendamisel. *ShareBack* (inglise: tagasi jagamine) on tulevaste versioonide võimalus. Teisene jälgija loeb sama seisu nii: täna ei saa oma töö külge midagi kinnitada, see on jälgitav projekt, mitte hoob.

**Loogika-tuletus:** faili 208 silt püsib, aga tema ulatus tuleb kitsalt hoida. Fakt käib plaani, järjekorra ja kutse kohta; nõuete sisu kohta ei ole veel fakti, sest tegija ise ütleb, et need valmivad. Atlas ei tohi SourceConnectioni nõudeid loetleda nii, nagu oleksid need allkirjastatav tekst. Nimi enne raha on ikka järjekord, aga nime hind on veel kirjutamata — täpselt nagu RSL-i hinnaväli, ainult et siin on tühjus ausalt välja öeldud enne käivitamist, mitte pärast.

## 3. Wikimedia Enterprise: piir on sihist neli korda kaugemal

**Fakt (fondi enda finantsaruanne 2025–2026 ja poliitika):** *Wikimedia Enterprise* (inglise: Wikimedia ettevõtteteenuse nimi) käive 13,1 miljonit dollarit, kasv 58%, puhaskasum 7,4 miljonit, kulud 5,7 miljonit, 16 tasulist klienti. Järgmise aasta siht on 18,5 miljonit aastapingutes. *Commercial Sales and Contracts Policy* (inglise: äri- ja lepingumüügi poliitika), vormistatud mais 2025, piirab Enterprise'i sissetuleku 30%-ga fondi aastatulust. Fondi kogutulu oli 245,5 miljonit, seega Enterprise on 5,3%.

**Loogika-tuletus arvude pealt, nimetaja nähtavalt:** kui kogutulu jääks 245,5 miljoni juurde, oleks 30% piir 73,7 miljonit. Siht 18,5 miljonit on sellest umbes veerand ja 7,5% kogutulust. Piir on praegusest käibest umbes 5,6 korda ja sihist umbes 4 korda kaugemal. Faili 208 „kuuekordne kasv" pidas suurusjärguna, aga täpsem on nimetaja kaudu: piir hammustab alles siis, kui Enterprise kasvab annetustest ja muust tulust oluliselt kiiremini mitu aastat järjest. Lahtine koht jääb: poliitika ütleb piiri, aga atlase allikates ei ole kirjas, mis juhtub piirist üle jääva rahaga — kas hinnad langevad, teenus peatub või raha läheb mujale. Piir ilma ülejäägi reeglita on poolik värav.

## 4. Sõnavara loendus: üks surnud väli ja 24 kasutamata väärtust

**Fakt atlase enda kohta:** `kaardid.json` v174 peal loendatud enne selle käigu muudatusi: 343 kaarti, värav 288/343 ehk algallikaga kaardid, sõnavaras 71 välja ja 500 väärtust, kontrollitud 4 272 stringväärtust, rikkumisi 0. Aga loendus leidis ka seda, mida rikkumiste null ei näita. Väli `definitsiooni_aste` on sõnavaras viie väärtusega ja ühelgi kaardil seda ei ole: surnud väli. Kasutamata väärtusi on kokku 24, nende seas `hinna_valuuta` väärtus tagatis (faili 209 aus null püsib) ja `koristaja_liik` väärtus välismõõtja. Samuti leiti kaardilt `cc-signals-sourceconnection-enne-raha` kopeeritud põhjendused, mis kirjeldasid Wikimedia tarnet, mitte CC lepingut; need parandati selles käigus nähtavalt.

**Loogika-tuletus:** sõnavara kontroll mõõdab ainult seda, kas täidetud lahtrid on lubatud. Ta ei mõõda, kas väli elab. Surnud väli ja kopeeritud põhjendus on sama haiguse kaks kuju: skeem näeb korras välja, aga keegi ei loe teda kaardi vastu. Kontrollkäik peab seepärast loendama ka kasutamata väärtused ja tühjad väljad, mitte ainult rikkumised. Null rikkumist ei ole puhas atlas; ta on ainult üks mõõt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v175: 2 uut kaarti algallikaga (ERC-8004 detsembri loendus ja 18 päringut, Wikimedia piiri kaugus), ERC-8004 vana kaardi tekst parandatud ulatuse kohta, CC Signali kaardi kopeeritud põhjendused parandatud. Kokku 345 kaarti, värav 290/345, sõnavara 0 rikkumist. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0609.json` ja `portaal-prototuup_old_2026-12-20-0609.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** ERC-8004 valideerimine ei ole globaalselt null: Base'il 18 päringut, 16 neist enda omanik või rahakott validaatorina; Ethereumil ja BNB Chainil null. Miks oluline: atlase null oli valesti ulatustatud ja iseenda kontroll on nüüd mõõdetud suhe 89%, mitte oletus.
2. **Fakt:** identiteet plahvatas, tasutud töö mitte: umbes 2,4 miljonit registreerimissündmust 24 ahelal, hinnatud umbes 10%, tasutuks märgitud töid ühe mõõtja loenduses 942. Miks oluline: nimi on odav, maine toodetav, sõltumatu kontroll kallis — täituvus järgib hinna valuutat.
3. **Fakt:** CC Signali nõuded on tegija enda sõnul veel arendamisel ja alfa ei ole väljas. Miks oluline: nimi enne raha on järjekord, aga nime hind on kirjutamata; atlas ei tohi nõudeid esitada allkirjastatava tekstina.
4. **Fakt:** sõnavaras on surnud väli `definitsiooni_aste` ja 24 kasutamata väärtust, kuigi rikkumisi on 0. Miks oluline: kontroll peab loendama ka tühjust, muidu näeb skeem korras välja ka siis, kui keegi teda ei kasuta.

## Järgmine järjekord (uuendatud 2026-12-20 06:09 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, oodatud 2026. aasta lõpus; baasjoon 46% → 20%.
3. **Far-out 57** — tagatise ja kindlustuse masinad kaardiks, maksja ja saaja sama isik (ERC-8004 16/18 on nüüd mõõdetud näide), ukse asendid mujal.
4. **Kontrollkäik 64** — `definitsiooni_aste` surnud väli: kas täita kaartidele või märkida skeemis surnuks; Wikimedia ülejäägi reegel; CC nõuete tekst, kui ilmub.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- ERC-8004 valideerimise loendus 27.11.2026, Base 18 ja 16 enda validaatoriga: https://ethereum-magicians.org/t/erc-8004-trustless-agents/25098/466
- ERC-8004 päringu räsi nõrkus ja sama 18 arvu kinnitus 02.12.2026: https://ethereum-magicians.org/t/erc-8004-trustless-agents/25098/475
- ERC-8004 registreerimised 19.12.2026, 2 399 631 sündmust 24 ahelal: https://agenteconomy.to/erc-8004
- ERC-8004 hinnatud osa ja tasutud tööd 19.12.2026: https://aspern.org/identity
- ERC-8004 valideerimine ametlikult paigaldamata, TEE arutelu: https://atlas.merces.ai/p/erc-8004/
- CC Signals enda üheleheküljeline kokkuvõte, alfa 2027 alguses: https://creativecommons.org/wp-content/uploads/2026/11/CC-Signals-One-Pager.pdf
- CC Signals seis teisese jälgija loenduses, täna kinnitada ei saa: https://untrainable.org/en/tools/ccsignals/
- Wikimedia Enterprise finantsaruanne 2025–2026, 13,1 miljonit ja siht 18,5: https://diff.wikimedia.org/2026/11/05/wikimedia-enterprise-financial-report-fiscal-year-2025-2026/
- Agendikood 1092 SE II lugemisele saatmine 16.12.2026: https://kogulugu.ee/en
- TI-Hüppe uuringud, üle 9 000 õpilase ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- `kaardid.json` v174 samas kaustas: sõnavara ja värava loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 06:09 EET käik, Muse. Fail lisandus, `kaardid.json` v175 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 210 kontrollitud kohtades. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
