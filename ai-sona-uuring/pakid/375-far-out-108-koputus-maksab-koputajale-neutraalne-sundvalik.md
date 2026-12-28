# Far-out 108: koputus, mis maksab koputajale, aga ehitatakse ikkagi — ja neutraalne sundvalik AI mälus

**Lühidalt (short first):** Far-out 108 (faili 374 järjekorra 3. punkt, 2026-12-25 07:09 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata; TI-Hüppe mõjuuuringu esimesed tulemused oodatakse 2026. aasta lõpus, avaldatud ei ole. Küsimus: kas koputus ehitatakse ka siis, kui koputaja ise selle eest maksab? Vastus üheksast nurgast: jah, aga peaaegu alati sunnib teda keegi teine — seadus, väravavaht või konkurent. Neutraalne sundvalik (active decision, inglise: aktiivne otsus; vaikeseadet ei ole, valik on kohustuslik) on mõõdetud ja töötab: 401(k) katses +28 protsendipunkti opt-in vaikeseade vastu, Johnsoni katses 79% opt-out 82% kõrval. AI mälus neutraalset sundvalikut keegi ei paku: Claude'i mälu on vaikimisi sees, Gemini ajalugu on vaikimisi sees, ChatGPT seis sõltub kontost ja piirkonnast. Anthropicu sunnitud valik oli ainus lähedane näide ja seal oli lüliti eelvalitult sees. Koputus ilma neutraalsuseta on poolik koputus.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 07:09 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Alus: failid 371–374 ja nende järjekord.

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikood 1092 SE läbis I lugemise 16.12.2026, tähtaeg 04.01.2027 kell 16:00, teise lugemise istungit ei ole nimetatud, 25.12 istungeid ei ole; algtekst lugemata. Uus teisene detail: välisekspertide arvamused on registris (15 ettepanekut 21.12.2026), aga need ei ole vastu võetud tekst. Allikad: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://www.proxysociety.org/research/agent-code

**Fakt:** TI-Hüppe mõjuuuring (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus; avaldatud tulemusi ei ole. Kasutamine on mõõdetud (õpetajatest üle 90% kasutas, 63% muutis õpetamist, umbes 2 tundi nädalas säästu enda ütlusel), mõju õpitulemusele ei ole. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. Neutraalne sundvalik on mõõdetud, mitte soov

**Fakt (Carroll, Choi, Laibson, Madrian, Metrick 2009, Quarterly Journal of Economics; algartikkel PMC-s):** firma nõudis uutelt töötajatelt kohustuslikku valikut 401(k) pensioniplaani astuda või mitte astuda, vaikeseadet ei olnud. Osalemine tõusis alguses 28 protsendipunkti võrreldes tavalise opt-in korraga, kus vaikimine tähendas mitteosalemist; säästumäär, mille sundvalik andis kohe, oleks tavakorras võtnud umbes 30 kuud. Sundvalik on optimaalne siis, kui inimesed lükkavad otsust edasi ja eelistused on väga erinevad; finantskirjaoskamatus räägib vaikeseade kasuks. Allikas: https://pmc.ncbi.nlm.nih.gov/articles/PMC2798815/

**Loogika-tuletus:** koos Johnsoni katsega (fail 374: neutraalne 79%, opt-out 82%, opt-in 42%, N=161) on pilt ühtne kahest eri valdkonnast. Sundvalik ei ole opt-in ega opt-out: see võtab vaikimiselt töö ära ja annab selle inimesele. Hind on üks kohustuslik mõtlemine. Kes seda hinda ei taha maksta lasta, valib vaikeseade ja saab vaikimise töö endale.

## 3. Apple ATT: väravavaht koputab teiste eest ja maksab ise brändiga

**Tõenäoline (mõõtmisfirmade arvud, Apple ise arvu ei avalda; nimetajad erinevad):** App Tracking Transparency (inglise: rakenduste jälgimise läbipaistvus) nõuab alates iOS 14.5 (aprill 2021) kohustuslikku süsteemiküsimust enne ristrakenduse jälgimist; valik on kahe nupuga, vaikimine tähendab keeldumist. Küsimust näinutest lubab jälgimise umbes 35% (Adjust, 2025 II kvartal; haridusrakendustes 14%, mängudes 39%); kõigist seadmetest esimesel avamisel umbes 14% (Singular, 2024 II kvartal). Kaks arvu ei ole vastuolus: nimetaja on erinev, küsitud vs kõik. Allikad: https://liftarchive.com/benchmarks/att-opt-in-rate/ ja https://www.branch.io/resources/blog/a-practical-guide-to-apples-app-tracking-transparency/

**Loogika-tuletus:** siin maksab koputuse eest kolmas pool (rakendused ja reklaamijad kaotavad andmed), koputaja Apple võidab usaldust. See on koputuse ehitamise kõige lihtsam tee: koputa kellegi teise uksele ja müü koputust ennast. AI mälus oleks sama kuju: platvorm või seadus nõuab mudelilt neutraalset valikut, mudel maksab. Seda ei ole juhtunud.

## 4. DMA brauseri valikuekraan: väravavaht peab koputama enda vaikeseade vastu

**Tõenäoline (Mozilla aruanne mai 2026 ja NBER-i uuring teiseste kaudu; komisjoni aruanne kinnitab kohustuse ja menetlused):** digiturgude määrus (Digital Markets Act, DMA) nõuab alates märtsist 2024 valikuekraani, kus kasutaja valib brauseri ilma vaikeseadeta. Firefox sai valikuekraanide kaudu üle 6 miljoni Euroopa kasutaja; iOS-il oli igapäevaseid kasutajaid 15 kuu pärast 113% rohkem kui ilma määruseta, Androidil 12% rohkem. Vahe põhjus on koputuse ulatus: Apple näitab ekraani Safari esimesel avamisel ka olemasolevatele kasutajatele, Google peamiselt uutele seadmetele. Valikuekraanilt tulnute püsimine oli Mozilla ütlusel viis korda kõrgem. Allikad: https://pbxscience.com/eus-digital-markets-act-delivers-firefox-gains-6-million-new-users-as-browser-choice-screens-reshape-europes-web/ ja https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=COM:2025:166:FIN

**Fakt:** komisjon avas 25.03.2024 Apple vastu menetluse valikuekraani tõhususe pärast ja Apple eemaldas augustis 2024 hõõrdepunkte. Koputuse kuju ise on vaidluse ese, mitte ainult koputuse olemasolu. Allikas: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=COM:2025:166:FIN

**Loogika-tuletus:** see on puhtaim näide küsimusele. Google ja Apple maksavad koputuse eest oma kasutajatega ja ehitavad selle ikkagi, sest seadus nõuab ja trahv on kallim. Vabatahtlikku samaväärset koputust enda vaikeseade vastu atlas leidnud ei ole.

## 5. Küpsiste keeldumine: neutraalsuse hind on mõõdetud protsendipunktides

**Tõenäoline (CHI 2020 ja CCS 2019 uuringud teiseste kaudu):** keeldumise viimine teisele ekraanile tõstis nõusolekut 22–23 protsendipunkti; nõustumise nupu esiletõstmine tõstis mobiilset nõustumist 39,2%-lt 50,8%-le (üle 80 000 külastaja). 680 Suurbritannia saidist ainult 12,6% tegi keeldumise sama lihtsaks kui nõustumise. Allikas: https://dayvoro.com/2026/12/12/why-do-i-always-click-accept-cookies/

**Tõenäoline (CNIL otsused teiseste kaudu):** Prantsusmaa CNIL trahvis Google'it detsembris 2021 150 miljonit eurot ja septembris 2025 325 miljonit eurot; viimase põhjendus oli klikkide arv: nõustumine kaks klikki, keeldumine kuus. Asümmeetria ise oli rikkumine, käitumise muutust tõestama ei pidanud. Allikas: https://consentbrief.eu/articles/six-clicks-to-reject

**Loogika-tuletus:** Anthropicu hüpikaken (fail 374: suur Accept nupp, lüliti väikeses kirjas ja sees) on sama perekonna liige. Küpsiste maailmas on selle kuju eest juba trahvi tehtud; AI treeningu maailmas veel ei ole. Erinevus ei ole disainis, vaid selles, kas keegi loendab klikke.

## 6. Rikkumisest teatamine: koputus, mis süüdistab koputajat ennast

**Fakt (GDPR artiklid 33 ja 34, teiseste kokkuvõtete kaudu; määrus ise failis 374 algtekstist):** isikuandmete rikkumisest peab teatama järelevalveasutusele 72 tunni jooksul teadasaamisest, kõrge riski korral ka inimestele endile; iga rikkumine läheb siseregistrisse ka siis, kui teatada ei ole vaja. Teatamata jätmise trahvilagi on 10 miljonit eurot või 2% ülemaailmsest käibest. Digital Omnibus eelnõu pikendaks tähtaja 96 tunnile ja piiraks teatamise kõrge riskiga; seadus see veel ei ole. Allikas: https://imisofts.com/blog/gdpr-breach-notification/

**Loogika-tuletus:** see on koputus kõige kallimas kujus: teataja annab tõendi enda vastu ja maksab mainega. Ehitatakse ikkagi, sest vaikimise hind (trahv ja hilisem avastamine) on suurem. Faili 373 teooria saab siit teravama kuju: koputus ehitatakse siis, kui vaikimise hind koputajale ületab koputuse hinna; kas hind tuleb turult, seaduselt või kohtuotsusest, on teine küsimus.

## 7. Meta nõusolek või maksmine: sundvalik, kus üks vastus maksab raha

**Fakt (Euroopa Komisjoni 2026. aasta DMA aruanne EUR-Lexist):** Meta binaarne mudel (nõustu isikustatud reklaamiga või maksa) rikkus DMA artiklit 5(2), sest puudus valik vähemate andmetega samaväärse teenuse kasuks; trahv aprillis 2025 oli 200 miljonit eurot. Alates jaanuarist 2026 pakub Meta valikut täieliku ja piiratud isikustamise vahel. Allikas: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A52026DC0247

**Tõenäoline (noyb tellitud uuring detsember 2025 teisese kaudu):** avatud küsimisel nõustub jälgimisega umbes 2 inimest 10-st; maksmise alternatiiviga umbes 9 inimest 10-st; kolmanda, vähemate andmete valikuga valib selle umbes 7 inimest 10-st. Sundvalik ei ole neutraalne, kui üks vastus maksab raha või teenus halveneb. Allikas: https://cookiechimp.com/blog/are-consent-or-pay-banners-legal

**Loogika-tuletus:** AI mälu sundvalikule kehtib sama reegel. Kui „ära mäleta" vastus teeb teenuse aeglasemaks, kallimaks või rumalamaks, ei ole valik neutraalne, isegi kui nupud on ühesuurused. Neutraalsusel on kolm osa: nuppude kuju, klikkide arv ja vastuse hind.

## 8. AI mälu vaikeseaded: neutraalset sundvalikut ei paku keegi

**Tõenäoline (tegijate abilehed teiseste kokkuvõtete kaudu, loetud detsembris 2026):** Claude'i mälu on Free, Pro, Max ja Ultra plaanidel vaikimisi sees; Gemini ajalugu (Keep Activity, inglise: tegevuse säilitamine) on 18+ isiklikel kontodel vaikimisi sees ja mälu sõltub sellest; ChatGPT mälu algseis sõltub plaanist, piirkonnast ja platvormist, varasemate vestluste kasutamine saabus EL-is, Ühendkuningriigis ja EFTA riikides väljalülitatuna. Kiro ja kohalik Codex alustavad väljalülitatuna. Ükski neist ei küsi esimesel kasutamisel neutraalset kohustuslikku valikut mälu kohta. Allikad: https://www.koalafix.com/docs/ai-memory/ai-tools-that-remember-by-default ja https://plainaidaily.com/guides/what-ai-chatbots-remember-about-you

**Fakt (otsingu piir ausalt):** selle käigu otsingud neutraalse sundvaliku kohta AI mälus või treeningus andsid ühe lähedase näite (Anthropicu hüpikaken eelvalitud lülitiga, failid 371–374) ja ühtegi neutraalset. See on otsingu tulemus, mitte tõestus, et näidet ei ole. Kontrollkäik 124 otsib tegijate abilehtedelt otse.

**Tõenäoline (Treiman, Ho, Kool 2026, FAccT konverentsi artikkel):** katses, kus inimesed said valida, kas nende käitumine treenib AI-d, valis enamik treenimise kasuks, aga enamik ei lugenud teavet; lugenud käitusid teisiti (lükkasid ebaõiglasi pakkumisi rohkem tagasi). Koputus muudab andmeid ka siis, kui vastus on jah: teadlik ja teadmatu jah ei ole sama andmestik. Allikas: https://chienjuho.com/pub/FAccT26-Consent.pdf

## 9. California DROP: üks koputus sadadele korraga, riik ehitab ukse

**Tõenäoline (CalPrivacy andmed teiseste kaudu):** Delete Request and Opt-out Platform (DROP, inglise: kustutamise ja loobumise platvorm) avanes 01.01.2026; üks tasuta taotlus jõuab kõigi registreeritud andmevahendajateni (oktoobris 2026 üle 660), vahendajad peavad alates 01.08.2026 taotlusi töötlema vähemalt iga 45 päeva tagant, trahv 200 dollarit taotluse ja päeva kohta. Registreerunuid oli oktoobris 2026 üle 560 000. Allikad: https://databrokerfiles.com/california-drop-delete-request-platform ja https://erasehq.com/guides/california-delete-act-drop

**Loogika-tuletus:** DROP pöörab koputuse suuna ümber. Inimene koputab üks kord, riik kannab koputuse sadadele ustele ja vahendaja peab iga 45 päeva tagant ise uuesti vaatama, kas keegi on koputanud. Vaikimise kell jookseb nüüd vahendaja, mitte inimese kahjuks. AI mälu jaoks oleks sama kuju üks register, kus „ära mäleta mind" jõuab kõigi mudeliteni korraga; sellist registrit atlas leidnud ei ole.

## 10. Järeldus selle käigu jaoks

**Loogika-tuletus:** koputus, mis maksab koputajale, ehitatakse kolmel põhjusel: seadus nõuab (DMA valikuekraan, rikkumisest teatamine, CNIL klikkide loendamine), väravavaht nõuab teiste eest ja võidab ise (Apple ATT), või riik ehitab ühise ukse (DROP). Neljandat põhjust, vabatahtlikku neutraalset sundvalikut enda vaikeseade vastu, selles käigus ei leitud. AI mälu on täpselt neljanda koha peal: vaikeseade sees, koputus puudub või on eelvalitud.

**Teooria (kontrollitav):** esimene AI teenus, kes pakub neutraalset sundvalikut mälu ja treeningu kohta, teeb seda kas seaduse sunnil või turundusena usalduse peale, nagu Apple tegi jälgimisega. Kui turundusena, siis valiku tulemused avaldatakse; kui seaduse sunnil, siis loendatakse klikke. Mõlemad on vaadeldavad märgid.

## 11. Kaardid ja portaal

`kaardid.json` v340: 4 uut kaarti algallikaga (aktiivne otsus 401(k), DMA brauseri valikuekraan, Meta nõusolek-või-maksmine, AI mälu vaikeseaded ilma sundvalikuta), kokku 655 kaarti, algallikaga 547/655. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0709.json`, `portaal-prototuup_old_2026-12-25-0709.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 12. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, hinna maksja, kas valik on neutraalne sundvalik või eelvalitud, kas klikke loendatakse).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Kontrollkäik 124 (Eesti Loto Lisa avaandmete päringuga, ACE PDF, NIS2 PDF, ühendkorpus 2025, Anthropicu teade ise, Johnsoni algartikkel, ATT ja DMA arvud algallikatest, AI mälu vaikeseaded tegijate abilehtedelt otse).
4. Süntees 110 (koputuse neli põhjust ja neutraalsuse kolm osa: nuppude kuju, klikkide arv, vastuse hind).
