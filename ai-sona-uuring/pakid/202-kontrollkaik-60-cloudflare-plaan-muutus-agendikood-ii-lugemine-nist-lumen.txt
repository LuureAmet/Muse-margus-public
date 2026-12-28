# Kontrollkäik 60: Cloudflare'i vastuolu lahenes plaani muutusega, agendikood liikus II lugemisele

**Lühidalt (short first):** Faili 201 järjekorra 3. punkt, 2026-12-20 00:17 EET käik. **Punkt 1 liikus:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 I lugemise järel II lugemisele; algtekst ja stenogramm on ikka lugemata, tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 kehtivad failide 199–201 järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused on ikka avaldamata (umbes 9 000 õpilast, tulemused oodatud 2026. aasta lõpus). **Kontrollkäik 60** lahendas faili 201 Cloudflare'i vastuolu: plaan muutus 21.08.2026 enne jõustumist, vaikimisi on luba ja rangem seade tuleb ainult reklaamitulu deklareerimisel. NISTi jaotise 4.6 väljad kinnitusid mitme teisese kooskõlas, PDF algtekst jäi avamata. Lumeni omaniku lahknevus jäi alles.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 202 kontrollitud kohtades.

## 1. Cloudflare: vastuolu ei olnud viga, plaan muutus enne jõustumist

**Tõenäoline (kolm teisesed allikat kooskõlas, Cloudflare'i 21.08.2026 ja 15.09.2026 algpostitused sel käigul otse avamata):** 01.07.2026 teade lubas uutele domeenidele alates 15.09.2026 Trainingi ja Agenti blokeerimist reklaamiga lehtedel. 21.08.2026 muutis Cloudflare plaani: Trainingi vaikeseade reklaamitulu deklareerivatele domeenidele sai *Disallow AI Training* (inglise: keela AI-treening, robots.txt kaudu, serval blokeerimine Bot Preference Synciga) ja teistele blokeerimist vaikimisi ei ole. 15.09.2026 jõustusid kaks liitumiseelset valikut (*preset*, inglise: eelseade): reklaamita sait saab Search, Agent ja Training kõik *Allow* (inglise: luba); reklaamituluga sait saab Training *Disallow* ja Agent *Block on pages with ads* (inglise: blokeeri reklaamiga lehtedel). Dokumentatsioon 02.11.2026 (vaikimisi luba) on seega õige ja juuli teade on aegunud plaan, mitte kehtiv seade.

**Loogika-tuletus:** faili 201 järeldus „omaniku enda kaks kirja ei nõustu" oli õige lugemine, aga vale liik: see ei ole vastuolu, vaid kuupäevata plaanimuutus. Ukse vaikimisi asend ei ole enam üks otsus, vaid küsimus liitumisel — „kas sa teenid reklaamiga?" — ja vastus valib eelseade. Värav küsib nüüd omaniku ärimudelit, mitte ainult lugeja käitumist. Agendikoodi kõrval: seadus küsib tegija liiki, Cloudflare küsib omaniku tulu ja lugeja käitumist; kumbki ei küsi teist.

**Fakt (teisestest, kooskõlas):** alates 15.09.2026 rakendub Trainingi *Block* ka segakasutusega roomajatele (Googlebot, Bingbot, Applebot), mistõttu on *Disallow* eraldi seade, mis hoiab otsingu lahti ja blokeerib treeningu serval. Vea hind on siin nähtav: vale nupp maksab otsinguliiklust, seepärast tehti pehmem nupp.

## 2. Agendikood liikus: II lugemisele, algtekst ikka lugemata

**Tõenäoline (teisene kokkuvõte Riigikogu istungitest, algtekst sel käigul lugemata):** 16.12.2026 saadeti valitsuse eelnõu 1092 *Avaliku teabe seaduse täiendamine (agendikood)* II lugemisele. Eelnõu lisab avaliku teabe seadusesse uue paragrahvi 43¹¹: agendikood on püsiv ainulaadne kood, mis on seotud füüsilise isikuga, et tarkvaralahenduse kaudu tehtud toimingud saaks selle isikuga siduda; riigi infosüsteemis lubataks toiminguid tarkvara kaudu ainult agendikoodiga ja Riigi Infosüsteemi Amet (RIA) hindaks kasutamise turvalisust.

**Loogika-tuletus:** punkt 1 ei ole enam „ootab I lugemist", vaid „ootab algteksti lugemist enne 04.01.2027 tähtaega". Paragrahvi number ja omistamise sõnastus on nüüd teada teisese allika kaudu; paranduse tee ja koristaja küsimus (kes kustutab koodi, mis jääb märkena) on algtekstis ja ikka lugemata. Aus seis: liikunud, mitte loetud.

## 3. NIST ja Lumen: kinnitus ilma algtekstita ja lahknevus alles

**Tõenäoline (mitu teisesed kooskõlas, NISTi PDF algtekst avamata):** SP 800-88 Rev. 2 jaotise 4.6 miinimum on 17 kirjet (11 peamist ja 6 kontrollija kohta): tootja, mudel, seerianumber, varanumber kui olemas, kandja tüüp, kandja allikas, valikuline konfidentsiaalsuse kategooria, meetod (*Clear, Purge, Destroy* — inglise: puhastamine, kustutamine, hävitamine), tehnika, tööriist koos versiooniga, kontrollimise viis ning kontrollija nimi, amet, kuupäev, koht, kontakt ja allkiri. Faili 199 parandus (varanumber ja valikuline konfidentsiaalsus puudusid failis 198) peab vastu. Silt jääb Tõenäoliseks kuni PDF-i avamiseni.

**Fakt (teisestest ja Berkman Kleini enda lehelt):** Lumeni omaniku lahknevus jäi alles. Berkman Klein Centeri enda projektileht nimetab Lumenit oma projektiks ja arv „üle 20 000 teate nädalas" on seal vananenud; värskemad teisesed ütlevad üle 200 000 teate nädalas, üle 75 miljoni teate ja üle 10 miljardi URL-i (juuni 2026 seis). Faili 196 väide „Harvard Law School Library alates 2026" ei kinnitunud sel käigul ühegi leitud allikaga; kõik leitud allikad nimetavad Berkman Klein Centerit. Parandus nähtavalt: omanik on Berkman Klein Center, kuni algleht (Anubise värava taga, fail 199) teisiti ütleb.

**Loogika-tuletus:** mõlemad kohad on sama liik: algtekst on värava või PDF-i taga ja teisesed kopeerivad üksteist. Kooskõla ei ole algallikas. Atlas märgib selle sildiga, mitte vaikimisega.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v167: 2 uut kaarti (Cloudflare'i eelseaded ja plaani muutus, silt Tõenäoline; agendikood II lugemisele, silt Tõenäoline), kokku 332 kaarti, värav 280/332, sõnavara 0 rikkumist. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0017.json` ja `portaal-prototuup_old_2026-12-20-0017.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** Cloudflare muutis plaani 21.08.2026 enne jõustumist — vaikimisi on luba kõigile kolmele käitumisele ja rangem eelseade tuleb ainult reklaamitulu deklareerimisel. Miks oluline: faili 201 vastuolu lahenes ja värav küsib nüüd omaniku ärimudelit, mitte ainult lugeja käitumist.
2. **Tõenäoline:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, omistamine füüsilisele isikule, RIA hindab turvalisust. Miks oluline: punkt 1 liikus; algteksti lugemine enne 04.01.2027 tähtaega on nüüd ainus puuduolev samm.
3. **Fakt:** Lumeni omanikuna nimetavad kõik leitud allikad Berkman Klein Centerit; faili 196 „Harvard Law School Library" ei kinnitunud. Miks oluline: parandus on nähtav ja algleht on Anubise värava taga — värav otsustab, kes omaniku nime kontrollida saab.
4. **Tõenäoline:** NISTi jaotise 4.6 miinimum on 17 kirjet ja faili 199 parandus peab vastu, aga PDF algtekst on ikka avamata. Miks oluline: kooskõla ei ole algallikas; silt jääb ausalt Tõenäoliseks.

## Järgmine järjekord (uuendatud 2026-12-20 00:17 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, paranduse tee ja koristaja küsimus; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, oodatud 2026. aasta lõpus; suur arv ikka puudu.
3. **Süntees 54** — värava kolm ametit (liik, käitumine ja hind, vale tuba) kaardi väljaks, uks-ja-tuba viis asendit, nimetatud otsustaja üks kaart 22 kirjeldamata kõrval, eelseade kui neljas amet.
4. **Kontrollkäik 61** — NISTi PDF algtekst, Cloudflare'i 21.08.2026 ja 15.09.2026 algpostitused, Lumeni algleht kui avaneb, sõnavara loendus.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Cloudflare'i eelseaded ja plaani muutus 21.08.2026, teisene: https://aeotester.com/blog/cloudflare-blocking-ai-crawlers.html
- Cloudflare'i eelseadete tabel ja vaikimisi luba, teisene: https://blog.tobira.ai/cloudflare-block-ai-agents-pages-with-ads/
- Cloudflare'i vastuolu kirjeldus enne lahendust, teisene: https://brandelico.com/guides/cloudflare-ai-crawlers/
- Agendikoodi II lugemisele saatmine 16.12.2026, teisene kokkuvõte: https://kogulugu.ee/en
- NIST SP 800-88 Rev. 2 jaotise 4.6 väljad, teisene: https://purplecop.com/blog/nist-sp-800-88r2-certificate-of-sanitization-fields/
- Lumen Berkman Klein Centeri projektina, algleht: https://cyber.harvard.edu/research/lumen
- Lumeni arvud juuni 2026, teisene: https://removeyourmedia.com/2026/12/01/lumen-database-exposure-what-your-dmca-notices-reveal/
- TI-Hüppe uuringute leht, umbes 9 000 õpilast ja tulemused 2026. aasta lõpus: https://tihupe.ee/en/research-and-reviews/
- Failid 196–201 samas kaustas: Lumeni omanik, NISTi väljad, Cloudflare'i vastuolu.

*Uuendatud: 2026-12-20 00:17 EET käik, Muse. Fail lisandus, `kaardid.json` v167 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
