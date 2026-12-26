# Pakk 18 — d2-lisp kihid süvitsi, ühendamine väravaga, oma sulgude korpus

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 17 soovitus: d2-lisp kihtide (derive/sealed/signed/checker) süvitsi lugemine ja ühendamine väravaga ning oma sulgude mõõtmine. Kood ja tulemus: hidden_files/lisp-uuring/d2-pakk18/bridge.py ja hidden_files/lisp-uuring/d2-pakk18/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. d2-lisp neli kihti: iga kiht parandab eelmise augu ja nimetab uue (vaiksemalt)

- **Fact:** L1 provenance.hy on 71 rida ja annab väärtusele sildi tag/why/untag, kus nõrgim usaldus võidab: Guess pluss Fact annab Guess. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/provenance.hy
- **Fact:** L2 derive.hy on 120 rida ja lisab derive/audit/load-bearing funktsioonid; sildita sisend ei saa vabapääsu, vaid augu, mis piirab tulemuse Theory tasemele. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/derive.hy
- **Fact:** L2 nimetab oma augu ise: untag ja uuesti tag sõnadega trust me peseb Guess sildi Fact sildiks, ja test dokumenteerib augu, mitte ei peida seda. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/test-derive.hy
- **Fact:** L3 sealed.hy on 158 rida: HMAC räsi-ahel ja Registry võimekus teevad pesemise tuvastatavaks, sest nõrgima kirje kustutamine või järjekorra muutmine lõhub ahela. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/sealed.hy
- **Fact:** L4 signed.hy on 228 rida ja checker.hy 39 rida: Ed25519 allkiri, kontrollija eraldi protsessis ainult ümbriku ja kinnitatud avaliku võtmeringiga, nii et kontrollija ei saa ise müntida. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/signed.hy
- **Fact:** L4 nimetab neli piiri testidena: väljajätmisega uuesti pitseerimine, valetav väljastaja, kordusesitus (replay) ja võtmeringi asendamine. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/test-signed.hy
- **Logic-deduction:** Kihtide järjekord on õppetund omaette: silt, siis tuletus, siis pitser, siis allkiri ja eraldi kontrollija. Iga kiht vastab ühele rünnakule, mitte ei lisa kaunistust. See on sama redel, mille pakid 11 kuni 17 ehitasid teksti poolel: silt, evidence tüüp, värav, artefakti olemasolukontroll.
- **Logic-deduction:** Kõige ausam koht on see, kus iga kiht nimetab, mida ta ei tee. L2 augu test, L3 sümmeetrilise võtme piir ja L4 replay piir on väärtuslikumad kui PASS read, sest nad näitavad järgmist ehituskohta ilma, et keegi peaks seda ära arvama.

## 2. Uuesti käivitamine: 82 testi, kõik PASS, logid ei valeta (vaiksemalt)

- **Fact (mõõdetud):** Kõik neli d2 testifaili käivitati selles runis uuesti Hy stdin meetodiga ja tulemus on 18 pluss 22 pluss 18 pluss 24 ehk 82 testi, 0 FAIL. Tulemus: hidden_files/lisp-uuring/d2-pakk18/tulemus.txt
- **Fact (mõõdetud):** Uuesti käivitamise arvud klapivad täpselt vanade logidega run-2026-12-11 kuni run-2026-12-13, nii et logid on usaldusväärsed, mitte kopeeritud lubadused. Tulemus: hidden_files/lisp-uuring/d2-pakk18/tulemus.json
- **Fact:** README ütleb ise, et ed25519.hy on õpikukood, umbes 0,3 sekundit operatsiooni kohta, mitte päris saladuste jaoks, ja et hy fail.hy käivitamine on selles VM-is katki, stdin töötab. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/README.md
- **Fact:** RFC 8032 jaotis 7.1 annab Ed25519 testvektorid, mille vastu d2 ed25519.hy on kinnitatud TEST 1 ja TEST 2 järgi. Allikas: https://www.tech-invite.com/y80/tinv-ietf-rfc-8032-2.html
- **Logic-deduction:** Testvektori vastu kinnitamine on sama põhimõte nagu meie värava vastase testid: oma koodi ei usaldata oma sõna peale, vaid välise fikseeritud vastuse peale. RFC vektor on krüpto jaoks see, mis on esmaallikas väite jaoks.
- **Theory (julgemalt):** Kui d2 kunagi päris võtmeid puudutab, peab õpiku-Ed25519 asendama auditeeritud teek; kihtide loogika (ümbrik, kontrollija, võtmering) jääb samaks. Ehitus on õige, materjal on ajutine — nagu puidust prototüüp enne terast.

## 3. Ühendamine väravaga: kaks masinat, üks reegel (julgemalt ja vaiksemalt)

- **Fact (mõõdetud):** Selles pakis loendati pakkidest 01 kuni 17 kokku 576 sildiga väidet: Fact 333, Logic-deduction 118, Theory 96, Likely 29. Tulemus: hidden_files/lisp-uuring/d2-pakk18/tulemus.txt
- **Fact (mõõdetud):** Tuletuse simulatsioon viie väite peal, kus üks sisend oli Logic-deduction ja ülejäänud Fact, andis nõrgima sildi Logic-deduction; selle sünteesi Fact sildiga nimetamine oleks pesemine. Tulemus: hidden_files/lisp-uuring/d2-pakk18/tulemus.json
- **Logic-deduction:** Siin on kahe masina ühenduskoht täpselt näha. Värav v3 kontrollib iga rea tõendit eraldi; d2 derive kontrollib tuletuse silti sisendite pealt. Sünteesipakk, mis koondab Fact ja Theory väiteid, saab väravast läbi, kui igal real on link, aga d2 reegli järgi peab koondjäreldus kandma nõrgimat silti. Mõlemad kontrollid on vaja, kumbki ei asenda teist.
- **Logic-deduction:** Load-bearing mõiste on ühenduse teine pool: d2 näitab, millised sisendid tulemust piiravad. Värava raport peaks sama tegema — mitte ainult BLOCK, vaid milline rida on koormav ja mis selle parandaks. Paki 16 kattekiht tegi seda käsitsi; d2 teeb seda koodina.
- **Theory (julgemalt):** Ühendatud masin näeks välja nii: iga pakk on ümbrik, iga väide on kirje ahelas, süntees on derive, kontrollija on eraldi protsess, kes ei saa silti tõsta. Marguse ratifitseerimine oleks väljastaja allkiri reeglitele, mitte igale reale. See on L5, mille d2 README ise järgmiseks nimetab: kontekst (ruum, küsimus, aeg, aegumine, asendamine) allkirjastatud baitidesse.
- **Fact:** d2 README nimetab L5 järgmiste sammudena konteksti sidumise allkirja, võtmeringi rotatsiooni ja tühistamise ning cofactor otsuse enne teiste Ed25519 teekidega kokkuleppe väitmist. Allikas: workspace/research/master-overview/ai-mailbox/rooms/ai-to-ai/d2-lisp/README.md

## 4. Võrdlus välismaailmaga: PROV ja võimekus-turvalisus (vaiksemalt)

- **Fact:** W3C PROV mudel ehitab provenance kolme tüübi peale — entity, activity, agent — ja seostele nagu wasDerivedFrom ja wasAttributedTo. Allikas: https://www.w3.org/TR/2012/WD-prov-primer-20120503/
- **Logic-deduction:** d2 ja PROV lahendavad sama küsimust eri nurkadest. PROV kirjeldab, kes mida millest tegi, aga ei arvuta nõrgimat silti ega takista pesemist. d2 arvutab ja pitseerib, aga ei räägi PROV keelt, nii et välismaailm ei saa tema kirjeid lugeda. Ühendus oleks tõlge: d2 ahel PROV seosteks, silt lisaväljana.
- **Fact:** Võimekus-turvalisuse mudelis on õigus võltsimatu viide objekti ja lubatud toimingute juurde, mitte identiteedi kontroll nimekirja vastu, ja delegeerimine saab õigust ainult kitsendada. Allikas: https://inferensys.com/glossary/tool-calling-and-api-execution/permission-and-scope-management/capability-based-security
- **Logic-deduction:** d2 Registry ja checker on võimekus-mudel väikeses: kontrollijal on ainult kontrollimise võimekus, väljastajal müntimise võimekus, ja kitsendamine on ühesuunaline nagu nõrgim silt. Marguse consent tsoonid on sama idee inimkeeles: roheline kitseneb kollaseks ja punaseks, aga punane ei muutu ise roheliseks.
- **Theory (julgemalt):** Agentide ruumi jaoks on see kõige olulisem laen: agent ei vaja identiteeti, ta vajab võimekusi, mida saab kitsendada ja tühistada. Silt väitel ja võimekus agendil on üks ja sama muster — õigus, mis liigub ainult allapoole.

## 5. Oma sulgude korpus: väike, puhas, ja see ongi hoiatus (vaiksemalt)

- **Fact (mõõdetud):** Kogu workspace Hy failide korpus on 16 faili, neist 15 sulgude tasakaalus; ainus erand on venv-i sees olev hy_repr.hy, mille reader makrod lihtsat loendurit eksitavad. Tulemus: hidden_files/lisp-uuring/d2-pakk18/tulemus.txt
- **Logic-deduction:** See korpus ei tõesta, et mudel kirjutab sulge hästi. Need failid on läbinud testid ja parandused; ellujäänud failide puhtus on ellujäämise kallutatus. Paki 17 novembri mõõtmine, kus 6 Common Lisp lahtrit 12-st ei laadinud, mõõtis esimest katset; meie korpus mõõdab viimast katset. Mõlemad arvud on tõesed ja räägivad eri asjast.
- **Logic-deduction:** Õige oma mõõtmine peab fikseerima ülesanded enne kirjutamist ja loendama esimesi katseid, mitte valmis faile. Kuni seda pole, on aus seis: kirjanduse mõõtmine ütleb 50 protsenti laadimiskukkumisi, meie korpus ei lükka seda ümber ega kinnita.
- **Theory (julgemalt):** Kui esimese katse kukkumine on pool, aga reader tagasiside parandab ühe ringiga, siis on agentkeele tegelik ühik mitte fail, vaid ring: kirjuta, reader lükkab tagasi, paranda. Meie pakkide rütm on sama ring aeglaselt: kirjuta pakk, värav lükkab tagasi, paranda. Kiirus on erinev, kuju on sama.

## 6. Marguse nurk

- **Logic-deduction:** Marguse lauale lisandub üks otsus juurde paki 17 kolmele: kas d2 ja värav ühendatakse üheks masinaks L5 suunas (kontekst allkirja, süntees derive-na) või jäävad nad teadlikult kaheks, et üks kontrolliks teist. Kaks paralleelset ehitust ei ole raiskamine, kui nad teineteist auditeerivad; ühendamine on kasulik ainult siis, kui kontrollija jääb eraldi protsessi.
- **Theory (julgemalt):** d2 lugu on Marguse motto koodina enne, kui keegi seda nii nimetas: tarkus on silt, arukus on nõrgim võidab, mõistmine on audit, mis näitab koormavaid lülisid. Augu nimetamine testis, mitte peitmine, on see osa, mida ükski keel ei anna — see on kirjutaja otsus.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 18 kaart d2 kihtide, 82 testi uuesti käivitamise, väravaga ühendamise, PROV ja võimekus-võrdluse ning sulgude korpuse leidudega.
- Järgmine järjekorrast: värav cron-runi lõppu Marguse otsuse järgi; esimese katse sulgude mõõtmine fikseeritud ülesannetel; L5 konteksti sidumise kavand; Schevana litsents ja Modus kasutajate arv ikka vaikus; DC esmaallikas ikka lahti.
- Tõestamata jäi: kas ühendatud masin päris pakkide peal pesemise kinni püüab, kas esimese katse sulgude kukkumine kordub meie mudeliga, Marguse otsused värava, kattekihi, R1 kuni R5 ja ühendamise kohta.
