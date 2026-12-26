# Pakk 12 — evidence + anchors + ratified-by: vorm ja kontrollija ehitatud, kõigi pakkide peal käivitatud

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast pakkide 10 ja 11 soovitus: ehitamine, mitte uus kogumine. Kood ja tulemus: hidden_files/lisp-uuring/vorm-pakk12/ (claim_form.py, tulemus.txt, claims-vorm.edn, claims-vorm.json). Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud.

## 1. Vorm ise (ehitatud, mitte kavandatud)

- **Fact (käivitatud):** Vorm on üks lame EDN-map väite kohta: `{:claim "..." :label :fact :author :muse :evidence {:type :link|:run|:pack-ref|:none :refs [...]} :anchors ["domeen" ...] :ratified-by :margus|:other-model|:none :zone :green|:yellow|:red}`. Kontrollija on Python ilma sõltuvusteta, väljund EDN tekst + JSON (paki 10 otsus). Näidis päris väitest: McCarthy 1958 väide sai ankrud geschichte-der-informatik.de + rework.com ja trust T2.
- **Fact (käivitatud):** Trust tasemed arvutab kontrollija, mitte kirjutaja: T0 = tõend puudub; T1 = üks ankur või run/pack-ref tõend; T2 = kaks või rohkem erinevat ankruperet; TR = Marguse ratifitseeritud + vähemalt üks tõend. Theory ja Logic-deduction ei tõuse ankrute abil kunagi — nende trust on alati T-theory, ükskõik mitu linki juures on.
- **Logic-deduction:** See on LOOM-i `(trust N e)` ja `(roles code review)` tõlge meie andmetele ilma LOOM-i keelt importimata (pakk 11). Erinevus: LOOM nõuab mitte-AI ankrut, meie ankur on sõltumatu domeen ja inimene on eraldi väli `:ratified-by`. Domeen on nõrgem kui inimene, aga mõõdetav täna; inimese väli on ausalt tühi, kuni Margus ratifitseerib.
- **Theory (julgemalt):** Sama vorm kannab kolme asja, mida X Lab vajab: väited (see pakk), consent-tsoonid (`:zone` on juba sees) ja agentide sõnumid (`:author` + `:ratified-by` + checker ei ole tegija, pakk 8). Üks tuum, kolm kasutuskohta — see oli paki 9 otsus ja nüüd on tuum olemas koodina, mitte lausena.

## 2. Mõõtmine kõigi pakkide peal (vaiksemalt)

- **Fact (mõõdetud):** Pakkidest 1-11 (+02b) eraldus 385 sildiga väidet: Fact 215, Theory 75, Logic-deduction 74, Likely 21. Tõendi tüübid: link 142, none 151, run 48, pack-ref 44. Ratified-by on kõigil 385-l `:none` — ühtegi väidet ei ole vormis inimese poolt kinnitatud, täpselt nagu pakk 11 ennustas.
- **Fact (mõõdetud):** Fact väidete trust: T2 40, T1 134, T0 41. Ehk 174/215 Fact väidet kannab vähemalt ühte tõendit ja 41 Fact väidet on kontrollija järgi Likely kandidaadid (tõend puudub samal real). Koondumine: 02b 10, pakk 8 10, pakk 1 6 — varajased pakid ja katsed, kus allikas oli eelmine rida või kood, mitte link.
- **Fact (mõõdetud):** `:evidence` tüüp päästis 39 Fact väidet valest T0-st: 28 run-tõendiga (meie enda käivitused) ja 11 pack-ref tõendiga. Pakis 11 olid need 73 ankruta Fact väite sees peidus; tüübiväli eristab "tõend on kood" ja "tõend puudub". See on vormi esimene mõõdetav kasu.
- **Fact (mõõdetud):** 118 ankruperet, sagedaseim wikipedia.org (12), agentlanguages.dev (9), theregister.com (7). Nõrga allika markeriga väiteid on 8. Üks domeen mitmes pakis on üks ankur mitu korda loetud, mitte mitu ankrut (pakk 11) — kontrollija loeb ankrud väite kaupa, mitte pakkide peale kokku.
- **Logic-deduction:** Likely silt on endiselt alakasutatud (21/385) ja T0 Fact väited (41) on selle peegelpilt. Kui kontrollija käiks iga paki peal enne avaldamist, liiguks osa Fact väiteid Likely-ks või saaks tõendi juurde. Siltide täpsus ei ole enam ainult kirjutaja ausus — see on arvutatav.

## 3. Vastase testid ja enda vead (ausalt)

- **Fact (käivitatud):** Üheksa sünteetilist rünnet: AI ise-ratifitseerimine püütud (self-ratification), duplikaatankrud püütud, Fact ilma tõendita püütud (downgrade), Theory kahe ankruga ei tõusnud, run ilma artefaktiviiteta püütud, punane tsoon ilma Marguse ratifitseerimiseta püütud, punane tsoon ratifitseerituna läbis (TR), nõrk allikas kahe ankruga märgiti üleusaldatuks, katkine EDN lükati tagasi. 9/9 ootuspäraselt.
- **Fact (mõõdetud, enda viga):** Esimene käivitus leidis kontrollijast kaks viga. Ankrupere reegel sulatas github.io alamdomeenid üheks ankruks (12 väidet) — aga eri kasutajad github.io all on eri autorid. Parandatud: jagatud hostingu puhul jääb täishost ankruks, ankruperede arv 110 → 118. Teine viga: run-tõendil puudus artefaktiviide 48/48 juhul, sest hidden_files tee ei ole väite real; lisatud paki ja koodikausta vastendus, järele jäi 19 run-väidet ilma viiteta — need on ausalt lahtised, mitte peidetud.
- **Logic-deduction:** Kontrollija viga on ohtlikum kui kirjutaja viga, sest kontrollija viga kordub kõigil väidetel korraga ja näeb välja nagu mõõtmine. Seepärast kuuluvad vastase testid ja enda vigade logi vormi juurde, mitte ei ole lisa. Järgmine kontrollija muudatus ilma testideta on keelatud meie enda reegliga.
- **Theory (julgemalt):** Suurim auk ei ole tehniline: ankur mõõdab domeeni, mitte sõltumatust. Kaks domeeni võivad kopeerida sama pressiteadet ja T2 oleks siis üks allikas kahes ümbrikus. Seda ei paranda ükski vorm — parandab allika lugemine. Vorm teeb augu nähtavaks, mitte olematuks.

## 4. Vanemad sugulased: SLSA, C2PA, Sigstore (vaiksemalt)

- **Fact:** SLSA/in-toto attestation koosneb subject'ist (mis artefakt), predicateType'ist (mis liiki väide) ja predicate'ist (väide ise); provenance predicate nimetab builder'i, invocation'i ja materials'id ehk sisendid. SLSA ütleb otse: builder'it tuleb usaldada, et ta salvestas provenance'i ausalt, muud võimalust ei ole. Allikad: https://slsa.dev/spec/v1.2/build-provenance ja https://slsa.dev/spec/v0.2/zonepage
- **Fact:** C2PA (Content Credentials) manifest koosneb assertions'itest (väited), claim'ist (allkirjastatud kogum) ja claim signature'ist; usaldusotsuse alus on allkirjastaja identiteet. C2PA eristab created_assertions (allkirjastaja enda) ja gathered_assertions (teistelt kogutud, allkirjastajale mitte omistatud). Allikas: https://spec.c2pa.org/specifications/specifications/2.0/specs/C2PA_Specification.html
- **Fact:** Sigstore Rekor on append-only läbipaistvuslogi: iga allkirjastamine salvestatakse Merkle-puuga logisse, nii et hiljem saab tõendada, et allkiri oli olemas kindlal ajal, ka pärast lühiajalise sertifikaadi aegumist. Allikad: https://docs.sigstore.dev/logging/verify-binaries/ ja https://docs.sigstore.dev/logging/verify-release/
- **Logic-deduction:** Kolm laenu meile, ilma ühtegi standardit importimata. SLSA-lt: subject/predicate eristus — meie `:claim` on subject, `:evidence` on predicate, ja builder'i usalduse probleem on täpselt meie "Muse kirjutas ja sildistas" probleem. C2PA-lt: created vs gathered — meie run-tõend on created (meie käivitus), link on gathered (teise väide), ja neid ei tohi ühe trust numbri sisse segada. Rekorilt: ratifitseerimiste logi olgu append-only — ratifitseerimist ei kustutata ega kirjutata üle, ainult lisatakse uus rida; siis on klikiharjumus ise mõõdetav.
- **Likely:** Meie vorm ei vaja krüptoallkirja praegu. Allkiri tõendab, kes ütles; meie probleem on, kas ütleja luges. Krüpto lahendaks vale probleemi ja lisaks võtmehalduse — sama curse'i muster nagu pakis 6.

## 5. Ratifitseerimise inimfaktor: klikiharjumus on mõõdetud mujal

- **Fact (teise käe kokkuvõtted, nõrgemad allikad):** Automation bias'i kirjandus: 74 uuringu süstemaatiline ülevaade (Goddard jt) leidis, et vale nõuannet järgiti otsustustoega rohkem kui ilma (risk ratio 1.26 neljas uuringus); Parasuraman ja Manzey 2010 leidsid, et complacency esineb nii algajatel kui ekspertidel ega kao harjutamisega. Allikas: https://resources.rework.com/insights/ai-workplace/human-in-the-loop-rubber-stamp
- **Fact (teise käe, nõrk):** Anthropic on teatanud, et Claude Code'i kasutajad kiidavad heaks 93% loa-promptidest ja nimetas seda approval fatigue'iks; vastus oli enamiku promptide asendamine automaatse kontrolliga. Allikad: https://ethicsindesign.org/guide/d03-rubber-stamp-oversight ja https://fintekcafe.com/agent-human-approval-design-guide/
- **Logic-deduction:** Marguse approval fatigue (umbes 100 Accept kaarti, dokumenteeritud) ei ole tema isiklik nõrkus, vaid mõõdetud üldine mehhanism: mida õigem süsteem, seda halvem ülevaataja. Seega ei tohi `:ratified-by` tähendada "Margus klikkis iga väite peal". Ratifitseerimine peab olema harv, nähtava tagajärjega ja ainult seal, kus otsus juhib kollast või punast tsooni.
- **Theory (julgemalt):** Parem mudel: Margus ratifitseerib reegleid ja erandeid, mitte väiteid. Näiteks "T2 Fact väited tohivad juhtida rohelist tsooni" on üks ratifitseerimine, mis katab 40 väidet; iga T0 Fact väide, mis tahab juhtida otsust, tuleb eraldi lauale. Lisaks juhuslik auditi valim: kontrollija tõstab iga paki pealt 3 väidet Marguse ette koos tõendiga — valim hoiab tähelepanu, massklikk tapab selle.

## 6. Marguse nurk

- **Logic-deduction:** Üks vaade Margusele: pakkide kaupa T0 Fact väited (41) on ainus nimekiri, mis vajab tema silma või meie parandust; T1/T2 on masina töö, TR on tema otsused. See on värav, mis ei nõua iga väite lugemist — ainult värava tulemuse vaatamist (pakk 11 teooria, nüüd koodina olemas).
- **Theory:** Kui agentide ruum (RC playground) võtab sama vormi sõnumitele, saab iga agendi väide ankrud ja ratifitseerija enne, kui teine agent selle peale ehitab. A-to-B sild ei ole siis transpordiprobleem, vaid trust probleem — ja trust on nüüd vormis kirjas.
- **Fact:** Selles pakis ei paigaldatud midagi, ei loodud kontot, ei postitatud avalikult, vanu pakke ei muudetud. Kontrollija luges pakke ainult lugemiseks; väljund on hidden_files all.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 12 kaart vormi ja mõõtmisega.
- Järgmine pakk järjekorrast: avatud küsimused pakkidest 2-8 (Genera ärilised tingimused, Medley katse, Hy tootmiskasutajad, sulgude HCI uuring) või kontrollija ühendamine iga paki avaldamise eel + 19 run-viite parandus + T0 Fact väidete läbivaatus. Soovitus: üks kogumispakk vahelduseks (pakkide 2-8 avatud küsimused), sest ehitamine on kolm pakki järjest jooksnud ja kogumine on võlas.
- Tõestamata jäi: kas Marguse ratifitseerimine reeglite tasemel päriselt hoiab tähelepanu (vajab tema katset), kas ankrute sõltumatust saab poolautomaatselt hinnata, AGATE esmaallikas, LOOM-i päris käivitamine. Ühtegi neist ei upitatud faktiks.
