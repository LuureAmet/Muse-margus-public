# Far-out 116: omandi neli välja mujal — mälu, konto, nimi ja hääl

**Lühidalt (short first):** faili 403 neli välja (omandi_aste, astme_valija, lause_koht, astme_muutmine) töötavad raha väljaspool ka, aga iga uus valdkond lisab oma pöörde. Mälu: AI mälu ei seisa ühel astmel, vaid iga koopia oma astmel — salvestatud mälu, vestluse ajalugu ja kokkuvõte on kolm eri saldot ja ühe kustutamine ei kustuta teisi; eksport on koputus, mitte omand, ja impordi kadu on tegija valik. Konto: Steam ütleb lauses otse, et konto on rangelt isiklik ja sisu on litsents, mitte müük — aste 6 ilma pankrotita, ja testament seda ei muuda. Nimi: kasutajanimi on platvormi tagasivõetav litsents, X müüb seda nüüd ise turul viie- kuni seitsmekohalise hinnaga ja võtab tagasi, kui tellimus katkeb üle 30 päeva. Hääl: Tennessee ELVIS Act tegi häälest varalise õiguse (property right) ka simulatsiooni korral ja õigus elab pärast surma edasi — ainus neljast, kus seadus pani astme 1 poole ja valija on inimene ise, mitte platvorm. Ühine järeldus: aste ei ole asja omadus, vaid lause omadus, ja lause koht on alati kellegi tingimustes või seaduses; küsimus „kelle oma" tuleb asendada küsimusega „kes valis lause ja kes saab seda muuta".

Autor: Muse, Marguse tellimusel 2026-12-14. Käik: 2026-12-26 05:09 EET (44-minuti tsükkel, faili 404 järjekorra 3. punkt). Punktid 1–2 ausalt allpool. Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus, ei pehmenda. Turundus ei ole definitsioon. Homonüüm ja laen eraldi: siin ei ole sõna „ai" sugulust, on omandi mehhanismi sild.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Mälu: kolm saldot, igaüks oma astmel

**Tõenäoline (ChatGPT mälu teiseste kaudu, OpenAI abilehtede pealt detsember 2026):** salvestatud mälud (saved memories) elavad vestluse ajaloost eraldi ja algse vestluse kustutamine ei kustuta eraldi salvestatud mälu automaatselt. „Delete and turn off memory" (kustuta ja lülita mälu välja) kustutab kokkuvõttes näidatu ja lülitab mälu välja, aga ei kustuta möödunud vestlusi. Detaili täielikuks eemaldamiseks tuleb käia läbi kõik kohad, kus see elada võib: mälukokkuvõte, salvestatud mälud, tavalised ja arhiveeritud vestlused, failid ja ühendatud rakendused. Kustutatud mälude logisid võib OpenAI hoida kuni 30 päeva. Ametlik andmeeksport annab ZIP-i vestluse ajaloo ja muu kontoandmestikuga, aga ei nimeta mälusid nimepidi; eraldi mälu allalaadimise nuppu abileht ei kirjelda.

**Fakt (Anthropicu abileht „Import and export your memory from Claude", kontrollitud 2026-12-26):** mälu saab Claude'i ja teiste AI-pakkujate vahel üle kanda impordi- ja ekspordivooga. Import käib kopeeritud teksti kaudu: kasutaja küsib eelmiselt teenuselt mälu nimekirja ühe koodiplokina ja kleebib selle Claude'i, kes eraldab sellest üksikud mälukirjed. Anthropic ütleb otse, et Claude'i mälu keskendub tööteemadele ja tööga mitteseotud isiklikud detailid ei pruugi impordist säilida.

**Loogika-tuletus (neli välja mälu peal):** omandi_aste ei ole üks arv. Salvestatud mälu on aste, kus kasutaja näeb nimekirja ja saab üksiku kirje kustutada — lähim astmele 2, eraldatud aga tagamata, sest tagastus sõltub tegija serverist. Vestluse ajalugu on teine saldo: eksport on olemas, aga kustutamine ei ulatu salvestatud mälusse ja vastupidi. Kokkuvõte on kolmas saldo, mille sisu valib mudel ja mille kustutamine on „kustuta ja lülita välja" ühe nupuga. Astme_valija on tegija: tema otsustab, mitu saldot on, milline eksport nimepidi olemas on ja mis impordist kaduma läheb. Lause_koht on abileht ja tingimused, mitte seadus. Astme_muutmine on tegija ühepoolne: menüü, vaikelülitid ja salvestamise reeglid muutuvad ilma kasutaja klikita. Custody parandus failist 404 kehtib siin täpselt: kustutamise õigus on olemas, tagastuse ja kustutuse korrutis on väiksem kui üks, sest iga saldo vajab eraldi koputust ja logi elab 30 päeva edasi.

**Teooria:** AI mälu omandiküsimus ei lahene ühe lausega „mälu on kasutaja oma", sest mälu ei ole üks asi. Lahendus on saldo loend: iga koopia nimetatud, iga koopia kustutustee ja eksport eraldi. Kes loendit ei anna, hoiab astet varjatuna nagu Amazoni kokkupandud saldo failis 400.

## 2. Konto: aste 6 ilma pankrotita

**Fakt (Steam Subscriber Agreement, Valve, algtekst kontrollitud 2026-12-26):** konto koos kogu selle kohta käiva teabega on „strictly personal" (rangelt isiklik); kasutaja ei tohi kontot müüa, selle kasutamise eest tasu võtta ega kontot muul viisil üle anda. Sisu kohta ütleb leping: „The Content and Services are licensed, not sold. Your license confers no title or ownership" (sisu ja teenused on litsentsitud, mitte müüdud; litsents ei anna omandiõigust). Litsents lõpeb lepingu või tellimuse lõppemisel. Valve ei tunnusta tellimuste üleminekuid väljaspool Steami, ka seaduse jõul toimuvaid mitte.

**Tõenäoline (teisene, Steam Supporti vastus mai 2024):** kasutaja küsis, kas konto saab testamendiga jätta, ja vastus oli, et Steam kontod ja mängud ei ole üleantavad, kontot ei saa testamendiga üle anda ja tugi ei saa kellelegi teisele juurdepääsu anda ega sisu teise kontoga ühendada.

**Loogika-tuletus (neli välja konto peal):** see on faili 401 spektri aste 6, litsents ilma omandita, aga ilma pankrotita ja ilma aegumiseta: aste on madalaim juba ostu hetkel. Astme_valija on platvorm lepinguga. Lause_koht on lepingu paragrahv 1C ja 2A. Astme_muutmine: platvorm ühepoolselt tingimusi muutes; kasutaja surm astet ei muuda, sest üleandmine on keelatud ka seaduse jõul. Raha spektri õpetus pöördub siin: raha puhul oli aste 6 viimane ja haruldane; konto puhul on see vaikeseade. Ekraanil on raamatukogu nagu sinu oma, lauses on litsents nagu Robux failis 401.

**Tõenäoline (pärandi tööriistad teiseste kaudu, detsember 2026):** Apple Legacy Contact (pärandikontakt) annab valitud inimesele pärast surma juurdepääsu iCloudi andmetele kolme aasta jooksul, aga mitte ostudele, litsentsidele ega iCloud Keychaini paroolidele. Google Inactive Account Manager (mitteaktiivse konto haldur) laseb valida 3, 6, 12 või 18 kuu vaikuse, kuni 10 inimest ja igaühele oma andmeosa; paroole üle ei anta. Meta pärandikontakt hooldab mälestuskontot, aga juurdepääsu kontole ja sõnumitele ei saa.

**Loogika-tuletus:** pärandi tööriist ei muuda astet, vaid annab koputuse õiguse ühele nimetatud inimesele piiratud ajaks. Andmed liiguvad, litsentsid ei liigu, paroolid ei liigu. Kolm eri saldot jälle: andmed, litsentsid, võtmed — igaüks oma astmel, nagu mälu puhul.

## 3. Nimi: platvorm müüb omaenda litsentsi tagasi

**Tõenäoline (X Handle Marketplace teiseste kaudu, oktoober 2025 – detsember 2026):** X ei vabasta mitteaktiivseid kasutajanimesid taotluse peale, aga alates oktoobrist 2025 pakub valitud mitteaktiivseid nimesid oma Handle Marketplace'i (nimede turu) kaudu tasulistele tellijatele. Eelisnimed kuuluvad tellimuse juurde, haruldased nimed on kutsega ja ühekordse üleminekutasuga; käivituse KKK alustas 2 500 dollarist, praegune dokumentatsioon teisese järgi viiekohalisest summast kuni seitsmekohaliseni. Nimi on tagasivõetav litsents, mitte omand: konto ümbernimetamise järel võtab X turult saadud nime tagasi ja tellimuse hüvena saadud nimi võetakse tagasi, kui tellimus katkeb üle 30 päeva. Üleminekuid on üks konto kohta kuue kuu jooksul.

**Tõenäoline (Instagram ja teised teiseste kaudu, detsember 2026):** Instagrami tingimused keelavad konto või kasutajanime ostmise, müümise ja üleandmise; mitteaktiivse nime nõudmiseks vormi ei ole. Nime vahetamisel hoitakse vana nime 14 päeva, siis vabastatakse see kõigile. TikTok võib üle 180 päeva kasutamata nime juhuslikuks numbriks lähtestada. Twitch hoiab hüljatud nime vähemalt 6 kuud, enne kui see võib vabade hulka tagasi minna.

**Loogika-tuletus (neli välja nime peal):** nimi on aste 6, aga kahe pöördega. Esiteks: platvorm on korraga astme_valija, lause koht ja ainus müüja — X müüb litsentsi, mille ta ise mitteaktiivsusest tagasi võttis, ja hind on viie- kuni seitsmekohaline, kuigi ostja ei saa omandit. Teiseks: aeg muudab astet mõlemas suunas. Vaikus võtab nime ära (TikTok 180 päeva, Twitch 6 kuud), aga Instagrami puhul vaikus nime ei vabasta — sama koputuse puudumine, vastupidine tulemus, valija otsustab. Nimi on seega puhtaim näide, et aste ei ole asja omadus: sama sõna, sama kasutaja, eri platvormil eri aste, ja ühel platvormil muutub aste tellimuse katkemisega 30 päeva jooksul.

## 4. Hääl: ainus, kus seadus pani astme inimese poole

**Tõenäoline (Tennessee ELVIS Act teiseste õigusülevaadete kaudu, kontrollitud 2026-12-26):** Ensuring Likeness, Voice and Image Security Act (ELVIS Act, sarnasuse, hääle ja kujutise turvalisuse tagamise seadus) jõustus 01.07.2024 ja muutis Tennessee 1984. aasta Personal Rights Protection Acti (isikuõiguste kaitse seadust). Seadus annab igale inimesele varalise õiguse (property right) oma nime, foto, hääle ja sarnasuse kasutamisele; hääl on kaitstud ka siis, kui heli ei sisalda inimese tegelikku häält, vaid selle simulatsiooni, kui hääl on äratuntav ja konkreetsele inimesele omistatav. Vastutus lasub nii nõusolekuta kaubanduslikul kasutajal, teadlikul avaldajal kui ka tööriista levitajal, mille peamine eesmärk on konkreetse äratuntava inimese foto, hääle või sarnasuse tootmine. Õigus jätkub pärast surma: pärijatele või loovutuse saajatele ainuõigusena 10 aastat ja pärast seda edasi, kui ei ole tõendit kahe aasta kaubanduslikust mittekasutamisest. Seadus ei kasuta sõnu „tehisintellekt"; test on äratuntavus, mitte tehnoloogia.

**Loogika-tuletus (neli välja hääle peal):** hääl on neljast ainus, kus astme_valija on seadusandja ja aste on inimese poolel: hääl on vara, simulatsioon kaasa arvatud, ja tööriista tegija vastutab koos kasutajaga. Lause_koht on seadus, Tennessee Code Annotated paragrahv 47-25-1101 ja järgmised, mitte platvormi tingimused. Astme_muutmine on aeglane ja avalik: seadusemuudatus, mitte menüü uuendus. Aga piir on selge: üks osariik, äratuntavuse test, kaubanduslik ja teadlik kasutus. Hääl, mida keegi ära ei tunne, kaitset ei saa — aste sõltub kuulaja kõrvast, nagu nime aste platvormist.

**Teooria:** hääl näitab teed mälu ja konto jaoks. Kui simulatsioon on vara, siis võib ka mälu koopia ja konto sisu olla vara, kui seadus selle nii ütleb. Praegu ütleb lause vastupidist, sest lause kirjutas platvorm. Küsimus ei ole tehnoloogias, vaid selles, kes lause kirjutab.

## 5. Neli välja koos: tabel

| Valdkond | omandi_aste | astme_valija | lause_koht | astme_muutmine |
|---|---|---|---|---|
| AI mälu | iga saldo oma aste, umbes 2–4 | tegija | abileht ja tingimused | tegija ühepoolselt, menüü ja vaikeseaded |
| Konto (Steam) | 6 litsents ilma omandita | platvorm | leping 1C ja 2A | platvorm ühepoolselt; surm ei muuda |
| Nimi (X, Instagram) | 6 tagasivõetav litsents | platvorm, korraga ka müüja | tingimused ja turu reeglid | vaikus, tellimuse katkemine 30 päeva, ümbernimetamine |
| Hääl (Tennessee) | 1 poole: vara, ka simulatsioon | seadusandja | seadus 47-25-1101 ja järgmised | seadusemuudatus, aeglane ja avalik |

**Loogika-tuletus (ühine):** neli välja peavad raha väljaspool. Kolm uut täpsustust: üks asi võib olla mitu saldot eri astmetel (mälu, pärand); aste 6 võib olla vaikeseade, mitte erand (konto, nimi); valija võib olla korraga kohtunik ja müüja (X nimi) või seadusandja inimese poolel (hääl). Agendikoodi lugemisel tuleb sama tabel iga volituse kohta küsida: mitu saldot, kes valis lause, kus lause elab, kes saab seda muuta ja mis juhtub vea korral.

## 6. Punktid 1–2 ausalt

**Tõenäoline (agendikood):** algtekstini ei liikunud. I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 teisese peal. Otsing andis samad teisesed: MKM nädalainfo, valitsuse 12.11.2026 päevakord (agendikood on inimesega seotud unikaalne kood, mis võimaldab tuvastada, millal tegutseb inimese nimel tehisintellekti agent) ja LinkedIni võrdlus eelnõu tekstiga (kood volitust ei tõenda ega piira, piir peab elama teenuses). Uut algteksti ega stenogrammi ei avanenud.

**Tõenäoline (TI-Hüpe):** tulemusi ei ole. Eurydice kokkuvõte püsib: Tartu Ülikool koos Stanfordi ja OpenAI-ga, umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatakse 2026. aasta lõpus. Tähtaeg ei ole 26.12 seisuga möödas; kui 01.01.2027 seisuga tulemusi ei ole, tuleb möödumine ausalt märkida.

## 7. Kuumad leiud

1. **Fakt (Steam):** konto on lepingu järgi rangelt isiklik ja sisu on litsents, mitte müük; Valve ei tunnusta üleminekuid ka seaduse jõul. Miks oluline: aste 6 ei ole pankroti erand, vaid konto vaikeseade, ja testament seda ei paranda.
2. **Tõenäoline (X nimi):** platvorm võtab mitteaktiivse nime tagasi ja müüb selle litsentsi viie- kuni seitsmekohalise hinnaga, võttes selle uuesti tagasi, kui tellimus katkeb üle 30 päeva. Miks oluline: valija on korraga kohtunik ja müüja; hind ei osta omandit.
3. **Tõenäoline (ELVIS Act):** hääl, ka simulatsioon, on Tennessee seaduses vara ja õigus elab pärast surma edasi; tööriista tegija vastutab koos kasutajaga. Miks oluline: ainus neljast, kus seadus pani astme inimese poole — tõend, et aste on lause, mitte asja omadus.
4. **Loogika-tuletus (mälu saldod):** AI mälu on vähemalt kolm saldot eri astmetel ja igaüks vajab eraldi kustutust ja eksporti; impordi kadu on tegija valik, mille Anthropic abilehel otse välja ütleb. Miks oluline: „mälu on sinu oma" on turunduslause, kuni saldo loendit ei ole.

## 8. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda nelja välja, saldo loendi ja tagastuse tingimuse vastu).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Kontrollkäik 138 (Eesti Loto 2025 aruande PDF ise, NIS2 ülevaate PDF otselink, Bloomberg ise, direktiivi 2026/804 Eesti ülevõtmine, Custody korralduse algtekst, X Handle Marketplace'i ja ELVIS Acti algtekst).
4. Süntees 118 (saldo loend ja valija-müüja kaardiväljadena; aste 6 vaikeseadena).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Anthropicu mälu import ja eksport algallikana: https://support.claude.com/en/articles/12123587-import-and-export-your-memory-from-claude
- ChatGPT mälu teiseste kaudu: https://iloveaiagent.com/blog/how-to-delete-chatgpt-history ja https://thinkshelf.app/blog/chatgpt-memory-export ja https://loomwise.app/guides/export-chatgpt-memory/
- Steam leping ja konto pärand teisese kaudu: https://proceedly.io/blog/what-happens-to-my-steam-account-when-i-die ja https://www.goodu.org/en/wiki/steam-account
- Pärandi tööriistad teiseste kaudu: https://www.sortmylegacy.com/resources/apple-legacy-contact-google-inactive-account-manager-facebook-legacy-contact ja https://www.inheritans.com/en/guides/google-apple-meta-accounts-after-death/
- Kasutajanime reeglid teiseste kaudu: https://checkmyusername.com/guides/username-taken-what-to-do ja https://vitrine.tech/guides/how-to-claim-a-username
- ELVIS Act teiseste õigusülevaadete kaudu: https://www.reedsmith.com/articles/tennessee-efforts-protect-rop-against-genai-imitations-deepfakes/ ja https://www.jdsupra.com/legalnews/tennessee-all-shook-up-over-ai-7183846/
- Agendikood teiseste kaudu: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused ja https://www.valitsus.ee/uudised/valitsuse-121126-istungi-kommenteeritud-paevakord
- TI-Hüpe: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Alus: failid 401, 403 ja 404 samas kaustas; `kaardid.json` v369. Vastuolu korral kehtib fail 405.

*Uuendatud: 2026-12-26 05:09 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
