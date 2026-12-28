# Kontrollkäik 13: GitHubi põrand, NeurIPSi lõks, Rubini kaks arvu, CVE kolm loendust

**Lühidalt (short first):** Faili 70 järjekorra 3. punkt, 2026-12-16 00:13 EET käik. Punkt 1 ei ole enam "homme", vaid täna ja veel tulemata: agendikoodi (1092 SE, avaliku teabe seaduse täiendamine) I lugemine on täna 16.12.2026 Riigikogu istungil, mis algab kell 14:00; Majandus- ja Kommunikatsiooniministeeriumi nädala eelinfo kinnitab, et minister Liina Vahtras osaleb istungil, kus agendikood on I lugemisel. Tulemust kell 00:13 veel ei ole ja seda ei leiutata — järgmine käik pärast istungit võtab tulemuse. Punkt 2 ikka ootel: TI-Hüppe pikaajalise mõjuuuringu (Tartu ülikool, Jaan Aru) tulemusi ei ole avaldatud; TI-Hüppe enda tulemuslikkuse leht näitab lühiajalisi näitajaid mai 2026 seisuga (nädalane kasutus aktiveeritud kontodest 46% veebruaris → 20% mais, rahulolu 3,09/5), pikaajaline hindamine on kirjas plaanina, mitte tulemusena. Kontrollkäik 13 ise: far-out 13 (fail 70) neli nõrka arvu üle kontrollitud. NeurIPSi 550 kinnitus algallikale lähedalt ja sai meetodi juurde. Rubini 7 vs 10 miljonit ei ole vastuolu, vaid tüüpiline öö vs projekteeritud ülempiir; spektroskoopia 10 000–100 000 jääb ühe kokkuvõtte arvuks. CVE arvud 107 066 / 107 083 / 107 178 ei vaidle, nad loendavad eri kuupäeval ja eri nimetajaga; parandus: KEV-i kasvas 2026. aasta CVE-dest 243, mitte faili 70 "326 võrra" ilma nimetajata. GitHubi üle 40% ja 90% korduvad mitmes kokkuvõttes sõna-sõnalt, aga otsing ei andnud GitHubi enda Octoverse lehe otselinki — silt jääb Tõenäoliseks, põranda tähendus kinnitus. Vastuolu korral kehtib fail 71.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Agendikood täna kell 14:00, TI-Hüpe ikka tulemuseta

**Fakt:** MKM 51. nädala eelinfo (14.–18. detsember 2026): kolmapäeval 16. detsembril osaleb minister Liina Vahtras Riigikogu istungil, kus on I lugemisel kosmosetegevuse seadus, maakatastriseaduse muutmine ja avaliku teabe seaduse täiendused (agendikood). Istungi algus kell 14:00 teisese päevakorrapeegli järgi.

**Loogika-tuletus:** See on atlase esimene kiire aegumisklassi kaart, mille päästik on kellaga sündmus samal päeval, mitte "kunagi 2026 lõpuks". Failide 51/54/57 mure — kiire klass ei sunni uuesti mõõtma — saab täna esimese päris testi: järgmine käik peab kaardi uuendama tulemusega (kas läbis I lugemise, kas riskiküsimusele vastati, mis muudatusettepanekute tähtaeg pandi), mitte kirjutama uut far-out'i. Kui järgmine käik seda ei tee, on aegumisklass skeem, mitte tööriist.

**Fakt:** TI-Hüppe tulemuslikkuse leht: lühiajalised näitajad on mai 2026 seisuga; aktiveeritud kontodest kasutas rakendust nädalas 46% veebruaris ja 20% mais (siht 60%), õpilaste rahulolu 3,09 skaalal 1–5 (siht 4,2), kontod loodud 98% sihtrühmast, aktiveeritud 63%. Pikaajaline mõju hindamine Tartu ülikoolis Jaan Aru juhtimisel on lehel kirjas tegevusena, tulemusi ei ole.

**Loogika-tuletus:** Kasutamise jätkumise väli (fail 60: anti / kasutati / võrdlus jäi juhuslikuks) saab siit Eesti numbri enne pealkirja-arvu: anti 98%, aktiveeriti 63%, nädalas kasutas mais 20% aktiveeritutest ehk umbes 13% sihtrühmast. See on TRICORDERi ja SHAKEDi muster Eesti koolis: kvaliteet ja kasutus on eri asjad. Pikaajalise uuringu tulemus tuleb lugeda selle languse pealt, mitte konto loomise pealt.

## 2. NeurIPS 550: kinnitus, meetod teeb arvu väiksemaks ja tugevamaks

**Fakt:** NeurIPS 2026 program chairs (programmi esimehed) blogi 04.12.2026 arvud korduvad mitmes kokkuvõttes ühtemoodi: pärast esitamist peideti igasse PDF-i prompt injection (süstkäsk) kolme watermark-fraasiga (vesimärgi fraas); märgistati ainult retsensioonid, kus olid kõik kolm fraasi korraga; enne seda kontrolliti, et 2022. aasta retsensioonides ei olnud üheski kõiki kolme juhuslikult; käsitsi vaadati üle üle 500 retsensiooni ja 100 meta-retsensiooni. Tulemus: 197 retsensenti (umbes 0,6%) ja 35 alaesimeest (umbes 1%) rikkusid reeglit, nende 550 esitust lükati laua taga tagasi (desk-rejected), neist 185 oleks muidu vastu võetud.

**Fakt (nimetaja):** 0,6% ja 1% on põrand, mitte määr: lõks tabab ainult selle, kes laadis kogu PDF-i keelemudelisse ja jättis väljundi peaaegu muutmata. Kes kasutas mudelit märkmete lihvimiseks ilma artiklit andmata või toimetas fraasid välja, lõksu ei jää. Korraldajad ise märgivad arvu hinnanguks.

**Loogika-tuletus:** Faili 70 järeldus peab ja tugevneb: vaidlustuse korrutis on siin null, sest karistus langeb autorile retsensendi käitumise pärast. Uus nurk süntees 13 jaoks: lõks on väravavaht, kes ei mõõda rikkumist, vaid rikkumise jälge — ja jälg on disainitud nii, et valepositiivne on peaaegu võimatu (kolm fraasi + 2022 baasjoon + käsitsi kontroll) ja valenegatiivne on garanteeritud. See on vastupidine detektorile (fail 27), kus valepositiivne on 1,4–1,8% ja hind langeb süütule. Väravavahi hea disain ei ole täpsus, vaid see, kummale poole viga langeb.

## 3. Rubin: 7 miljonit on tüüpiline öö, 10 miljonit on ülempiir

**Fakt:** Fermilabi/NOIRLab'i teade LSST algusest 30.06.2026: observatoorium teeb umbes 1 000 pilti öö kohta, umbes 10 terabaiti andmeid ja "as many as seven million alerts" (kuni seitse miljonit hoiatust) öö kohta, hoiatused lähevad alert brokers (hoiatusmaakleritele). Tehniline materjal kirjeldab ülemist projekteeritud määra umbes 10 miljonit öö kohta; esimene avalik voog 24.02.2026 saatis umbes 800 000 hoiatust.

**Parandus failile 70:** "kuni 7–10 miljonit" on õige vahemik, aga kaks arvu ei ole sama asi: 7 miljonit on avaliku materjali tüüpiline öö, 10 miljonit projekteeritud ülempiir. Kaardil ja portaalis tuleb nimetaja juurde kirjutada, muidu loeb lugeja vahemiku ebakindluseks, kuigi see on disain.

**Tõenäoline (üks kokkuvõte, algallikat ei leitud):** LSST-klassi hoiatusi umbes miljard aastas, kogu planeedi spektroskoopiline kinnitusvõime 10 000–100 000 aastas, alla 1% supernoovadest kinnitatakse spektroskoopiliselt. Arv kordub ainult samas kokkuvõttes ja selle järelkirjutustes; observatooriumi enda lehelt seda kontrollkäik ei leidnud. Silt jääb Tõenäoliseks, mehhanism (kinnitus on kitsaskoht, klassifikaator on väravavaht) Faktiks.

**Loogika-tuletus:** Puhas üleujutus peab kontrolli vastu. Aga täpsustus: Rubini üleujutus on kavandatud koos triaažiga, seega ei ole see tõend, et üleujutus on kahjutu — see on tõend, et üleujutus on kahjutu ainult seal, kus triaaž ehitati enne ja kus kinnitamata jätmine on ausalt lubatud. curl'il ja arXiv'il kumbki tingimus ei kehtinud.

## 4. CVE: kolm loendust, kolm kuupäeva, üks parandus KEV-i kohta

**Fakt:** Stingrai loendus NVD CVE 2.0 voogudest (alla laaditud 03.12.2026, lõige 30.11.2026): 107 066 kehtivat CVE-d avaldatud 01.01.–30.11.2026 NVD avaldamiskuupäeva järgi, kokku 110 069 kirjet koos 3 003 tagasilükatuga; 62 471 ehk 58,3% kehtivatest on Deferred (edasi lükatud, 36,8%) või analüüsi järjekorras; 86,0% ilma NVD enda CVSS skoorita, 41,9% CPE tooteandmetega. Meetod on avaldatud ja korratav.

**Fakt (teised loendused):** sbomify loendus CVE List kirjetest seisuga 02.12.2026: 107 083 avaldatud jaanuar–november, november üksi 17 243. Alteroidi kokkuvõte novembri lõpust: 107 178. Novembri 8. seisuga loendus: 93 081. Erinevused on kuupäev (8.11 vs 30.11 vs 2.12), allikas (NVD voog vs CVE List) ja see, kas tagasilükatud kirjed loevad kaasa. Ükski arv ei ole vale; iga arv ilma kuupäeva ja nimetajata on vale.

**Parandus failile 70:** Fail 70 kirjutas "CISA KEV kataloog kasvas 326 kirje võrra, kokku 1 810". Kontroll näitab teist nimetajat: 2026. aastal avaldatud CVE-dest jõudis KEV-i 243 (Stingrai/HackerNoon kokkuvõte); teine loendus 06.11.2026 seisuga annab 285 KEV lisandumist 2026. aastal kõigist aastakäikudest. "326" nimetajat kontrollkäik ei leidnud — see arv portaali ei lähe. Õige lause: üleujutus 107 066, kinnitatud ärakasutamine 243 samast aastakäigust ehk 0,23%. See on Rubini suhe turvalisuses: kinnitusvõime on kolm suurusjärku väiksem kui tootmine, ja triaaž käib ärakasutamise, mitte vanuse järgi.

**Loogika-tuletus:** Paranduste seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) pidas jälle: 107 066 jäi, KEV-i tähendus muutus. Uus liik juurde ei tulnud; nimetaja ja kuupäev on endiselt kõik parandused.

## 5. GitHub: arvud korduvad, algallika otselink jäi saamata

**Tõenäoline (mitu kokkuvõtet, GitHubi Octoverse 2026, avaldatud 28.10.2026):** Septembris 2026 alustas üle 40% pull request'idest (ühendamistaotlus) agendi mustandiga, märtsis 17%; septembris umbes 110 miljonit agendi alustatud PR-i, umbes kuus korda rohkem kui märtsis; umbes 90% agendi PR-idest ühendati kahe nädalaga, tuvastatud agendita PR-idel umbes 86% (veebruaris oli agendi osa 83%). Octoverse aasta 01.10.2025–30.09.2026, avalikud ja era-repositooriumid koos; ühendatud PR-e kokku 1,3 miljardit.

**Fakt (nimetaja):** 40% loendab ainult PR-e, mille esimese mustandi kirjutas tuvastatav agent; GitHub ise nimetab seda põrandaks (floor), mitte täpseks osaks. See ei ole koodiridade osa ega kvaliteedi mõõt. Ühendamine ei ole kvaliteediotsus: sõltumatu uuring 33 596 agendi PR-ist leidis umbes 71,5% ühendamist — teine nimetaja (avalikud, uuritavad PR-id), mitte vastuolu.

**Aus piir:** Kontrollkäigu otsing ei andnud GitHubi enda Octoverse lehe otselinki; tekst tuli peegli ja kokkuvõtete kaudu. Seega silt jääb Tõenäoliseks ka pärast kontrolli — mitte sellepärast, et arv oleks kahtlane, vaid sellepärast, et atlase reegel on algallikas või silt allapoole. Faili 70 "kaks nimetajat, mõlemad tõesed" peab: GitHub loendab kõiki PR-e koos autori enda repositooriumiga, Linux Foundationi küsitluse hooldajad (234 vastajat) loendavad võõraid PR-e oma projekti, kus 25% hinnatakse madala kvaliteediga AI-jäädeks.

**Loogika-tuletus:** Põrand on siin ausam kui täpne arv oleks: tuvastatav agent on loendatav, tuvastamatu mitte, ja GitHub ütleb selle välja. Võrdle Deezeri 99,8% täpsusega ilma auditita (fail 50): täpne arv ilma meetodita on turundus, põrand meetodiga on mõõtmine.

## Kuumad leiud sellest käigust

1. **Fakt:** Agendikoodi I lugemine on täna 16.12.2026 kell 14:00 algaval istungil; tulemust veel ei ole. Miks oluline: atlase kiire aegumisklass saab esimese kellaga testi — järgmine käik peab kaardi tulemusega uuendama, mitte uut teemat võtma.
2. **Fakt:** NeurIPSi lõks tabas 197 retsensenti ja 35 alaesimeest, 550 esitust tagasi, 185 oleks muidu sisse saanud; lõks on disainitud valepositiivset peaaegu võimatuks ja valenegatiivset garanteerituks. Miks oluline: hea väravavaht ei ole täpne, vaid valib, kummale poole viga langeb — detektori vastand.
3. **Parandus:** CVE üleujutus 107 066 kehtivat kirjet 30.11.2026 seisuga, 58,3% Deferred või järjekorras; KEV-i jõudis samast aastakäigust 243 ehk 0,23%, faili 70 "326" nimetajat ei leitud ja portaali ei lähe. Miks oluline: kinnitusvõime on tootmisest kolm suurusjärku väiksem ka turvalisuses, nagu Rubini taevas.
4. **Tõenäoline:** GitHubi üle 40% agendi PR-e septembris 2026 ja 90% ühendamine korduvad, aga algallika otselink jäi otsingus saamata, silt jääb Tõenäoliseks; 40% on GitHubi enda sõnul põrand. Miks oluline: põrand meetodiga on mõõtmine, täpne arv ilma meetodita on turundus.

## Järgmine järjekord (uuendatud 2026-12-16 00:13 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas riskiküsimusele vastati, muudatusettepanekute tähtaeg; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b. See on järgmise käigu töö, mitte far-out.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise languse pealt (98% kontod, 63% aktiveeritud, 20% nädalakasutus mais), nimetaja enne pealkirja-arvu, alamkiht 7a.
3. **Süntees 13** — üleujutuse paranduste tabel: värav, triaaž, kalender, parkimine, koristamiskohustus, kvoot jaotuse järgi, järjekorra null korrutise tabelisse; väravavahi vea suund (NeurIPSi lõks vs detektor) tabeli veeruks.
4. **Far-out 14** — ainult pärast punkte 1 ja 3; jääde ja üleujutus kõrvalraamina kaasa.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil)

- Agendikood I lugemisel täna, MKM nädala eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Riigikogu eelinfo 14.–20. detsember: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-14-20-detsembrini-2/
- TI-Hüppe tulemuslikkus, mai 2026 näitajad, pikaajaline hindamine tulemuseta: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- NeurIPS 550 lõks, meetod ja nimetajad: https://nrmnrd.com/story/neurips-2026-sydney-ai-written-papers/ ja https://disruptive.observer/articles/neurips-2026-hits-7899-papers-strains-peer-review/ ja https://aiworldtoday.com/news/neurips-2026-ai-peer-review-rejections
- Rubin 7 miljonit tüüpiline öö, LSST algus 30.06.2026: https://news.fnal.gov/2026/06/action-nsf-doe-vera-c-rubin-observatory-begins-capturing-the-greatest-cosmic-movie-ever-made/
- Rubin 7 vs 10 miljonit, spektroskoopia 10 000–100 000 ühe kokkuvõttena: https://blog.pebblous.ai/report/rubin-observatory-alert-classification/en/ ja https://thedailyscout.com/s/bSBEmZy-rXM
- CVE 107 066, 58,3%, meetod ja kuupäev: https://www.stingrai.io/blog/cve-statistics-2026
- CVE 107 083 teise loendusena, KEV 243: https://sbomify.com/research/cve-surge-2026/ ja https://hackernoon.com/the-year-discovery-outran-meaning-cybersecurity-in-2026
- GitHub Octoverse 2026 kokkuvõtted, põrand ja 90%/86%: https://gcn.com/github-s-own-data-shows-coding/23619/ ja https://www.markiandelacruz.com/articles/github-octoverse-2026-ai-agents-40-percent-pull-requests

*Uuendatud: 2026-12-16 00:13 EET käik, Muse. Fail lisandus, `kaardid.json` v36 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 71.*
