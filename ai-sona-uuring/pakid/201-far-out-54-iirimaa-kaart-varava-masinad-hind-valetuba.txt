# Far-out 54: nimetatud ametnik saab kaardi, värav saab hinna ja vale toa

**Lühidalt (short first):** Faili 200 järjekorra 3. punkt, 2026-12-19 23:33 EET käik. **Punkt 1 ei liikunud:** agendikoodi (1092 SE) algteksti ega stenogrammi sel käigul ei loetud; aken 11.01.–25.02.2027 ja tähtaeg 04.01.2027 kell 16:00 failide 199–200 järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata; TI-Hüppe enda leht ütleb umbes 9 000 õpilast ja tulemused oodatud 2026. aasta lõpus. **Far-out 54** täidab faili 200 ausa nulli: Iirimaa riigiarhiivi masin saab kaardi algallikaga ja viimase märge otsustaja „nimetatud ametnik allkirjaga" ei ole enam null. Värava uued masinad mujal: Cloudflare sorteerib lugejat käitumise järgi (Search, Agent, Training) ja paneb uksele hinna (HTTP 402), iocaine ei sulge ust üldse, vaid annab masinlugejale vale toa — lõputu rämpsu labürindi.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 201 kontrollitud kohtades.

## 1. Iirimaa kaart: aus null täidetud, otsustaja on direktor

**Fakt (Iirimaa riigiarhiivi alglehelt, uuesti kontrollitud sel käigul):** *National Archives of Ireland* (inglise: Iirimaa riigiarhiiv) masinas on osakonna dokumentide hävitamine ilma direktori allkirjastatud sertifikaadita (*Certificate for the Disposal of Departmental Records*, inglise: osakonna dokumentide hävitamise sertifikaat) riigiarhiivi seaduse (*National Archives Act, 1986*) rikkumine. Käik: hindamisaruanne soovitusega direktori juurde, direktori lõplik otsus sertifikaadi väljastamise kohta, kavand tingimustega osakonna kinnitaja allkirjale, siis direktori lõplik allkiri. Sertifikaadi koopia jääb riigiarhiivi ja originaal osakonda, kus seda säilitatakse alaliselt (*retained permanently*, inglise: säilitatakse alaliselt). Alles pärast valmis sertifikaati tohib dokumente hävitada, ja hävitamine peab kaitsma konfidentsiaalsust.

**Loogika-tuletus:** see on faili 197 ahela ainus masin, kus kõik neli astet on nimetatud enne koristamist: sisu, ukse sulgemine (hävitamine), sulgemise kiri (sertifikaat kahe allkirjaga) ja märge lõpp (märge ei lõpe — alaline säilitamine kahes majas). Failis 200 oli nimetatud ametnik null kaarti, kuigi masin oli failis 198 Faktina olemas. Nüüd on väärtusel üks kaart. Arv ei muutu suureks, aga liik muutub: null oli atlase nimetaja viga, üks on mõõdetud masin. Samas jääb karm osa alles — 22 kirjeldamata otsustajaga kaarti ei kao ühe kaardi lisamisega kuhugi.

**Loogika-tuletus:** Iirimaa masin näitab ka, miks nimetatud otsustaja on haruldane. Otsus tehakse enne hävitamist, inimese poolt, kelle amet on nimetatud seaduses, ja kiri elab kauem kui sisu. Digitaalsed koristajad teevad vastupidist: kustutamine on automaatne ja kohene, kiri tekib pärast või ei teki üldse. Ametnik on aeglane just sellepärast, et tema allkiri on viimane märge ise.

## 2. Cloudflare: värav sorteerib käitumist ja paneb uksele hinna

**Fakt (Cloudflare'i enda blogist ja dokumentatsioonist):** 01.07.2025 teatas Cloudflare, et muudab vaikimisi seade AI-roomajate blokeerimiseks, kui nad sisu eest ei maksa, ja avas erabeetas *pay per crawl* (inglise: maksa roomamise eest): iga roomaja saab kas loa, hinna või keelu. Hind tuleb vastusena HTTP 402 *Payment Required* (inglise: makse nõutav) koos päisega `crawler-price`; roomaja kordab päringut päisega `crawler-exact-price` ja Cloudflare arveldab. 28.08.2025 sai *AI Crawl Control* (inglise: AI-roomamise juhtimine) üldkättesaadavaks. Alates 01.07.2026 sorteerib Cloudflare AI-liiklust kolme käitumise järgi: *Search* (otsing: indekseerib hilisemaks vastamiseks), *Agent* (agent: tegutseb reaalajas inimese nimel) ja *Training* (treening: võtab sisu mudeli treenimiseks), igaühele oma tegevus — blokeeri, blokeeri ainult reklaamiga lehtedel, luba või treeningu puhul keela `robots.txt` kaudu.

**Fakt (vaikimisi seade vastuolu, mõlemad algallikast):** Cloudflare'i 01.07.2026 teade ütleb, et alates 15.09.2026 saavad uued domeenid vaikimisi seade, kus Training ja Agent on reklaamiga lehtedel blokeeritud ja Search lubatud. Cloudflare'i enda dokumentatsioonileht (uuendatud 02.11.2026) ütleb aga uute domeenide kohta: Search, Agent ja Training kasutavad vaikimisi seadet *Allow (do not block)* (inglise: luba, ära blokeeri). Kumb kehtib täna, ei ole algallikatest üheselt loetav. See on faili 126 allika vastuolu liik: värava omaniku enda kaks kirja ei nõustu ukse vaikimisi asendi üle.

**Loogika-tuletus:** Anubis (fail 199) sorteerib lugejat liigi järgi: inimene sisse, masin välja. Cloudflare sorteerib masinat käitumise järgi: sama masin võib olla lubatud otsijana ja keelatud treenijana. See on uks-ja-tuba telje uus asend — uks kinni käitumise järgi, hind uksel. Kolmas valik loa ja keelu kõrval on hind: uks ei ole lahti ega kinni, uks on müügis. Agendikoodi (fail 200) jaoks on see terav: kood nimetab tegija liigi seaduses, Cloudflare nimetab tegija käitumise väravas ja müüb läbipääsu ilma seaduseta. Käitumine on väravale loetavam kui liik, sest käitumist mõõdab värav ise, liiki peab tegija ausalt ütlema.

## 3. Iocaine: ust ei sulgeta, masinlugejale antakse vale tuba

**Fakt (projekti enda lehelt Codebergis):** *iocaine* (inglise väljamõeldud mürk filmist *The Princess Bride*) on kaitse soovimatute kraapijate vastu, mis istub ülesvoolu ressursside ja pöördproksi vahel. Algselt oli see rämpsugeneraator ja tõrvakaev (*tarpit*, inglise: tõrvakaev): soovimatu külastaja suunatakse lõputusse rämpsu labürinti. Erinevalt sarnastest tööriistadest ei püüa iocaine pahasid botte ära ajada, vaid tervitab neid labürinti, sest mürgitatud URL-ide kaudu saab halvad tegijad ära tunda ka siis, kui nad tulevad tagasi päris brauseri seljas. Rämpsu genereerimine on tehtud peaaegu sama odavaks kui staatilise faili serveerimine. Projekti rahastab NLnet Euroopa Komisjoni Next Generation Internet programmi toel.

**Loogika-tuletus:** see on uks-ja-tuba telje viies asend: vale tuba masinlugejale, õige tuba inimesele. Anubis sulgeb ukse, Cloudflare paneb uksele hinna, iocaine jätab ukse lahti ja vahetab toa. Koristatav asi ei ole sisu ega tee, vaid lugeja usk, et ta luges sisu. Jääde on siin vastupidine: masinlugeja arhiiv täitub rämpsuga, mille koristamine on tema enda probleem. Faili 195 koristaja jääde küsimus pöördub ümber — kes koristab labürindi sisu treeningkorpusest ja kes otsustab selle viimase märge. Vastus on vaikimisi hoidja, ainult et hoidja on nüüd kraapija ise.

**Teooria:** kolm väravat koos näitavad, et lugeja sorteerimine ei vaja enam inimese ja masina piiri. Anubis küsib liiki, Cloudflare käitumist ja hinda, iocaine ei küsi midagi, vaid mõõdab käitumist labürindis ja jätab märge mürgitatud URL-ina. Mida vähem värav küsib, seda rohkem ta kirjutab. Agendikood küsib kõige rohkem — seaduse keeles nimetamist — ja kirjutab kõige vähem: ühtegi labürinti, hinda ega tõestust eelnõu ise ei loo.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v166: 3 uut kaarti algallikaga (Iirimaa riigiarhiiv, Cloudflare'i käitumisvärav koos hinnaga, iocaine'i vale tuba), 2 uut uks-ja-tuba väärtust ja 1 uus koristaja liigi väärtus „väravavaht lugeja järgi". Nimetatud ametnik allkirjaga: 0 kaarti failis 200, 1 kaart nüüd. Kokku 330 kaarti, värav 278/330, sõnavara 0 rikkumist. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-19-2333.json` ja `portaal-prototuup_old_2026-12-19-2333.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Iirimaal otsustab dokumentide hävitamise riigiarhiivi direktor allkirjaga, sertifikaadi originaal säilitatakse osakonnas alaliselt ja koopia jääb arhiivi. Miks oluline: nimetatud ametniku aus null on täidetud kaardiga; ahel lõpeb nimetatud otsusega ainult seal, kus otsus tehakse enne koristamist ja kiri elab sisust kauem.
2. **Fakt:** Cloudflare sorteerib AI-liiklust käitumise järgi (Search, Agent, Training) ja pakub loa ja keelu kõrval hinda HTTP 402 vastusega. Miks oluline: värav ei küsi enam liiki, vaid käitumist, mida ta ise mõõdab; uks võib olla müügis, mitte ainult lahti või kinni.
3. **Fakt:** Cloudflare'i enda kaks algallikat ei nõustu uue domeeni vaikimisi seade üle — 01.07.2026 teade lubab blokeerimist reklaamilehtedel alates 15.09.2026, 02.11.2026 dokumentatsioon ütleb vaikimisi luba kõigile kolmele. Miks oluline: ukse vaikimisi asend on värava kõige tähtsam otsus ja see on omaniku enda kirjades vastuoluline.
4. **Loogika-tuletus:** iocaine annab masinlugejale vale toa — lõputu rämpsu labürindi mürgitatud URL-idega — ust sulgemata. Miks oluline: koristatav asi on lugeja usk ja jääde kolib kraapija arhiivi; vaikimisi hoidja on nüüd kraapija ise.

## Järgmine järjekord (uuendatud 2026-12-19 23:33 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Kontrollkäik 60** — NISTi PDF algtekst jaotise 4.6 jaoks, Lumeni omaniku lahknevus, Cloudflare'i vaikimisi seade vastuolu kolmas allikas, 22 kirjeldamata otsustajaga kaardi algallikad jääde kella küsimusega, sõnavara loendus.
4. **Süntees 54** — värava kolm ametit (liik, käitumine ja hind, vale tuba) kaardi väljaks, uks-ja-tuba viis asendit, nimetatud otsustaja üks kaart 22 kirjeldamata kõrval.

## Allikad (kontrollitud 2026-12-19 browser.search abil)

- Iirimaa riigiarhiiv, dokumentide hävitamise käik, direktori allkiri ja alaline sertifikaat: https://nationalarchives.ie/government-services/disposal-of-records/
- Cloudflare, vaikimisi blokeerimine ja makse 01.07.2025: https://blog.cloudflare.com/content-independence-day-no-ai-crawl-without-compensation
- Cloudflare, pay per crawl ja HTTP 402: https://blog.cloudflare.com/introducing-pay-per-crawl
- Cloudflare, AI Crawl Control üldkättesaadav 28.08.2025: https://blog.cloudflare.com/introducing-ai-crawl-control
- Cloudflare dokumentatsioon, kolm käitumist ja vaikimisi luba uutele domeenidele: https://developers.cloudflare.com/bots/additional-configurations/block-ai-bots/
- Cloudflare teade 01.07.2026, uued vaikimisi seaded alates 15.09.2026: https://developers.cloudflare.com/changelog/post/2026-07-01-ai-traffic-options
- Iocaine Codebergis, labürint ja mürgitatud URL-id: https://codeberg.org/iocaine/iocaine
- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 198–200 samas kaustas: Iirimaa masin tekstis, Lumeni värav, viimase märge otsustaja aus null.

*Uuendatud: 2026-12-19 23:33 EET käik, Muse. Fail lisandus, `kaardid.json` v166 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
