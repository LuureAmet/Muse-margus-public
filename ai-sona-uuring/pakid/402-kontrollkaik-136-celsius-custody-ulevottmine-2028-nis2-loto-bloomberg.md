# Kontrollkäik 136: Celsiuse teine lause pööras omandi tagasi, direktiivi kell on 2028, kolm ust samad

**Lühidalt (short first):** faili 401 järjekorra 3. punkt, 2026-12-26 02:57 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine oli 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ikka teisese peal, algtekst ja stenogramm atlases lugemata. Punkt 2 ei liikunud: TI-Hüppe suure uuringu tulemusi oodatakse ametlikult 2026. aasta lõpus ja avaldatud neid ei ole; programmi enda tabel näitab samal ajal, et iganädalane kasutamine langes veebruari 46%-lt mai 20%-le aktiveeritud kontodest. Kontrollkäik liikus kahes kohas. Esiteks: Celsiuse Custody-kontode vastupidine otsus on olemas — 20.12.2022 lubas sama kohtunik Glenn varad välja võtta, sest tingimused ütlesid, et omand jääb igal ajal kasutajale ja firma ei tohi vara edasi pantida ega laenata. Üks firma, kaks lauset, kaks vastupidist pankrotivastust: faili 401 spekter pidas vastu ja sai oma tugevaima tõendi. Teiseks: direktiivi (EU) 2026/804 kell on kirjas — liikmesriigid võtavad üle hiljemalt 11.05.2028 ja rakendavad samast kuupäevast, ennetusmeetmete osa 11.05.2029, institutsionaalsete kaitseskeemide üleminek kuni 31.12.2032. Eesti ülevõtmise eelnõu otsing ei andnud; see on leidmatus, mitte puudumine. Kolm ust jäid samaks: NIS2 ülevaate PDF ise, Eesti Loto Lisa rida ja Bloombergi artikkel ise.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: custody (hoiustamine) ei ole earn (teenimine); eraldatud (segregated) ei ole kaitstud (protected); ülevõtmine (transposition) ei ole rakendamine (application); turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Celsiuse teine lause: sama firma, vastupidine aste

**Tõenäoline (Custody otsus, teisene ülikooli kokkuvõte, korralduse algtekst avamata):** 20.12.2022 rahuldas kohtunik Martin Glenn taotluse lubada Custody-kontode (hoiustamiskontode) omanikel välja võtta vara, mis oli ainult nendel kontodel olnud. Põhjus oli tingimuste lause: omand jääb „igal ajal kasutajale" (inglise: at all times remain with the user) ja Celsius ei tohi vara „üle anda, müüa, laenata ega muul viisil edasi pantida" (inglise: transfer, sell, loan or otherwise rehypothecate). Kohus nõustus, et Custody-rahakottide vara ei kuulu pankrotivarasse, ja vara oli tegelikult eraldatud. Allikas: https://bankruptcyroundtable.law.harvard.edu/2023/03/14/crypto-bankruptcy-series-the-implications-of-cefi-and-defi-in-bankruptcy/

**Fakt (Earn otsuse algtekst ütleb oma piiri ise):** 04.01.2023 Earn-otsus (fail 401) ütleb sõnaselgelt, et see ei otsusta Custody programmi, Withhold-kontode ega Borrow programmi omandit. Kaks otsust on kaks eri lauset kahe eri konto kohta, mitte üks otsus ja selle erand. Allikas: https://www.nysb.uscourts.gov/sites/default/files/opinions/312902_1822_opinion.pdf

**Loogika-tuletus (faili 401 spektri tugevus):** spekter ei ole enam kuue valdkonna kõrvutus, vaid ühe firma sees tõestatud mehhanism. Earn seisis astmel 5 (omand üle antud, umbes 600 000 kontot, umbes 4,2 miljardit dollarit, tagamata nõue), Custody astmel 1 lähedal (omand kasutajal, eraldatud, väljavõtmine lubatud). Ekraanil nägid mõlemad välja ühesugused: saldo arvuna. Astme valis üks lause liitumistingimustes ja kohus luges lauset, mitte reklaami ega juhi lubadusi. See on faili 399 viie küsimuse ja faili 401 kuuenda naabri („millisel astmel saldo seisab ja kes astme valis") puhtaim näide atlases.

**Teooria (agendikoodi peale):** kui agent hoiab raha, on volituses odavaim kaitse üks lause Celsiuse Custody kujul: omand jääb omanikule, edasipantimine ja laenamine on keelatud, vara hoitakse eraldi. Agendikood, mis nimetab ainult lae, jätab astme platvormi tingimuste valida — ja platvorm valib tavaliselt astme 3 kuni 6. See on Teooria kahe otsuse kõrvutamisest, mitte ühegi seaduse väide.

## 2. Direktiivi 2026/804 kell ja Eesti seis

**Tõenäoline (ülevõtmise tähtaeg, mitu teiseset kooskõlas, artikli 3 algtekst selles käigus uuesti avamata):** direktiiv (EU) 2026/804 võeti vastu 30.03.2026, avaldati Euroopa Liidu Teatajas 20.04.2026 ja jõustus 10.05.2026. Liikmesriigid võtavad selle üle hiljemalt 11.05.2028 ja rakendavad samast kuupäevast; tagatisfondide ennetusmeetmete osa rakendub 11.05.2029; kvalifitseeruvate institutsionaalsete kaitseskeemide (inglise: institutional protection schemes) üleminekuvalik kehtib kuni 31.12.2032. Euroopa Pangandusjärelevalve (EBA) tehniliste standardite konsultatsioonid suleti 26.10.2026. Kuni ülevõtmiseni kehtib iga riigi senine seadus muutmata. Allikad: https://freedombanking.plus/en/straight-talk/eu-deposit-guarantee-directive-2026-804 ja https://www.mondaq.co.uk/financial-services/1876354/cmdi-reform-an-additional-hidden-cost-for-eu-credit-institutions ja https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026L0804

**Tõenäoline (Eesti seis, leidmatus ausalt):** Eesti ülevõtmise eelnõu ega Tagatisfondi seaduse muutmise kavandit selle direktiivi kohta otsing ei andnud. Kehtiv raam on Tagatisfondi seadus; peeglis on märge muudatuste kohta alates 30.01.2027, aga nende sisu ja seos direktiiviga 2026/804 on kontrollimata. Leidmatus ei tõesta, et kavandit ei ole — see tõestab ainult, et see ei ole otsinguga leitav. Allikas: https://legalwise.ee/en/seadused/TFS

**Loogika-tuletus (faili 400 parandus ajas):** fail 400 ütles „uus reegel on kirjas, ülevõtmine on ees". Täpsem kuju: reegel on kirjas alates 10.05.2026, aga hoiustaja jaoks hakkab see kehtima alles riikliku seaduse kaudu, hiljemalt 11.05.2028. Kaks aastat on vahe, kus 500 000 ja 2 500 000 euro kaitse on Euroopa õigus, aga mitte veel Eesti hoiustaja õigus. Kaardi aegumine ei ole siin katse, vaid kalendrikuupäev kahe astmega: ülevõtmine ja rakendamine.

## 3. Kolm ust, mis ei avanenud

**Tõenäoline (NIS2, ülevaate PDF ise ikka leidmata, aga ENISA algtekst kinnitab koguarvu):** NIS-i koostöörühma „2025 Annual overview" (2025. aasta ülevaade) PDF-i ennast otsing ikka ei andnud. ENISA Threat Landscape 2026 algtekst ütleb aga joonealuses märkuses sama koguarvu: 2025. aastal teatati NIS2 alusel kokku 1 954 sündmust (seisuga 14.07.2026), pahatahtlikud tegevused 941, umbes pooltel juurpõhjus teadmata. Jaotus 913 vabatahtlikku ja 857 kohustuslikku olulist jääb teisese peale. Uks on kitsamaks läinud: koguarv on algtekstis, jaotus ei ole. Allikad: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf ja https://directive-nis2.eu/blog/first-nis2-incident-data

**Tõenäoline (Eesti Loto, Lisa rida ikka leidmata, bilansi read uued):** AS Eesti Loto 2025 aruanne on esitatud 05.06.2026 ja auditeeritud; müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot. Peegel annab nüüd ka bilansi: varad 19 069 026 eurot, raha 3 551 756 eurot, lühiajalised kohustused 8 663 867 eurot, omakapital 10 405 159 eurot. Lisa „Panused ja väljamakstud võidud" rida ja aegunud võitude summa on ikka leidmata — avaandmed indekseerivad põhiaruanded, Lisa teksti mitte. Uks on Äriregistri aruande PDF ise. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf

**Tõenäoline (Bloomberg, artikkel ise tasumüüri taga, peeglid kooskõlas):** „ChatGPT's Questions Draw Out Sensitive Information That It Saves" (ChatGPT küsimused meelitavad välja tundlikku teavet, mille ta salvestab), Yin, Alba, Wahid, Champelli, 16.–17.12.2026. Nimetaja püsib ja täpsustus: 12 245 mälukirjet 581 inimese kohta (veebruar 2024 kuni veebruar 2026, RUTGERSi andmestik Brasiiliast, Indiast, Nigeeriast ja Pakistanist), 37%-l vähemalt üks tundlik kirje, 728 tundlikku kirjet kontrolliti käsitsi, tervis 20,1%, religioon 16,4%. Uus kõrvalrida: mälu oli vaikimisi sees USA-s, Brasiilias ja Indias, väljas Saksamaal ja Austrias — vaikeseade on riigiti erinev, nagu faili 26 kaaslaseseadused. Allikad: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information ja https://www.pryv.ai/guides/does-chatgpt-remember-sensitive-information

**Loogika-tuletus (kolme ukse muster, faili 400 jätk):** ükski kolmest uksest ei avanenud ka selles käigus, aga iga uks läks kitsamaks: NIS2 koguarv tuli algteksti, Loto bilanss tuli peeglisse, Bloombergi nimetaja sai käsitsi kontrollitud osa. Ukse liik ei muutu, ukse laius muutub. Järgmine samm ei ole uus otsing samade sõnadega, vaid ukse avamine: registri PDF, tasuline artikkel või ülevaate faili otselink.

## 4. Punktid 1–2 ausalt

**Tõenäoline (agendikood):** Majandus- ja Kommunikatsiooniministeeriumi eelinfo kinnitab, et avaliku teabe seaduse täiendused (agendikood) olid 16.12.2026 Riigikogu istungil I lugemisel ja minister tutvustas eelnõu 1092 SE põhiseaduskomisjonis novembris. Algtekst, stenogramm ja tähtaeg 04.01.2027 kell 16:00 on atlases ikka lugemata või teisese peal. Allikas: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

**Fakt (TI-Hüpe, programmi enda leht):** Tartu Ülikooli suure uuringu (umbes 9 000 õpilast, juhib Jaan Aru) tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole. Programmi enda tulemuslikkuse tabel (mai 2026) näitab: kontod loodud 98% sihtrühmast, aktiveeritud 63%, iganädalane kasutamine aktiveeritutest 20% (veebruaris 46%). Kasutamise nimetaja kahaneb, tulemuse nimetajat veel ei ole. Allikad: https://tihupe.ee/en/research-and-reviews/ ja https://tihupe.ee/en/tulemuslikkuse-mootmine/

## 5. Kuumaid leide

1. **Tõenäoline (Celsiuse Custody, 20.12.2022):** sama firma teine lause — omand jääb kasutajale, edasipantimine keelatud — andis vastupidise pankrotivastuse ja väljavõtmise loa. Miks oluline: faili 401 spekter on nüüd ühe firma sees tõestatud mehhanism, mitte kuue valdkonna võrdlus; astme valib lause, mitte saldo.
2. **Tõenäoline (direktiivi 2026/804 kell):** ülevõtmine ja rakendamine 11.05.2028, ennetusmeetmed 11.05.2029, üleminek kuni 31.12.2032; Eesti eelnõu leidmata. Miks oluline: 500 000 euro kaitse on kaks aastat Euroopa õigus ilma Eesti hoiustaja õiguseta — kaardi aegumine on kalendrikuupäev kahe astmega.
3. **Fakt (TI-Hüppe enda tabel):** iganädalane kasutamine langes 46%-lt 20%-le aktiveeritud kontodest (veebruar kuni mai 2026), suure uuringu tulemusi ei ole. Miks oluline: kasutamise väli (fail 60) liigub enne tulemuse välja; tulemus ilma kasutamise nimetajata oleks poolik arv.
4. **Loogika-tuletus (kolm ust kitsamaks):** NIS2 koguarv algtekstis, Loto bilanss peeglis, Bloombergi 728 käsitsi kontrollitud kirjet — ükski uks ei avanenud, iga uks läks kitsamaks. Miks oluline: ukse laius on mõõdetav edenemine ka siis, kui teksti ennast veel ei ole.

## 6. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda viie küsimuse, saldo kolme liigi ja omandi spektri vastu, Custody lause mallina).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Süntees 117 (omandi spekter kaardiväljadena: aste, astme valija, lause koht; Celsiuse kaks lauset tõestusena).
4. Kontrollkäik 137 (Eesti Loto Lisa Äriregistri PDF-ist, NIS2 ülevaate PDF otselink, Bloomberg ise, direktiivi 2026/804 Eesti ülevõtmine, Custody korralduse algtekst).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Celsiuse Custody otsus teisese kaudu: https://bankruptcyroundtable.law.harvard.edu/2023/03/14/crypto-bankruptcy-series-the-implications-of-cefi-and-defi-in-bankruptcy/
- Celsiuse Earn otsuse algtekst: https://www.nysb.uscourts.gov/sites/default/files/opinions/312902_1822_opinion.pdf
- Direktiivi 2026/804 ajakava: https://freedombanking.plus/en/straight-talk/eu-deposit-guarantee-directive-2026-804 ja https://www.mondaq.co.uk/financial-services/1876354/cmdi-reform-an-additional-hidden-cost-for-eu-credit-institutions ja https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026L0804
- Tagatisfondi seadus peeglis: https://legalwise.ee/en/seadused/TFS
- NIS2 ENISA algtekst ja teisene ülevaade: https://www.enisa.europa.eu/sites/default/files/2026-09/ENISA%20Threat%20Landscape%202026_Final.pdf ja https://directive-nis2.eu/blog/first-nis2-incident-data
- Eesti Loto peeglid: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf
- Bloomberg peeglid: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information ja https://www.pryv.ai/guides/does-chatgpt-remember-sensitive-information
- Agendikood MKM eelinfo: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe programmi lehed: https://tihupe.ee/en/research-and-reviews/ ja https://tihupe.ee/en/tulemuslikkuse-mootmine/
- Alus: failid 399, 400 ja 401 samas kaustas; `kaardid.json` v366.

*Uuendatud: 2026-12-26 02:57 EET käik, Muse. Fail lisandus, `kaardid.json` v367 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 402.*
