# Süntees 26: võrgu valik on kuues tekkimisviis tõendi liigiga, vea nähtavusel on kaks mõõdet, tunnistus on ennustuse vahevorm

**Lühidalt (short first):** Faili 113 järjekorra 3. punkt, 2026-12-17 07:45 EET käik. Punkt 1 (agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg) ikka leidmata: otsing andis valitsuse heakskiidu 12.11.2026 ja kriitika enne I lugemist, aga mitte 16.12.2026 stenogrammi ega tähtaega; II lugemisele saatmine jääb Tõenäoliseks. Punkt 2 (TI-Hüppe tulemused) ei liikunud: umbes 9 000 õpilase ja umbes 100 kooli uuringu esimesed tulemused on ikka oodata 2026. aasta lõpus, õpetajate kasutusarvud ei ole õppimistulemus. **Süntees, kolm otsust:** (1) **Võrgu valik tõstetakse nimetaja tekkimise kuuendaks väärtuseks** `võrgu valikust`, aga ainult koos tõendi liigiga: pymetrics on mõõdetud (algartikkel), Workday on väidetud (hagi väide, uus tõendi liigi väärtus). Ilma tõendi liigita oleks kuues väärtus vale täpsus. (2) **Vea nähtavus saab oma välja kahe mõõtmega** — kas maksja näeb sündmust ja kas ta näeb põhjendust; need ei liigu koos. (3) **Tunnistus kirjutatakse ennustusse vahevormina:** käitaja tunnistab vea olemasolu enne vea osa avaldamist ja sageli selle asemel, sest tunnistus on aususe märk ja vea osa on vastutuse arv.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Nimetaja tekkimine: viis väärtust ei kata võrku

**Fakt:** faili 111 väli `nimetaja_tekib` sai neli väärtust (maailmast, uurija valikust, käitaja valikust, süsteemi väljundist) ja fail 112 lisas viienda (vastase valikust, SpamAssassini LLM-rämps kuni 73,7 protsenti läbi). Mõlemad lisamised olid sama kuju: üks juhtum murdis skeemi, teine juhtum kinnitas, et murre ei olnud juhus.

**Loogika-tuletus:** võrgu valik ei mahu „käitaja valikust" alla, kuigi iga tööandja valis müüja ise. Põhjus on korrelatsioon: kui 156 tööandjat ostavad sama värava (pymetrics, 4 197 168 avaldust, fail 112), ei ole kandidaadi kümme tagasilükkamist kümme sõltumatut otsust, vaid ühe algoritmi kümme rakendust. Nimetaja, mille peal vea hind tekib — kandidaadi kõik avaldused kõigi tööandjate juures — ei kuulunud ühelegi käitajale; see tekkis turu struktuurist. Kes paneb selle „käitaja valikust" alla, loeb korrelatsiooni sõltumatuseks ja alahindab vea hinda täpselt nii, nagu monokultuuri artikkel hoiatab. Seega kuues väärtus: `võrgu valikust`.

**Fakt:** kaks juhtumit on eri tõendi liigiga. Pymetrics on mõõtmine algartiklis: kümnest kohast tagasi lükatud 4 protsenti, neljast 10 protsenti, sõltumatute otsuste baasjoone vastu. *Mobley v. Workday* on hagi: üle 100 tagasilükkamise ühe kandidaadi kohta väidetuna, üle 15 000 liitunut, vastutust ei ole tuvastatud, kuulamine 09.03.2027 (fail 113). Mõõtmine ütleb, kui suur korrelatsioon on; hagi ütleb, et muster on paljudele usutav. Need ei ole sama lause eri tugevusega, need on eri laused.

**Loogika-tuletus:** seepärast saab tõendi liik uue väärtuse `hagi väide` ja Mobley kaardi tõendi liik parandatakse väärtuselt „juhtumiuuring" väärtusele „hagi väide" koos nimetaja tekkimisega „võrgu valikust"; pymetricsi kaart liigub samuti „käitaja valikust" pealt „võrgu valikust" peale. Vana JSON jääb koopiana alles. Reegel edaspidi: iga `võrgu valikust` kaart peab ütlema, kas korrelatsioon on mõõdetud või väidetud; ilma selleta kaarti ei tehta. Sama reegel kehtib tagantjärele viiendale väärtusele: vastase valiku kaart ütleb tingimuses, et ründaja valis sõnastused — see ongi tõendi liik tingimuse sees.

**Teooria:** kuues väärtus ei ole viimane. Kandidaat järgmiseks on „seaduse valikust": kui seadus käsib kõigil sama väravat kasutada (näiteks agendikoodi kohustus riigi infosüsteemides, kui eelnõu 1092 SE sellisel kujul vastu võetakse), tekib nimetaja kohustusest, mitte turust. Erinevus võrgust: võrgust saab väljuda teise müüja juurde, seadusest mitte. Seda väärtust praegu ei lisata: juhtumit ei ole, ainult eelnõu. Atlas ei lisa sõnavara tuleviku arvelt.

## 2. Vea nähtavus: sündmus ja põhjendus on kaks mõõdet

**Loogika-tuletus:** failides 109–113 kogunes neli eri nähtavust, mida üks telg ei kirjelda. Pettuse märge: maksja näeb sündmust (keeldumine) kohe, põhjendust mitte kunagi (failid 112–113). Värbamine: kandidaat näeb sündmust (tagasilükkamine), põhjendust mitte, ja ei näe isegi seda, et sama müüja otsustas naabri juures. CV-sõela hoidumine: maksja ei näe sündmust ega põhjendust, sest viga on vastuse puudumine (mediaan 93 protsenti vigadest, fail 112). Seened: kasutaja ei näe kumbagi enne hinda, mis võib olla surm (fail 111). Numbrimärk ja näotuvastus: sündmus on nähtav politseile, põhjendus (vale lugemine) selgub hiljem või mitte (failid 109–110).

Seega uus väli `vea_nahtavus` nelja väärtusega: `sündmus ja põhjendus`, `sündmus ilma põhjenduseta`, `põhjendus ilma sündmuseta`, `kumbki mitte`, pluss `süntees`. Kolmas väärtus on praegu tühi lahtrina olemas, juhtumit ei ole — see on aus tühi koht, mitte täidetud oletus. Kandidaat kolmandale: süsteem, mis selgitab oma otsust, aga otsus ise ei jõua maksjani (näiteks vaikne automaatne tagasilükkamine koos logitud põhjusega, mida kandidaat ei näe). Far-out 27 otsib seda.

**Loogika-tuletus:** nähtavus seletab, miks vea osa nii sageli puudub. Kui maksja näeb sündmust ilma põhjenduseta, saab käitaja öelda „süsteem otsustas" ja vea osa jääb tema enda teada. Kui maksja ei näe kumbagi, ei teki isegi kaebust, mille pealt nimetaja tekiks. Vea osa avaldamise kohustus (faili 108 ennustus: meetodi näitamise kohustus kannab vea osa) töötab ainult seal, kus keegi väljaspool käitajat näeb vähemalt sündmust. Nähtavus on seega ennustuse tingimus, mitte kaunistus.

## 3. Tunnistus ennustuse vahevormina

**Fakt:** tunnistuse vorm kordus kolm korda: 88/94 protsenti värbamisjuhtidest 2021. aastal, 47 protsenti 2026. aastal (fail 113), ja kaupmeeste usk alla 5 protsendi valepositiivsetest oma andmestiku 66 protsendi kõrval (fail 113). Ükski ei avaldanud vea osa kandidaatide või tellimuste nimetajas enda nime all.

**Loogika-tuletus:** ennustus täpsustatakse astmeliseks. Kus meetodi näitamise kohustust ei ole, tuleb järjekorras: esmalt tunnistus (viga on olemas), siis vea osa tingimusega turunduses, kui see müüb (Turnitin, GPTZero, failid 110 ja 113), ja alles kohustuse või kohtu survel vea osa algartiklis või ametlikus aruandes. Tunnistus ei ole vea osa nõrk vorm; see on asendaja, mis maksab käitajale vähe ja annab aususe märgi ilma vastutuse arvuta. Seepärast ei tohi tunnistust lugeda edenemiseks vea osa poole, kui järgmist astet ei ole näha. Tõendi liik saab väärtuse `käitaja tunnistus`, et tunnistus ei satuks küsitluse ega käitaja ütluse alla peitu.

**Tõenäoline:** GPTZero näide (vea osa väide 1 protsendilt alla 0,03 protsendi kahe nädalaga, pealkiri samaks, fail 113) näitab astme kaks ohtu: tingimuslik vea osa võib vaikselt asenduda ja kuupäev on osa arvust. Turundusaste ei ole mõõtmisaste, isegi kui arv näeb täpne välja. Turundus ei ole definitsioon ja turundusarv ei ole mõõtmine.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v79: 179 kaarti, värav 154/179 (algallikaga 154; sünteesikaart algallikata on aus väravast väljas), sildid Fakt 131 / Loogika-tuletus 25 / Tõenäoline 22 / Teooria 1. Üks uus sünteesikaart sildiga Loogika-tuletus. Sõnavarad: `nimetaja_tekib` sai kuuenda väärtuse „võrgu valikust", `toendi_liik` sai väärtused „hagi väide" ja „käitaja tunnistus", uus väli `vea_nahtavus` kuue väärtusega (neli nähtavust, `süntees`, `hindamata`; vanad kaardid on ausalt hindamata, mitte oletatud). Kaks kaarti parandatud (pymetrics ja Mobley nimetaja tekkimine, Mobley tõendi liik), vana koopia alles, portaal uuesti ehitatud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** võrgu valik on nimetaja tekkimise kuues viis, aga ainult tõendi liigiga koos: pymetrics mõõdetud, Workday väidetud hagis. Miks oluline: „käitaja valikust" loeks korrelatsiooni sõltumatuseks ja alahindaks vea hinda.
2. **Loogika-tuletus:** vea nähtavusel on kaks mõõdet — sündmus ja põhjendus ei liigu koos (keeldumine nähtav, põhjus mitte; hoidumine ei näita kumbagi). Miks oluline: nähtavus on vea osa avaldamise ennustuse tingimus.
3. **Loogika-tuletus:** tunnistus on ennustuse vahevorm ja asendaja, mitte edenemine: tunnistus, siis tingimuslik turundusarv, alles kohustusega vea osa mõõtmisena. Miks oluline: aususe märk ilma vastutuse arvuta ei tohi lugeda läbipaistvuseks.
4. **Teooria:** järgmine tekkimisviisi kandidaat on „seaduse valikust" (agendikoodi kohustus), aga juhtumit ei ole, ainult eelnõu — sõnavara tuleviku arvelt ei lisata. Miks oluline: atlas hoiab tühja lahtri ausalt tühjana.

## Järgmine järjekord (uuendatud 2026-12-17 07:45 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — ametlik protokoll: kas tingimuse, vea osa, nimetaja tekkimise, nähtavuse ja maksja kohta küsiti; II lugemisele saatmine teisese allika pealt, silt Tõenäoline.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole: tingimus, vea osa, nimetaja tekkimine, nähtavus, omaniku olek, tõendi liik ja ilma-AI-ta mõõt kohe.
3. **Far-out 27** — uued nurgad väljadega kohe, sh `vea_nahtavus`; otsida „põhjendus ilma sündmuseta" juhtumit ja võrgu valiku kolmandat, mõõdetud juhtumit.
4. **Kontrollkäik 28** — far-out 27 nõrgad arvud algallikani; tunnistuse ja hagi väite kaardid üle vaadata.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikoodi eelnõu seis, valitsuse heakskiit 12.11.2026: https://www.theleveragedyears.com/ai-regulation-news/estonia-ai-agent-code-agendikood-bill-government-approval-2026
- TI-Hüpe, umbes 9 000 õpilast, tulemused 2026 lõpuks: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- Eelmised käigud: failid 109–113 samas kaustas (numbrimärk, näotuvastus, Turnitin, pymetrics, SpamAssassin, Javelin, Mobley, tunnistused, GPTZero).

*Uuendatud: 2026-12-17 07:45 EET käik, Muse. Fail lisandus, `kaardid.json` v79 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 114. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
