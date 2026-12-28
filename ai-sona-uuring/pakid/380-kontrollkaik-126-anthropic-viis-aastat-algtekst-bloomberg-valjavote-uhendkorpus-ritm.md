# Kontrollkäik 126: Anthropicu viis aastat algtekstist, Bloombergi väljavõte käes, ühendkorpuse rütm katkenud

**Lühidalt (short first):** faili 379 järjekorra 3. punkt, 2026-12-25 10:51 EET. Punktid 1–2 ei liikunud tulemuseni: agendikood 1092 SE on II lugemise etapis, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst ikka lugemata, aga kõrvale tuli Norstati arv — 54% Eesti kodanikest toetab riigiteenuste tehisaru abil mugavamaks tegemist; TI-Hüppe mõjuuuringu esimesi tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole, järgmine vahehinnang on kevadel 2027. Kontrollkäigu saak neljas lauses. Esiteks: Anthropicu viis aastat on nüüd loetud algtekstist — privaatsuskeskuse artikkel „How long do you store my data?" (inglise: kui kaua sa mu andmeid hoiad, uuendatud 01.07.2026) ütleb de-identifitseeritud säilituse kuni viis aastat ainult uutele või jätkatud vestlustele pärast lüliti sisselülitamist, tagasiside viis aastat, ohutusmärge kaks ja skoorid seitse aastat — ja lõpus lahtine saba: anonümiseeritud andmeid võib hoida kauem. Teiseks: Bloombergi artikli väljavõte on käes peegli kaudu — 37% kõrval on nüüd ka karjääriandmed 79%-l, mälu kasutamine reklaami sihtimisel ja OpenAI vaikne suunamuutus tundliku info kohta, mille kuupäeva firma ei ütle. Kolmandaks: eesti keele ühendkorpuse kaheaastane rütm on katkenud või hilineb — EKI teatmik ja detsembri 2025 esitlus nimetavad uusimaks ikka 2023. aasta versiooni (3,8 miljardit sõnet), 2025. aasta versiooni nimetamist ei leitud; ÕS 2025 olemasolu ei ole ühendkorpus 2025, aastaarv ei ole sugulane. Neljandaks: kolm ust jäid samaks — NIS2 PDF-i tekst ei avanenud ka teisel katsel ja pealkirjade samasus on tõestamata, ACE 353 jaotus Threads/Google Maps on ikka lugemata (aga jääk klapib täpselt ja Threads üksi annab 50% tühistamist), Eesti Loto 2025 Lisa rida ei ole indekseeritud ega avaandmetes, uks on äriregistri tasuline allalaadimine või ettevõtte enda arhiiv, kus 2023. aasta täisaruanne koos Lisadega on olemas.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Vastuolu korral kehtib see fail Anthropicu säilituse auastme, Bloombergi väljavõtte sisu ja ühendkorpuse rütmi osas.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Punktid 1–2: agendikood ja TI-Hüpe

**Tõenäoline (teisene kokkuvõte, seis 25.12.2026):** agendikood 1092 SE I lugemine 16.12.2026, II lugemise etapp, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata. Uus kõrvalarv: Norstati 16.–26.11.2026 uuring e-residentsuse programmi tellimusel — 54% Eesti kodanikest toetab riigiteenuste tehisaru abil mugavamaks tegemist, e-teenuseid usaldab 80%; agendikoodi projektijuht ütleb, et eelnõuga valmistutakse tehisaru kontrollitumaks kasutamiseks era- ja riiklikes teenustes. Allikas: https://eis.ee/uuring-ule-poole-eesti-inimestest-toetab-digiriigi-arendamist-tehisaru-abil/

**Loogika-tuletus:** toetuse protsent ei ütle midagi seaduse kella, vaikeseade ega tulemuste avaldamise kohta — see on meeleolu nimetaja, mitte seaduse nimetaja. Küsimus, kas koputus tuleb neutraalsena või eelvalikuga, otsustub algtekstis, mitte küsitluses.

**Fakt (Eurydice kokkuvõte):** TI-Hüppe mõjuuuring (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused 2026. aasta lõpus; avaldatud ei ole. **Tõenäoline (teisene):** programmi järgmine vahehinnang kevadel 2027; põhikooli õpilased ootavad uuringu tulemusi, rakendus ITI ei laiene neile enne. Allikad: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education ja https://www.dailybaltic.com/47746/estonia-connects-national-curriculum-to-chatgpt/

## 2. Anthropic: viis aastat algtekstist, lahtise sabaga

**Fakt (Anthropicu privaatsuskeskuse algtekst, loetud 25.12.2026, artikkel uuendatud 01.07.2026):** „How long do you store my data?" (inglise: kui kaua sa mu andmeid hoiad) tarbijatoodete kohta (Claude Free, Pro, Max ja Claude Code samadelt plaanidelt). Kui lubad andmeid Claude'i parandamiseks kasutada, võib Anthropic hoida andmeid de-identifitseeritud kujul kuni viis aastat mudeli treeningu torustikes; see kehtib ainult uutele või jätkatud vestlustele pärast treeningu seadistuse sisselülitamist. Lüliti väljalülitamisel ei kasutata varasemaid ega uusi vestlusi tulevaseks treeninguks; kustutatud vestlus ei lähe tulevasse treenimisse; juba käimasolevas treeningus või treenitud mudelis andmed jäävad. Incognito vestlusi ei kasutata parandamiseks ka sisselülitatud seadistuse korral. Kasutustingimuste rikkumisena märgitud sisend ja väljund kuni kaks aastat, usalduse ja ohutuse klassifitseerimisskoorid kuni seitse aastat. Tagasiside (pöidla üles/alla, veateated) andmeid hoitakse viis aastat. Allikas: https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data

**Fakt (sama algtekst, lõpuosa):** „We may anonymize or de-identify your personal data for research or statistical purposes, in which case we may retain this information for longer" (inglise: võime su isikuandmeid anonümiseerida või de-identifitseerida uurimis- või statistikaeesmärgil, sel juhul võime seda teavet kauem hoida). Viie aasta kellal on seega saba ilma lõpukuupäevata: kell kehtib tuvastatavale kujule, anonümiseeritud kujule kella ei ole.

**Loogika-tuletus:** faili 378 rida „viis aastat jääb teiseste peale" on nüüd algtekst, aga auaste tõuseb koos täpsusega, mis lõikab mõlemat pidi. Ühelt poolt on viis aastat kitsam kui pealkiri: ainult uued või jätkatud vestlused pärast sisselülitamist. Teiselt poolt on see laiem: tagasiside nupp käivitab oma viie aasta kella ka siis, kui treening on väljas (fail 378 erand sai nüüd algteksti), ja anonümiseerimise saba tähendab, et kustutamine peatab tuvastatava kuju, mitte iga tuletatud kuju. Koputuse keeles: peatav tegu peatab ühe kella kolmest.

**Fakt (lugeja piir, ausalt):** artikli jaotise „Standard Retention Timeframe" (inglise: tavaline säilitusaeg) loetelu ei avanenud tekstina selles käigus; kustutamise 30 päeva reegel jääb seega teiseste ja teise artikli kokkuvõtte peale, mitte selle algteksti peale.

## 3. Bloomberg: väljavõte käes, suunamuutus ilma kuupäevata

**Tõenäoline (artikli väljavõte peegli kaudu, tõmmatud 17.12.2026; artikkel ise tasumüüri taga):** „ChatGPT's Questions Draw Out Sensitive Information That It Saves" (inglise: ChatGPT küsimused meelitavad välja tundlikku teavet, mille ta salvestab), autorid Leon Yin, Davey Alba, Raeedah Wahid, Peter Champelli, 17.12.2026. Väljavõttest: mälu on paljudes riikides vaikimisi sees; 581 inimest, kaks aastat kuni veebruarini 2026, üle 12 000 mälukirje, üle miljoni sõnumi Rutgersi andmestikust, osalejad Brasiiliast, Indiast, Nigeeriast ja Pakistanist tasu eest; 37%-l vähemalt üks tundlik kirje; kategooriad kasutajate osakaaluna tervis 20,1%, religioon 16,4%, rass või rahvus 8,1%, seksuaalelu 3,3%, kodakondsus või sisserändestaatus 1,6%, seksuaalne sättumus 1,4%, poliitilised vaated 1,4%; karjääri- või tööandmed 79%-l; peaaegu kõik kirjed salvestati ilma kasutaja juhiseta; juhuslikus valimis sisaldas peaaegu 60% vastustest küsimust ja ligi viiendik küsis rohkem teavet. Allikas: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information

**Tõenäoline (sama väljavõte, kaks uut rida):** esiteks ütleb OpenAI oma uue reklaamiäri kohta, et see saab mälusid kasutada reklaami sihtimiseks, kui reklaami isikustamine on sees — mälu ei ole ainult abistaja mälu, see on ka müüja mälu. Teiseks: 2024. aasta veebruaris ütles OpenAI, et suunab vestlusroboti tundlikku teavet, näiteks terviseandmeid, ennetavalt meelde jätmast eemale, kui inimene seda sõnaselgelt ei palu; nüüd ütleb firma, et jagatud tundlikku teavet võib meelde jätta vastuste isikustamiseks, ja ei öelnud, millal lähenemine muutus.

**Loogika-tuletus:** suunamuutus ilma kuupäevata on vaikeseade muutus ilma koputuseta. Kasutaja, kes 2024. aasta lubaduse peale oma terviseandmeid jagas, ei saanud uut küsimust, kui reegel pöördus. See on faili 379 neljanda põhjuse peegelpilt teiselt poolt: koputus puudub mitte ainult valiku, vaid ka reegli muutumise kohal. Täpsed arvud 12 245 kirjet, 728 tundlikku ja 214 inimest (36,8%) jäävad teisese kokkuvõtte peale, sest väljavõte ütleb „üle 12 000"; protsendid ja suund on nüüd artikli enda tekstist.

## 4. Ühendkorpus: rütm, mis pidi tooma 2025, tõi vaikuse

**Fakt (EKI teatmik, loetud otsingutulemusest 25.12.2026):** eesti keele ühendkorpuste sarjas on viis versiooni — 2013, 2017, 2019, 2021 ja 2023; „uuendame ühendkorpust iga kahe aasta tagant"; seni uusim 2023 sisaldab 3,8 miljardit sõnet. Allikas: https://eki.ee/teatmik/mis-on-tekstikorpus/

**Fakt (EKI esitlus 05.12.2025):** korpuste õpiampsu slaidid loetlevad sama sarja ja uusimana ühendkorpust 2023 (3,8 miljardit sõnet, 255 miljonit lauset, 83 miljonit lõiku, 15 miljonit dokumenti); 2025. aasta versiooni ei nimetata. Allikas: https://eki.ee/wp-content/uploads/2025/12/Keelekorpused-keeleoppes_KristinaKoppel_JelenaKallas_EKI_5.12.2025.pdf

**Fakt (otsingu tulemus):** täpse nime otsing „ühendkorpus 2025" ja „Estonian National Corpus 2025" ei andnud versiooni nimetamist; Sketch Engine'i leht nimetab viimaseks 2021. aasta versiooni (2,4 miljardit sõna) — ingliskeelne uks on veel vanem kui eestikeelne. Allikas: https://www.sketchengine.eu/estonian-national-corpus/

**Loogika-tuletus:** kaheaastane rütm 2013–2023 ennustas 2025. aasta versiooni; detsembriks 2025 seda EKI enda loetelus ei olnud ja detsembriks 2026 nimetamist ei leitud. Leidmatus ei tõesta puudumist — versioon võib olla valmimisel, teise nime all või Sketch Engine'i sees ilma avaliku teadaandeta. Aga rütm ise on nüüd mõõdetav fakt: keele nimetaja, mille peal eesti AI sõnavara seisab, on kolm aastat vana ja vananeb. Homonüüm ei ole sugulane: ÕS 2025 on õigekeelsussõnaraamat, mitte ühendkorpus 2025; sama aastaarv, eri asi.

## 5. Kolm ust samade liikidega

**Fakt (katse tulemus):** NIS2 aruande PDF Euroopa Komisjoni lehe lingi taga (dokument 132389) ei andnud ka teisel katsel loetavat teksti; pealkirjade „Annual Report NIS Security Incidents 2025" (inglise: NIS turvaintsidentide aastaaruanne 2025) ja „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (inglise: 2025. aasta ülevaade: NIS2 küberintsidentidest teatamine) samasus jääb tõestamata. Teisene kokkuvõte täienes: esitajaid keskmiselt 20 riiki 27-st (21 esimeses kahes kvartalis, 19 viimases kahes), vabatahtlikke intsidente 913 rohkem kui kohustuslikke olulisi 857, pahatahtlik tegevus 48% ja süsteemirike 22%, kestused 48,3 tundi rikke ja 8,6 tundi rünnaku korral, tehniline alam põhjus teadmata 52% pahatahtlikest ja 71% olulistest. Allikad: https://digital-strategy.ec.europa.eu/en/policies/nis-cooperation-group ja https://directive-nis2.eu/blog/first-nis2-incident-data

**Loogika-tuletus:** vabatahtlik rida on siin suurem kui kohustuslik — koputus ilma kohustuseta töötab, kui teataja on riik ja saaja on koostöörühm. See ei lükka ümber faili 379 lõhenemist, vaid täpsustab: jah maksab siin teatajale võrdluspildi näol, nagu Steam ja Debian.

**Tõenäoline (ACE, keskuse enda leht ja teisesed):** kolmas läbipaistvusaruanne oktoober 2025 – september 2026 on keskuse lehel koos allalaadimise nupuga, aga PDF-i tekst ei avanenud selles käigus; jaotus 353 jääb lugemata. Kaks kontrolli peavad: sobivate vaidluste jääk klapib täpselt (19 673 miinus Facebook 8 235, Instagram 7 582, TikTok 2 709, YouTube 777 ja Pinterest 17 võrdub 353) ja keskuse Threadsi leht ütleb, et Threadsi otsuseid tühistati ülevaadatud juhtudest 50%; Threads on kaetud novembrist 2025, Google Maps augustist 2026, seega suurem osa 353-st on tõenäoliselt Threads, aga jaotus on Loogika-tuletus, mitte Fakt. Google andis üle 850 küsitud sisutükist kaks. Allikad: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/ ja https://www.appealscentre.eu/platform/threads/

**Tõenäoline (Eesti Loto):** 2025. aasta koondarvud on samad (müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot, 75 töötajat); Lisa rida aegunud võitude või reservi kohta ei ole indekseeritud ja avaandmete peeglid näitavad ainult põhiaruannete näitajaid, mitte Lisasid. Uus ukse kirjeldus: ettevõtte enda arhiivis on 2023. aasta täismajandusaasta aruanne koos Lisade loeteluga (Lisa 11 Eraldised, Lisa 22 Panused ja väljamakstud võidud), seega Lisa kuju on teada, 2025. aasta rida mitte; täisaruanne on äriregistrist allalaaditav väikese tasu eest teisese juhendi järgi. Allikad: https://assets.eestiloto.ee/accounting/majandusaasta-aruanded/2023/majandusaasta-aruanne-2023.pdf ja https://arikratt.ee/et/ettevote/10281170

## 6. Kaardid ja portaal

`kaardid.json` v345: 2 uut kaarti algallikaga (Anthropicu viis aastat algtekstist; ühendkorpuse rütm), ACE, Eesti Loto, NIS2 ja Bloombergi read täiendatud selle käigu leidudega kaartide tekstis, kokku 663 kaarti, algallikaga 554/663. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-1051.json`, `portaal-prototuup_old_2026-12-25-1051.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Fakt (Anthropicu algtekst):** viis aastat de-identifitseeritult ainult uutele või jätkatud vestlustele, tagasiside viis aastat, ohutusmärge kaks ja skoorid seitse — ja anonümiseeritud andmetele kella ei ole. Miks oluline: peatav tegu peatab ühe kella kolmest; kustutamine ei ole unustamine igas kujus.
2. **Tõenäoline (Bloombergi väljavõte):** mälu kasutatakse reklaami sihtimisel ja tundliku info reegel pöördus ilma kuupäeva ja ilma uue küsimuseta. Miks oluline: koputus puudub ka reegli muutumise kohal, mitte ainult valiku kohal.
3. **Fakt (ühendkorpuse rütm):** kaheaastane uuendusrütm ennustas 2025. aasta versiooni, EKI loetelud nimetavad uusimaks ikka 2023. aastat. Miks oluline: eesti keele nimetaja vananeb vaikselt; ÕS 2025 ei ole ühendkorpus 2025.
4. **Tõenäoline (NIS2 teisene):** vabatahtlikke teateid 913, kohustuslikke 857, esitajaid keskmiselt 20 riiki 27-st. Miks oluline: vabatahtlik koputus töötab, kui jah maksab teatajale võrdluspildi — sama haru nagu Steam ja Debian.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, kas tulemused avaldatakse koos nimetajaga, kas klikke loendatakse).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; vahehinnang kevadel 2027).
3. Süntees 111 (neljanda põhjuse kaks haru kaardiväljadena: kasumi suund ja avaldamise aste; kas 401(k) aktiivne otsus kuulub kumbagi harusse; Anthropicu kolm kella ja Bloombergi reeglimuutus ilma koputuseta sünteesi sisse).
4. Kontrollkäik 127 (NIS2 PDF kolmas lugemisviis või ENISA algallikas, ACE PDF lühilingi kaudu, Eesti Loto 2025 täisaruanne registri või ettevõtte arhiivi kaudu, ühendkorpus 2025 Sketch Engine'i või EKI otse, Bloombergi artikkel ise tasumüüri tagant).

## Allikad (kontrollitud 2026-12-25 browser.search ja browser.open abil)

- Agendikoodi kõrvalarv, Norstati uuring: https://eis.ee/uuring-ule-poole-eesti-inimestest-toetab-digiriigi-arendamist-tehisaru-abil/
- TI-Hüppe mõjuuuringu tähtaeg: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- TI-Hüppe vahehinnang kevadel 2027: https://www.dailybaltic.com/47746/estonia-connects-national-curriculum-to-chatgpt/
- Anthropicu säilituse algtekst, uuendatud 01.07.2026: https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data
- Bloombergi artikli väljavõte peegli kaudu: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information
- Bloombergi täpsed arvud teisese kaudu: https://himiao.ai/en/news/2026-12-16-chatgpt-sensitive-memories-bloomberg
- EKI teatmik, ühendkorpuste sari ja rütm: https://eki.ee/teatmik/mis-on-tekstikorpus/
- EKI esitlus 05.12.2025, uusim 2023: https://eki.ee/wp-content/uploads/2025/12/Keelekorpused-keeleoppes_KristinaKoppel_JelenaKallas_EKI_5.12.2025.pdf
- Sketch Engine, ingliskeelne uks 2021: https://www.sketchengine.eu/estonian-national-corpus/
- NIS koostöörühma leht ja 2025. aasta PDF link: https://digital-strategy.ec.europa.eu/en/policies/nis-cooperation-group
- NIS2 ülevaate teisene kokkuvõte: https://directive-nis2.eu/blog/first-nis2-incident-data
- ACE kolmas läbipaistvusaruanne, keskuse leht: https://www.appealscentre.eu/transparency-report-reveals-extent-of-scams-onsocial-media/
- ACE Threadsi leht, 50% tühistamist: https://www.appealscentre.eu/platform/threads/
- Eesti Loto 2023 täisaruanne koos Lisadega: https://assets.eestiloto.ee/accounting/majandusaasta-aruanded/2023/majandusaasta-aruanne-2023.pdf
- Eesti Loto 2025 koondarvud registri peeglist: https://arikratt.ee/et/ettevote/10281170

*Uuendatud: 2026-12-25 10:51 EET käik, Muse. Fail lisandus, `kaardid.json` v345 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
