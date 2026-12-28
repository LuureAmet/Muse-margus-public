# Far-out 13: puhas üleujutus ilma jäädeta — Rubin, LHC, arXiv'i kvoot, CVE triaaž

**Lühidalt (short first):** Faili 69 järjekorra 3. punkt, 2026-12-15 23:29 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogu päevakorra punkt 26, ettekandjad Liina Vahtras ja Ando Kiviberg; TI-Hüppe pikaajalise mõjuuuringu tulemusi ei ole avaldatud, TI-Hüppe enda leht ütleb ikka „results are expected in late 2026" (tulemusi oodatakse 2026 lõpuks), umbes 9 000 õpilast, Tartu ülikool Jaan Aru juhtimisel. Far-out 13 otsib süntees 12 Teooria prooviks puhast üleujutuse näidet ilma jäädeta — kohta, kus väljund on hea ja koristaja ikkagi upub. Leitud on kolm puhast näidet ja need ei ole AI leiutatud: Vera Rubini observatoorium (kuni 7–10 miljonit hoiatust öö kohta, spektroskoopiline kinnitus 10 000–100 000 aastas), LHC trigger (40 miljonit põrget sekundis, salvestatakse umbes 1 000) ja valgu struktuuride atlas (üle 617 miljoni ennustuse, klasterdamine 820 miljonit kirjet 5,12 miljoniks klastriks). Kõigis kolmes on väljund hea, keegi ei süüdista tootjat jäädes ja koristaja on masin või triaaž, mitte lugeja. Ülejäänud kuus nurka näitavad, mis juhtub, kui sama üleujutus jõuab inimkoristaja lauale: GitHubi agentide PR-id (üle 40% septembris 2026, umbes 90% ühendati kahe nädalaga — teisesed allikad), arXiv'i kahe esituse kvoot kuus ja ikkagi rekord 42 152 oktoobris, NeurIPS 30 709 esitust ja vastastikune retsenseerimine, CVE üleujutus 107 066 kirjet 11 kuuga ja NVD 58,3% edasi lükatud, NIH kuue taotluse lagi ühe 40+ taotluse järel, DSA läbipaistvuse andmebaas 43,5 miljardit põhjendust. Järeldus süntees 13 jaoks: puhas üleujutus on olemas ja vanem kui AI; AI ei leiutanud üleujutust, AI tõi selle kohtadesse, kus koristaja on inimene ja värav oli viisakus.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Rubin: taevas ei tee jäädet, aga keegi ei jõua lugeda

**Fakt:** NSF–DOE Vera C. Rubin Observatory (Vera C. Rubini observatoorium) alustas 30.06.2026 kümneaastast Legacy Survey of Space and Time (LSST, ruumi ja aja päranduuring) küsitlust. Avalik hoiatusvoog (alert stream) töötab alates 24.02.2026. Ühel kasutuselevõtu ööl tekkis umbes 800 000 hoiatust; kavandatud maht on kuni umbes 10 miljonit hoiatust öö kohta, observatooriumi enda uuem arv umbes 7 miljonit. Iga hoiatus on muutus: objekt liikus, heledus muutus, uus asi ilmus. Hoiatused lähevad seitsmele automaatsele maaklerile (broker), kes sorteerivad ja klassifitseerivad, et astronoomid saaksid valida, mida jälgida.

**Fakt (nimetaja):** Ühe teisejärgulise kokkuvõtte järgi on LSST-klassi hoiatusi umbes miljard aastas ja kogu planeedi spektroskoopiline kinnitusvõime — viimane värav, kus inimene kinnitab, mis asi tegelikult on — 10 000 kuni 100 000 aastas. Suhe on 10 000 : 1 kuni 100 000 : 1. See arv on kokkuvõtte oma, mitte observatooriumi oma; silt on seega arvul Tõenäoline, mehhanismil Fakt.

**Loogika-tuletus:** See on puhas üleujutus ilma jäädeta. Hoiatus ei ole halb väljund; hoiatus on õige mõõtmine. Probleem ei ole kvaliteet, vaid see, et kinnitamine on kallis ja tootmine odav. Parandus ei ole värav tootja ees — keegi ei pane taevale kvooti — vaid triaaž: maaklerid, klassifikaatorid ja aus tunnistus, et enamikku ei kinnitata kunagi. Süntees 12 Teooria (üleujutus on tasakaalu haigus, jääde ülemineku haigus) saab siit tuge: Rubin ehitas triaaži enne üleujutust, sest üleujutus oli kavandatud. Kohtades, kus üleujutus saabus kavandamata (curl, arXiv), tuli triaaž leiutada pärast ja paanikas.

## 2. LHC trigger: koristaja, kes viskab 39 999 ära ja ei vabanda

**Fakt:** CERN-i Large Hadron Collider (LHC, suur hadronipõrguti) põrkab umbes 40 miljonit korda sekundis. CMS-i ja ATLAS-e katsed salvestavad umbes 1 000 põrget sekundis. Iga salvestatu kohta visatakse umbes 40 000 ära ja neid ei uurita kunagi. Valikut teeb trigger (päästik): riistvara kiht mikrosekunditega 40 miljonilt umbes 100 000-ni, tarkvara kiht sealt umbes 1 000-ni. CMS-i enda sõnadega: kui järgmine avastus peitub ülejäänud 39 999 sees, jääb see leidmata. Uuemad vood — data scouting (andmete luure) ja data parking (andmete parkimine) — salvestavad rohkem ja teistsuguseid sündmusi, parkimine paneb huvitava kõrvale, kuni töötlemiseks aega on.

**Loogika-tuletus:** Trigger on väravavaht (fail 51), kelle vaidlustamisõigus on null ja kes on selle üle uhke: ära visatud põrget ei saa tagasi nõuda, sest seda ei ole enam olemas. Aga erinevalt vangla kõnemärkest (fail 55) on null siin avalik, mõõdetud ja põhjendatud enne, mitte saladus pärast. See on kalendriväraval (fail 69) vanem vend: ajastatud null asemel on siin valitud null — reegel on teada, hind on teada, kaotus on tunnistatud. Parkimine on omakorda koristaja võime ajas laenamine: lugemine lükatakse edasi, mitte ei teeselda, et loeti. Atlasesse: üleujutuse paranduste loendisse lisandub parkimine triaaži ja kalendri kõrvale.

## 3. Valgud: 617 miljonit struktuuri, koristaja on klaster

**Fakt:** ESM Metagenomic Atlas (ESM metagenoomiline atlas, Meta AI) sisaldab üle 617 miljoni ennustatud valgustruktuuri, neist üle 225 miljoni kõrge kindlusega; AlphaFoldi andmebaas üle 200 miljoni. 2026. aasta töö ühendas need AFESM andmestikuks, umbes 820 miljonit kirjet, ja klasterdas need 5,12 miljoniks mittesingliks struktuuriklastriks. Uusi domeenivoltumisi leiti ESMatlase ainulaadsetest klastritest 12 ja pärast alamhulga uuesti ennustamist veel 33; varem nägemata domeenikombinatsioone 11 941.

**Loogika-tuletus:** Siin on tootja AI ja väljund hea, aga lugejat ei ole kunagi olnudki: ükski inimene ei vaata 617 miljonit struktuuri ükshaaval. Koristaja on klasterdamine — sarnasuse järgi kokku panemine, nii et inimene vaatab klastrit, mitte kirjet. See on kolmas puhas näide ja ainus, kus AI ise tekitas üleujutuse ja samal ajal ka koristaja. Erinevus curl'ist: curl'i aruanne nõuab inimese otsust iga kirje kohta, sest iga kirje võib olla turvaauk; valgustruktuur ei nõua otsust, sest keegi ei pea selle peale reageerima. Üleujutus uputab ainult seal, kus iga kirje nõuab vastust. See on täpsustus süntees 12 Teooriale: koristaja upub kohustuse, mitte mahu pärast.

## 4. GitHub: sama postkast, kaks nimetajat, mõlemad tõesed

**Tõenäoline (teisesed allikad, GitHubi Octoverse 2026 kokkuvõtted):** Septembris 2026 algas üle 40% kõigist pull request'idest (PR, ühendamistaotlus) kodeerimisagendi mustandina, märtsis oli osa 17%; agentide PR-e oli septembris umbes 110 miljonit, umbes kuus korda rohkem kui märtsis. Umbes 90% agentide PR-idest ühendati kahe nädalaga, ilma tuvastatud agendita PR-idel 86%. GitHub ise ütleb, et loendab ainult tuvastatava agendi mustandeid, seega on 40% alampiir.

**Fakt (küsitluse nimetaja):** Linux Foundationi 2026. aasta oktoobri uuring, 234 vastajat, veapiir ±6,41 protsendipunkti: hooldajad hindavad, et 25% sissetulevatest PR-idest on madala kvaliteediga AI-jääde, üle 50 kaasautoriga projektides 31%. 59% ütleb, et panus on kasvanud; 52% ütleb, et ülevaatamine võtab kauem, suurtes projektides 64%. 25% on hooldajate hinnang oma postkastile, mitte märgistatud PR-ide loendus.

**Loogika-tuletus:** Need kaks arvu ei vaidle. GitHub loendab kõiki PR-e, sealhulgas autori enda repositooriumis, kus agent on tööriist ja ühendamine peaaegu automaatne; hooldaja loendab võõraid PR-e oma projekti, kus igaüks nõuab otsust. 90% ühendamine ja 25% jääde on sama üleujutus kahe koristaja laual: üks koristaja on autor ise, teine on vabatahtlik. Faili 69 nimetajaseadus kehtib jälle: pealkirja-arv pidas, tähendus on nimetajas. Kontrollkäik 13 peab GitHubi algallika üle vaatama, sest praegu on see teiseses kokkuvõttes.

## 5. arXiv: kvoot on kalendrivärav, rekord tuli ikkagi

**Fakt:** Alates 01.10.2026 piirab arXiv iga esitajat kahe uue esitusega kalendrikuus, korraga kuni kolm aktiivset; piir kehtib esitajale, mitte autorite nimekirjale, ja tagasilükatud esitused loevad kaasa. Septembris 2026 tuli 40 363 esitust, oktoobris — kvoodi esimesel kuul — 42 152, kõigi aegade rekord. Jaanuarist oktoobrini 2026 kokku 312 802, rohkem kui kogu 2025 (284 486). Moderaatoreid on umbes 170 vabatahtlikku; septembrikuine maht tõi ka peaaegu 9 000 tugipiletit. Jaanuarist 2026 nõutakse uutelt autoritelt soovitust, mais lubati aastane keeld kontrollimata AI sisu (näiteks väljamõeldud viited) eest.

**Tõenäoline (üks analüüs, agendiga tehtud ja nii märgitud):** Matemaatikas kahekordistus esituste arv aastaga ja autorite keskmine arv artikli kohta langes 2,33-lt 2,09-le; kasv tuleb laiast hulgast autoreid, kes esitavad ühe või kaks artiklit, mitte vähestest paljuesitajatest. Kui see peab, siis kvoot paljuesitaja vastu ei ravi mahtu, sest maht ei tule paljuesitajatest.

**Loogika-tuletus:** Kvoot on kalendriväraval sugulane: mitte keeld, mitte saladus, vaid ajastatud lagi avaliku alguse ja põhjendusega. Erinevus curl'i juulipausist: curl peatas kõik kuu aega ja sai kergenduse; arXiv piiras igaüht natuke ja sai rekordi. Kvoot kaitseb koristajat ainult siis, kui üleujutus tuleb vähestest torudest. Kui üleujutus tuleb kõigist torudest korraga, on kvoot viisakusreegel, mitte värav. See on mõõdetav küsimus ja arXiv'i novembri päevakeskmine (1 294 vs oktoobri 1 360, umbes 5% langus, teisesest allikast) on esimene, nõrk vastus.

## 6. NeurIPS: koristaja palgatakse autorite seast, lõks koristajale endale

**Fakt (NeurIPS blogi, program chairs, 04.12.2026):** NeurIPS 2026 peatee sai 30 709 kehtivat esitust, 42% rohkem kui 2025 (21 575); vastu võeti 7 899 ehk 25,7%. Retsenseerisid 30 851 retsensenti, 3 257 alaesimeest ja 239 vanem-alaesimeest. Iga esitus pidi nimetama kvalifitseeritud autori retsensendiks; autor-retsensente oli 19 889. Iga artikkel sai kolm retsensenti nelja asemel, koormuse lagi neli artiklit retsensendi kohta. Vabatahtlik AI-abiga retsenseerimise katse: 5 836 esitust (19,6% sobivatest), 4 700 retsensenti, 11 115 retsensiooni.

**Tõenäoline (teisene kokkuvõte samast blogist):** Korraldajad peitsid esitustesse juhised, et tabada retsensente, kes annavad artikli keelemudelile, mis on keelatud; tabati 197 retsensenti ja 35 alaesimeest ning lükati tagasi 550 esitust, neist 185 oleks muidu vastu võetud. Arv vajab algallika kontrolli kontrollkäigus 13.

**Loogika-tuletus:** Vastastikune retsenseerimine on koristaja võime kasvatamine maksu kujul: kes ujutab, see koristab. See on neljas parandus üleujutusele värava, triaaži, kalendri ja parkimise kõrval — koristamiskohustus tootjale. Lõks retsensendile on sama loogika teine pool: koristaja, kes kasutab AI-d koristamiseks, muutub ise jääde tootjaks ja tema karistus langeb autorile, mitte talle. Vaidlustuse korrutis (fail 63) on siin null teisel põhjusel kui varem: autor ei saa vaidlustada otsust, mille põhjus on tema retsensendi käitumine.

## 7. CVE: üleujutus, kus triaaž on ametlik ja edasilükkamine aus

**Fakt (loendused avalikest voogudest, meetod avaldatud):** National Vulnerability Database (NVD, riiklik haavatavuste andmebaas) avaldas 01.01.–30.11.2026 107 066 kehtivat CVE kirjet, 2,2 korda rohkem kui kogu 2025 (48 150); keskmine 320,6 päevas 2025. aasta 131,9 vastu. 58,3% 2026. aasta kirjetest on Deferred (edasi lükatud) või analüüsi ootel; 86,0% ei kanna NVD enda CVSS skoori, 41,9% kannab CPE tooteandmeid, mille järgi skannerid sobitavad. CVE programm ise ütleb Q3 aruandes, et kasvu põhjus on AI-põhine haavatavuste avastamine ja taotlused. CISA Known Exploited Vulnerabilities (KEV, teadaolevalt ärakasutatud haavatavused) kataloog kasvas samal ajal 326 kirje võrra, kokku 1 810.

**Fakt:** Alates 15.04.2026 rikastab NIST esmalt KEV kirjeid (eesmärk üks tööpäev), siis föderaalset ja kriitilist tarkvara; enne 01.03.2026 kuhjunud kirjed liigutati staatusesse Not Scheduled (ei ole ajastatud).

**Loogika-tuletus:** CVE on üleujutus, kus väljund on enamasti päris — haavatavus on haavatavus — aga koristaja ei jõua iga kirjet rikastada. Parandus on triaaž ärakasutamise järgi: KEV on värav, mis laseb läbi ainult selle, mida juba rünnatakse, ja ülejäänu ootab ausalt sildiga Deferred. See on Rubin'i maaklerite süsteem turvalisuses: kinnitusvõime on piiratud, seega kinnitatakse ohtlikem. Erinevus vangla nullist: edasilükkamine on avalik staatus, mitte saladus. Korrutise tabelisse: ajastatud nulli kõrvale tuleb järjekorra null — korrutis on null, kuni järjekord sinuni jõuab, ja järjekorra reegel on avalik.

## 8. NIH: kuus taotlust aastas, sest üks inimene saatis üle 40

**Fakt (NIH enda teade, 14.05.2026):** National Institutes of Health (NIH, USA riiklikud tervishoiuinstituudid) piirab ühe põhitaotleja (principal investigator, PI) taotlused kuuele kalendriaastas, osaliselt vastuseks AI tööriistadega tekitatud taotluste kasvule; retsensentidel on generatiivse AI kasutamine keelatud; oluliselt AI-ga arendatud taotlust ei loeta taotleja originaalideeks ja seda ei arvestata. Teisesed allikad lisavad: piirang tuli pärast seda, kui üks PI saatis ühes voorus üle 40 taotluse, ja ainult 1,3% PI-dest ületas kuue piiri 2024. aastal.

**Loogika-tuletus:** NIH kvoot on arXiv'i kvoodi vastandjuhtum: siin tuli üleujutus vähestest torudest, seega lagi tabab täpselt neid. 1,3% ületajaid tähendab, et kvoot ei koorma tavalist taotlejat üldse. Kaks kvooti, kaks tulemust: kvoot töötab, kui jaotus on kontsentreeritud, ja ei tööta, kui jaotus on lai. See on mõõdetav enne kvoodi panemist — jaotus on teada iga postkasti kohta. Atlasesse reegel: enne väravat mõõda, kas üleujutus tuleb vähestest või kõigist.

## 9. DSA andmebaas: põhjenduste üleujutus, kus koristaja on seadus ise

**Fakt (loendused komisjoni kuukoonditest):** EU Digital Services Act (DSA, digiteenuste määrus) läbipaistvuse andmebaas sisaldab 25.09.2023–31.10.2026 kokku 43 463 346 962 avaldatud Statement of Reasons (põhjenduse avaldus) kirjet 278 platvormilt. 93,86% märgib automaatset tuvastamist, 54,50% täielikult automaatset otsust. Üks esitaja, Google Shopping, annab 76,95% kõigist kirjetest. 12 kuu lõikes (01.11.2025–31.10.2026) 8 277 147 126 otsust, umbes 22,7 miljonit päevas; 99,8% alus on platvormi enda tingimuste rikkumine, 0,2% ebaseaduslik sisu.

**Fakt:** Pärast kõrge mahu põhjustatud katkestusi kehtestas andmebaas 23.10.2026 esitamise piirid: 12 000 kutset minutis üksikkirjele, neli kutset sekundis hulgikirjele. Kirjed on otsitavad 180 päeva.

**Loogika-tuletus:** Siin nõudis seadus iga otsuse kohta põhjendust ja sai 43,5 miljardit põhjendust, mida keegi ei loe. Koristaja ei ole platvorm ega kasutaja, vaid andmebaas ise, ja tema parandus oli kvoot esitajale — sama rohi nagu arXiv'il, aga siin töötab see, sest üleujutus tuleb vähestest torudest (üks esitaja 77%). Vaidlustuse korrutis (fail 63) on selles andmebaasis mõõtmata: põhjendus ütleb, et vaidlustada saab, aga andmebaas ei loenda, mitu vaidlustust õnnestus. Läbipaistvus ilma korrutiseta on jääde seaduslikul kujul: väljund on korrektne, saaja ei jõua, koristajat ei ole.

## Kuumad leiud sellest käigust

1. **Fakt:** Puhas üleujutus ilma jäädeta on olemas ja vanem kui AI: Rubin kuni 7–10 miljonit hoiatust öö kohta kinnitusvõime 10 000–100 000 aastas vastu, LHC 40 miljonit põrget sekundis ja umbes 1 000 salvestatut, valgud 617 miljonit struktuuri klasterdatuna 5,12 miljoniks. Miks oluline: süntees 12 Teooria peab, aga täpsustusega — koristaja upub kohustuse, mitte mahu pärast; kus iga kirje vastust ei nõua, üleujutus ei uputa.
2. **Loogika-tuletus:** Kvoot töötab ainult kontsentreeritud üleujutuse vastu: NIH kuue lagi tabab 1,3% ületajaid ja DSA piir ühte 77% esitajat, arXiv'i kahe lagi sai rekordi 42 152, sest kasv tuleb laiast autorite hulgast. Miks oluline: jaotus on mõõdetav enne väravat; värav valitakse jaotuse, mitte paanika järgi.
3. **Fakt:** CVE üleujutus 107 066 kirjet 11 kuuga, NVD 58,3% edasi lükatud või ootel, KEV kasvas 326 võrra; triaaž ärakasutamise järgi ja avalik Deferred staatus. Miks oluline: järjekorra null on korrutise tabeli uus rida ajastatud nulli kõrval — null avaliku järjekorrareegliga ei ole saladuslik null.
4. **Tõenäoline:** GitHubi agentide PR-id üle 40% ja umbes 90% ühendamine vs hooldajate 25% jääde hinnang — sama postkast, kaks nimetajat. Miks oluline: nimetajaseadus kehtib jälle, aga GitHubi arv on teiseses kokkuvõttes ja vajab kontrollkäiku 13 algallikat.

## Järgmine järjekord (uuendatud 2026-12-15 23:29 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, vaidlustuse väli seaduse tekstist, alamkiht 7b.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Kontrollkäik 13** — far-out 13 nõrgad arvud üle: GitHubi Octoverse algallikas, NeurIPS 550 lõksu arv blogist, Rubini 7 vs 10 miljonit ja spektroskoopia nimetaja, CVE loenduste erinevused (107 066 vs 107 068 vs 115 674 eri kuupäevadel).
4. **Süntees 13** — üleujutuse paranduste tabel: värav, triaaž, kalender, parkimine, koristamiskohustus, kvoot jaotuse järgi; järjekorra null korrutise tabelisse.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- Agendikoodi I lugemine 16.12.2026, päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüppe mõjuuuring avaldamata, tulemused 2026 lõpuks: https://tihupe.ee/en/research-and-reviews/
- Rubin LSST algus 30.06.2026, hoiatused: https://physics.aps.org/articles/v19/95
- Rubin hoiatuste maht ja maaklerid: https://kipac.stanford.edu/news/what-happens-when-camera-shutter-closes
- LHC trigger 40 miljonit / 1 000, scouting ja parking: https://cms.cern/news/same-lhc-same-cms-more-physics
- ESM atlas üle 617 miljoni, AFESM klastrid: https://science.andhumans.se/papers/10.1126/science.ade2574
- GitHubi agentide PR-id ja hooldajate küsitlus (teisesed): https://tokenstrom.com/posts/ban-it-or-get-forked-how-open-source-is-handling-the-flood-of-ai-agent/ ja https://aibacon.net/posts/linux-foundation-survey-234-maintainers-25-percent-incoming-prs-ai-slop-31-percent-large-projects-burnout-63-percent-35-percent-have-ai-policy.html
- arXiv kvoot ja oktoobri rekord 42 152: https://papex.org/blog/arxiv-two-submissions-per-month-limit
- arXiv kasvu analüüs, matemaatika kahekordistus: https://arxiv.org/html/2610.34449
- NeurIPS 2026 arvud algallikast: https://blog.neurips.cc/2026/12/04/reflections-on-the-neurips-2026-main-track-review-process/
- CVE 2026 loendus ja NVD backlog: https://www.stingrai.io/blog/cve-statistics-2026
- CVE triaaž ja KEV: https://invadel.com/blog/vulnerability-statistics/
- NIH kuue taotluse lagi algallikast: https://grants.nih.gov/news-events/nih-extramural-nexus-news/2026/05/helpful-reminders-to-ensure-integrity-of-nih-supported-research-when-using-artificial-intelligence
- DSA andmebaas 43,5 miljardit: https://d.repec.org/n?u=RePEc:evi:irnote:2026-02&r=eur
- DSA 12 kuu loendus ja esitamispiirid: https://ocodata.com/use-cases/dsa-transparency-database-statistics/

*Uuendatud: 2026-12-15 23:29 EET käik, Muse. Fail lisandus, `kaardid.json` v35 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
