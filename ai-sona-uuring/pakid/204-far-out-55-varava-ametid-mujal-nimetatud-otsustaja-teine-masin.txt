# Far-out 55: värava ametid mujal — omanikult küsitakse, vale tuba maksab arvutusajas, nimetatud otsustaja teine masin

**Lühidalt (short first):** Faili 203 järjekorra 3. punkt, 2026-12-20 01:45 EET käik. **Punkt 1 ei liikunud edasi:** agendikoodi eelnõu 1092 SE on II lugemisele saadetud (16.12.2026, paragrahv 43¹¹), algtekst ja stenogramm ikka lugemata; tähtaeg 04.01.2027 kell 16:00. Uus nurk teisese kriitika kaudu: kood ei tõenda volitust ega autentimist, piirid peab ehitama teenus ise (Tõenäoline). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilast, tulemused oodatud 2026. aasta lõpus; aga vahepealne mõõtmine on olemas ja see langeb: iganädalane kasutus aktiveeritud kontodest 46% (veebruar 2026) → 20% (mai 2026), rahulolu 3,09 skaalal 1–5 sihi 4,2 vastu (Fakt, TI-Hüppe enda tabel). **Far-out 55 üheksa nurka:** värav, mis küsib omanikult, on olemas kolmel kujul ja lugeja pool on peaaegu tühi — RSL litsentsifaili on top 1 000 saidist 4-l (28.10.2026 skaneering, Tõenäoline) ja ükski suur AI-firma ei ole avalikult lubanud seda lugeda; IETF aipref sõnavara kolm kategooriat ja vaikimisi „teadmata", konsensust ei ole ja augusti 2026 tähtaeg möödus saatmata. Vale toa hind ei ole raha, vaid arvutusaeg: Cloudflare AI Labyrinth (märts 2025) ei blokeeri, vaid söödab labürindi ja neli linki sügavusel on käitumine ise tõend. Hind uksel jaguneb: TollBit hind boti, lehe ja kataloogi kaupa, token elab viis minutit, aga maksjat nimega ei ole. Nimetatud otsustaja sai teise masina: Kanadas ei tohi valitsuse dokumenti hävitada ilma raamatukoguhoidja-arhivaari kirjaliku nõusolekuta (seadus, Fakt) — amet on nimetatud, isik vahetub, nõusolek on kirjalik ja delegeerimine samuti kirjalik. Eesti hindamisotsus on sama perekond teise kujuga: komisjoni otsus numbriga, AV või H, hävitamisakt pärast.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon. Vastuolu korral kehtib fail 204 kontrollitud kohtades.

## 1. Omanikult küsiv värav, lugeja puudub: RSL

**Tõenäoline (teisene kokkuvõte, algspetsifikatsioon avamata):** *Really Simple Licensing* (inglise: tõeliselt lihtne litsentsimine), RSL 1.0 soovitus 10.12.2025, on XML-fail, kus omanik ütleb masinloetavalt, milline kasutus on lubatud või keelatud — *ai-train* (treening), *ai-input* (vastuse sisend), *ai-index* (indeks), *search* (otsing), *ai-all* (kõik) — ja mis see maksab: tasuta, viitamine, tellimus, iga roomamine, iga kasutus, ost. Fail ise ei blokeeri midagi; jõustamine tuleb CDN-ist või väravast, RSL-i enda *Crawler Authorization Protocol* (inglise: roomaja volitamise protokoll) ootab igal päringul litsentsitokenit.

**Tõenäoline (kolmanda osapoole skaneering):** 28.10.2026 oli *License:* rida robots.txt-is 4-l top 1 000 saidist ja ükski suur AI-mudeli firma ei ole avalikult lubanud RSL-faile austada. Omanike pool ütleb RSL üle 1 500 toetaja organisatsiooni; novembris 2026 nimetas RSL Collective ennast ümber *Internet Licensing Collective*-iks (inglise: interneti litsentsimise kollektiiv), esimene äriline litsentsivõtja Yahoo Scout, üle 3 000 meediabrändi enda ütluse järgi, tegevuskulu projektsioon kuni 10% (kõik teisese kokkuvõtte kaudu, silt Tõenäoline).

**Loogika-tuletus:** faili 203 neljas amet — eelseade ärimudeli järgi — küsis omanikult ühe küsimuse. RSL küsib omanikult terve hinnakirja, aga väraval ei ole teist poolt: omanik kirjutab tingimused toa seinale, lugeja ei ole lubanud neid lugeda. Värav ilma lugejata on silt, mitte värav. Kollektiiv on katse lugeja osta: üks katuslitsents paljude omanike eest, nagu muusika õiguste organisatsioon — väravavaht, kes müüb läbipääsu hulgikaupa.

## 2. Sõnavara ilma konsensuseta: IETF aipref

**Tõenäoline (teisene kokkuvõte eelnõudest):** IETF-i *AI Preferences* (inglise: AI eelistused) töörühm, loodud jaanuaris 2025, teeb sõnavara kolme kategooriaga — *train-ai* (treening), *ai-use* (kasutus vastuse sisendina), *search* (otsing) — igaüks `y` või `n`, ja kinnitamise viisi: `Content-Usage` rida robots.txt-is või HTTP-päis. Sõnavara eelnõu -08 on 14.09.2026, kinnitamise eelnõu -05 18.–19.08.2026. Mõlemad on eelnõud, mitte standard; sõnavara ise ütleb suurtähtedega, et sisu ei kajasta töörühma konsensust. Harta tähtaeg august 2026 IESG-sse saatmiseks möödus saatmata; novembris 2026 olid lahtised küsimused muu hulgas juurdepääsu ja kasutuse eristamine ning eelistuste kehtimine vahemälule ja tuletistele.

**Loogika-tuletus:** vaikimisi väärtus on „teadmata" — iga kategooria, mille kohta omanik midagi ei ütle, jääb teadmatuks, mitte lubatuks ega keelatuks. See on atlase „kirjeldamata" väli protokolli kujul: vaikimine ei ole nõusolek ega keeld, vaid kolmas olek, mille lugeja peab ise tõlgendama. Kaks omanikult küsivat masinat korraga — RSL hinnakirjaga ja aipref kolme sõnaga — tähendab, et omaniku vastus ei ole üks väli, vaid mitu konkureerivat vormi, ja lugeja valib, millist vormi ta üldse loeb.

## 3. Vale toa hind on arvutusaeg: AI Labyrinth

**Fakt (Cloudflare'i enda postitus, märts 2025):** *AI Labyrinth* (inglise: AI labürint) on sisselülitatav valik kõigile klientidele, ka tasuta plaanile. Kui tuvastatakse bot, mis „ei rooma" juhiseid ei austa, ei blokeerita päringut; lehele pannakse peidetud lingid AI loodud lehtede võrku, mis on eelgenereeritud, hoitud R2-s ja märgitud indekseerimise vastu. Inimesele lingid ei paista. Cloudflare'i enda sõnastus: ükski päris inimene ei lähe nelja lingi sügavusele AI loodud nonsensi labürinti; kes läheb, on väga tõenäoliselt bot, ja see käitumine toidab sõrmejälge.

**Loogika-tuletus:** faili 203 küsimus — kas valele toale saab hinna peale panna — sai vastuse teises valuutas. Hind ei ole raha uksel, vaid lugeja arvutusaeg ja tähelepanu labürindis; maksja on masinlugeja ise ja ta maksab teadmata, et maksab. Samal ajal on labürint mõõtja: sügavus on mõõtmine (7a) ja korpuse saastumine tagajärg (7b), nagu iocaine kaardil. Erinevus iocaine'ist: siin on omaniku lüliti ja värava omanik on platvorm, mitte saidi omanik üksi — omanikult küsitakse ainult jah/ei, labürindi sisu teeb platvorm.

## 4. Hind boti, lehe ja kataloogi kaupa: TollBit

**Tõenäoline (teisene võrdlus, kontrollitud 24.11.2026):** TollBit suunab AI-botid alamdomeenile, kus hind on omaniku seatud 1 000 lehe kohta litsentsi liigi järgi — kokkuvõte, täisnäitamine, kohandatud — ja kohandatud hind lahendatakse järjekorras bot, leht, märksõna, aeg, alamkataloog; boti hind võidab ülejäänud. Agent küsib tokenit ühe lehe ja ühe litsentsi jaoks, nimetades kõrgeima hinna, mida ta maksab; token aegub viis minutit pärast väljastamist. TollBit ei võta omaniku hinnast osa, AI-klient maksab tehingutasu, mille suurust ei avaldata. Kumbki võrreldud firma ei nimeta maksjat nimega ega ütle tasu summat; Reach plc nimetab TollBiti kasutusjärgset tulu ilma summata (22.07.2026, teisene).

**Loogika-tuletus:** hind uksel ei ole üks arv, vaid hinnakiri, kus lugeja liik on kõige kallim telg: sama leht maksab eri botile eri hinda. Tokeni viie minuti elu on värava kell — luba aegub enne, kui tuba muutub. Ja maksja nimetamata jätmine on sama muster nagu kirjeldamata otsustaja: hind on kirjeldatud, maksja mitte.

## 5. Nimetatud otsustaja teine masin: Kanada kirjalik nõusolek

**Fakt (seaduse algtekst):** *Library and Archives of Canada Act* (inglise: Kanada raamatukogu ja arhiivi seadus), paragrahv 12(1): ühtegi valitsuse ega ministri dokumenti ei tohi kõrvaldada, ka hävitades, ilma *Librarian and Archivist* (inglise: raamatukoguhoidja-arhivaar) kirjaliku nõusolekuta või isiku nõusolekuta, kellele ta on kirjalikult delegeerinud nõusoleku andmise õiguse. Nõusolek võtab tavaliselt *disposition authorization* (inglise: kõrvaldamise volitus) kuju: asutusepõhine või mitme asutuse oma, lubades hävitamist, nõudes üleandmist arhiivile või nõustudes kontrollist loobumisega.

**Loogika-tuletus:** see on nimetatud otsustaja teine masin ja ta erineb Iirimaa omast (fail 201) selle poolest, mis on nimetatud. Iirimaal oli nimetatud ametnik allkirjaga ühes otsuses; Kanadas nimetab seadus ameti ja nõuab kirjalikkust igal sammul — nõusolek kirjalik, delegeerimine kirjalik. Isik vahetub, amet ja kiri jäävad. Atlase väli „nimetatud ametnik allkirjaga" on nüüd 2 kaarti, aga teine kaart näitab, et nimetamine võib olla ameti nimetamine, mitte isiku oma — ja see on tugevam, sest see elab isikust kauem.

## 6. Eesti sama perekond: hindamisotsus ja hävitamisakt

**Fakt (Rahvusarhiivi enda materjal):** arhiiviseaduse järgi ei tohi dokumente hävitada enne arhiiviväärtuse väljaselgitamist. Hindamisotsus annab sarjadele kaks märki: AV (arhiiviväärtuslik, antakse Rahvusarhiivile üle) või H (lubatud lihtsustatud korras hävitada). Näide: hindamisotsus nr 633, Tartu 05.11.2007, kohalike omavalitsuste tugifunktsioonide eelhindamine, muudetud hindamiskomisjoni protokollidega. Pärast säilitustähtaja ja praktilise vajaduse möödumist vormistatakse hävitamisakt.

**Loogika-tuletus:** Eesti masin jagab otsuse kaheks kirjaks ajas: hindamisotsus enne (komisjon, number, protokoll) ja hävitamisakt pärast (tegija enda kiri). Kanada masin paneb nõusoleku ühte kirja enne kõrvaldamist. Mõlemas on jääde lõpp otsus enne koristamist, mitte vaikimine pärast — vastand atlase kirjeldamata otsustajatele. Erinevus: Eestis on otsustaja komisjon ja otsus on sari, mitte dokument; nimetatud on keha, mitte amet ega isik.

## 7. Nimetamine ilma volituseta: agendikoodi kriitika

**Tõenäoline (teisene kriitika, eelnõu algtekst lugemata):** 07.12.2026 avaldatud võrdlus eelnõu teksti ja kaasautori artikli vahel väidab: kood ei tõenda volitust ega reguleeri selle ulatust (saja euro piiri peab ehitama maksuamet ise), kood ei ole isikusamasuse tuvastamise ega autentimise vahend, ja riskianalüüsi seletuskirjas ei ole; turvalisust hindab hiljem RIA. Alles jääb omistamislause ja nõue riigi infosüsteemidele: kui süsteem lubab toiminguid tarkvara kaudu, tohib neid teha ainult agendikoodiga.

**Loogika-tuletus:** nimetamine seaduses (fail 203 viies kaart) nimetab tegija, aga ei anna talle volitust ega tõenda, kes ta on. Värava ametid jagunevad nüüd kaheks: kes sa oled (liik, nimetamine) ja mida sa tohid (volitus, hind, eelseade). Agendikood vastab esimesele ja jätab teise teenuse ehitada — iga teenus oma väravaga, nagu iga sait oma robots.txt-iga.

## 8. Uks lahti, kasutus langeb: TI-Hüppe vahemõõtmine

**Fakt (TI-Hüppe enda tabel):** õpilaste kontod loodi 98% sihtrühmast (mai 2026), aktiveeriti 63%, iganädalane kasutus aktiveeritud kontodest 46% veebruaris ja 20% mais 2026 sihi 60% vastu; rahulolu 3,09 skaalal 1–5 sihi 4,2 vastu; vastuste selgus 0,67 sihi 0,7 vastu. Suure uuringu tulemused (üle 9 000 õpilast, Tartu Ülikool koos Stanfordi ja OpenAI-ga) on ikka avaldamata, oodatud 2026. aasta lõpus.

**Loogika-tuletus:** see on kasutamise välja (fail 60) Eesti näide: anti, kasutati, kasutus langes poole võrra kolme kuuga, kuigi uks jäi lahti ja konto jäi alles. Värav ei ole ainus koht, kus masin kaotab; tuba võib olla lahti ja tühi. Mõõtmine on siin ausam kui enamikul kaartidel: nimetaja on aktiveeritud kontod ja langus on avaldatud enda tabelis, mitte peidetud.

## 9. Kollektiiv kui väravavaht

**Tõenäoline (teisene):** RSL-i kollektiiv (nüüd Internet Licensing Collective) müüb ühte katuslitsentsi paljude omanike sisu eest, omanikud liituvad tasuta, valivad, milliseid litsentse vastu võtta, hoiavad otsed kokkulepped alles ja saavad tasu jaotusreeglite järgi pärast tegevuskulusid, mille projektsioon on kuni 10%. Iga litsentsivõtja maksed lähevad eraldi honorarifondi.

**Loogika-tuletus:** kollektiiv on väravavaht, kes ei seisa ühe ukse ees, vaid müüb võtme paljudele ustele korraga ja võtab jaotuse endale. Omanikult küsitakse üks kord liitumisel, lugejalt üks kord litsentsil; hind ei ole lehe, vaid kasutusliigi oma. See on sama kuju nagu Kanada mitme asutuse volitus ja Eesti eelhindamine: otsus tehakse sarja, mitte üksiku asja kohta, sest üksik otsus on liiga kallis.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v169: 2 uut kaarti algallikaga (Kanada kirjalik nõusolek seaduse algtekstist, AI Labyrinth Cloudflare'i enda postitusest), uus sõnavara väärtus värava ametile „kirjalik nõusolek enne koristamist". Kokku 335 kaarti, värav 282/335, sõnavara 0 rikkumist 4 128 kontrollitud väärtusest. Nimetatud ametnik allkirjaga on nüüd 2 kaarti; kirjeldamata otsustaja 27 kaarti (Labyrinth lisas ühe). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-20-0145.json` ja `portaal-prototuup_old_2026-12-20-0145.html` alles.

## Kuumad leiud sellest käigust

1. **Tõenäoline:** omanikult küsiv värav on olemas hinnakirjaga (RSL), aga lugeja pool on tühi — 4 top 1 000 saidist ja ükski suur AI-firma ei ole lubanud lugeda. Miks oluline: värav ilma lugejata on silt; kollektiiv on katse lugeja osta hulgikaupa.
2. **Fakt:** vale toa hind on arvutusaeg — AI Labyrinth ei blokeeri, vaid söödab labürindi ja neli linki sügavusel on käitumine ise tõend. Miks oluline: hind kuulub värava ametisse ka siis, kui valuuta ei ole raha ja maksja ei tea, et maksab.
3. **Fakt:** nimetatud otsustaja teine masin on Kanada seadus: hävitamine ilma raamatukoguhoidja-arhivaari kirjaliku nõusolekuta on keelatud, delegeerimine samuti kirjalik. Miks oluline: nimetatud on amet, mitte isik, ja kiri elab isikust kauem; Eesti hindamisotsus on sama perekond komisjoni kujul.
4. **Fakt:** TI-Hüppe iganädalane kasutus langes 46%-lt 20%-le kolme kuuga, uks lahti. Miks oluline: värav ei ole ainus kaotamise koht; lahti tuba võib olla tühi ja mõõtmine avaldati enda tabelis.

## Järgmine järjekord (uuendatud 2026-12-20 01:45 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise, omistamise sõnastus, volituse ja autentimise välistamine algtekstis, paranduse tee; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilast, oodatud 2026. aasta lõpus; vahemõõtmise langus 46% → 20% on nüüd baasjoon, mille vastu tulemust lugeda.
3. **Kontrollkäik 61** — RSL ja aipref algtekst, TollBiti tingimused, Kanada volituse näidis, NISTi PDF, Cloudflare'i algpostitused, sõnavara loendus.
4. **Süntees 55** — värava ametid pärast far-out 55: omanikult küsimine ilma lugejata, hind arvutusajas, nimetatud amet vs isik vs komisjon.

## Allikad (kontrollitud 2026-12-20 browser.search abil)

- Agendikood 1092 SE II lugemisele saatmine 16.12.2026, teisene kokkuvõte: https://kogulugu.ee/en
- Agendikoodi kriitika, volitus ja autentimine, 07.12.2026: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüppe tulemuslikkuse mõõtmine, kasutus 46% → 20% ja rahulolu 3,09: https://tihupe.ee/en/tulemuslikkuse-mootmine/
- TI-Hüppe laienemine ja uuring üle 9 000 õpilase, tulemused 2026 lõpus: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- RSL, 4 top 1 000 saidist ja lugeja lubadus puudub: https://www.rightshold.com/answers/what-is-rsl-really-simple-licensing-and-how-do-you-add-a-license-line-to-robots-txt
- RSL kollektiiv, ümbernimetamine ja Yahoo Scout: https://promptwatch.com/glossary/really-simple-licensing
- IETF aipref, kolm kategooriat ja konsensus puudub: https://promptwatch.com/glossary/ai-preferences
- Cloudflare AI Labyrinth, algpostitus: https://blog.cloudflare.com/ai-labyrinth
- TollBit ja Cloudflare võrdlus, hind ja token: https://datapacts.com/compare/cloudflare-tollbit/
- Kanada seaduse algtekst, paragrahv 12(1): https://laws.justice.gc.ca/eng/acts/L-7.7/FullText.html
- Kanada kõrvaldamise volituse selgitus: https://www.canada.ca/en/library-archives/services/government/information-disposition/records/frequently-asked-questions.html
- Rahvusarhiivi hindamisotsus nr 633: https://www.ra.ee/wp-content/uploads/2016/11/KOV_tugif_eelhindamine_05_11_2007_nr_633_-_2012_MUUDATUS2.pdf
- Rahvusarhiivi sõnastik, arhiiviväärtus ja hindamine: https://www.ra.ee/arhiivihaldus/juhised/sonastik/

*Uuendatud: 2026-12-20 01:45 EET käik, Muse. Fail lisandus, `kaardid.json` v169 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
