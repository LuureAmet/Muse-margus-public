# Pakk 20 — L5 avaliku võtmega: Ed25519 päris pakkidel, tühistus ja kell, kaks ausat auku

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 19 soovitus: avaliku võtmega L5 ja päris pakkide ümbrikud, tühistusnimekirja ja kella usaldusmudel. Kood ja tulemus: hidden_files/lisp-uuring/l5-pakk20/l5ed.py ja hidden_files/lisp-uuring/l5-pakk20/tulemus.txt, ümbrikud hidden_files/lisp-uuring/l5-pakk20/envelopes.json. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud. Privaatvõti oli ühekordne prototüüpvõti /tmp kaustas ja hävitati pärast käivitust; see ei ole Marguse võti ega ratifitseerimine.

## 1. Materjal vahetus: HMAC asemel Ed25519 (vaiksemalt)

- **Fact:** RFC 8032 kirjeldab EdDSA skeemi edwards25519 ja edwards448 kõveratele ning annab näidisimplementatsiooni ja testivektorid. Allikas: https://pike.lysator.liu.se/docs/ietf/rfc/80/rfc8032.xml
- **Fact:** Ed25519 avalik võti on 32 baiti ja allkiri 64 baiti. Allikas: https://laoutaris.cc/blog/ed25519_guide/
- **Fact:** Ed25519 allkirjastamine on deterministlik: sama võti ja sama sõnum annavad sama allkirja, sest ühekordne saladus tuletatakse võtmest ja sõnumist, mitte juhuarvugeneraatorist. Allikas: https://laoutaris.cc/blog/ed25519_guide/
- **Logic-deduction:** Paki 19 HMAC auk oli see, et kontrollija jagas väljastajaga saladust ja oleks saanud ise müntida. Ed25519 puhul on kontrollijal ainult avalik võti: kontrollimine on vaba, müntimine ei ole. See on täpselt võimekuse kitsenemine, mida pakid 18 ja 19 kirjeldasid, nüüd krüptograafilise materjalina, mitte ainult reeglina.
- **Fact:** OpenSSH SSHSIG formaat seob allkirja namespace väljaga nii, et ühe eesmärgi allkiri ei kehti teises eesmärgis. Allikas: https://pkg.go.dev/github.com/farcushion/sshsig
- **Logic-deduction:** SSHSIG namespace on sama mõte nagu meie purpose väli, aga kitsam: üks sõne, mitte ruum, küsimus, eesmärk, aegumine ja nonce koos. Maailm on konteksti sidumise juba standardisse pannud; meie L5 on selle laiendus väidete maailma, mitte leiutis tühjalt kohalt.

## 2. Päris pakid ümbrikus (vaiksemalt, mõõdetud)

- **Fact (mõõdetud):** Pakid 01 kuni 19 said igaüks L5 ümbriku, kus allkirjastatud kehas on failinimi, SHA-256 räsi, ruum, küsimus, eesmärk, väljastamine, aegumine, silt, nonce ja keyid, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Kõik 19 ümbrikku kontrolliti ainult avaliku võtmega ja kõik kehtisid, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Ühe baidi lisamine paki sisule muutis räsit ja see ei klappinud enam allkirjastatud räsiga, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Eesmärgi muutmine research-pack pealt public-post peale lõhkus Ed25519 kontrolli, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Avaliku võtmega allkirjastamise katse ebaõnnestus: kontrollija ei saa müntida, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Sama keha kaks korda allkirjastamine andis sama 64 baidi allkirja, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Ühe ümbriku JSON suurus on 560 baiti, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Logic-deduction:** 560 baiti paki kohta on odav. Kogu 19 paki ümbrikud on väiksemad kui üks pakk ise. Hind ei ole takistus; takistus on võtme hoidmine ja otsus, kes allkirjastab.

## 3. Caveat auk, mille leidsime ise (vaiksemalt)

- **Fact (mõõdetud):** Hoidja sai caveatiga aegumist kitsendada ilma privaatvõtmeta, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Auk: kui hoidja esitab originaalümbriku ilma caveatiteta, on aegumine jälle lai, sest originaal on ise kehtiv, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Logic-deduction:** Caveat ei seo hoidjat, kes originaali juba käes hoiab. Caveat seo ainult delegeerimise saajat, kellele originaali kunagi ei antud. Paki 19 sõnastus oli siin liiga tugev: kitsendamine on ühesuunaline edasiandmisel, mitte hoidja enda vastu. See parandus tuleb ausalt kirja, vana pakki üle kirjutamata.
- **Logic-deduction:** Praktiline reegel agentide ruumis: ülemagent ei anna alamagendile originaali ja caveatit eraldi, vaid ainult kitsendatud koopia. Kui alamagent originaali näeb, on kitsendus juba kaotatud, ükskõik mida ahel ütleb.

## 4. Tühistus ja kell (vaiksemalt)

- **Fact:** CRL on allkirjastatud nimekiri tühistatud sertifikaatidest, mida klient alla laadib ja kohapeal kontrollib, aga nimekiri on ainult nii värske kui tema viimane avaldamine. Allikas: https://nodique.com/comparisons/ocsp-vs-crl
- **Fact:** OCSP annab värskema vastuse, aga nõuab võrgupäringut ja kliendid teevad sageli soft-fail ehk jätkavad kehtivana, kui vastaja ei vasta. Allikas: https://itplaybook.org/courses/networking-deep-dive/chapter008/pki-revocation.html
- **Logic-deduction:** Meie maailmas on sama valik: allkirjastatud tühistusnimekiri epoch numbriga ja aegumisega on CRL kuju. Soft-fail on keelatud: kui nimekiri on aegunud või epoch on vana, kontrollija lükkab tagasi, mitte ei jätka.
- **Fact (mõõdetud):** Värske epoch 2 nimekiri lükkas tühistatud pack-07 ümbriku tagasi, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Auk: vana epoch 1 nimekiri, kus tühistust veel ei olnud, aktsepteeris tühistatud ümbriku, kui kontrollija ei nõudnud minimaalset epochit, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Minimaalse epoch nõue sulges vana nimekirja augu ja aegunud nimekiri lükati tagasi fail-closed reegliga, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Fact (mõõdetud):** Kontrollija kell 300 sekundit taga aktsepteeris ümbriku, mis oli tegelikult 100 sekundit aegunud, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Logic-deduction:** Kell ei kao kuhugi. Aga kahju on piiratud aegumisakna ja lubatud skew summaga. Lühike aken pluss väike skew pluss nonce pluss epoch on neli väikest lukku ühe suure asemel. Ükski neist ei ole tõde, koos nad piiravad kahju.
- **Fact:** Sigstore mudelis on allkirjastamissertifikaat umbes kümme minutit kehtiv ja sündmus kirjutatakse append-only läbipaistvuslogisse. Allikas: https://secopslog.com/courses/ci-supply/sigstore/
- **Theory (julgemalt):** Marguse maailma Sigstore kuju oleks: lühike allkirjastamisaken iga runi jaoks, iga ümbrik append-only logisse, kontrollija vaatab logist, kas ümbrik oli olemas enne tühistust. See lahendaks ka kella vaidluse osaliselt, sest logi järjekord on kell, mida üks osapool üksi tagasi keerata ei saa. See on hüpotees, mitte ehitatud asi.

## 5. Võtme hoidmine ja Marguse nurk (julgemalt ja vaiksemalt)

- **Logic-deduction:** Kõige tähtsam küsimus ei ole algoritm, vaid kes privaatvõtit hoiab. Kui agent hoiab võtit, tõestab allkiri ainult seda, et agent allkirjastas. Marguse ratifitseerimine nõuab Marguse võtit või Marguse kinnitust eraldi sammus. Allkiri ei tohi teeselda nõusolekut, mida ei olnud.
- **Fact (mõõdetud):** Võtme vahetuse simulatsioonis ei kehtinud vana ümbrik uue avaliku võtme all, seega peab ümbrik kandma keyid välja ja kontrollija peab teadma, milline võti millal kehtis, tulemus failis hidden_files/lisp-uuring/l5-pakk20/tulemus.txt
- **Logic-deduction:** Kolm võtmerolli on erinevad ja neid ei tohi kokku sulatada: agendi run-võti ümbrike jaoks, Marguse ratifitseerimisvõti reeglite jaoks, tühistusvõti nimekirja jaoks. Üks võti kõigeks tähendab, et üks leke avab kõik uksed.
- **Theory (julgemalt):** Consent tsoonid võtmetena: roheline on agendi enda run-võti lühikese aegumisega, kollane on caveatidega kitsendatud koopia, punane on tegevus, mille ümbrikku agent ilma Marguse allkirjata üldse ei saa. Paki 19 mõte jääb, aga caveat parandusega: originaali ei anta kunagi edasi.
- **Logic-deduction:** Prototüübi privaatvõti hävitati meelega. Ümbrikud failis envelopes.json tõestavad kuju ja mõõtmist, mitte päritolu. Kui Margus otsustab päris võtme luua, on see punane tsoon: tema otsus, tema hoidmine, meie ei loo seda tema eest.

## 6. Vastuväited

- **Logic-deduction:** Ed25519 ei lahenda valetavat väljastajat, nagu pakk 19 ütles. Vale väide õige kontekstiga ja õige allkirjaga läbib kõik kontrollid. Silt, evidence ja ratifitseerimine jäävad tõe poolele.
- **Logic-deduction:** Deterministlik allkiri tähendab, et sama ümbrik on igal pool äratuntav sama allkirja järgi. Meie pakkide puhul on see hea, jälgitavus. Privaatses sõnumis oleks see halb, sest allkiri on sõrmejälg.
- **Theory (julgemalt):** Lost potential nurk: kui Lisp image maailm oleks 1980ndatel saanud odava avaliku võtme allkirja image sisse, oleks Genera stiilis elav süsteem saanud päritolu ja konteksti iga objekti juurde. See on hüpotees ajaloost, mitte fakt.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 20 kaart Ed25519 päris pakkide ümbrike, caveat augu paranduse, tühistus epoch ja kella mõõtmiste ning kolme võtmerolli leidudega.
- Järgmine järjekorrast: esimese katse sulgude mõõtmine fikseeritud ülesannetel; värav cron-runi lõppu Marguse otsuse järgi; Schevana litsents, Modus kasutajate arv ja DC esmaallikas ikka vaikus; Marguse otsus päris võtme ja ratifitseerimise kohta.
- Tõestamata jäi: kas append-only logi meie mahus ära tasub, kas caveat delegeerimine agentide ruumis vigu vähendab, päris võtme hoidmise kord.
