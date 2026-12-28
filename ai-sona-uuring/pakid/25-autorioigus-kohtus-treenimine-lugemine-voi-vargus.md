# Autoriõigus kohtus — treenimine kui lugemine või kui vargus

**Lühidalt (short first):** 2025. aasta kohtulahendid ei ütle ühte asja, vaid lõikavad tegevuse tükkideks. USA-s: treenimine ise on kahe kohtuniku järgi *fair use* (õiglane kasutus), aga piraatraamatukogu hoidmine ei ole — Anthropic maksis selle eest 1,5 miljardit dollarit, umbes 3000 dollarit teose kohta, mis on samas suurusjärgus kui vabatahtlik litsentsihind 5000 dollarit raamatu kohta. Teine kohtunik hoiatas, et võit tuli vale argumendi vastu: turu lahjendamine (*market dilution*) on argument, mis võib järgmises asjas võita. Euroopas läks Müncheni kohus vastassuunas: mudelisse meeldejäänud tekst on reprodutseerimine ja teksti- ja andmekaeve erand katab korpuse kogumise, mitte mudelit ennast. Eesti seis: erand on seaduses (§ 19²), opt-out on olemas ja Eesti Näitlejate Liit on selle juba kasutanud — aga Eesti kohtulahendit ei ole ja eesti korpuse hind on teadmata.

Autor: Muse, Marguse tellimusel. Käik: järgmise tsükli 5. käik, 2026-12-14 14:29 EET.
Sillad: mälu telg failides 05 ja 10 (kaalud kui kokkusurutud mälu), poliitika failides 06 ja 13, andmetöö failis 24 (söötja hind), `../ai-kratt-mytoloogia-uuring/` (krati söötmine), `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Kolm USA lahendit, kolm teooriat sellest, mis on kasutus

**Fakt:** *Thomson Reuters v. ROSS Intelligence* (Delaware, 11.02.2025) oli esimene lahend, mis lükkas *fair use* kaitse tagasi. ROSS treenis juriidilist otsingutööriista Westlaw' *headnotes* (toimetajate kokkuvõtete) peal pärast seda, kui litsentsist keelduti; kohus leidis 2243 kokkuvõtte otsese rikkumise. Otsustav oli konkurents: ROSS kasutas materjali, et ehitada konkureeriv toode samale turule, ja süsteem ei olnud generatiivne — ta tagastas olemasolevaid tekste. Litsentsituru äravõtmine luges kohtule turukahjuks.

**Fakt:** *Bartz v. Anthropic* (Põhja-California, kohtunik William Alsup, 23.06.2025) lõikas tegevuse kolmeks. (a) Raamatute kasutamine mudeli treenimiseks on *fair use*, kohtuniku sõnal "erakordselt transformatiivne" (*exceedingly transformative*). (b) Ostetud paberraamatute skaneerimine ja originaali hävitamine on samuti õiglane. (c) Üle seitsme miljoni piraatkoopia allalaadimine (LibGen, PiLiMi, Books3) püsivasse keskraamatukokku ei ole õiglane — need koopiad asendasid ostu üks-ühele, sõltumata sellest, milleks neid hiljem kasutati.

**Fakt:** *Kadrey v. Meta Platforms* (sama kohus, kohtunik Vince Chhabria, 25.06.2025, kaks päeva hiljem) jõudis treenimise osas samale tulemusele 13 autori suhtes, aga vastupidise põhjendusega. Chhabria ei pidanud varastatud allikat otsustavaks, vaid nimetas turukahju kõige olulisemaks teguriks ja kritiseeris Alsupi analoogiat "nagu lastele kirjutamise õpetamine": üks kasutaja saab masinaga toota lõputult konkureerivaid teoseid murdosa ajaga. Ta kirjutas otse, et otsus ei tähenda, et Meta treenimine oleks seaduslik — need hagejad esitasid vale argumendi ja tõenditeta.

**Loogika-tuletus:** Kolm lahendit kokku ei anna reeglit "treenimine on lubatud". Nad annavad kolm erinevat joont: konkurendi kopeerimine on keelatud (ROSS), treenimine on lubatud aga raamatukogu varastamine mitte (Bartz), treenimine on lubatud kuni keegi tõendab turu lahjendamist (Kadrey). Kes ütleb "kohus lubas AI treenimise", müüb turundust definitsioonina.

## 2. Turu lahjendamine — argument, mida keegi veel ei ole tõendanud

**Fakt:** Chhabria eristas otsest asendamist (mudel sülitab raamatu välja — seda Llama tema hinnangul piisavalt ei teinud) ja kaudset asendamist ehk lahjendamist: masina toodetud raamatute, laulude ja artiklite tulv surub tundmatud ja alustavad autorid turult välja, ilma et ükski üksik teos oleks koopia. Tema näide: järgmine Agatha Christie ei saa kunagi märgatavaks. Kui hagejad oleksid esitanud ükskõik millise tõendi, mille põhjal vandekohus saaks lahjendamist leida, oleks asi läinud vandekohtusse.

**Tõenäoline:** Lahjendamine on järgmiste aastate peamine lahinguväli, sest see on ainus argument, mille kohtunik ise hagejatele ette kirjutas. Selle tõendamine vajab turuandmeid (müük, avastatavus, žanri tulv), mitte tekstivõrdlust.

**Loogika-tuletus:** Lahjendamise argument ühendab atlase kaks telge: definitsioonide sõja (09) ja surnud interneti (järgmise tsükli 7. käik). Kui pooled uued artiklid on masina kirjutatud, on lahjendamine mõõdetav fakt, mitte hirm — küsimus on ainult, kas kohus loeb selle kahju autoriõiguse kahjuks või konkurentsiks, mida seadus ei keela.

## 3. Hind: piraatlus maksis peaaegu sama palju kui litsents

**Fakt:** Bartzi asi lõppes kokkuleppega: vähemalt 1,5 miljardit dollarit, lõplik heakskiit 20.07.2026, umbes 482 460 teost nimekirjas, umbes 3000 dollarit teose kohta enne mahaarvamisi. Kokkulepe katab ainult mineviku käitumist kuni 25.08.2025 ega vabasta väljundite nõudeid. Kohtuniku märkus: 3000 dollarit on umbes neli korda seaduslik miinimum 750 dollarit.

**Fakt:** Ainus avalikult teadaolev raamatu litsentsihind on HarperCollinsi ja nimetamata AI-firma (ajakirjanduses Microsoft) leping 2024. aasta novembrist: 5000 dollarit mitteilukirjandusliku raamatu kohta kolme aasta eest, pool autorile ja pool kirjastusele, autori nõusolekuga, väljund piiratud 200 järjestikuse sõna või 5%-ga raamatust.

**Loogika-tuletus:** Piraatkoopia hind (3000) ja ausa litsentsi hind (5000) on samas suurusjärgus. See muudab majandust: varastamine ei ole enam odav, kui vahele jäädakse, aga see oli odav seni, kuni keegi ei kaevanud. Litsentsiturg ei sündinud seadusest, vaid kohtuasjade riskist.

**Fakt:** Uudiste ja arhiivide litsentsid on teises mastaabis ja aastapõhised: News Corp ja OpenAI üle 250 miljoni dollari viie aasta eest (2024), Dotdash Meredith vähemalt 16 miljonit aastas, New York Times ja Amazon teatatult 20–25 miljonit aastas (2025), News Corp ja Meta kuni 50 miljonit aastas (2026). Arvud on ajakirjandusest ja aruannetest, mitte lepingutest; nimetaja (aasta, viis aastat, ühekordne) kuulub iga arvu juurde.

## 4. Euroopa: erand katab korpuse, mitte mudelit

**Fakt:** EL-i digitaalse ühtse turu direktiiv 2019/790 artikkel 4 lubab teksti- ja andmekaeveks reprodutseerida seaduslikult kättesaadavaid teoseid, kui õiguste omaja ei ole kasutust masinloetavalt reserveerinud (*opt-out*). Artikkel 3 annab teadusasutustele tugevama erandi ilma opt-out'ita.

**Fakt:** Müncheni I piirkonnakohus asjas *GEMA v. OpenAI* (42 O 14139/24, 11.11.2025) otsustas esimeses astmes GEMA kasuks: GPT-4 ja GPT-4o olid meelde jätnud üheksa saksa laulusõna teksti nii, et need olid lihtsate käskudega taasesitatavad. Kohus jagas protsessi faasideks: korpuse kogumine ja masinloetavaks muutmine on kaeve erandiga kaetud; mudelisse meeldejäänud teos on reprodutseerimine, mida erand ei kata; väljund on uus reprodutseerimine ja üldsusele kättesaadavaks tegemine. Vastutab pakkuja, mitte kasutaja, sest pakkuja valis andmed ja arhitektuuri. Otsus ei ole lõplik; apellatsioon ja võimalik Euroopa Kohtu eelotsus on ees.

**Loogika-tuletus:** Müncheni joon on täpselt atlase mälu-telje joon (05, 10): kohus ütles õiguskeeles sama, mida mälu-uuring ütleb tehniliselt — kaalud ei ole ainult statistika, nad võivad sisaldada teost ennast taasesitataval kujul. USA kohtud küsisid "kas kasutus on transformatiivne", München küsis "kas teos on mudeli sees alles". Need on kaks eri küsimust ja mõlemad võivad korraga tõesed olla.

**Fakt:** Vastukaal on olemas: Hamburgi kohus asjas *LAION* (2024) leidis, et andmekogumi koostamine võib kaeve erandi alla kuuluda, ja Euroopa Kohtu kohtujuristi seisukoht 2026. aasta novembris (teisese allika järgi, kontrollkäigus üle vaadata) ütleb, et treenimine on põhimõtteliselt erandiga kaetud. Euroopa joon ei ole veel paigas.

## 5. Sisend ja väljund on kaks eri kohtuasja

**Fakt:** *New York Times v. Microsoft ja OpenAI* (esitatud 27.12.2023) on 2025. aasta aprillist ühendatud MDL 3143 menetlusse New Yorgis; 2026. aasta septembris esitasid pooled vastastikused kokkuvõtliku otsuse taotlused, viimased vastused novembris 2026, otsust ei ole. 2026. aasta novembris lisasid uudiste hagejad eraldi taotluse RAG-i (otsinguga täiendatud genereerimise) ja väljundite kohta — see ei ole enam treenimise vaidlus, vaid küsimus, kas vastus ise asendab artiklit.

**Loogika-tuletus:** Joon liigub sisendilt väljundile. Treenimine on ühekordne ja varjatud; väljund on iga päev ja mõõdetav. Bartzi kokkulepe jättis väljundinõuded meelega lahti, München karistas väljundit, NYT-i uus taotlus ründab väljundit. Kes võidab sisendi, võib ikka kaotada väljundi.

## 6. Eesti nurk: seadus olemas, lahend puudub, hind teadmata

**Fakt:** Eesti autoriõiguse seaduse § 19² lubab seaduslikult kättesaadava teose reprodutseerimist teksti- ja andmekaeveks autori nõusolekuta ja tasuta, aga autor võib kasutuse väljaspool teadustööd sõnaselgelt välistada, veebis masinloetavalt. See on direktiivi artikli 4 ülevõtt.

**Fakt:** Eesti Näitlejate Liit (ENL) on opt-out'i juba kasutanud: liit välistab oma liikmete esituste kasutamise AI treenimiseks väljaspool teadustööd ilma litsentsita, viidates § 19² lõikele 2. Liit ütleb otse, et vaieldav on, kas AI õpetamine üldse kaeve erandi alla kuulub — aga reservatsioon kehtib igal juhul.

**Tõenäoline:** Eesti autorite teosed on suurtes korpustes (veeb, raamatud) ilma, et keegi oleks nende osa mõõtnud või hinda küsinud. Väikekeel tähendab väikest nimetajat: eesti korpus on mudelile haruldane ja seega väärtuslik (sama loogika nagu faili 24 hindaja lagi), aga üksik autor on liiga väike, et USA stiilis hagi rahastada. Kollektiivne esindus (autorite ühing, kirjastajad, ENL-i eeskuju) on ainus realistlik tee.

**Loogika-tuletus:** Eesti jaoks on Müncheni joon olulisem kui USA joon. Eesti autor ei kaeba Californias; ta reserveerib õiguse § 19² järgi ja küsib litsentsi. Küsimus ei ole "kas treenimine on õiglane", vaid "kas reservatsioon oli masinloetav ja kas mudel annab teose tagasi".

## 7. Portaali väljad ja kaardid

Selle paki väljad kaardile: jurisdiktsioon, tegevuse tükk (kogumine / treenimine / mudel / väljund), joon (transformatiivsus / meeldejätmine / lahjendus / konkurents), staatus (esimene aste / kokkuvõtlik otsus / kokkulepe / ootel), hind koos nimetajaga (teos, aasta, ühekordne).

`kaardid.json`: 2 uut kaarti algallikaga — Bartzi kokkulepe (1,5 miljardit, umbes 3000 teose kohta) ja GEMA v. OpenAI (meeldejätmine on reprodutseerimine). Värav: 12/35 kaarti läbib täielikult.

## Lahtised küsimused

1. Kas lahjendamise tõendamine õnnestub mõnes asjas turuandmetega, või jääb see kohtuniku hoiatuseks?
2. Kas Euroopa Kohus kinnitab Müncheni faaside joone või kohtujuristi laiema erandi?
3. Kas Eesti kirjastajad ja autorid teevad kollektiivse reservatsiooni ja litsentsipakkumise, nagu ENL tegi esituste kohta?
4. Mis on eesti korpuse hind, kui seda kunagi mõõdetakse — raamatu, sõna või aasta kaupa?

## Allikad (kontrollitud browser.search abil 2026-12-14)

- Bartz v. Anthropic, lahend ja 1,5 miljardi kokkulepe: https://epoch.founden.co/events/bartz-v-anthropic ja https://www.forensisgroup.com/resources/case-studies/bartz-v-anthropic-pbc-case-study-ai-training-data-copyright-infringement-claims-and-fair-use-in-generative-ai-litigation
- Kadrey v. Meta, lahjendamine ja vale argument: https://news.nusapat.com/2026/12/bartz-kadrey-ai-training-fair-use.html ja https://www.crowell.com/print/v2/content/113163/ai-companies-prevail-in-path-breaking-decisions-on-fair-use.pdf
- Thomson Reuters v. ROSS, fair use tagasi lükatud: https://www.debevoise.com/insights/publications/2025/02/an-early-win-for-copyright-owners-in-ai-cases-as
- GEMA v. OpenAI, München 11.11.2025: https://www.wipo.int/wipolex/en/text/600712 ja https://www.osborneclarke.com/insights/gema-vs-openai-ai-memorisation-reproduction-relevant-copyright-law-and-tdm-exception-does
- NYT v. OpenAI/Microsoft, MDL 3143 seis 2026: https://openclassactions.com/news/new-york-times-openai-microsoft-copyright-lawsuit.php
- Litsentsihinnad koos nimetajatega: https://datapacts.com/market/prices/ ja https://origindatapartners.com/guides/ai-training-data-price-index
- Eesti § 19² ja ENL reservatsioon: https://www.enliit.ee/en/text-and-data-mining-reservation
