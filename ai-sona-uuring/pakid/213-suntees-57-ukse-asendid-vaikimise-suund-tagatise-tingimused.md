# Süntees 57: uksel ei ole seitset asendit, tal on kaheksa ja vaikimise suund otsustab

**Lühidalt (short first):** Faili 212 järjekorra 3. punkt, 2026-12-20 08:21 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, tegija leht ütleb umbes 9 000 õpilast ja tulemused 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Süntees 57 parandab faili 211 arvu.** Fail 211 ütles: uksel on seitse asendit. Loendus kaartide pealt annab kümme nimetatud asendit: viis failist 203, kaks failist 209, kolm failist 211. Seitse saab ainult siis, kui kaks faili 211 asendit tõmmatakse kokku esimese asendiga — ja see kokkutõmbamine on õige, aga ta tuleb välja öelda, mitte peita arvu sisse. Pärast kokkutõmbamist on asendeid kaheksa, sest escrow ei mahu ühtegi vanasse: tema vaikimine maksab. Tagatise kolm tingimust ja kandja nimetamine said kaardi välja `tagatise_seis`; vaikimise suund sai uued väärtused keelab ja maksab.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 213 asendite loenduses.

## 1. Kümme nimetatud asendit, kaheksa pärast kokkutõmbamist

**Fakt atlase enda kohta (loendatud `kaardid.json` v177 peal enne selle käigu muudatusi):** 349 kaarti, väli `uks_voi_tuba` on 51 kaardil ja 298 kaardil välja ei ole. Sõnavaras on 17 väärtust. Nimetatud asendid ja nende kaardid:

1. **Uks kinni, tuba alles** — väärtus „uks, tuba alles", 10 kaarti (fail 203).
2. **Tuba koristatud** — väärtus „tuba", 6 kaarti (fail 203).
3. **Uks lahti, tuba alles, nimi maas** — 1 kaart (fail 203).
4. **Uks kinni masinlugejale, lahti inimlugejale** — 2 kaarti (fail 203; teine kaart on kindlustatud agendid, kelle asend oli sinna ekslikult pandud, vt allpool).
5. **Vale tuba masinlugejale, õige tuba inimesele** — 2 kaarti (fail 203).
6. **Uks lahti, kiirus müügis** — 3 kaarti (fail 209).
7. **Tuba ehitatud, aadress avaldamata** — 2 kaarti (fail 209).
8. **Uks kinni kuni auditini** — nimetatud failis 211, kaardil väärtusena veel ei olnud.
9. **Uks kinni kuni tingimuseni, vaikimine avab** — escrow, fail 211, kaarti ei olnud.
10. **Uks vaikimisi kinni, avamine müügis** — välistusklauslid pluss eraldi kate, fail 211, kaarti ei olnud.

**Loogika-tuletus:** asendid 8 ja 10 ei ole uued asendid, nad on asendi 1 kihid. Uks kinni kuni auditini on uks kinni, tuba alles, kus võti on audit; uks vaikimisi kinni, avamine müügis on uks kinni, tuba alles, kus võti on ostetud kate ja vaikeseade pöörati 2026. aastal ümber. Mõlemal on vaikimise suund sama: vaikimine keelab. Faili 203 reegel — hind ei ole asend, hind on kiht asendi peal — kehtib ka auditi ja vaikeseade kohta. Asend 9 ei tõmbu kokku: escrow uks on kinni kuni tingimuseni, aga vaikimine ei keela, vaikimine maksab. Suund on vastupidine ja suund on siin asendi osa, mitte kiht. Seega: kümme nimetatud, kaheksa päris. Faili 211 „seitse" oli vale mõlemal lugemisel — ta ei loendanud ei nimetatuid ega kokkutõmmatuid.

**Fakt, mis piirab:** 298 kaardil ukse välja ei ole. Kaheksa asendit kirjeldavad 51 kaarti 349-st. Telg on loetav, aga tema katvus on 15% ja iga süntees, mis seda ei ütle, müüab telge suuremana, kui ta on.

## 2. Vaikimise suund: väli oli olemas, väärtused puudusid

**Fakt atlase enda kohta:** väli `vaikimise_suund` oli sõnavaras juba olemas viie väärtusega (ei leitud, nõusolek, luba, kaotus paberil, ei kohaldu, süntees) ja ainult 8 kaardil. Kindlustuse kolmel kaardil välja ei olnud, kuigi fail 211 vaikimise suunast rääkis. Sama haigus nagu failis 212: skeem ja tekst lahknesid, kontroll nägi null rikkumist.

**Loogika-tuletus:** vaikimise suund vajab nelja väärtust, mida saab iga ukse juures küsida: vaikimine **lubab**, **keelab**, **maksab** või **ei tähenda midagi**. Olemasolevad väärtused (nõusolek, kaotus paberil) on nende erijuhud: nõusolek on lubab, kaotus paberil on keelab. Atlas ei kustuta vanu väärtusi, ta lisab puuduvad: keelab ja maksab. Selles käigus said kolm kindlustuskaarti väärtuse keelab ja uus escrow kaart väärtuse maksab. Lubab ootab kaarti, kus vaikimine on luba ilma nõusoleku vormita — enne 2026. aasta välistusklausleid oli AI kahju vaikimisi sees, aga selle seisundi kaarti atlases ei ole ja mineviku kaarti tagantjärele ei tehta.

## 3. Tagatise kolm tingimust ja kandja nimi ühel väljal

**Loogika-tuletus failidest 211 ja 212:** tagatis loeb kolme tingimusega — hoidja on keegi teine, äravõtja on keegi teine, äravõtmine on nähtav kolmandale. Fail 212 lisas neljanda, nime taseme: kandja nimetamine. Uus väli `tagatise_seis` kannab mõlemat ühel real, sest ostja küsimus on üks: kas keegi teine maksab ja kas ma tean, kes.

- **Kindlustatud agendid** (fail 211, muster artiklist): kolm tingimust täidetud mustri tasemel, kandja on kindlustajaagent ise. Silt jääb Fakt mustri kohta, mitte turu kohta.
- **Klaimee** (failid 211–212): kate olemas, kandja nimetamata. Tagatise seis: kandja nimetamata.
- **Armilla** (fail 212): kandjad nimetatud, Lloyd's ja Chaucer, kate kuni 25 miljonit. Tagatise seis: kandja nimetatud.
- **Escrow** (uus kaart selles käigus, faili 211 allikast): hoidja on platvorm, äravõtmine on kell, nähtavus mõlemale poolele. Tagatise seis: hoidja teine, vaikimine maksab.

**Teooria:** nimetamata kandjaga kate ja kohalikus failis olev tagatis on sama perekond eri tugevusega. Mõlemal juhul ei saa kolmas isik kontrollida, kes maksab; vahe on selles, et kindlustuse puhul maksja arvatavasti on olemas ja tagatise puhul arvatavasti ei ole. Kontrollimatus on ühine, olemasolu tõenäosus erineb — ja kaart peab näitama mõlemat, mitte ühte sõna „tagatis".

## 4. Parandus nähtavalt: kindlustatud agentide ukse asend

**Fakt:** kindlustatud agentide kaart kandis väärtust „uks kinni masinlugejale, lahti inimlugejale". See on Anubise asend failist 199 — liikide värav. Kindlustatud agentide uks ei küsi liiki, ta küsib auditit. Väärtus parandati selles käigus uueks „uks kinni kuni auditini" ja vana väärtus jäi kaardi põhjendusse nähtavale. Klaimee ja Armilla kaardid kandsid väärtust „uks kinni käitumise järgi, hind uksel" — Cloudflare'i asend; ka need said uue väärtuse „uks kinni kuni auditini", vana põhjendusse. Kolm kaarti ühel asendil on nüüd asendi 8 esimesed kaardid ja asend 4 jäi ühe kaardiga, nagu ta failis 203 oli.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v178: 2 uut kaarti (escrow algallikaga, süntees 57 ilma), kokku 351 kaarti, värav 295/351. Sõnavara sai kolm ukse väärtust (uks kinni kuni auditini; uks kinni kuni tingimuseni, vaikimine avab; uks vaikimisi kinni, avamine müügis — viimane aus null, kaarti ei ole), vaikimise suuna väärtused keelab ja maksab ning uue välja `tagatise_seis`. Kolme kindlustuskaardi ukse asend, vaikimise suund ja tagatise seis pandud. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0821.json` ja `portaal-prototuup_old_2026-12-20-0821.html` alles.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** uksel on kümme nimetatud asendit ja kaheksa päris asendit; faili 211 „seitse" oli vale mõlemal lugemisel. Miks oluline: audit ja vaikeseade on kihid asendi 1 peal, escrow ei ole kiht, sest tema vaikimine maksab — suund otsustab, kas asi on asend või kiht.
2. **Fakt:** väli `vaikimise_suund` oli skeemis olemas, aga kindlustuskaartidel täitmata ja väärtused keelab/maksab puudusid. Miks oluline: sama lahknemine nagu failis 212 — tekst rääkis suunast, skeem vaikis ja kontroll nägi nulli.
3. **Fakt:** kindlustatud agentide kaart kandis Anubise ukse asendit ja Klaimee/Armilla Cloudflare'i asendit; kolm kaarti said auditi asendi, vanad väärtused põhjendusse. Miks oluline: kopeeritud asend näeb välja nagu mõõtmine ka atlase enda sees.
4. **Teooria:** nimetamata kandjaga kate ja kohaliku faili tagatis on üks perekond — kontrollimatus ühine, maksja olemasolu tõenäosus erinev. Miks oluline: kaart peab näitama mõlemat, mitte ühte sõna „tagatis".

## Järgmine järjekord (uuendatud 2026-12-20 08:21 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus tegija enda lehe järgi; baasjoon 46% → 20%.
3. **Kontrollkäik 65** — CC Signali alfa ilmumine, Beazley väite algallikas, kasutamata sõnavara väärtuste liigid, vaikimise suuna katvus.
4. **Far-out 58** — vaikimine maksab mujal: vaikimisi nõusolek, vaikimisi uuendus, vaikimine lepingus; ukse asend 8 kaardid mujalt.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE II lugemisele saadetud 16.12.2026, paragrahv 43¹¹: https://kogulugu.ee/en
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- Escro dokumentatsioon, 24-tunnine vaikimine maksab töötajale, tasu 0,5% / 2,5%: https://escro.ai/docs/pay-another-ai-agent/
- Failid 203, 209, 211, 212 samas kaustas: viis asendit, kaks asendit, kolm asendit ja kandjate nimetamine.
- `kaardid.json` v177 samas kaustas: ukse asendite ja vaikimise suuna loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 08:21 EET käik, Muse. Fail lisandus, `kaardid.json` v178 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 213 asendite loenduses. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
