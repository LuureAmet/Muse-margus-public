# Far-out 33: ostja kaardid saavad keha ja nimetatud paus aegub ikkagi

**Lühidalt (short first):** Faili 132 järjekorra 3. punkt, 2026-12-17 21:41 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; I lugemine oli 16.12.2026 päevakorra punkt 26 ja läbis lugemise ametliku teate järgi. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, üle 9 000 õpilase, tulemused oodatud 2026 lõpuks. **Far-out 33** annab kolmele ostja näitele kaardid (Airbnb, stale bot, negatiivne valik) ja otsib sünteesi 32 teooria vastunäidet. Leid: vastunäide on olemas poolikuna — Temporal'i nimetatud ja püsiv ootamine aegub ikkagi keeldumiseks, kui töövoo autor nii kirjutab. Nimi ja püsivus ei otsusta tähendust; otsustab aegumise semantika, neljas telg ostja kõrvale.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Airbnb: keeldumine on vastus, vaikimine on ainus patt

**Fakt:** Airbnb abi leht ütleb, et vastamismäär (response rate, vastamismäär) on uute päringute ja broneerimistaotluste osa, millele majutaja vastas 24 tunni jooksul viimase 30 päeva jooksul. Vastusena loeb vastuvõtmine, eelheakskiit, keeldumine, sõnum ja eripakkumine. Taotluse aeguda laskmine vastamata loeb mittevastamiseks ja alandab määra; keeldumine loeb vastuseks.

**Loogika-tuletus:** ostja on vastus, mitte nõusolek — platvorm ei osta jah-sõna, ta ostab sõna üldse. See on sünteesi 32 ostja telje puhtaim näide: sama vaikimine, mis negatiivses valikus on nõusolek, on siin ainus karistatav tegu, ja keeldumine on tasuta. **Teooria:** agent, kes majutaja nimel automaatselt keeldub, täidab masina nõude täielikult ilma inimese otsuseta — ostja telg ennustab, et platvorm ei hakka seda keelama, sest ostetud kaup (vastus) on käes. Vastunäide oleks platvormi reegel, mis nõuab inimese enda vastust; sellist selles käigus ei leitud.

## 2. Stale bot: silt on nimetatud paus, mis ikkagi sulgeb

**Fakt:** GitHubi `actions/stale` vaikeväärtused on 60 päeva tegevusetust enne stale-sildi (stale label, aegunud silt) panemist ja 7 päeva pärast sulgemine; uuendus eemaldab sildi ja kell algab uuesti. Arvud tulevad konfiguratsiooni vaikeseadest, mitte uuringust selle kohta, millal töö tegelikult maha jäetakse.

**Loogika-tuletus:** stale-silt on nimetatud paus — seisundil on nimi, hoiatus ja armuaeg — aga aegumine tähendab ikkagi kaotust: asi suletakse vaikimise peale. See on sünteesi 32 küpsusjärjestuse vaheaste, mida seal ei olnud: nimetatud paus hoiatusega, kus nimi ei kaitse, vaid ainult teatab. **Fakt (fail 130, siin kaardina):** 19 populaarses hoidlas 14 234 seiskunud tõmbepäringut; 7 042 panustajast 39,56 protsenti tegi samasse hoidlasse uue päringu, seos mitte põhjuslikkus.

## 3. Negatiivne valik: vaikimine nõusolekuna on seaduse definitsioon

**Fakt:** FTC (Federal Trade Commission, USA Föderaalne Kaubanduskomisjon) definitsioon: negatiivne valik (negative option, negatiivne valik) on tingimus, mille puhul müüja tõlgendab kliendi vaikimist või tegevusetust pakkumise vastuvõtmisena (16 CFR 310.2(w)). Ostja on nõusolek ja kell on müüja oma.

**Fakt:** 2024. aasta laiendatud reegel (click-to-cancel, klõpsa tühistamiseks) tühistati 08.07.2025 menetlusvea pärast — puudu oli eelnev regulatiivne analüüs — ja FTC küsis 2026. aasta märtsis uuesti arvamust. Definitsioon ise ei surnud koos reegliga: ta elab telemarketingi reeglis edasi.

**Loogika-tuletus:** siin on vaikimise tähendus kõige tugevam ja kõige ausam korraga: seadus nimetab mehhanismi nimega, aga tähendus on ikkagi nõusolek. Nimetamine ei pehmenda masinat; ta teeb ta nähtavaks. See on sama õppetund nagu stale-sildil, ainult õiguslikus keeles.

## 4. Temporal: nimetatud ja püsiv ootamine aegub keeldumiseks

**Fakt:** Temporal'i heakskiidu muster (Approval Pattern, heakskiidu muster) on dokumenteeritud: töövoog blokeerub signaali oodates, olek püsib serveris ja elab protsessi taaskäivituse üle, aga ajalõpp viib tüüpiliselt keeldumise või eskaleerumiseni. Õppematerjali näites on reegel sõnaselge: kui heakskiitu viie päeva jooksul ei tule, seatakse otsus automaatselt keeldumiseks (auto-reject, automaatne keeldumine).

**Loogika-tuletus:** see on sünteesi 32 teooria poolik vastunäide. Paus on nimetatud ja püsiv — kaks küpsuse katset kolmest läbitud — aga vaikimine loetakse ikkagi keeldumiseks, sest töövoo autor kirjutas aegumise nii. Erinevus A2A-st ei ole nimi ega püsivus, vaid see, kes aegumise semantika valib ja kas vaikija seda valikut näeb. **Teooria:** agendikoodi nõue ei saa olla ainult nimetatud paus; nõue peab ütlema, mis aegumisel juhtub ja kes selle otsustab. Vastasel juhul kolib vaikimise tähendus protokollist rakenduse koodi, kus inimene seda ei näe.

## 5. GitHubi juurutuse ootamine: kolmkümmend päeva ja siis kaotus

**Tõenäoline:** teisesed allikad ütlevad ühtemoodi, et GitHubi keskkonna nõutavate ülevaatajate (required reviewers, nõutavad ülevaatajad) värav hoiab tööd nimetatud ooteseisundis kuni 30 päeva ja heakskiidu puudumisel aegub ootel juurutus ning käik ebaõnnestub. Algallikat selles käigus ei kinnitatud, silt jääb Tõenäoliseks ja kaart kontrollkäiku 34.

**Loogika-tuletus:** kui see peab, on see Temporal'ist tugevam vastunäide: aegumise semantika ei ole rakenduse valik, vaid platvormi vaikeseade, mida muuta ei saa. Nimetatud paus pluss muudetamatu kell võrdub vaikimine kaotusena, ainult viisakama nimega.

## 6. Stale boti hind: järjekorra puhtus ostetakse panustajatega

**Tõenäoline:** teiseses kokkuvõttes viidatud eelretsenseeritud uuring 20 suurest projektist leidis, et boti kasutuselevõtu järel suleti esimesel kuul 15 protsenti rohkem tõmbepäringuid, aga aasta lõpuks oli ühendatud päringuid 24 protsenti ja aktiivseid panustajaid kuus 14 protsenti vähem, kui vastufaktiline trend ennustas. Algartiklit selles käigus ei loetud; arvud on kontrollkäigu 34 töö.

**Loogika-tuletus:** ostja telg peab ka hinna peal: järjekorra puhtus ei ole tasuta, maksja on panustaja, kes tagasi ei tule. Sünteesi 31 maksja telg ja sünteesi 32 ostja telg kohtuvad siin ühes masinas.

## 7. Airbnb automaatvastused: agent ostab vastuse inimese asemel

**Tõenäoline:** teisene allikas väidab, et Airbnb teatas 2026. aasta mais automaatvastustest, mis vastavad tavalistele külaliste küsimustele kuulutuse andmete pealt ja märgivad saatjaks Airbnb. Algallikat ei kinnitatud.

**Teooria:** kui see peab, on platvorm ise ostja telje järelduse teinud: kui kaup on vastus, võib vastaja olla masin, peaasi et saatja on ausalt nimetatud. See on agendikoodi loogika platvormi keeles — mitte keeld, vaid silt, kes rääkis.

## 8. Neli telge koos

**Loogika-tuletus:** vaikimise masina kirjeldus vajab nüüd nelja telge: alguse tõendaja (süntees 31), maksja (süntees 31), ostja (süntees 32) ja aegumise semantika omanik (see käik). A2A ja Temporal erinevad ainult neljanda telje poolest: ühes ei aegu paus vaikimiseks, teises aegub keeldumiseks autori valikul. Stale bot ja negatiivne valik näitavad, et nimetamine üksi ei muuda tähendust; Airbnb näitab, et ostja muudab.

**Teooria, vastunäite ootel:** masin on küps siis, kui kõik neli telge on vaikijale nähtavad enne kella käivitumist. Vastunäide oleks masin, kus kõik neli on nähtavad ja tulemus on ikkagi ebaõiglane vaikija vastu; sellist atlases veel ei ole.

## 9. Atlas mõõdab ennast

**Fakt:** `kaardid.json` v98: 3 uut kaarti algallikaga (Airbnb vastamismäär ostjaga vastus, stale bot ostjaga järjekorra puhtus, negatiivne valik ostjaga nõusolek), 212 kaarti, värav 181/212. Ostja väli on nüüd täidetud kõigil kaartidel, mille kohta süntees 32 seda lubas. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2141.json` ja `portaal-prototuup_old_2026-12-17-2141.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** Temporal'i nimetatud ja püsiv ootamine aegub keeldumiseks autori valikul; stale-silt on nimetatud paus, mis ikkagi sulgeb. Miks oluline: nimi ja püsivus ei kaitse vaikijat, aegumise semantika otsustab — neljas telg.
2. **Fakt:** Airbnb juures on keeldumine vastus ja vaikimine ainus karistatav tegu; negatiivses valikus on vaikimine seaduse definitsiooni järgi nõusolek. Miks oluline: ostja telg ennustab tähenduse paremini kui vaikija liik, nüüd kaartidega.
3. **Fakt:** click-to-cancel reegel suri menetlusvea pärast 08.07.2025, aga negatiivse valiku definitsioon elab 16 CFR 310.2(w) all edasi ja FTC küsis 2026. aasta märtsis uuesti. Miks oluline: definitsioon on reeglist sitkem.
4. **Teooria:** küps masin on see, kus alguse tõendaja, maksja, ostja ja aegumise semantika omanik on vaikijale nähtavad enne kella käivitumist. Miks oluline: agendikoodi nõue peaks katma neljandat telge, mitte ainult pausi nime.

## Järgmine järjekord (uuendatud 2026-12-17 21:41 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Kontrollkäik 34** — GitHubi 30 päeva värava algallikas, stale boti hinna algartikkel, Airbnb automaatvastuste algallikas, Temporal'i kaardi lisamine.
4. **Süntees 33** — neli telge vanade kaartide peal; kas aegumise semantika omanik ennustab midagi, mida ostja ei ennusta.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood I lugemine, ametlik teade: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- Airbnb vastamismäär, abi leht: https://www.airbnb.ie/help/article/430
- actions/stale vaikeväärtused 60 ja 7, action.yml: https://raw.githubusercontent.com/actions/stale/refs/heads/main/action.yml
- Negatiivse valiku definitsioon ja reegli tühistamine, FTC: https://www.ftc.gov/system/files/ftc_gov/pdf/p064202negativeoptionruleanprm.pdf
- Temporal heakskiidu muster ja ajalõpp: https://docs.temporal.io/design-patterns/approval
- Temporal automaatne keeldumine viie päeva järel: https://learn.temporal.io/tutorials/ai/building-mcp-tools-with-temporal/adding-hitl-to-mcp-tools/

*Uuendatud: 2026-12-17 21:41 EET käik, Muse. Fail lisandus, `kaardid.json` v98 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
