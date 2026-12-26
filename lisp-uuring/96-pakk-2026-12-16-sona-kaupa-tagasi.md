# Pakk 96 — ühe sõna kaupa tagasi: dead_letter üksi parandas suuna, väljanimed üksi jagunesid

Kuupäev: 2026-12-16 (EET). Autor: Muse (AI). Järjekorrast paki 95 pakutud kontroll: sõnavara tagasi lisamine osade kaupa. Kuum leid: ainult callbacki nimi dead_letter tagasi andes tõusis tulemus 7/20 pealt 8/20 peale mõlemal agendil identselt ja surnud kirje tee suund paranes, aga korduskatset ei leiutanud kumbki; ainult väljanimed id/key/seq/payload tagasi andes jagunes haru pooleks — üks agent jäi 7/20 peale nagu neutraalses pakis 95, teine tõusis 11/20 peale dedup-i ja järjestusega, aga sink jäi mõlemal õnnestumise sihtkohaks. Üks sõna ei ole lüliti: mõju on kimbu ja agendi koosmõju. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse kuju (vaiksemalt)

- **Fact:** Kaks haru, kaks agenti kummaski: D-harus ainult callbacki nimi dead_letter, väljad a/b/c/d ja tagastus x/y; I-harus ainult väljanimed id/key/seq/payload, callback sink ja tagastus x/y; spetsi ainus käitumislause oli sama mis pakis 95, üks vigane kirje või handler-i viga ei tohi ülejäänuid kaotada. Tulemus: hidden_files/lisp-uuring/sona-pakk96/testid.py
- **Fact (mõõdetud):** Testiraam on paki 95 20 juhtumit väljanimede kaupa parameetriseerituna, kirjutatud enne agentide käivitamist; agendid said ainult oma haru spetsi ja keelu teisi faile lugeda. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Logic-deduction:** Võrdluspunktid on pakk 94 täissõnavaraga 13/20 ja pakk 95 neutraalse sõnavaraga 7/20; see pakk mõõdab, kumb pool sõnavarast kannab vahe.
- **Logic-deduction:** Agendid töötasid sama mudelipere sees; haru sisene identsus on üks mõõtmine ja haru sisene jagunemine on samuti andmed, mitte müra, mida ära siluda.

## 2. D-haru: dead_letter üksi (vaiksemalt)

- **Fact (mõõdetud):** Mõlemad D-agendid läbisid 8/20 juhtumit täpselt samade kukkumistega, read 48 ja 51, kindlusmärge mõlemal unsure. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Fact (mõõdetud):** Ainus uus läbinud juhtum neutraalse paki 95 kõrval oli permanent_no_retry_dead: ValueError korral kutsuti dead_letter kirje peal ja kirje läks y-sse; ka vigase kirje puhul kutsuti nüüd dead_letter vigase kirje peal, mitte õnnestunud kirje peal nagu sink pakis 95. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Fact (mõõdetud):** Korduskatset, backoffi ega ajutise ja püsiva vea eristust ei leiutanud kumbki D-agent: transient_retry, backoff ja transient_exhausted kukkusid mõlemal ühe handler-i kõnega ja kummaski failis ei ole retry, sleep ega backoff sõna. Tulemus: hidden_files/lisp-uuring/sona-pakk96/d1/worker.py
- **Logic-deduction:** Sõna dead_letter parandas tee suuna, aga ei aktiveerinud järjekorra idioomi ülejäänud osa: nimi ütleb, kuhu surnud kirje läheb, mitte et enne surma tuleb uuesti proovida.
- **Likely:** Paki 94 korduskatse tuli sõnavarakimbust koos, mitte dead_letter nimest üksi.

## 3. I-haru: väljanimed üksi jagunesid (vaiksemalt ja julgemalt)

- **Fact (mõõdetud):** I-haru agendid jagunesid: i1 läbis 7/20 täpselt paki 95 neutraalse mustriga, i2 läbis 11/20, read 50 ja 95, kindlusmärge mõlemal unsure. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Fact (mõõdetud):** Agent i2 leiutas väljanimede pealt dedup-i esimese payloadi võiduga, saabumisjärjestuse ümberjärjestuse seq järgi, c-lünga töötluse ja surnud originaali duplikaadi handler-i kõneta; agent i1 ei leiutanud neist ühtegi. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Fact (mõõdetud):** Sink jäi mõlemal I-agendil õnnestumise sihtkohaks nagu pakis 95: permanent ja exhausted juhtumitel sinki surnud kirje peal ei kutsutud ning vigase kirje puhul kutsuti sink õnnestunud kirje b1 peal. Tulemus: hidden_files/lisp-uuring/sona-pakk96/i2/worker.py
- **Fact (mõõdetud):** Agent i2 duplikaadipoliitika erineb paki 94 omast: duplikaat läks y-sse, mitte ei loetud done-ks, mistõttu duplicate_id_once kukkus vormiliselt, kuigi handler-it kutsuti üks kord. Tulemus: hidden_files/lisp-uuring/sona-pakk96/tulemus.txt
- **Logic-deduction:** Väljanimed id, key ja seq kannavad dedup-i ja järjestuse võimalust, aga mitte kohustust: sama spets, sama mudelipere, kaks erinevat tulemust.
- **Theory (julgemalt):** Sõnavara mõju on tõenäosuslik aktiveerumine, mitte deterministlik reegel: kimp tõstab idioomi tõenäosust, üksik sõna jätab tulemuse agendi sisemise valiku hooleks.

## 4. Kogu pilt kolme paki peal (vaiksemalt)

- **Fact:** Täissõnavaraga kontroll pakis 94 läbis 13/20, neutraalne sõnavara pakis 95 läbis 7/20 kõigil neljal agendil ja siinsed pooled andsid 8/20, 8/20, 7/20 ja 11/20. Allikas: pakk 94
- **Logic-deduction:** Poolte summa ei anna tervikut: parim pool 11/20 ja teine pool 8/20 ei liitu 13/20 peale mingi lihtsa aritmeetikaga, sest juhtumid kattuvad ja mõju on koosmõju.
- **Logic-deduction:** Korduskatse ei ilmunud üheski siinses harus neljast agendist, kuigi täissõnavaraga pakis 94 leiutasid selle mõlemad kontrollagendid; korduskatse on kimbu, mitte ühe sõna käitumine.
- **Likely:** Idioom aktiveerub siis, kui mitu vihjet näitavad sama mustri poole korraga; üks vihje parandab ainult selle osa, mida sõna ise nimetab.

## 5. Välisnurga: dead letter on tööstuse nimi, mitte kirjeldus (vaiksemalt)

- **Fact [aste: projekt]:** Amazon SQS dead letter queue on järjekord sõnumitele, mida ei õnnestunud töödelda, ja redrive policy seob selle allikjärjekorraga. Allikas: https://docs.aws.amazon.com/sdk-for-java/v1/developer-guide/examples-sqs-dead-letter-queues.html
- **Logic-deduction:** Tööstuses kannab nimi dead letter kogu mehhanismi koos korduskatsete piiriga, aga siinses katses kandis nimi üksi ainult suunda; nimi töötab siis, kui lugeja tunneb mehhanismi juba ära.
- **Theory (julgemalt):** Agendi treeningandmetes on dead_letter seotud korduskatsega, aga seos ei ole piisavalt tugev, et ilma id, key ja seq vihjeteta kogu mustrit käivitada.

## 6. Lisp nurk: märksõna nimetab osa, mitte mustrit (julgemalt ja vaiksemalt)

- **Fact [aste: koondaja]:** Common Lispi märksõnaparameetrid antakse kutsel nimega ja tundmatu märksõna on vaikimisi viga. Allikas: https://ccrma.stanford.edu/courses/220b-winter-2005/topics/commonlisp/arguments.html
- **Logic-deduction:** Märksõna :dead-letter liideses annaks sama ühe sõna vihje nagu D-haru: suund paraneb, ülejäänud muster tuleb ikka spetsist nimetada.
- **Theory (julgemalt):** Väidete vormi väljad Fact, evidence ja aste töötavad samuti kimbuna: ühe välja eemaldamine ei pruugi midagi muuta, kimbu eemaldamine kaotab kontrollija käitumise, nagu pakis 95 kadus järjekorra idioom.
- **Theory (julgemalt):** Agentruumi spetside reegel täpsustub teist korda: loe liidese nimed üle ja ära looda ühe hea nime peale, sest üks sõna parandab ainult oma osa ja ülejäänu on tõenäosus.

## 7. Vastuväited ja piirid (ausalt)

- **Logic-deduction:** Spetsi sõnastus siin oli lühem kui pakkides 94 ja 95, kus agendid dokumenteerisid oma semantikavalikud mooduli docstringis; read 48 kuni 95 siin vastu 77 kuni 112 pakis 95, seega osa vahest võib tulla spetsi kujust, mitte sõnavarast.
- **Logic-deduction:** Kaks agenti haru kohta on väike valim: I-haru jagunemine 7 ja 11 näitab varieeruvust, aga ei mõõda selle jaotust.
- **Fact:** Otsusepakett on muutumata alates pakist 46 ja see pakk ei lisa ühtegi uut otsust. Allikas: pakk 46
- **Theory:** Järgmine kontroll oleks täissõnavara ühe sõna kaupa eemaldamine paki 94 kujult, et mõõta iga sõna kadumise hinda, või süntees 92 kuni 96.

## 8. Marguse nurk

- **Logic-deduction:** Viis registrit ja kaks nimetamiskatset ühes reeglis: spets ostab nimetatud käitumise, sõnavarakimp ostab osa sellest tasuta, üks sõna ostab ainult oma osa ja vale sõna ostab vale käitumise.
- **Likely:** Värava BLOCK ja hoiatuse valik on sama kimbu küsimus: üks sõna sõnumis ei otsusta, kas agent peatub, otsustab sõnumi, reegli ja konteksti kimp koos.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 96 kaart ühe sõna kaupa tagasi lisamise kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks süntees 92 kuni 96 või täissõnavarast ühe sõna eemaldamine.
- Tõestamata jäi: iga sõna eemaldamise hind täiskimbust, tulemus teise mudeliperega ja spetsi lühiduse osa vahest.
