# Kontrollkäik 135: EUR-Lexi algtekst liigutas piiri, Amazon ütles pankrotitingimuse tingimuslikult, kolm ust samad

**Lühidalt (short first):** faili 399 järjekorra 3. punkt, 2026-12-26 01:29 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine oli 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ikka teisese peal, algtekst ja stenogramm atlases lugemata. Punkt 2 ei liikunud: TI-Hüppe (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse ikka 2026. aasta lõpus, avaldatud neid ei ole. Kontrollkäik ise liikus kahes kohas. Esiteks: EUR-Lexi artiklite asemel tuli kätte muutmisedirektiivi (EU) 2026/804 algtekst — ajutiste suurte saldode kaitse ühtlustatakse: vähemalt 500 000 eurot kõigile, eluaseme tehingutele kuni 2 500 000 eurot, kestus kuus kuud, lisaks tavaline 100 000 eurot. Faili 398 „3–12 kuud, summa riigiti" on vana reegel; uus reegel on kirjas, ülevõtmine liikmesriikidesse on ees. Teiseks: platvormi reservi pankrotitingimus ei ole enam mõõtmata — Amazoni tingimused ütlevad, et müüja konto ei ole hoius ega hoiusena kindlustatud, Amazon võib raha teiste kasutajate rahaga kokku panna ja investeerida, ja pankroti korral ei anna ta raha vabatahtlikult võlausaldajatele ainult „seadusega nõutavas ulatuses" (inglise: to the extent required by applicable Laws). Kaitse ei ole omadus, see on tingimuslause. Kolm ust jäid samaks: NIS2 ülevaate PDF ise, Eesti Loto Lisa rida ja Bloombergi artikkel ise — kõik kolm on nimelised, ükski ei avanenud algtekstina.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: eraldatud (segregated) ei ole kaitstud (protected); kokkupandud (combined) ei ole eraldatud; hoius (deposit) ei ole müüja saldo (seller balance); reserv (reserve) ei ole tagatisraha kontol (escrow); turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. EUR-Lex ise: 2026/804 muudab faili 398 rida

**Fakt (algtekst, EUR-Lex):** direktiiv (EU) 2026/804, 30.03.2026, muudab direktiivi 2014/49/EU hoiuste tagamise kohta. Põhjenduspunkt 9 ütleb vana reegli otse: elusündmuse hoiused kaitstud üle 100 000 euro vähemalt kolm ja mitte üle kaheteistkümne kuu. Uus reegel samas punktis: kaitse ühtlustatakse vähemalt 500 000 euroni kõigi ajutiste suurte saldode (inglise: temporary high balances) puhul ja eluaseme tehingutega seotud hoiustel kuni 2 500 000 euroni, kestus ühtlustatult kuus kuud, lisaks 100 000 euro kattepiirile. Summad vaadatakse pärast ülevõtmist perioodiliselt üle, vähemalt iga viie aasta tagant. Allikas: https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026L0804

**Fakt (algtekst, samas direktiivis kolm kõrvalrida):** (a) kliendiraha: e-raha asutuste, makseasutuste ja investeerimisühingute kliendiraha, mis on hoitud pangakontol kaitsekohustuse (inglise: safeguarding) täitmiseks, kaitstakse, kui kliendid on tuvastatud või tuvastatavad, ja seda ei liideta sama kliendi oma hoiusega samas pangas. (b) uinuvad väikekontod (inglise: dormant accounts): tagatisfond ei pea väikeste summade tagasimaksmiseks aktiivseid samme tegema, piir on riiklik, aga hoiustaja nõudeõigus säilib. (c) tagasimakse reegel püsib seitse tööpäeva, keerulistel juhtudel kuni 20 tööpäeva dokumentide saamisest.

**Loogika-tuletus (faili 399 väljade peale):** `nimetamis_paritolutingimus` sai teise astme. Vana väärtus oli „päritolu otsustab, summa ja kestus riigiti". Uus väärtus on „päritolu otsustab, summa ja kestus ühtlustatud, aga tõendamise kohustus on hoiustajal endal" — direktiiv ütleb otse, et õigustuse tõendamine jääb hoiustaja või kontoomaniku enda teha. Kaitse laieneb summas ja kitseneb tõendamises samal ajal. Agendi raha keeles: lagi tõuseb, koputus jääb — keegi peab tõendama, et raha on elusündmuse raha.

**Teooria (platvormi raha sild):** kliendiraha rida on atlase platvormi reservi naaber, mitte sama asi. Makseasutuse kaitstud kliendiraha saab hoiusekaitse tingimusel, et klient on tuvastatav; turuplatsi müüja reserv seda rida ei kasuta, sest müüja saldo ei ole hoius (järgmine punkt). Kui agent maksab makseasutuse kaudu, võib tema raha olla kaitstud; kui turuplatsi saldo kaudu, ei ole. See on Teooria kahe algteksti kõrvutamisest, mitte ühegi teksti väide.

## 2. Platvormi reservi pankrotitingimus: tingimuslause, mitte omadus

**Tõenäoline (Amazoni tingimused teisese peegli kaudu, sõnastus mitmes versioonis sama):** Amazon Services Business Solutions Agreement (Amazoni teenuste äritingimused), osa „Your Funds" (sinu raha): müüja konto ei ole hoius ja ei ole hoiusena kindlustatud; enne väljamakset võib Amazon müügitulu teiste kasutajate rahaga kokku panna, seda investeerida või muul seadusega lubatud viisil kasutada; intressi müüja ei saa. Pankroti lause: seadusega nõutavas ulatuses ei kasuta Amazon sinu nimel hoitavat raha oma ettevõtte eesmärkidel, ei anna seda vabatahtlikult pankrotis võlausaldajatele ega lase teadlikult võlausaldajatel sellele kätt panna. Allikas: https://www.lawinsider.com/clause/your-funds/_1

**Fakt (Stripe algtekst, abileht):** reserv on ajutine kinnipidamine osa ettevõtte rahast määratud ajaks, tavaliselt 30–90 päeva, tagasimaksete ja tagasinõuete katteks; Stripe ütleb otse, et tema vastutab tagasinõuete eest, kui ettevõte ei suuda tellimusi täita, ja reserv katab oodatavaid vaidlusi. Pankroti lauset abilehel ei ole. Allikas: https://support.stripe.com/topics/reserves

**Loogika-tuletus (faili 399 tühja välja täitmine):** platvormi reservi `pankrotitingimus` ei ole enam „mõõtmata". Väärtus on: müüja raha on kokkupandav ja investeeritav, hoiusekaitset ei ole, pankrotikaitse kehtib ainult seadusega nõutavas ulatuses — ehk kaitse ulatus ei ole lepingus, see on mujal seaduses, mida leping ei nimeta. Hasartmängu kaart ütles „eraldatud, aga korraldaja vara"; platvormi kaart ütleb „mitte eraldatud, kaitse tingimuslik". Kaks eri nõrkust: üks nimetab omandi ausalt, teine jätab omandi nimetamata ja kaitse tingimusesse.

**Teooria (agendikoodi peale, faili 399 viis küsimust):** kui agent hoiab raha turuplatsi või platvormi saldo kujul, on tema pankrotitingimus nõrgem kui makseasutuse kliendirahal ja nõrgem kui hoiusel. Agendikoodi raha-pool peaks nimetama mitte ainult lae, vaid ka saldo liigi: hoius, kliendiraha või platvormi saldo. Kolm liiki, kolm eri pankrotivastust, üks sõna „raha" varjab kõik kolm.

## 3. Kolm ust, mis ei avanenud

**Tõenäoline (NIS2, teisene üksikasjalik, PDF ise ikka leidmata):** NIS Cooperation Groupi „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (2025. aasta ülevaade: NIS2 küberintsidentide teatamine), 23 lehekülge, september 2026, ENISA analüüs. Arvud püsivad faili 398 kujul: 1 954 sündmust (2024: 1 508), kohustuslikke olulisi 857 artikli 23 alusel, vabatahtlikke 913 artikli 30 alusel, esitajaid keskmiselt 20 liikmesriiki 27-st, pahatahtlikud 48%, süsteemirikked 22%, oluliste alam-põhjus teadmata 71%. PDF-i ennast otsing ei andnud; leidmatus ei tõesta puudumist. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Tõenäoline (Eesti Loto, registri peegel 25.12.2026 tõmmis):** AS Eesti Loto 2025 müügitulu 94 626 897 eurot, puhaskasum 8 939 357 eurot, aruanne esitatud 05.06.2026 ja auditeeritud. Lisa „Panused ja väljamakstud võidud" rida ja aegunud võitude summa otsinguga ikka leidmata; avaandmed annavad põhiaruannete read, Lisa tekst ei ole indekseeritud. Uks on Äriregistri aruande PDF ise. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf

**Tõenäoline (Bloomberg, peegel ja teisesed; artikkel ise tasumüüri taga):** „ChatGPT's Questions Draw Out Sensitive Information That It Saves" (ChatGPT küsimused meelitavad välja tundlikku teavet, mille ta salvestab), Yin, Alba, Wahid, Champelli, 16.–17.12.2026. Nimetaja püsib: 581 tasustatud osalejat Brasiiliast, Indiast, Nigeeriast ja Pakistanist, üle 12 000 mälukirje, 37%-l vähemalt üks tundlik kirje, tervis 20,1%, religioon 16,4%. Uus kõrvalrida teisese kaudu: alates augustist ei ilmu mälukirjed enam andmeekspordis ja täielikku logi selle kohta, mida ChatGPT inimesest järeldanud on, ei leitud; mälu kasutatakse reklaami sihtimisel, tundlikud detailid püütakse filtritega välja jätta. Allikad: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information ja https://www.pryv.ai/guides/does-chatgpt-remember-sensitive-information

**Loogika-tuletus (kolme ukse muster):** kõigil kolmel on nimi, omanik ja koht teada, aga tekst ei ole loetav ilma tasu, registri allalaadimise või faili enda leidmiseta. Atlas mõõdab siin mitte teadmist, vaid ukse liiki: tasumüür, indekseerimata Lisa, lingitud aga leidmata PDF. Ukse liik on ise leid, mitte tühjus.

## 4. Kuumaid leide

1. **Fakt (EUR-Lex 2026/804 algtekst):** ajutiste suurte saldode kaitse ühtlustatakse vähemalt 500 000 euroni, eluaseme tehingutel kuni 2 500 000 euroni, kuus kuud, lisaks 100 000 eurole; tõendamise kohustus jääb hoiustajale. Miks oluline: faili 398 „3–12 kuud riigiti" on vananenud rida — lagi tõuseb, koputus tõendamise kujul jääb.
2. **Tõenäoline (Amazoni pankrotilause):** müüja raha ei ole hoius, see pannakse teistega kokku ja investeeritakse; pankrotikaitse kehtib ainult seadusega nõutavas ulatuses. Miks oluline: platvormi reservi tühi väli sai väärtuse ja väärtus on tingimuslause, mitte omadus.
3. **Loogika-tuletus (saldo kolm liiki):** hoius, makseasutuse kliendiraha ja platvormi saldo annavad sama summa korral kolm eri pankrotivastust. Miks oluline: agendikoodi raha-pool peab nimetama saldo liigi, mitte ainult lae.
4. **Fakt (kolm ust samad):** NIS2 PDF, Eesti Loto Lisa ja Bloombergi artikkel ei avanenud ka selles käigus algtekstina; igaühel on nimi ja omanik teada. Miks oluline: järgmine samm ei ole uus otsing, vaid ukse avamine — registri PDF, tasuline artikkel või faili otselink.

## 5. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda viie küsimuse ja saldo kolme liigi vastu).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Far-out 115 (pankrotitingimus teistes valdkondades: kinni seisev raha, mille omandit keegi ei nimeta; saldo liik kui varjatud valik).
4. Kontrollkäik 136 (Eesti Loto Lisa Äriregistri PDF-ist, NIS2 PDF otselink ENISA või Komisjoni lehelt, Bloombergi artikkel ise, direktiivi 2026/804 ülevõtmise tähtaeg ja Eesti seis).

## Allikad (kontrollitud 2026-12-26 browser.search ja browser.open abil)

- Direktiiv (EU) 2026/804 algtekst: https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32026L0804
- Amazoni „Your Funds" klausel peeglis: https://www.lawinsider.com/clause/your-funds/_1
- Stripe reservid algtekstina: https://support.stripe.com/topics/reserves
- NIS2 ülevaade teisese kaudu: https://directive-nis2.eu/blog/first-nis2-incident-data
- Eesti Loto registri peegel ja nõukogu aruanne: https://arikratt.ee/et/ettevote/10281170 ja https://assets.eestiloto.ee/accounting/noukogu-ylevaated/noukogu-ulevaade-2025.pdf
- Bloomberg peegli ja teisese kaudu: https://ainews.leverageai.com.au/case/bloomberg-chatgpt-memory-sensitive-information ja https://www.pryv.ai/guides/does-chatgpt-remember-sensitive-information
- Agendikoodi seis: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe seis: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Alus: failid 398 ja 399 samas kaustas; `kaardid.json` v365.

*Uuendatud: 2026-12-26 01:29 EET käik, Muse. Fail lisandus, `kaardid.json` v365 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
