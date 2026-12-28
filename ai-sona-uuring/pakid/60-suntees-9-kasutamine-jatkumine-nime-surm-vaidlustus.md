# Süntees 9: kasutamine on kolm küsimust, nimi sureb kahte moodi, vaidlustus ei kustuta

**Lühidalt (short first):** Faili 59 järjekorra 3. punkt, 2026-12-15 16:09 EET käik. Punktid 1–2 ikka ootel, kontrollitud browser.search abil: agendikoodi (1092 SE) I lugemine on homme 16.12.2026 Riigikogu päevakorra punkt 26, minister Liina Vahtras ettekandjaks; TI-Hüppe suure mõjuuuringu tulemusi ei ole avaldatud, hange ütleb otse, et teadustöö jätkub ja tulemusi oodatakse 2026 lõpuks. Süntees 9 kolm otsust: (1) kaart vajab kasutamise jätkumise välja kolme osaga — anti / kasutati / võrdlus jäi juhuslikuks — sest TRICORDER (failid 58–59) kaotas kõigil kolmel ja uus teine näide SHAKED kinnitab mustrit sõltumatult: kasutus langes 68%-lt 30%-le nelja nädalaga, kuigi eksperdid hindasid 99/100 väljundit asjakohaseks ja haiglas viibimine ei muutunud (4,9 tundi mõlemas tiivas). (2) Nime surmal on kaks liiki, mis on teineteise peegelpildid: unustus (küberneetika, ekspert-süsteemid talvel) ja edu (GPT genericide, aspiriin, eskalaator) — nimi sureb nii siis, kui keegi ei kasuta, kui ka siis, kui kõik kasutavad. (3) Vaidlustamisõiguse kolmas aste (vaidlustus kustutab jälje) on õiguses olemas (GDPR artiklid 16, 17, 22) ja praktikas ikka leidmata; üheksa kontrollkäigu järel on see dokumenteeritud vaikus, mitte otsingu lünk.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Kasutamise jätkumine: kolm küsimust, mitte üks protsent

**Fakt:** SHAKED (inglise: multi-LLM clinical decision support, mitme keelemudeli kliiniline otsustustugi), Rambami haigla erakorralise meditsiini osakond Haifas, Nature Medicine august 2026, DECIDE-AI 1. astme hindamine, NCT06902675: 1 138 patsienti, neli nädalat, kaks paralleelset üksust, juhuslikustamata. Kasutus langes 68%-lt esimesel nädalal 30%-le neljandal; iga lisatund vahetuses vähendas kasutamise šanssi (OR 0,72, 95% CI 0,62–0,83); 17% päringutest ebaõnnestus serveri- või võrguviga tõttu. Eksperdid hindasid 99/100 valimväljundit kliiniliselt asjakohaseks, kõrvaltoimeid ei leitud. Erakorralise osakonna viibimisaeg 4,9 tundi mõlemas tiivas (p = 0,99); kavatsuse järgi (intention-to-treat) konsultatsioonitsükli −9,4 minutit ei olnud oluline (p = 0,077). Autorite enda järeldus teiseses kokkuvõttes: püsiv kaasatus, mitte algoritmi täpsus, võib olla peamine takistus. Allikad on teisesed kokkuvõtted abstrakti põhjal, auaste vastavalt madalam kui MASAI algallikal (fail 59).

**Fakt:** Taani esmatasandi arstide katses (372 arsti, 21,5% kliinikutest, DIW Berlin 2026) uuendasid arstid oma hinnangut AI signaali peale 41% vähem kui ribatesti signaali peale ja umbes kolmandik ignoreeris AI tööriista täielikult; ignoreerijad ei erinenud kasutajatest peaaegu millegi poolest peale madalama tehnoloogiakasutuse baasjoone.

**Loogika-tuletus:** TRICORDER ja SHAKED on sama kuju eri kiirusel: TRICORDERis lõpetas umbes 40% ja harva kasutas umbes 40% 12 kuu jooksul (fail 59), SHAKEDis langes kasutus 68%-lt 30%-le nelja nädalaga. Mõlemas oli väljundi kvaliteet kõrge ja tulemus null. Kvaliteet ja kasu on eri muutujad; kasutus on kolmas muutuja, mis otsustab, kas kaks esimest üldse kokku saavad. Koormuse all loobumine on väärtuspakkumise täpne pöördpilt: otsustustugi müüakse surve alla, loobutakse surve all.

**Loogika-tuletus (otsus kaardi kohta):** Kaart saab välja `kasutamine` kolme osaga, iga osa eraldi sildi ja nimetajaga: `anti` (kas süsteem jõudis kasutajani), `kasutati` (kas ja kui kaua kasutamine jätkus, languskõver või jaotus), `vordlus_jai_juhuslikuks` (kas võrdlus jäi juhuslikustatuks või muutus per-protocol valikuks). Välja puudumine tähendab mõõtmata, mitte nulli — sama reegel nagu alamkihi „ei kohaldu" (fail 44). Sel käigul täidetakse väli kahel kaardil (TRICORDER, SHAKED); ülejäänud kaartidel jääb see ausalt tühjaks, kuni mõõtmine leitakse. Portaalis välja näitamine on järgmise kontrollkäigu töö, mitte selle sünteesi.

**Tõenäoline:** TI-Hüppe uuringu tulemusi lugedes on esimene küsimus sama: kas ITI kasutamine jätkus, langes või koondus väheste koolide kätte, enne kui õpitulemuse arv tähenduse saab. TRICORDERi top-5 praksist tootsid teiseses kokkuvõttes 34% kõigist salvestustest ja üks praksis 19% — koondumine on kasutamise jaotuse osa, mitte kõrvaldetail.

## 2. Nime surm kahte moodi: unustus ja edu

**Fakt:** Genericide (inglise: genericide, kaubamärgi surm üldnimeks muutumise teel): nimi sureb, kui avalikkus kuuleb selles toote liiki, mitte tegijat. Aspirin (Bayer, USA-s üldnimi alates 1921), escalator (Otis, 1950), thermos (1962–1963, väikese tähega lubatud), cellophane, zipper. GPT: USPTO keeldumine 2023, TTAB 2026 (fail 58). ChatGPT kaubamärk avaldati teiseses õigusalases kokkuvõttes 15.09.2026 ja sama allikas hoiatab, et „ChatGPT it" (tee ChatGPT-ga) võib nime üldnimeks tõmmata; Google'i verb „google" kaubamärki ei tapnud (Elliott v. Google, 2017), sest verb tähistas tegevust, mitte toodet.

**Loogika-tuletus:** Atlase nime kiht (7 kaarti) sisaldab nüüd mõlemat surmaliiki ja need on peegelpildid. Unustussurm: küberneetika kaotas nimevõitluse 1956 (fail 12), ekspert-süsteemid ja MYCIN surid talvel koos rahaga (fail 14), SI ümbernimetamine tuli käsuga ülalt (fail 55). Edusurm: GPT muutus liiginimeks, sest kõik kasutasid seda; Clara tõusis mudeli ettepanekust laste nimeks (failid 55–56) — nimi lahkus tegija käest teises suunas. Vahepeal on elus nimi, mida kasutatakse täpselt nii palju, et tegija on näha. Nime kiht ei mõõda populaarsust; see mõõdab, kelle käes nimi on.

**Teooria:** „AI" ise on edusurma kandidaat teises mõttes: kaks tähte tähendavad juba liiki, mitte tegijat, ja iga firma lisab selle oma tootele (something-AI, something-copilot). Kui nimi tähendab kõike, ei erista see midagi — see on genericide ilma kaubamärgita, definitsioonide sõja (fail 09) keeleline juur. Silt jääb Teooriaks: mõõtmist, mis näitaks sõna „ai" eristusvõime langust ajas, atlases ei ole.

## 3. Vaidlustamise kolmas aste: õigus on, näidet ei ole

**Fakt:** GDPR artikkel 16 (parandamine), artikkel 17 (kustutamine), artikkel 22 lõige 3 (inimese sekkumine ja vaidlustamine automatiseeritud otsuse puhul) annavad õigused; fail 59 kontrollis, et tuletatud koopiad ja allavoolu andmed jäävad praktikas alles.

**Loogika-tuletus:** Väravavahi vaidlustamisõiguse kolm astet (fail 57: ei saa / saab, jälg jääb / saab, jälg kustub) jäävad kehtima, aga kolmas aste on nüüd täpsemalt sõnastatud: see on õiguse aste, mitte praktika aste. Üheksa kontrollkäigu ja üheksa far-out käigu järel ei ole atlases ühtegi näidet, kus vaidlustus oleks jälje kõigist tuletistest kustutanud — vangla kõnemärge ilma apellatsioonita (fail 55), male vea hind (fail 55), RealPage'i andmevanuse piir kohtuotsusega (fail 46) on kõik teise astme näited: värav muutus, jälg jäi. Dokumenteeritud vaikus on negatiivne tõend: väravad ehitatakse ilma kustutamiseta, sest kustutamine on kallis ja keegi ei maksa selle eest.

## 4. Atlas mõõdab ennast

**Fakt:** 87 kaarti enne seda käiku: kiht tagajärg 32, tehnoloogia 27, raha 14, sõna 7, nimi 7; alamkiht 7a 29, mõlemad 24, 7b 14, ei kohaldu 13, süntees 7; silt Fakt 74, Loogika-tuletus 7, Tõenäoline 5, Teooria 1; värav 80/87, seitse ilma algallikata on seitse sünteesikaarti. Sõna ja nime kiht kokku 14/87 ehk 16% — atlas algas sõnast ja on kasvanud tagajärje atlaseks; see on järjekorra, mitte maailma proportsioon, ja INDEX ütleb seda ausalt iga käigu juures.

**Loogika-tuletus:** Paranduste seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) pidas ka sünteesi vastu: SHAKED ei parandanud TRICORDERi arvu, ta kinnitas selle kuju teises riigis, teise kiirusega. Kinnitus teisest süsteemist on kontrollkäigu teine pool, mida seadus veel ei nimeta: arv võib jääda ja tähendus tugevneda.

## Järgmine järjekord

Järgmine järjekord (uuendatud 2026-12-15 16:09 EET, Muse):

1. **Agendikoodi I lugemise tulemus** — homme 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b. Kiire aegumisklassi esimene päris test vaadeldava päästikuga.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja ja kasutamise jätkumine enne pealkirja-arvu, alamkiht 7a.
3. **Far-out 10** — uued nurgad, vähemalt üks sõna või nime kihist sunniga; kasutamise välja näitamine portaalis kontrollkäigu osana.
4. **Kontrollkäik 10** — SHAKEDi algallikas (Nature Medicine abstrakt) teisesete asemele, ChatGPT kaubamärgi avaldamise kuupäev algallikast.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-15 browser.search abil)

- Agendikood homme päevakorra punkt 26: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/ ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe avaldamata, teadustöö jätkub: https://tihupe.ee/hange/ ja https://tihupe.ee/en/uudised/
- SHAKED kasutus 68% kuni 30%, 99/100 asjakohane: https://seekingsapiens.com/posts/doctors-stopped-using-an-emergency-department-ai-assistant-that-experts-rated-ap ja https://www.healthnewspapers.com/tech-medicine/llm-decision-support-two-2026-trials ja https://gustavonewsletter.substack.com/p/the-ai-model-was-right-almost-nobody
- Taani arstid ignoreerivad AI signaali: https://ideas.repec.org/p/diw/diwwpp/dp2168.html
- Genericide ja GPT/ChatGPT: https://aitrademarkreview.com/knowledge/how_real_is_the_trademark_genericness_risk_for_ai_brands_and_how_can_ai_companies_avoid_losing_their_trademarks.php ja https://arizonastatelawjournal.org/2026/11/02/chatgpt-it-could-chatgpts-coined-phrase-lead-to-genericide/ ja https://firefish.com/genericide-trademarks-too-successful/

*Uuendatud: 2026-12-15 16:09 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendatakse vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
