# Pakk 14 — värav enne avaldamist, T0 audit ja ratifitseerimislogi

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 12 järg: kontrollija iga paki avaldamise eel, T0 Fact läbivaatus, run-viited, ratifitseerimislogi; lisaks pakist 4 ASL sõltumatu mõõtmine ja RTFS esmaallikas ning pakist 12 AGATE esmaallikas. Kood ja tulemus: hidden_files/lisp-uuring/vaarav-pakk14/ (gate.py, tulemus.txt, tulemus.json). Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud.

## 1. T0 audit: 42 Fact väidet, neist 31 on mõõtmisartefakt, 11 päris auk (vaiksemalt)

- **Fact (mõõdetud):** Pakkidest 1-13 (pakk 12 eraldusest väljas, nagu pakis 12) eraldus 417 sildiga väidet: Fact 232, Logic-deduction 81, Theory 78, Likely 26. Fact trust: T2 44, T1 146, T0 42. Kood: hidden_files/lisp-uuring/vaarav-pakk14/gate.py
- **Fact (mõõdetud):** T0 42 audit kaheks: 31 väitel on tõend naaberridadel (link või käivitusviide kolme rea sees) ehk mõõtmisartefakt — kontrollija loeb ainult sama rida. 11 väitel ei ole tõendit ka naabruses: päris auk. Kood: hidden_files/lisp-uuring/vaarav-pakk14/gate.py
- **Fact (mõõdetud):** 11 päris auku nimekirjana: pakk 01 rida 37 (Hy provenance tõestus ilma viiteta), 02b read 23, 25, 42 (Masterscope, Programmer's Assistant, 7000 Lisp-masinat ja Symbolicsi tulud ilma lingita), 06 rida 44 (võidukohtade kokkuvõte), 08 read 39-41 (regilaul ja Hy hõõrdumised, väljund failis aga viide real puudub), 09 read 24 ja 103 (sünteesi väited), 10 rida 77 (Babashka otsus). Tulemus: hidden_files/lisp-uuring/vaarav-pakk14/tulemus.txt
- **Logic-deduction:** T0 number 42 ülehindab probleemi 3,8 korda. Päris parandusnimekiri on 11 rida, mitte 42. Aga artefakt ise on õppetund: kui tõend on naaberreal, ei leia masin seda üles — sama mehhanism nagu Extempore litsents README tekstis (pakk 13). Tõend peab olema väite real.
- **Fact (mõõdetud):** Run-tõend ilma artefaktiviiteta on nüüd 21 (pakk 12: 19), sest pakk 13 lisas 2: sõna "käivitatud" esineb väites, aga artefakti ei ole. Kontrollija run-marker on liiga lai — see on kontrollija viga, mitte pakkide viga. Tulemus: hidden_files/lisp-uuring/vaarav-pakk14/tulemus.txt

## 2. Värav enne avaldamist: ehitatud, lekkis, parandatud (vaiksemalt)

- **Fact (käivitatud):** Värav gate.py kontrollib ühte pakifaili: BLOCK kui Fact väitel ei ole tõendit samal real ega taandega jätkureal, või kui failis on keelatud sümbol; WARN nõrga allika markeri peale; muidu PASS. Tulemus iga paki kohta on failis hidden_files/lisp-uuring/vaarav-pakk14/tulemus.txt
- **Fact (käivitatud, enda viga):** Värava esimene versioon lekkis: kolme rea aken lubas naaberrea lingil katta toetuseta väite ja sünteetiline halb pakk läbis PASS-iga. Parandatud samal real oleva tõendi reegliks; pärast parandust sünteetiline halb pakk on BLOCK ja pakid 03 ning 13 on PASS. Kood: hidden_files/lisp-uuring/vaarav-pakk14/gate.py
- **Fact (mõõdetud):** Vanad pakid värava järgi: PASS 03 ja 13, WARN 04, 05, 12, BLOCK 01, 02, 02b, 06, 07, 08, 09, 10, 11 — kõige rohkem blokke pakis 08 (15) ja 02b (10), kus tõend on kood või eelmine rida. See ei tähenda, et pakid on valed; see tähendab, et nende tõend ei ole masinloetavas kohas. Tulemus: hidden_files/lisp-uuring/vaarav-pakk14/tulemus.txt
- **Logic-deduction:** Värav ei tohi vanu pakke tagantjärele hukka mõista — Marguse reegel on vanu pakke mitte üle kirjutada. Värav kehtib uutele pakkidele alates sellest pakist; vanade pakkide BLOCK on kaart, kus tõend on vales kohas, mitte otsus. See pakk ise peab värava läbima.
- **Theory (julgemalt):** Värav on Lisp Curse vastumürk väikeses mastaabis: reegel ei ela kirjutaja peas, vaid koodis, mida järgmine kirjutaja (inimene või AI) ei saa unustada. Kui värav jookseks iga cron-runi lõpus automaatselt, ei sõltuks siltide ausus enam ühegi mudeli mälust.

## 3. Ratifitseerimislogi: append-only ahel, simulatsioon (vaiksemalt ja julgemalt)

- **Fact (käivitatud):** Logi prototüüp: iga kirje kannab eelmise kirje räsi; kontroll arvutab ahela uuesti. Viis reeglikirjet läbisid kontrolli; ühe kirje muutmine ja ühe kirje kustutamine mõlemad lõhkusid ahela ja kontroll ütles False. Kood: hidden_files/lisp-uuring/vaarav-pakk14/gate.py
- **Fact (mõõdetud):** Reeglite katvus simulatsioonis: R1 "T2 Fact võib juhtida rohelist tsooni" katab 44 väidet, R2 "T0 Fact ei juhi ühtegi otsust" katab 42, R3 "Theory ei tõuse ankrute abil" katab 159, R5 "nõrk allikas piirab Likely tasemele" katab 8. Üks reegli ratifitseerimine katab kümneid väiteid — see on paki 12 teooria arvudes. Tulemus: hidden_files/lisp-uuring/vaarav-pakk14/tulemus.txt
- **Fact (käivitatud):** Kõigi kirjete ratified-by on "none-simulation": ühtegi Marguse ratifitseerimist ei ole toimunud ega võltsitud. Logi on tühi vorm, mis ootab tema otsust, kas reeglid R1-R5 on tema reeglid. Kood: hidden_files/lisp-uuring/vaarav-pakk14/gate.py
- **Logic-deduction:** Räsi-ahel lahendab Rekori laenu (pakk 12) ilma krüptoallkirjata: kustutamine ja ülekirjutamine on tuvastatavad. Aga ahel tõendab ainult, et logi ei muudetud; ta ei tõenda, et ratifitseerija luges. Inimfaktor jääb — seepärast reeglid, mitte väited.

## 4. ASL sõltumatu mõõtmine: autor ise tunnistab, et mõõtmist ei ole (pakk 4 küsimus)

- **Fact:** ASL-i enda blogi ütleb otse: mudelite ASL-i ja Pythoni võrdlust salvestatud tulemusega ei ole tehtud, seega postitus ei tsiteeri ühtegi kehtivuse ega entroopia arvu; kavandatud katse kirjeldus on samas postituses. Allikas: https://aslang.dev/blog/agent-slang-the-optimal-agent-language/
- **Fact:** Teine ASL postitus tunnistab, et varem kirjeldatud jagatud mälu ringpuhver ja benchmarki tabel ei eksisteeri repos ning arvud on tagasi võetud; võrdlus JSON-RPC-ga avaldatakse koos meetodi, ulatuse ja kuupäevaga või üldse mitte. Allikas: https://aslang.dev/blog/beyond-json-rpc-s-expression-agent-messages/
- **Fact (vastuolu, ei silu):** Samal ajal levib HN-is ASL-i väide, et süntaksi parandamine väheneb 98,3 protsenti Rusti baasi suhtes ja Terminal-Bench macro pass on 13,5 protsenti. Blogi ütleb "ei ole mõõtnud", HN postitus ütleb arvu. Mõlemad on autori enda tekstid; kumb kehtib, ei ole väljast otsustatav. Allikas: https://hn.algolia.com/?query=Migrating%20to%20python%203&type=story&dateRange=all&sort=byDate&storyText=false&prefix&page=0
- **Logic-deduction:** ASL-i ausus blogis on tugevam signaal kui tema arvud HN-is. Projekt, mis võtab oma benchmarki tagasi, teeb täpselt seda, mida meie värav nõuab. Sõltumatut mõõtmist ikka ei ole — dokumenteeritud vaikus jääb, aga nüüd on see autori enda tunnistus, mitte meie otsingu tulemus.

## 5. RTFS esmaallikas ja AGATE esmaallikas (pakid 4 ja 12)

- **Fact (dokumenteeritud vaikus):** RTFS/CCOS esmaallikat (autori repo või dokumentatsioon) otsing ei andnud; leitud on ainult teisesed skill-peeglid, mis kirjeldavad RTFS-i kui Lisp-laadset puhast funktsionaalkeelt S-expression süntaksiga, kus kõrvalmõjud käivad hosti kaudu. Allikad: https://mcpmarket.com/tools/skills/rtfs-grammar-ccos-core ja https://www.skills.lc/mandubian/ccos/mandubian-ccos-claude-skills-capability-development-skill-md
- **Fact:** AGATE esmaallikas on olemas: arXiv 2609.30830 (25. september 2026), värav agent harness'i tööriistakõnede kohal, kaks eraldi küsimust — kes volitas tegevuse ja kust tulid argumendid; otsus deterministlik, ilma LLM-ita otsustusteel; kolm tootmis-harness'i adapterit. Allikas: http://arxiv.org/abs/2609.30830
- **Fact:** AGATE paber raporteerib ise oma möödapääsu: parameetrite ümberkirjutamine pärast andmeallika keeldu viis sünteetilise kustutamiseni; autorid nimetavad ümberkirjutamist, tõlkimist ja järeldamist sisu-vastavuse piiridena. Allikas: https://arcanada.ai/en/blog/agate-runtime-provenance-agent-actions-2026-12-12
- **Logic-deduction:** AGATE ja meie värav on sama idee kaks poolt: AGATE küsib tegevuse kohta "kes volitas ja kust andmed tulid", meie vorm küsib väite kohta "kes ratifitseeris ja kust tõend tuli". AGATE möödapääs õpetab meile: sisu-vastavus (meil ankrud) ei püüa ümberkirjutatud väidet; volitus (meil ratified-by) peab olema eraldi väli, mitte sisust tuletatud. Täpselt nii vorm pakis 12 ehitati — nüüd on sellel ka kirjanduse tugi.

## 6. Marguse nurk

- **Logic-deduction:** Marguse lauale tuleb sellest pakist kolm asja, mitte 417 väidet: 11 päris T0 auku (parandada või Likely-ks lasta), viis reeglit R1-R5 ratifitseerimiseks või tagasi lükkamiseks ja värav, mis alates nüüd iga uue paki peal jookseb. Kõik muu on masina töö.
- **Theory (julgemalt):** Kui värav ja logi kolivad X Labi agentide ruumi, saab iga agendi sõnum sama kohtlemise: tõend real, volitus väljal, ahel logis. AGATE näitab, et see ei ole enam ainult meie idee — see on 2026. aasta uurimissuund, ja meie eelis on päris andmed päris kasutajaga.
- **Fact (käivitatud):** Selles pakis ei paigaldatud midagi ja kontot ei loodud; kood jooksis kohalikus Pythonis ilma sõltuvusteta ja väljund on kaustas hidden_files/lisp-uuring/vaarav-pakk14/

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 14 kaart värava, T0 auditi ja AGATE/ASL leidudega.
- Järgmine järjekorrast: 11 T0 augu parandus pakkide kaupa märkustena (vanu pakke üle kirjutamata) või kogumispakk pakist 7 (Modus-Lisp/Clara OS/Schevana esmaallikad, Urbit arvudes) või pakist 13 (XL1200 repo, Genera versioonivastuolu). Soovitus: kogumispakk, sest ehitamine on jälle kolm pakki jooksnud.
- Tõestamata jäi: kas Margus ratifitseerib reeglid R1-R5, ASL sõltumatu mõõtmine (autor tunnistab, et ei ole), RTFS esmaallikas (vaikus), kas värav cron-runi lõpus päriselt jookseb iga kord.
