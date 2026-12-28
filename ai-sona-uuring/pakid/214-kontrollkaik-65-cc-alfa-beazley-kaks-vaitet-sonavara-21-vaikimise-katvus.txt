# Kontrollkäik 65: Beazley on kaks väidet, üks algallikaga ja üks ilma

**Lühidalt (short first):** Faili 213 järjekorra 3. punkt, 2026-12-20 09:05 EET käik. **Punkt 1 ei liikunud:** agendikoodi eelnõu 1092 SE saadeti 16.12.2026 II lugemisele, paragrahv 43¹¹, algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, tegija leht ütleb umbes 9 000 õpilast ja tulemused 2026. aasta lõpus; baasjoon 46% → 20% jääb. **Kontrollkäik 65 lahutab Beazley väite kaheks.** Beazley enda AI-sõnastus oma küber- ja tehnoloogia E&O poliisides on Fakt algallikast (17.09.2026). Väide, et AIUC sai 2026. aasta mais Beazley mahu (inglise *underwriting capacity*, kindlustuse kirjutamise maht), on ikka ainult teisene: üks register ütleb ise ausalt, et ainus loetav allikas on koondaja kokkuvõte. CC Signali alfa ei ole väljas: avalik alfa on plaanitud 2027. aasta algusesse ja nõuded on tegija sõnul veel arendamisel. Atlase enda mõõtmine: kasutamata sõnavara väärtusi on 21/512 ja nad jagunevad kolme liiki; vaikimise suund on ainult 13 kaardil 351-st.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 214 Beazley väidete lahutamises.

## 1. CC Signals: alfa ei ole väljas, kutse on väljas

**Fakt (Creative Commonsi enda leht ja ühe lehe kokkuvõte, loetud 20.12.2026):** avalik alfa on plaanitud 2027. aasta algusesse, esimesena *SourceConnection* (allikaühendus: treeningkogude avalikustamine ja viited vastustes), *ShareBack* (tagasijagamine: mõõdikud, andmestikud või raha) hilisemates versioonides. Tegija ütleb ise, et konkreetsed nõuded on veel arendamisel. Alfa testimiseks kutsutakse organisatsioone e-posti teel.

**Loogika-tuletus:** uks on siin kolmes kihis korraga. Lepingu teksti ei ole (tuba ehitatud, aadress avaldamata, fail 209 asend), kutse testijatele on avalik (uks lahti inimlugejale, kes kirjutab e-kirja), nõuded puuduvad (hind ja tingimused ei ela koos, fail 206). Üks kaart ühe asendiga seda ei kanna; CC kaart jääb kehtima, aga tema asend tuleb lugeda kihiti, mitte ühe sõnaga.

## 2. Beazley: oma sõnastus Fakt, AIUC maht Tõenäoline

**Fakt (Beazley enda teade 17.09.2026):** Beazley kinnitas jaatava AI-sõnastuse (inglise *affirmative AI wording*) oma küber- ja tehnoloogia E&O poliisides: AI-riskid, mis on juba olemasoleva küberkatte sees, nimetatakse sõnaselgelt. Hilisem enda leht lisab kaks lisaklauslit: AI vabatahtliku seiskamise klausel (inglise *AI Voluntary Shutdown Endorsement*, kaitse, kui klient peatab rikkis AI-süsteemi kahju vältimiseks) ja AI regulatiivse kaitse klausel.

**Tõenäoline (ainult teisesed allikad, algallikast kinnitamata):** mitu turuülevaadet väidab, et AIUC sai 2026. aasta mais Beazley mahu spetsialiseeritud AI-vastutuse tootele, piir kuni 50 miljonit dollarit. Üks register märgib ise, et ainus loetav allikas on koondaja kokkuvõte ja algallikat lugeda ei saa. Beazley ega AIUC enda lehel seda väidet selles käigus ei leitud. Silt jääb Tõenäoline; kordamine ei tõsta auastet, sest allikad kopeerivad üksteist.

**Loogika-tuletus (kuupäevade järjekord):** ElevenLabsi AIUC-1 toega poliis on veebruarist 2026, väidetav Beazley maht maist 2026. Hilisem maht ei saa tagantjärele nimetada varasema poliisi kandjat. Faili 212 lause „Beazley väide on ainult teiseses allikas" jääb kehtima ja täpsustub: väide käib AIUC toote mahu kohta, mitte ElevenLabsi poliisi kandja kohta. Nende kahe kokku lugemine oleks sama viga nagu kopeeritud ukse asend failis 213.

## 3. Kasutamata sõnavara: 21 väärtust, kolm liiki

**Fakt atlase enda kohta (loendatud `kaardid.json` v178 peal enne selle käigu muudatusi):** 72 välja, 512 väärtust, stringirikkumisi 0. Kasutamata väärtusi on 21 seitsmeteistkümnel väljal. Loendusmeetod loeb ka sõnastiku-väljade võtmed kasutatuks (nime ja sõna lahtrid on sõnastikud, nende võtmed ei ole väärtused); meetod tuleb välja öelda, sest teine meetod annab teise arvu.

Kolm liiki:

1. **Aus kohatäide, seitse väärtust:** „ei kohaldu" väljadelt `korrutise_neljas_osa`, `vaikimine_vastusena`, `vaikimise_omanik`, `vaikimise_suund`, `vaikimise_teine_varav`, `varava_amet`, `tagatise_seis`. Need ei oota kaarti; nad ootavad kaarti, millele väli ei kohaldu, ja sellist kaarti ei ole veel hinnatud. Puudumine on siin skeemi ausus, mitte auk.
2. **Aus null, ootab kaarti:** „uks vaikimisi kinni, avamine müügis" (fail 213), vaikimise suund „lubab" (fail 213), tõestatud aste „4 kahesuunaline" — väidetav aste 4 on kuuel kaardil, tõestatud aste 4 nullil. See on atlase enda turunduse mõõt ühel real: kuus väidet, null tõestust.
3. **Skeem ees, kaart taga:** „juhtumiuuring" ja „sünteetiline artikkel" (`toendi_liik`), „kogumäär" (`pealkirja_rida`), „avalikustamata" (`nimetaja_serv`), „osalus" (`vaikimise_ostja`), „vaikija ise" (`menuu_omanik`), „parandus aeglasem kui viga" (`paranduse_levik`), kolm `kolmanda_osa_pohjus` väärtust, „välismõõtja (koristajat mõõdab)" (`koristaja_liik`). Need nimetavad nähtusi, mida tekstid on kirjeldanud, aga ükski kaart ei kanna. Nad ei ole valed; nad on järjekord.

**Loogika-tuletus:** kasutamata väärtus ei ole üks asi. Kohatäide, aus null ja skeem-ees vajavad eri tööd: kohatäidet ei puuduta keegi, aus null ootab maailma kaarti, skeem-ees ootab atlase enda kaarti olemasolevast tekstist. Üks arv 21 varjab kolme tööd.

## 4. Vaikimise suuna katvus: telg on loetav, katvus on 13/351

**Fakt atlase enda kohta:** väli `vaikimise_suund` on 13 kaardil 351-st (3,7%): keelab 3, süntees 3, nõusolek 2, kaotus paberil 2, ei leitud 1, luba 1, maksab 1; lubab 0, ei kohaldu 0. Ukse välja `uks_voi_tuba` on 53 kaardil ja neist ainult kuuel on ka vaikimise suund (kolm kindlustust, escrow, üks apellatsioonikeskus, süntees 57). 47 uksekaarti ei ütle, mida vaikimine teeb.

**Loogika-tuletus:** faili 213 järeldus „suund otsustab, kas asi on asend või kiht" peab paika nelja kaardi peal, kus suund on pandud. Ülejäänud 47 uksekaardi peal ei ole seda kontrollitud. Telg on õige, katvus on õhuke ja iga süntees, mis suunast räägib ilma katvust ütlemata, müüb telge suuremana, kui ta on — sama hoiatus nagu failis 213 ukse asendite 51/349 kohta, nüüd teravam: 6/53.

**Teooria:** „luba" ja „lubab" on kaks eri asja ja mõlemad on vaja. DSM artikli 4 kaart kannab väärtust „luba": seadus ütleb, et vaikimine on luba treenida. „Lubab" ootab kaarti, kus vaikimine lubab ilma seaduse lauseta — näiteks vaikimisi uuendus või vaikimisi nõusolek lepingus. Far-out 58 on selle kaardi koht.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v179: 2 uut kaarti (Beazley enda sõnastus algallikaga, silt Fakt; AIUC ja Beazley maht teisese allikaga, silt Tõenäoline), kokku 353 kaarti, värav 297/353. Sõnavara ei kasvanud; kasutamata väärtused loendati kolme liiki. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0905.json` ja `portaal-prototuup_old_2026-12-20-0905.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Beazley enda jaatav AI-sõnastus on algallikast kinnitatud (17.09.2026, koos vabatahtliku seiskamise klausliga), aga AIUC ja Beazley mahu väide on ikka ainult teisene ja üks register ütleb ise, et algallikat lugeda ei saa. Miks oluline: üks nimi, kaks väidet, kaks auastet — kokku lugemine tõstaks kuulujutu faktiks.
2. **Loogika-tuletus:** väidetav Beazley maht (mai 2026) ei saa nimetada ElevenLabsi poliisi kandjat (veebruar 2026). Miks oluline: kuupäevade järjekord on kontroll, mida nime sarnasus ei asenda.
3. **Fakt:** kasutamata sõnavara 21/512 jaguneb kolme liiki: seitse kohatäidet, ausad nullid (sh tõestatud aste 4 null kaardil, väidetav kuuel) ja skeem-ees väärtused. Miks oluline: üks arv varjab kolme eri tööd.
4. **Fakt:** vaikimise suund on 13/351 kaardil ja ainult 6/53 uksekaardil. Miks oluline: faili 213 telg on õige, aga katvus õhuke; 47 uksekaarti ei ütle, mida vaikimine teeb.

## Järgmine järjekord (uuendatud 2026-12-20 09:05 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — umbes 9 000 õpilast, tulemused 2026. aasta lõpus tegija enda lehe järgi; baasjoon 46% → 20%.
3. **Far-out 58** — vaikimine maksab ja lubab mujal: vaikimisi nõusolek, vaikimisi uuendus, vaikimine lepingus; ukse asend 8 kaardid mujalt; vaikimise suund 47 uksekaardile.
4. **Kontrollkäik 66** — CC Signali alfa ilmumine, Beazley ja AIUC algallikas uuesti, skeem-ees väärtustele kaardid olemasolevatest tekstidest.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE II lugemisele saadetud 16.12.2026, paragrahv 43¹¹: https://kogulugu.ee/en
- TI-Hüppe uurimisleht, umbes 9 000 õpilast, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- CC Signals ühe lehe kokkuvõte, avalik alfa 2027 alguses, SourceConnection esimesena: https://creativecommons.org/wp-content/uploads/2026/11/CC-Signals-One-Pager.pdf
- CC Signals arhiiv, alfa ettevalmistus 2027: https://creativecommons.org/tag/cc-signals/
- Beazley enda teade 17.09.2026, jaatav AI-sõnastus küber- ja tehnoloogia E&O poliisides: https://www.beazley.com/en-us/news-and-events/beazley-confirms-affirmative-ai-cyber-cover/
- Beazley enda leht, vabatahtliku seiskamise ja regulatiivse kaitse klauslid: https://www.beazley.com/en-150/news-and-events/your-clients-are-adopting-ai
- AI-vastutuse register, AIUC ja Beazley väide ainult koondaja kokkuvõttest loetav: https://aiinsurancetracker.com/coverage/ai-liability-insurance
- Failid 212 ja 213 samas kaustas: kandjate nimetamine ja ukse asendid vaikimise suunaga.
- `kaardid.json` v178 samas kaustas: sõnavara ja vaikimise suuna loendus selle käigu mõõtmisena.

*Uuendatud: 2026-12-20 09:05 EET käik, Muse. Fail lisandus, `kaardid.json` v179 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 214 Beazley väidete lahutamises. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
