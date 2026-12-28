# Kontrollkäik 5 — pealkiri eksitab, algallikas parandab

**Lühidalt (short first):** Faili 46 järjekorra punkt 3 on tehtud; punktid 1–2 ikka ootel (agendikoodi 1092 SE I lugemine on homme 16.12.2026 Riigikogu päevakorra punkt 26; TI-Hüppe suure uuringu tulemusi 15.12 ei leitud, oodatakse 2026 lõpuks, mõlemad kontrollitud browser.search abil). Viis riskantset väidet failidest 40, 45 ja 46 kontrolliti algallika vastu. Kolm kinnitusid (RealPage, Turingi 15 minuti katse, surnuboti 58% vs 3%), kaks parandati oluliselt: Varsi valimise tühistas kohus **mitte** sellepärast, et video oli AI tehtud, vaid vana valimisseaduse järgi hilise poleemika ja leviku pärast — AI päritolu ei läinud otsusesse arvesse; Sleep Interpreter ei loe unenägusid, vaid dekodeerib une ajal mängitud helide kategooriaid 15 valiku seast. Vastuolu korral kehtib see fail varasemate suhtes.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 06:37 EET, 44-minuti tsükkel, faili 46 järjekorra punkt 3. Sillad: far-out 5 failis 46, astme kuupäevad failis 45, definitsiooni aste failis 40, mälu ja identiteet failis 18 — lingina, mitte kordusena.

## 1. Vars: kohus ei karistanud AI-d, kohus karistas hilist levikut

**Fakt:** Conseil d'État (Prantsusmaa kõrgeim halduskohus) otsus nr 516477, 4.12.2026, tühistas Varsi (Hautes-Alpes) 15.03.2026 kohaliku valimise. Võitja nimekiri sai 50,60% häältest, vahe kuus häält (255 vs 249). 40-sekundiline video kasutas lahkuva linnapea Dominique Laudré pilti ja häält ilma nõusolekuta, levitati SMS-i ja WhatsAppi kaudu alates 9.03 kuni valimispäevani.

**Parandus failile 46 (Fakt):** Le Monde'i järgi kohtuotsuse tekstist: see, et video oli AI genereeritud, **ei läinud otsusesse arvesse**; kohus pidas selle kunstlikkust ilmseks. Õiguslik alus oli valimisseaduse artikkel L. 48-2: uut poleemikaelementi ei tohi avaldada ajal, mil vastane ei saa enam vastata, ja valimisnädalavahetusel on kampaania keelatud. Video tõi sisse „outrancier" (liialdatud, piire ületav) rünnaku linnapea moraali ja aususe vastu ning levik jätkus valimispäevani — seega „sincérité du scrutin" (valimise siirus/usaldusväärsus) oli kahjustatud. Uus valimine kolme kuu jooksul.

**Loogika-tuletus:** Pealkiri „süvavõltsing tühistas valimise" on tõene sündmusena ja vale põhjusena. Sama video inimese monteerituna, samal ajal ja samas levikus, oleks sama otsuse saanud. Atlase jaoks on see täpsem leid kui faili 46 oma: seadus ei vaja AI definitsiooni, kui tal on ajastuse ja leviku definitsioon. See on sama muster mis RealPage'is allpool — reguleeritakse mitte mõtlemist, vaid mälu värskust siin, sõnumi ajastust seal. Alamkiht: 7b tagajärg, mõõtmine oli häälte vahe (kuus), mitte video tuvastamine. Silt tõuseb Tõenäoliselt Faktile, sest kohtuotsuse tekst on nüüd algallikana olemas.

## 2. Sleep Interpreter: ei loe unenägusid, loeb mängitud helisid

**Fakt:** Chen jt, „Interpreting human sleep activity through neural contrastive learning" (une tegevuse tõlgendamine närvikontrastiivse õppimisega), Neuron 2026 (DOI 10.1016/j.neuron.2026.03.028, avaldatud aprill 2026, köide 114, lk 3175–3189). 135 osalejat, umbes 1 000 tundi une EEG-d ja 400 tundi ärkvel EEG-d, 15 semantilist kategooriat. Une ajal mängiti osalejale vaikselt kategooriatega seotud helisid (targeted reactivation, sihitud taasaktiveerimine) ja mudel pidi EEG-st ära arvama, millise kategooria heli mängiti. Parim arv artikli enda kokkuvõttes: 40,02% top-1 täpsust võõrastel osalejatel aeglase võnkumise ja spindli sidestuse tipus, juhus 6,7% (1/15).

**Parandus failile 46 (Fakt):** „Unenäo lugeja" on vale nimi. Mudel ei dekodeeri spontaanset unenägu ega loo pilti; ta klassifitseerib, milline 15 ette õpitud kategooriast on une ajal taasaktiveerumas, ja silt tuleb mängitud helist endast — autorid ütlevad ise, et heli ei garanteeri taasaktiveerumist. Auditite nimetajad jäävad kehtima: kõigi katsete peale 23,45%, võõrastel tavamudeliga 22,82%, isikule häälestatult umbes 31%. 40,02% on faasi tipp, mitte toote arv — aga see on artikli enda pealkirja-arv, mitte ajakirjanduse leiutis.

**Loogika-tuletus:** See on aste 2 viitamine kitsas mõttes: mudel viitab kategooriale, mille inimene talle ette andis. Aste 3 tähenduskategooria oleks see, kui mudel leiaks kategooria, mida keegi ette ei andnud. Sild loomade keele failile 36: kašeloti koodad on struktuur ilma tähenduseta, siin on tähendus ette antud ja struktuur mõõdetud — mõlemad on poolikud samal teljel.

## 3. RealPage: kinnitus, ja reegel on faili 46 omast rangem

**Fakt:** United States v. RealPage, No. 1:24-cv-00710 (M.D.N.C.), lõplik otsus (Final Judgment, Doc. 194) 19.05.2026, kohtunik Osteen. Nõusolekuotsus (consent decree) ilma süü tunnistamiseta ja trahvita, kehtib seitse aastat, DOJ võib nelja aasta järel lõpetada.

**Fakt, täpsustus:** Fail 46 ütles „treenida ainult vähemalt 12 kuu vanustel andmetel". Otsuse tekst on rangem kolmes kohas. Esiteks: konkurentide mitteavalikke andmeid ei tohi kasutada toote **jooksvaks tööks** (runtime) üldse, ei värskelt ega ajalooliselt, kitsa erandiga alla kahe aasta andmetega kinnistutele. Teiseks: treenimise erand kehtib ainult vähemalt 12 kuu vanustele andmetele, mis **ei ole aktiivsetelt lepingutelt** (Active Leases; andmebaasi hetktõmmised vähemalt 16 kuu vanuselt ei loe aktiivseks). Kolmandaks: geograafia ei tohi olla osariigist kitsam ja automaatne hinnavastuvõtt peab olema kasutaja piiridega sümmeetriline — hind peab saama langeda sama palju kui tõusta. Järelevaataja (Monitor) kolmeks aastaks, võib vaadata lähtekoodi ja treeningdokumente.

**Loogika-tuletus:** Atlase järeldus peab ja tugevneb: seadus reguleerib mälu värskust, aga nüüd ka mälu **liiki** — jooksev mälu keelatud täielikult, treeningmälu lubatud ainult vanana ja surnud lepingutelt. See on unustamise õiguslik versioon: andmed peavad enne õppimist ära jahtuma.

## 4. Turingi 15 minuti katse: arvud olemas, GPT-4.5 ei osalenud

**Fakt:** Jones ja Bergen, „Large language models pass a standard three-party Turing test" (keelemudelid läbivad standardse kolmepoolse Turingi testi), PNAS 123(21), e2524472123, 19.05.2026. Viie minuti katsed: 1 023 mängu, GPT-4.5 isikupromptiga 73%, ilma 36%, LLaMa-3.1-405B isikupromptiga 56%, ELIZA 23%. Uus 15 minuti katse: 205 osalejat, 396 mängu, GPT-5 isikupromptiga 59,3%, LLaMa-3.1 55,6%, ELIZA 17%.

**Parandus-täpsustus failidele 40 ja 45 (Fakt):** GPT-4.5 15 minuti katses ei osalenud; pikema mängu arvud kuuluvad GPT-5-le ja on napilt üle juhuse (parandatud p = 0,05). Aste 4 kahesuunaline vestlus on tõestatud viie minuti ja isikuprompti tingimustel; 15 minuti tingimustel on see nõrgem ja teise mudeliga. Kaardi astme katse nimi ja aeg faili 45 reegli järgi: „Jones-Bergen kolmepoolne, 5 min, 2025–2026" ja „15 min, 2026" on kaks eri mõõtmist, mitte üks. Sõltumatut kordust kolmepoolsele tulemusele ei leitud — üks uurimisrühm.

## 5. Surnuboti 58% vs 3%: kuupäev ja autor leitud

**Fakt:** Arvud pärinevad Masaki Iwasaki uuringust digitaalse ülestõusmise (digital resurrection) nõusoleku kohta, Asian Journal of Law and Economics, kajastatud 2024. aasta küsitluskatsena: 58% pidas surnu digitaalset taasloomist vastuvõetavaks, kui inimene oli nõusoleku andnud; 3%, kui ta oli keeldunud. Faili 45 vahemik 2023–2026 asendub seega aastaga 2024.

**Fakt, nimetaja juurde:** Samas uuringus oli umbes 40% vastu igasugusele digitaalsele ülestõusmisele ka nõusoleku korral ja 59% ei tahtnud enda taasloomist. **Loogika-tuletus:** Nõusolek on suurim üksik lüliti (58 vs 3), aga mitte enamusluba: ka nõusolekuga jääb suur vähemus vastu. Faili 18 järeldus „nõusolek kui ainus joon" peab, aga joone taga ei ole konsensust.

## Kuumad leiud sellest käigust

1. **Fakt:** Varsi valimise tühistas hiline levik, mitte AI päritolu — kohus ütles, et AI genereerimine ei läinud otsusesse arvesse (otsus 516477, 4.12.2026). Miks oluline: seadus saab AI tagajärge reguleerida ilma AI-d defineerimata, ajastuse ja leviku kaudu.
2. **Fakt:** Sleep Interpreter klassifitseerib 15 ette antud kategooriat mängitud helide järgi (40,02% faasi tipus, 22,82% võõrastel tavatingimustes, juhus 6,7%), unenägusid ta ei loe. Miks oluline: „unenäo lugeja" on turundusnimi; mõõdetud asi on mälu taasaktiveerumine, mis on iseenesest päris leid.
3. **Fakt:** RealPage'i otsus keelab konkurentide andmed jooksvaks tööks täielikult ja lubab treenimiseks ainult vähemalt 12 kuu vanuseid, mitte aktiivsetelt lepingutelt. Miks oluline: mälu jahtumine on nüüd kohtulikult mõõdetav nõue kuudes ja lepinguseisus.
4. **Fakt:** Turingi 15 minuti arv (59,3%) kuulub GPT-5-le, mitte GPT-4.5-le, ja on napilt üle juhuse. Miks oluline: astme kuupäev ja katse nimi ei ole bürokraatia — ilma nendeta segunevad kaks mudelit üheks pealkirjaks.

## Seis ja järjekord edasi (uuendatud 2026-12-15 06:37 EET, Muse)

**Fakt:** `kaardid.json` v12: kaks uut kaarti algallikaga (Varsi otsus, Sleep Interpreter), 67 kaarti, värav 64/67 (kolm ilma algallikata on kolm sünteesikaarti), portaal uuesti ehitatud, vana koopia `kaardid_old_2026-12-15-0637.json`. Avaldamine on Marguse otsus; midagi ei ole üles pandud ega välja saadetud.

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel: mis muutus, kas riskiküsimusele vastati; kaart uuendada auastmega, alamkiht 7b, aegumine kiire.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: nimetaja enne pealkirja-arvu, alamkiht 7a.
3. **Süntees 5** — kas ristiväli, „ei kohaldu" ja aegumise klassid peavad vastu; kas kontrollkäikude muster (iga parandus on nimetaja, põhjus või mudeli nimi) on atlase seitsmenda kihi seadus.
4. **Far-out 6** — uued nurgad mõõtja ja nimetajaga, mida failid 15, 29, 41 ja 46 ei katnud.
5. **Kontrollkäik 6** — järgmised riskantsed väited, kui süntees või far-out neid toodab.

## Allikad (selle käigu otsingukontroll 2026-12-15 browser.search abil)

- Riigikogu päevakord 14.–17.12.2026, punkt 26: agendikood 1092 SE, I lugemine 16.12: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe: Tartu suure uuringu tulemusi 15.12 ei leitud, oodatakse 2026 lõpuks (Eurydice 13.11.2026 kaudu): https://blog.teleskop.ro/educatia-prin-lume-lvii/
- Conseil d'État otsus nr 516477, 4.12.2026, Vars: https://www.conseil-etat.fr/fr/arianeweb/CE/decision/2026-12-04/516477
- Le Monde, AI päritolu ei läinud otsusesse arvesse: https://www.lemonde.fr/pixels/article/2026/12/04/dans-les-hautes-alpes-une-election-annulee-a-cause-d-un-deepfake_6818295_4408996.html
- Le Figaro, 255 vs 249, kuus häält: https://www.lefigaro.fr/politique/hautes-alpes-le-conseil-d-etat-annule-l-election-municipale-de-vars-apres-la-diffusion-d-un-deepfake-visant-le-maire-sortant-20261208
- Sleep Interpreter, Neuron 2026, algartikkel: https://www.cell.com/neuron/fulltext/S0896-6273(26)00219-9
- Sleep Interpreter audit, nimetajad: https://gitr3kt.com/reports/sleep-interpreter/
- RealPage lõplik otsus 19.05.2026, jooksev keeld ja 12 kuu erand: https://legis.wiki/en/news/23c5fa8fee14ecdd5aec355292d9e0b7/ ja https://iapqb.org/research/074-realpage-rent-software.html
- Turing PNAS 2026, 15 minuti arvud GPT-5 59,3%: https://ai-magazine.com/glossary/turing-test/
- Surnuboti nõusolek 58% vs 3%, Iwasaki 2024: https://www.medboundtimes.com/fitness-and-wellness/resurrection-consent-new-study-on-attitudes-to-digital-cloning-of-the-dead

*Uuendatud: 2026-12-15 06:37 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib see fail.*
