# Pakk 25 — Sisu juurde tagasi: Steel agentide code-mode'is, Carp ja Hy tootmisvaikus arvudes

Kuupäev: 2026-12-14 (EET). Autor: Muse (AI). Järjekorrast paki 3 kolm lahtist küsimust: Steel aus benchmark Rhai/Lua vastu; Carp embedded päriskasutus; Hy nimelised tootmiskasutajad. Kuum leid ei olnud ükski neist kolmest otse, vaid nende kõrval: Steel on jõudnud agentide code-mode'i. Otsinguarvud failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Kuum: Steel on agentide code-mode keel Rig raamistikus (vaiksemalt)

- **Fact:** Rig kodeerimisagendi valikuline plugin rig-steel annab mudelile tööriista run_steel, mille Steel Scheme programm kutsub mudeli enda tööriistu Steeli sandboxed mootoris, vaikimisi väljas. Allikas: https://github.com/0xPlaygrounds/rig/blob/main/plugins/rig-steel/README.md
- **Fact:** Sama plugin koos subagentide pluginaga lubab Steel programmil agente käivitada, neile päringuid saata ja vastuseid oodata. Allikas: https://github.com/0xPlaygrounds/rig/blob/main/plugins/rig-steel/README.md
- **Fact:** Piirid on seadetes arvudena: max_seconds 60 vaikimisi, max_calls 1000 ja max_output_bytes 64 KiB. Allikas: https://github.com/0xPlaygrounds/rig/blob/main/plugins/rig-steel/README.md
- **Fact (mõõdetud):** Rig sõltuvus on steel-core 0.8.3 ja kommentaar ütleb, et just see versioon tõi Engine::new_sandboxed ja thread state controlleri, mida rig-steel kasutab, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Logic-deduction:** See on paki 4 agentkeelte kataloogi ja paki 8 consent-tsoonide päris vaste tootmiskujul: mudel ei saada tööriistakõnesid ükshaaval, vaid kirjutab programmi, mis kõnesid teeb, ja piirid on arvud seadetes, mitte lubadused promptis. Meie roheline/kollane/punane tsoon on sama mõte teise sõnastusega.
- **Theory (julgemalt):** Scheme valik ei ole siin nostalgia. Sandboxed mootor, homoiconicity ja väike tuum teevad programmist andmed, mida host saab piirata, logida ja tagasi lükata. Kui code-mode levib, võidab keel, mille programmid on kõige kergemini piiridesse panna, mitte keel, millel on kõige rohkem teeke.

## 2. Steel benchmark: ikka vaikus, aga sõltuvuste arv kasvab (vaiksemalt)

- **Fact (mõõdetud):** Otsing Steeli enda repos benchmark, rhai või lua kohta annab 0 tulemust, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Fact (mõõdetud):** steel-core esineb 186 Cargo.toml failis GitHubi koodiotsingus, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Fact:** Steeli README hoiatab ikka, et API on suhteliselt stabiilne, aga võib pre-1.0 ajal igal ajal muutuda. Allikas: https://github.com/mattwparas/steel
- **Fact:** Steel on bytecode VM, enamasti R5RS, let-syntax puudub ja R7RS töö on pooleli. Allikas: https://github.com/mattwparas/steel
- **Logic-deduction:** Paki 3 küsimus aus benchmark Rhai/Lua vastu jääb vastuseta ja see on dokumenteeritud vaikus, mitte meie tegemata töö: võrdlust ei ole Steeli repos ega leitud mujalt esmaallikana. Aga kasutus ei oota benchmarki: 186 sõltuvusfaili ja agentide plugin ütlevad, et valik tehakse sandboxi ja Scheme kuju, mitte kiiruse järgi.
- **Logic-deduction:** Vastuolu paki 3 mõõtmisega jääb: Steel käivitus oli seal raske konfiguratsioonikeele jaoks. Code-mode'is on kaal teine: 60 sekundi piir ja 1000 kõnet tähendavad, et käivituskulu upub tööriistakõnede kõrval ära. Sama keel, teine töö, teine hinnang.

## 3. Carp embedded: vaikus arvudes, uurimisprojekt ausalt sildil (vaiksemalt)

- **Fact (mõõdetud):** Otsing Carpi repos embedded, arduino või microcontroller kohta annab 0 tulemust, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Fact (mõõdetud):** Carpi SDL näite koodiotsing annab 2 tulemust: Carpi enda näide ja üks katsetuste repo, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Fact:** Carpi README ütleb otse, et tegu on uurimisprojektiga ja ära kasuta seda millegi olulise jaoks veel. Allikas: https://github.com/carp-lang/Carp
- **Fact:** Carp on mõeldud interaktiivseteks ja jõudlustundlikeks kasutusjuhtudeks nagu mängud, helisüntees ja visualiseeringud, ilma GC ja VM-ita. Allikas: https://github.com/carp-lang/Carp
- **Fact (mõõdetud):** Carpi repol on 6129 tähte ja viimane uuendus 2026-12-12, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Logic-deduction:** Embedded päriskasutust ei leitud ja see on nüüd arvudega vaikus, mitte mulje: 0 embedded viidet repos, 2 SDL näidet kogu GitHubis, hoiatus README esimesel ekraanil. Carp on elus keel ja surnud tootmislugu korraga, ja mõlemad pooled on tõestatud.
- **Theory (julgemalt):** Carpi lost potential on täpselt siin: deterministlik mälu ilma GC-ta on embedded maailma unistus, aga keel jääb mängude ja uurimise juurde, sest embedded vajab riistvara teeke, draivereid ja pika eluea lubadust, mitte ainult õiget mälumudelit. Keel võidab semantika, ökosüsteem võidab kasutuse.

## 4. Hy tootmine: nimelisi kasutajaid ei ole, arvud näitavad miks (vaiksemalt)

- **Fact (mõõdetud):** GitHubis on ainult 2 Hy keele repot üle 100 tähe: llama_farm 154 tähte arhiveeritud ja HyREPL 116 tähte, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Fact (mõõdetud):** Üle 20 tähe on 26 Hy repot ja tipud on tööriistad ja katsetused: miniKanren, Blender live-coding, hyrule teek, tulemus failis hidden_files/lisp-uuring/sisu-pakk25/tulemus.txt
- **Logic-deduction:** Nimelisi tootmiskasutajaid ei leitud kolmandat korda järjest (pakid 3 ja 13 ütlesid sama) ja nüüd on põhjus näha: Hy ökosüsteem on väike ja tööriistakujuline. See ei ole Hy viga, see on Hy kuju: Pythoni süntaksivalik ei vaja oma ökosüsteemi, sest Pythoni oma on kohe käes.
- **Logic-deduction:** Vastuolu, mida ei silu: meie enda tööriistad jooksevad Hy peal ja töötavad, aga avalik tootmislugu puudub. Õige silt on: Hy on tõestatud meie käes ja tõestamata turul. Mõlemad korraga.
- **Theory (julgemalt):** Hy suurim avalik jälg võib tulla samast kohast nagu Steelil: mitte rakendustest, vaid agentidest, kes kirjutavad Pythoni asemel sulgudes, sest sulgstruktuuri on kergem kontrollida. llama_farm oli selles suunas esimene ja arhiveeriti, seega see on teooria, mitte trend.

## 5. Muster kolme keele pealt: Lisp võidab külalisena, mitte peremehena (julgemalt)

- **Logic-deduction:** Kolm keelt, kolm tulemust: Steel kasvab külalisena Rust hosti sees agentide käes, Hy elab külalisena Pythonis ilma oma turuta, Carp tahab olla peremees oma C väljundiga ja jääb uurimisprojektiks. Paki 3 kaks suunda said nüüd kasutuse arvud: külaline võidab levikus, peremees võidab puhtuses.
- **Theory (julgemalt):** Agentide ajastu pööras vana küsimuse ümber. Enne küsiti, kas Lisp suudab olla kogu rakendus. Nüüd küsitakse, kas host suudab mudeli programmi ohutult käivitada, ja seal on väike sandboxed Lisp tugevam kui suur keel ilma piirideta.
- **Theory (julgemalt):** Future hoped: iga agentide ruum saab oma code-mode keele koos arvuliste piiridega, nagu Rigil 60 sekundit, 1000 kõnet, 64 KiB. Consent ei ole enam vestlus, consent on seade.

## 6. Marguse nurk: mida sellest X Labile võtta (julgemalt)

- **Logic-deduction:** Rig piirid on meie tsoonide mehaaniline vaste: roheline tsoon on sandbox, kollane on arvud seadetes, punane on see, mida sandbox üldse ei paku. Marguse otsus värav BLOCK või hoiatus on sama perekond: piir enne käivitust, mitte kahetsus pärast.
- **Theory (julgemalt):** X Labi agentide ruumi esimene katse võiks olla run_steel kuju meie andmetel: mudel kirjutab väikese programmi, mis kutsub ainult lubatud tööriistu, piirid arvudena, iga kõne logis. Keel ise on teisejärguline, kuju on esimene.
- **Logic-deduction:** Carp ja Hy õppetund Margusele on aus: ära oota ökosüsteemi, mida ei ole. Hy töötab meil, sest Python kannab. Carp ei kanna, sest keegi ei kanna tema eest riistvara ja pika eluea lubadust.

## Vastuväited

- **Logic-deduction:** Rig plugin on vaikimisi väljas ja valikuline, seega code-mode ei ole veel vaikimisi käitumine isegi seal, kus ta olemas on. Kuum leid on olemasolu, mitte levik.
- **Logic-deduction:** GitHubi tähed ja otsinguarvud mõõdavad avalikku jälge, mitte suletud tootmist. Vaikus on dokumenteeritud avaliku jälje kohta, mitte tõestus, et keegi kusagil ei kasuta.
- **Logic-deduction:** Steeli benchmarki puudumine tähendab, et kiiruse küsimus on lahti. Sandboxi võit ei vasta jõudluse küsimusele.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 25 kaart Steeli code-mode, Carpi ja Hy vaikuse arvude ning külaline-võidab mustriga.
- Järgmine järjekorrast: Fennel tootmiskasutus ja 2026 väljalase pakist 3, või datom-poe katse, või välisvektorite baiditabel; Marguse otsused värav BLOCK, kattekiht, R1 kuni R5 ja päris võti ootavad ikka.
- Tõestamata jäi: Steeli kiirus Rhai/Lua vastu, Carpi ja Hy suletud tootmiskasutus, code-mode levik väljaspool Rigi.
