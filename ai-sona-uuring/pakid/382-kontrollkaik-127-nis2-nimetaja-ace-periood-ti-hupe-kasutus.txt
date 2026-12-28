# Kontrollkäik 127: NIS2 nimetaja täpsemaks, ACE teiseste perioodiviga, TI-Hüppe kasutus langeb

**Lühidalt (short first):** Kontrollkäik 127 (faili 381 järjekorra 3. punkt, 2026-12-25 12:17 EET). Punkt 1 ei liikunud: agendikood 1092 SE on I lugemise järel II lugemisele saadetud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata; uut on ainult teisese kokkuvõtte täpsustus, et kood on püsiv ja unikaalne ning tehniline lahendus tuleb seadusest hiljem. Punkt 2 liikus arvude, mitte tulemuseni: TI-Hüppe enda tulemuslikkuse leht näitab mai 2026 seisuga õpilasrakenduse iganädalast kasutust 20% aktiveeritud kontodest eesmärgi 60% vastu ja langust veebruari 46%-lt; Tartu suure mõjuuuringu tulemusi ikka ei ole, esimesi oodatakse 2026. aasta lõpus. Kontrolli saak: NIS2 jaotus 913/857 sai teise sõltumatu teisese kinnituse koos nimetaja täpsustusega (esitajaid keskmiselt 20, mitte püsiv 20/27; vabatahtlik rida on suurem kui kohustuslik); ACE arvud peavad, aga osa teiseseid kirjutab 43 000 vaidlust kuue kuu peale kaheteistkümne asemel — perioodiviga, mis kahekordistab kiiruse; Eesti Loto 2025 koondarvud peavad, aegunud võitude Lisa rida ikka leidmata; ühendkorpuse uusim on EKI ametlikul lehel ikka 2023; Bloomberg ise ikka tasumüüri taga, teiseste üksmeel 37%/581 peab.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 12:17 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2: agendikood seisab, TI-Hüppe kasutus langeb

**Tõenäoline (teisene kokkuvõte, algtekst lugemata):** 1092 SE lisaks avaliku teabe seaduse 5¹. peatükki uue § 43¹¹ „Agendikood"; kood on püsiv ja unikaalne, seotud füüsilise isikuga; seletuskirja järgi jõustumine tavakorras ilma üleminekuajata, aga ministeeriumi sõnul on õiguslik ja tehniline lahendus veel arendamisel ja testimisel, praktiline kasutus algab hiljem. Allikas: https://grc.plus/regulation/estonia-ai-agent-code-bill/

**Loogika-tuletus:** seadus ja kell lahkuvad siin kahte kohta: jõustumise kuupäev võib tulla enne kasutuse kuupäeva, nii et kaart vajab kahte aega, mitte üht. Sama muster nagu Anthropicu kolm kella failis 381: peatav või lubav tegu ühes kihis ei tähenda sama teises. Küsimused algtekstile jäävad: kas kood aegub vaikimisega, kas omanikku teavitatakse, kas logi elab kauem kui volitus, kas koputus on neutraalne või eelvalikuga.

**Fakt (TI-Hüppe enda tulemuslikkuse leht, mai 2026 seis):** õpilaste tasuta kontod loodud 98% eesmärgist 20 000, kontod aktiveerinud 63%, iganädalane rakenduse kasutus aktiveeritud kontodest 20% eesmärgi 60% vastu, veebruaris oli see 46%; õpilaste rahulolu 3,09 skaalal 1–5 eesmärgi 4,2 vastu; õpetajate meetodimuutus enesehinnangul 70%. Allikas: https://tihupe.ee/en/tulemuslikkuse-mootmine/

**Fakt (Eurydice, programmi kokkuvõte):** Tartu Ülikool koos Stanfordi ja OpenAI-ga uurib umbes 100 kooli ja üle 9 000 õpilase peal AI-toetatud õppimise mõju, esimesi tulemusi oodatakse 2026. aasta lõpus. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

**Loogika-tuletus:** kasutamise väli failist 60 (anti / kasutati / võrdlus jäi juhuslikuks) töötab ka siin: kontod anti peaaegu kõigile (98%), kasutati iga nädal viiendikku aktiveeritutest (20%) ja kasutus langes poole võrra kolme kuuga. See on TRICORDERi ja SHAKEDi muster hariduses: andmine ei ole kasutamine ja kasutamise langus ei ole veel õpitulemus. Mõjuuuringu tulemus tuleb lugeda koos selle nimetajaga, muidu mõõdab ta neid, kes jäid.

## 2. NIS2: jaotus teise teisese kinnitusega, nimetaja täpsemaks

**Tõenäoline (kaks sõltumatut teiseset kokkuvõtet samast ülevaatest, PDF ise ikka avamata):** „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (inglise: 2025. aasta ülevaade, NIS2 küberturbeintsidentidest teatamine), NIS koostöörühm, september 2026, 23 lehekülge, ENISA analüüs liikmesriikide kvartalite kokkuvõtetest; sündmusi 1 954 (2024: 1 508), neist intsidendid 913 ja olulised intsidendid 857. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Tõenäoline (sama kokkuvõte, nimetaja):** andmeid esitanud liikmesriike oli keskmiselt 20, esimeses kahes kvartalis 21 ja viimases kahes 19, aasta varem keskmiselt 24; umbes veerand riike ei esitanud antud kvartalis midagi. Parandus varasemale kujule „esitajaid 20/27": 20 on kvartali keskmine, mitte püsiv hulk, ja nimetaja kahanes samal ajal, kui lugeja kasvas ligi 30%.

**Tõenäoline (sama kokkuvõte, liigid ja põhjus):** 913 intsidendi teatamine on artikli 30 järgi vabatahtlik, 857 olulise intsidendi teatamine artikli 23 järgi kohustuslik — üle poole pildist on esitused, mida keegi ei olnud kohustatud tegema; osa sündmusi on andmetes märgitud kohustuslikuks ka siis, kui liik seda ei nõua, mis näitab, et artikli 23 tähendus ei ole ühine. Pahatahtlik tegevus 48% põhjustest, süsteemirike 22%; kestus keskmiselt 8,6 h vastu 48,3 h. Pahatahtliku tegevuse tehniline alam-põhjus on teadmata 52% juhtudest ja ainult oluliste intsidentide peal 71%, kuigi nende lõpparuanne on kohustuslik kuu jooksul.

**Loogika-tuletus:** vabatahtlik rida suuremana kui kohustuslik on sama haru nagu failis 379: koputus, mille jah maksab koputajale — siin maksab teatamine esitajale pildi ja võrdluse näol, mitte trahvi vältimise näol. Ja 71% teadmata alam-põhjust kohustusliku lõpparuande sees näitab, et kohustus täidab vormi, mitte põhjust: väli „põhjuse teadmine" on eraldi mõõt nagu vaidlustuse korrutis. ENISA algallika koguarv 1 954 ja pahatahtlikke 941 seisuga 14.07.2026 jääb Faktiks failist 370. Allikas: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf

## 3. ACE: arvud peavad, teiseste perioodiviga

**Tõenäoline (keskuse enda teade ja teisesed kokkuvõtted, PDF lühilingi taga):** Appeals Centre Europe (inglise: Euroopa apellatsioonikeskus) kolmas läbipaistvusaruanne oktoober 2025 – september 2026: vaidlusi 42 956, sobivaid 19 673, platvormiti Facebook 8 235, Instagram 7 582, TikTok 2 709, YouTube 777, Pinterest 17; Threads + Google Maps kokku 353, omavaheline jaotus ikka lugemata. Sisu vaadates tühistati 74% platvormi otsustest (YouTube 93%, TikTok 77%, Instagram 75%, Facebook 67%); Google'ilt küsitud üle 850 mitteavalikust sisust saadi kaks. Allikad: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/ ja https://theportugalbrief.pt/an-eu-appeals-body-ruled-against-social-networks-in-three-of-four-cases-it-could-review-though-its-forms-leave-out-portuguese/

**Fakt (teiseste võrdlus selles käigus):** osa teisesest kajastusest kirjutab umbes 43 000 vaidlust perioodi aprill–september 2026 kuue kuu peale, kuigi keskuse enda teade ütleb perioodiks oktoober 2025 – september 2026 kaksteist kuud. Allikas: https://timesofscotland.com/business/social-media-platforms-criticised-for-failing-to-remove-scam-content-report-finds/

**Loogika-tuletus:** perioodiviga on nimetaja vea sugulane, aga oma liik: lugeja õige, aeg vale, kiirus kahekordne. Kontrollkäikude seadus failist 348 kehtib edasi — pealkirja-arv jääb, tähendus parandatakse — ja siin parandatakse aeg, mitte arv. Kaardi väli: periood kuulub arvu juurde sama kohustuslikult nagu nimetaja.

## 4. Eesti Loto, ühendkorpus, Bloomberg: samad uksed, üks täpsustus

**Tõenäoline (registri tõmmis teisese kaudu, Lisa rida leidmata):** Eesti Loto 2025 müügitulu 94 626 897 eurot (+1,1%), puhaskasum 8 939 357 eurot (−10,2%), aruanne registris esitatud; nõukogu ülevaade kinnitab käibe ja lisab mängijate arvu languse 2,9% ja 11 000 mängijat vähem aasta lõpuks. Aegunud võitude Lisa rida otsinguga ikka leidmata; täisaruanne on äriregistri ukse taga. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf

**Fakt (EKI ametlik teatmik):** ühendkorpuste sarjas on viis versiooni 2013, 2017, 2019, 2021 ja 2023, uuendatakse iga kahe aasta tagant, seni uusim 2023 sisaldab 3,8 miljardit sõnet; 2025. aasta versiooni ametlik leht ei nimeta. Allikas: https://eki.ee/teatmik/mis-on-tekstikorpus/

**Loogika-tuletus:** kaheaastane rütm lubaks 2025. aasta versiooni, aga lubadus ei ole versioon: homonüüm ei ole sugulane ka siin, ÕS 2025 ei ole ühendkorpus 2025. Leidmatus on dokumenteeritud seis, mitte lõplik puudumine; uks on EKI enda leht ja see ütleb 2023.

**Tõenäoline (Bloomberg ise tasumüüri taga, mitu teiseset üksmeeles):** Bloombergi analüüs 16.12.2026: ChatGPT mälu salvestas tundlikku teavet 37% uuritud 581 kasutajast, andmed Rutgersi tasustatud osalejatelt neljast riigist, 12 245 mälukirjet veebruar 2024 – veebruar 2026, tervis 20,1%, religioon 16,4%; OpenAI 2024. aasta veebruari lubadus tundlikku ennetavalt mitte meelde jätta on asendunud abilehe lausega, et tundlik teave võib mällu ilmuda, ja firma ei öelnud, millal lähenemine muutus. Allikas: https://thecitingcompany.com/news/bloomberg-chatgpt-memory-saved-sensitive-data-37-percent-581-users

**Loogika-tuletus:** reegli muutuse koputus failist 381 jääb siin tõestamata kuupäevaga: muutus on nähtav kahest lausest kahe aasta vahega, aga muutuse päev ja teade puuduvad. See ongi välja „muutus ilma koputuseta ja kuupäevata" puhtaim näide atlases.

## 5. Kaardid ja portaal

`kaardid.json` v347: 2 uut kaarti algallikaga (kontrollkäik 127; TI-Hüppe kasutamise langus), NIS2 kaardi tekst täiendatud nimetaja täpsustusega, kokku 666 kaarti, algallikaga 556/666. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1217.json`, `portaal-prototuup_old_2026-12-25-1217.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Fakt (TI-Hüppe kasutus):** kontod 98% loodud, aktiveeritud 63%, iganädalane kasutus 20% eesmärgi 60% vastu ja langus veebruari 46%-lt. Miks oluline: andmine ei ole kasutamine; mõjuuuringu tulemus tuleb lugeda koos jääjate nimetajaga.
2. **Tõenäoline (NIS2 vabatahtlik rida):** 913 vabatahtlikku intsidenditeadet vastu 857 kohustuslikku ja esitajate keskmine langes 24-lt 20-le samal ajal, kui sündmused kasvasid ligi 30%. Miks oluline: pilt on ehitatud rohkem koputusest, mille jah maksab koputajale, kui kohustusest.
3. **Fakt (ACE perioodiviga):** osa teisesest kajastusest paneb 43 000 vaidlust kuue kuu peale kaheteistkümne asemel. Miks oluline: periood on arvu osa nagu nimetaja; vale aeg kahekordistab kiiruse ilma arvu muutmata.
4. **Tõenäoline (kohustus ei täida põhjust):** NIS2 oluliste intsidentide pahatahtliku põhjuse alam-põhjus on teadmata 71% juhtudest, kuigi lõpparuanne on kohustuslik. Miks oluline: vormi täitmine ja põhjuse teadmine on kaks eri mõõtu.

## 6. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, jõustumise ja kasutuse kaks kuupäeva, kas koputus on neutraalne või eelvalikuga).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; lugeda koos kasutamise nimetajaga 98/63/20).
3. Far-out 110 (vahendaja asend mujal: kes on koputaja, kelle kasu ei sõltu vastusest — notar, pank, platvorm, riik; ja reegli muutuse koputus seaduses, kus muutus peab jõudma inimeseni koos uue valikuga).
4. Kontrollkäik 128 (NIS2 ülevaate PDF ise, ACE PDF lühilingi kaudu ja Threads/Google Maps jaotus, Eesti Loto 2025 täisaruanne äriregistrist, ühendkorpus 2025 otse EKI-lt, Bloomberg ise).

## Allikad (kontrollitud 2026-12-25 browser.search abil)

- Agendikood 1092 SE teisene kokkuvõte: https://grc.plus/regulation/estonia-ai-agent-code-bill/
- TI-Hüppe tulemuslikkuse leht: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- NIS2 ülevaate teisesed kokkuvõtted: https://directive-nis2.eu/blog/first-nis2-incident-data ja ENISA algallikas: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf
- ACE keskuse teade ja teisesed: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/ ; https://theportugalbrief.pt/an-eu-appeals-body-ruled-against-social-networks-in-three-of-four-cases-it-could-review-though-its-forms-leave-out-portuguese/ ; perioodivea näide: https://timesofscotland.com/business/social-media-platforms-criticised-for-failing-to-remove-scam-content-report-finds/
- Eesti Loto registri tõmmis ja nõukogu ülevaade: https://arikratt.ee/et/ettevote/10281170 ; https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf
- EKI ühendkorpuse ametlik leht: https://eki.ee/teatmik/mis-on-tekstikorpus/
- Bloombergi teisene kokkuvõte: https://thecitingcompany.com/news/bloomberg-chatgpt-memory-saved-sensitive-data-37-percent-581-users

*Uuendatud: 2026-12-25 12:17 EET käik, Muse. Fail lisandus, `kaardid.json` v347 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 382 NIS2 nimetaja, ACE perioodi ja TI-Hüppe kasutuse osas.*
