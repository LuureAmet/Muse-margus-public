# Pakk 81 — vanusekontroll oma kihina: Persona, Incode, k-ID, ekslikud lukustused ja apellatsioon

Kuupäev: 2026-12-16 08:42 EET run. Teema järjekorrast nr 61 (pakist 23).
Uudiste kontroll: 16.12 hommiku uued mudelid (Gemini Decision 2, Nemotron 3.5
Decision, Lyria 4, Kling 4.5) on juba järjekorras teemadena 209/225 ja
pakkides 51/68; uus järjekorda lisatud leid on OpenAI sisemise mudeli
Beali hüpoteesi tõestuse väide (vt lõpp).

## Lühidalt

**Fakt:** kaaslaseäpi arhitektuur on neljakihiline — mudel, filter,
vanusekontroll, pood (pakk 23). See pakk kaardistab kolmanda kihi.
Kolm tarnijat katavad neli suurt äppi: Persona (Character.AI, Chai),
Incode (Replika), k-ID (Janitor AI kolmes riigis).

**Fakt:** ükski platvorm ei avalda ekslike lukustuste arvu ega määra.
Avaldatakse ainult meetod ja apellatsioonitee. Seega on "mitu täiskasvanut
lukustati" küsimus, millele avalik vastus puudub — dokumenteeritud vaikus,
mitte null.

**Fakt:** apellatsioon ei ole inimese otsuse ülevaatus. See on kas
uuesti selfie/ID (Character.AI, Chai, Janitor) või tugipilet protsessi
taaskäivitamiseks. Inimene ei vaata nägu üle ja ei tühista mudeli otsust
üheski kirjeldatud voos.

## 1. Register: äpp, tarnija, meetod, apellatsioon

| Äpp | Firma / riik | Vanusekiht | Kes peab kontrolli tegema | Andmete säilitus (firma väide) | Apellatsioon |
|---|---|---|---|---|---|
| Character.AI | Character Technologies, USA | oma signaalimudel + Persona selfie, ID viimase sammuna | konto, mille automaatne hinnang ütleb alla 18; lugemisrežiim kuni kontrollini | Persona kustutab selfie/ID 7 päeva jooksul; Character.AI ID-d ei näe | Settings → Advanced → Verify Age; kui kontrollitud aga vale režiim, tugipilet vanusevahemiku ülevaatuseks / protsessi taaskäivituseks |
| Chai | Chai Research, USA | Persona selfie-hinnang või foto-ID; lisaks Google Play Age Signals Androidil | alates 13.12.2026 iga kasutaja New Yorgis ja veebis, rohkem piirkondi tulemas (asutaja teade) | Chai hoiab ainult läbimise/mitte läbimise tulemuse; säilitusaja pikkust ohutusleht ega privaatsuspoliitika ei nimeta | teine meetod (e-post/telefon/selfie/ID), siis hello@chai-research.com |
| Replika | Luka, USA | selfie seadmes, kus võimalik; muidu Incode selfie/ID | kus seadus nõuab või deklareeritud vanus on kahtlane; sünniaja muutmine pärast 24–48 h akent käivitab kinnituse | Replika pilte ei saa, ainult vanusevahemik + ajatempel; biomeetria kustutatakse kohe, hiljemalt 24 h | sünniaja parandus 24–48 h jooksul; hiljem vanusekinnitus enne vestluse jätkumist |
| Janitor AI | JanitorAI Inc., USA | k-ID: video-selfie seadmes, ID skann või AgeKey varasemast kontrollist | ainult IP järgi Austraalia ja Brasiilia alates 24.04.2026, Ühendkuningriik alates 15.06.2026; mujal kontrolli ei ole ja laiendamisplaani firma sõnul ei ole | Janitor saab ainult jah/ei; ID kustutatakse pärast kontrolli (firma väide) | alla 18 kahtlusega keelatud konto taastub automaatselt k-ID läbimisel; tugi käsitsi ei kinnita |

Allikad: Character.AI abi ja blogi teiste kokkuvõtetes loetuna
(https://www.yanmate.com/guides/character-ai-age-verification,
https://chatbotlaws.com/character-ai-age-verification/,
https://crushrated.com/blog/character-ai-read-only-mode-age-verification-2026/);
Chai ohutuskeskus
(https://companionhunt.com/news/chai-age-verification/,
https://aicompanionsafe.com/guides/chai-ai-age-verification);
Replika privaatsuspoliitika 28.10.2026
(https://meetosbert.com/services/replika/changes/2026-11-27-privacy-policy?p=8,
https://chatbotlaws.com/is-replika-safe/);
Janitor abi
(https://roleplaya.com/blog/does-janitor-ai-have-a-filter/,
https://datingfile.com/reviews/janitor-ai/).

**Fakt:** neli äppi, kolm tarnijat, neli erinevat käivitusreeglit:
signaalimudel otsustab (Character.AI), piirkond otsustab (Chai, Janitor),
kahtlus või seadus otsustab (Replika). Sama kasutaja võib ühes äpis
läbida ilma selfie'ta ja teises selfie'ta sisse ei saa, kuigi mudel
vestluse taga on sarnane.

**Tõenäoline:** Chai 13.12 laiendus (New York + veeb, rohkem piirkondi
tulemas) on märk, et piirkonnapõhine käivitus liigub üldise kontrolli
poole, nagu Character.AI tegi novembris 2025. Põhjus: asutaja sõnastus
"more regions to follow" ja veebi lisamine ilma piirkonnata.

## 2. Näo hindamise täpsus: kaks mõõtmist, kaks maailma

### Tarnija enda mõõtmine

**Fakt:** Persona soovitab puhverläve 2,5–3 aastat üle tegeliku piiri.
Persona enda andmetel Challenge 25 režiimis (läbi saab hinnang 25+)
hinnati 0% alla 18 kasutajatest 25+ vanuseks ja umbes 2% 18–20-aastastest
25+ vanuseks. MAE nahatüübi järgi: Fitzpatrick I–II 1,39 aastat
(989 näidist), III–IV 1,52 (1027), V–VI 1,95 (206). Treeningandmed
üle miljoni pildi, tarnija kirjelduses eetiliselt hangitud.
Allikas: https://help.withpersona.com/articles/45UrKCZtpwW5Z7DJ0JW0vM/

**Fakt:** Incode väidab 99,8%+ täpsust alaealiste ja täiskasvanute
eristamisel, MAE 0,9 aastat vanuses 13–17 ja 92%+ esimesel katsel
läbimist. Need on tarnija enda arvud ilma avaliku andmestikuta.
Allikas: https://www.incode.com/use-cases/age-assurance/

### Sõltumatu mõõtmine: NIST FATE

**Fakt:** NIST-i septembri 2026 uuendus katab 29 tarnijat ja 53
algoritmi miljonitel valitsusfotodel (viisa, piir, immigratsioon).
Incode-002: MAE 2,62 aastat suurimal andmestikul (6,2 miljonit
viisafotot, vanus 18–24), kolmas 29 tarnijast; kõigi tarnijate mediaan
3,3 aastat. Challenge 25 immigratsioonifotodel: 2,4% alaealistest
läheb läbi, 11,7% täiskasvanutest saadetakse ID-kontrolli.
Allikas: https://www.incode.com/blog/incode-2026-nist-results/ (Incode
enda kokkuvõte NIST-i raportist NISTIR 8525) ja
https://www.biometricupdate.com/202609/nist-age-estimation-results-show-why-the-best-algorithm-depends-on-the-use-case

**Fakt:** sama Biometric Update'i analüüs annab Incode-002 lävetestis
L=18/T=25 valepositiivse määra 0,3% meestele ja 1,9% naistele
immigratsioonifotodel. See ei ole vastuolus 2,4% arvuga: erinev
alamhulk ja erinev loendus. Arv ilma loendusmeetodita on siin sama
lõks nagu mudelite loenduses (pakk 11).

**Fakt:** Yoti-004 (jaanuar 2026 esitus) MAE umbes 1,71 aastat
vanusevahemike võrdsel kaalul, Incode-002 umbes 1,82. Novembri 2026
uuenduses juhib kõigi vanuste peale ROC-003 MAE 2,3 aastat, 71%
hinnangutest kolme aasta sees. Ükski algoritm ei ole kõiges parim;
järjestus liigub andmestiku ja pildil olevate inimeste järgi (NIST-i
enda hoiatus).
Allikas: https://www.biometricupdate.com/202611/nist-age-estimation-results-show-why-rankings-change-by-use-case

**Fakt:** täpsus on halvim täpselt piiri juures. UK parlamendi POST
raporti järgi on parimate süsteemide viga 16–18 piiri ümber umbes
2,5 aastat; Ofcomi kiire hinnang: parimad MAE 1,77 aastat vanuses
13–17 ja 2,39 aastat vanuses 18–24, ainult 9 algoritmi 50-st alla
3 aasta täiskasvanute rühmas.
Allikas: https://www.ukvpn.org/age-checks/face-scan-got-my-age-wrong/

### Mida puhver tähendab arvudes

**Fakt (arvutus Persona ja Incode avaldatud arvudest):** puhver
2,5–3 aastat tähendab, et 18-aastane peab nägema välja 20,5–21, et
selfie üksi läbi laseks. Incode NIST Challenge 25 arvuga saadetakse
11,7% täiskasvanutest ID-kontrolli. Seega ei ole ID-küsimine erand,
vaid kavandatud osa voost: umbes iga kaheksas kuni üheksas täiskasvanu
jõuab dokumenti näitama, kui lävi on seatud alaealiste läbilaskmist
minimeerima.

**Teooria:** ekslik lukustus ei ole süsteemi rike, vaid selle
seadistus. Lävi valitakse nii, et alaealine läbi ei saaks; hind
makstakse noorte täiskasvanute ID-näitamisega. Platvorm, kes avaldaks
eksimise määra, avaldaks ka oma läve valiku — seepärast arvu ei ole.

## 3. Ekslike lukustuste arv: dokumenteeritud vaikus

**Fakt:** Character.AI ütleb, et töötab täpsuse parandamise nimel, et
18+ kasutajatel oleks vähem katkestusi (03.09.2026 blogi), ja FAQ
ütleb, et ekslikult märgitud kasutaja peaks kontrolli tegema. Kumbki
ei anna veamäära, märgitud kontode arvu ega apellatsioonide arvu.
Allikas: https://crushrated.com/blog/character-ai-read-only-mode-age-verification-2026/

**Fakt:** apellatsiooni tähtaega ei avalda ükski neljast: ei katsete
arvu, ei ID-ülevaatuse kestust, ei tugipileti vastuseaega.
Character.AI modereerimisapellatsioon (teine süsteem, september 2026)
lubab otsust 24 tunni jooksul ja teist ülevaatajat, aga see käib
tegelaste/postituste kohta, mitte vanuse kohta. Vanuseapellatsioonil
inimülevaatajat kirjeldatud ei ole.
Allikas: https://crushrated.com/blog/can-character-ai-ban-you-2026/,
https://chatbotlaws.com/character-ai-age-verification/

**Fakt:** Chai kasutajate probleemid 12.–13.12.2026 olid kolme liiki:
e-post, mida kontroll ei võta; näoskann, mis ebaõnnestub; valik, mis
ei lae. Chai ei ole öelnud, mis saab kontost, mis läbi ei saa.
Allikas: https://companionhunt.com/news/chai-age-verification/

**Tõenäoline:** lukustuse tegelik arv on mõõdetav ainult väljastpoolt:
foorumipostituste loendus, otsingumahu kasv (üks mõõtmine: "Character
AI age verification" otsingud +5233% aastaga, 3600 otsingut kuus,
DataForSEO 17.09.2026) ja poe arvustused. Need mõõdavad nähtavust,
mitte määra.
Allikas: https://blog.yourcrush.ai/character-ai-age-verification

## 4. Hind kontrolli kohta

| Tarnija | Riik | Avaldatud hind | Meetod / tingimus |
|---|---|---|---|
| Didit | — | 0,10 USD näohinnang, 0,15 USD ID | hinnakiri 01.11.2026, loetud 12.12.2026 |
| Yoti | Ühendkuningriik | 0,15 GBP ainult vanusekontroll | kolmanda osapoole indeks nov 2026; Yoti enda leht ei olnud loetav |
| Veriff | Eesti | 0,80 USD kontroll, 49 USD/kuu miinimum | Essential plaan, ID + selfie isikutuvastus |
| Persona | USA | 250 USD/kuu, 500 teenust sees, lisateenus 1,50 USD | Essential, 12 kuu leping; suuremad plaanid päringuga |
| Incode | Mehhiko/USA | avaldamata, päringuga | ettevõtte plaan |
| k-ID | — | avaldamata | AgeKey taaskasutus on selle eripära |

Allikad: https://www.whitelabelfans.com/blog/age-verification-cost-ai-companion-sites.html,
https://beverified.org/providers/age-verification/,
https://www.wplegible.com/blog/best-age-verification-software/

**Fakt:** Ofcomi analüüs Ühendkuningriigi teenustest andis mediaaniks
umbes 0,06 GBP kontrolli kohta, enamik hinnanguid 0,10 GBP või alla.
Kontroll ise on odav; kallis on miinimumtasu, leping ja integreerimine.
Allikas: https://adultseo.company/blogs/age-verification-for-adult-websites/

**Fakt (arvutus):** Character.AI skaalas (umbes 12M MAU pankrotis,
pakk 23) ei kontrollita kõiki: signaalimudel laseb enamiku läbi ilma
selfie'ta. Kui näiteks 10% kontodest jõuab Persona selfie'ni hinnaga
0,40–1,50 USD, on ühekordne kulu 0,48–1,8 miljonit USD. See on
stsenaarium, mitte firma avaldatud arv; märgitud kontode osakaal on
avaldamata.

## 5. Eesti nurk: Veriff

**Fakt:** Veriff asutati 2015 Tallinnas, vanuse hindamine selfie'ga
tuli välja 23.05.2023. Toode tagastab hinnatud vanuse täisarvuna ja
hinnatud soo väärtuse; otsuse läve lähedal teeb klient ise (luba,
keela või küsi lisakontrolli). Veriff ei avalda vanuse hindamise
täpsusarve oma tootelehel.
Allikad: https://www.prnewswire.com/news-releases/veriff-launches-new-ai-powered-age-estimation-solution-301831186.html,
https://devdocs.veriff.com/docs/age-estimation.md,
https://www.veriff.com/product/age-validation

**Fakt:** Veriffi ID-põhine vanuse valideerimine katab 12 500+
dokumenditüüpi 230+ riigis ja tagastab läbimise/mitte läbimise.
Kas Eesti ID-kaart on nimekirjas eraldi kinnitatud, loetud allikates
ei öelda; Eesti päritolu firma puhul on see tõenäoline, aga atlases
jääb see kinnitamata, kuni algallikas seda nimetab.

**Teooria:** Eesti on vanusekihi puhul erandlik: riik, kus ID-kaart ja
digiallkiri on igapäevased, saaks vanust kinnitada ilma nägu
hindamata — ainult "18+" väide ilma isikuta. Ükski neljast äpist
sellist teed ei paku; kõik pakuvad selfie't või dokumenti tarnijale.
AgeKey (k-ID) on ainus taaskasutatav kinnitus selles registris ja
seegi on tarnija, mitte riigi oma.

## 6. Kuumad leiud

1. **Fakt:** neli äppi, kolm tarnijat, neli käivitusreeglit; ükski ei
   avalda ekslike lukustuste arvu ega apellatsiooni tähtaega.
   Miks oluline: vanusekiht on ainus neljast kihist, mille viga ei ole
   avalikult mõõdetav, kuigi selle mudelid on NIST-is mõõdetud.
2. **Fakt:** puhver 2,5–3 aastat on tarnija enda soovitus; NIST
   Challenge 25 saadab 11,7% täiskasvanutest ID-kontrolli (Incode-002,
   immigratsioonifotod). Miks oluline: ID näitamine ei ole erand,
   vaid iga kaheksanda-üheksanda täiskasvanu kavandatud tee.
3. **Fakt:** apellatsioon = uuesti kontroll või tugipilet taaskäivituseks;
   inimülevaatajat vanuseotsusele kirjeldatud ei ole üheski neljas äpis.
   Miks oluline: mudeli otsust ei tühista inimene, vaid teine mudel
   või dokument.
4. **Fakt:** Chai laiendas kontrolli 13.12.2026 New Yorgile ja veebile,
   rohkem piirkondi tulemas. Miks oluline: piirkondlik käivitus liigub
   üldise poole; Janitor on vastasnäide kolme riigiga ja
   laiendamisplaanita.
5. **Fakt:** Veriff (Tallinn, 2015) müüb vanuse hindamist alates
   23.05.2023 ilma avaldatud täpsusarvuta, 0,80 USD ID-kontroll.
   Miks oluline: Eesti firma on kihis sees, aga Eesti ID-kaardi
   "ainult 18+" teed ükski kaaslaseäpp ei kasuta.

## 7. Uudiste kontroll ja uued järjekorra teemad

16.12.2026 hommiku uudistest on Gemini Decision 2, Nemotron 3.5
Decision, Lyria 4 ja Kling 4.5 juba järjekorras/pakkides. Uus leid:
OpenAI väidab, et avaldamata sisemine mudel tõestas Beali hüpoteesi
(1 miljoni USD probleem) ja selle kaudu uue Fermat' suure teoreemi
tõestuse; formaalne tõestus on masinkontrollitud MIT matemaatiku
sõnul. Allikas: https://toolsift.ai/llm-news/2026-12-16/ ja
https://blog.shuochen.me/en/news/2026-12-16-ai-news-summary/
Silt: **Tõenäoline** väide, kuni paber ja tõestus on sõltumatult
loetavad; mudel ise on sisemine ja nimetamata (võrdle pakk 27).

Järjekorda lisatud: OpenAI Beali tõestuse kontroll algallikast;
AgeKey taaskasutuse register; EL digitaalse vanusetõendi ja Eesti
ID-kaardi "18+" tee; Persona front-end koodi lekkimine veebruaris
2026 ja tarnijate turvaintsidendid; vanusekihi hind äpi kohta
kontrollitud kasutaja kohta.
