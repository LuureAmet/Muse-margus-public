# Kontrollkäik 38: SSA algallikas käes, TsÜS algtekst käes, sõnavara võlg loendatud

**Lühidalt (short first):** Faili 145 järjekorra 3. punkt, 2026-12-18 07:13 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE I lugemine läbitud 16.12.2026, stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 18.12.2026; Riigikogu pressiteade kinnitab I lugemise läbimise, tähtaega ei nimeta). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026 lõpuks (Eurydice kokkuvõte 04.12.2026). **Kontrollkäik 38** sulgeb faili 145 kaks lahtist kohta ja loendab sõnavara võla. SSA vale surma arv sai algallika ja sildi **Fakt**. TsÜS § 125 sai Riigi Teataja algteksti; VÕS § 632 algtekst jäi ikka leidmata, seega kaardi silt jääb **Tõenäoline**. Facebooki Meta algallikas jäi kolmandat korda leidmata. Sõnavara audit leidis 27 kaarti, mille väärtus ei olnud sõnavaras kirjas — võlg oli atlase enda, mitte maailma oma.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. SSA vale surm: algallikas kinnitab, lisab dokumenteerimatuse

**Fakt:** SSA peainspektori audit *Beneficiaries Incorrectly Recorded as Deceased* (Audit 032311, pressiteade 02.07.2026) ütleb algallikana: SSA pani 2025. kalendriaastal Death Master File'i umbes 5,6 miljonit surmakirjet ja hiljem selgus, et 12 504 neist ehk 0,22% olid valed. Faili 145 arv ja nimetaja pidasid täpselt; silt tõuseb Tõenäoliselt Faktiks. Allikas: oig.ssa.gov (allpool).

**Fakt:** audit lisab teise mõõdu, mida failis 145 ei olnud: aastate 2020–2024 juhuvalimis jätsid ametnikud 45% parandatud valede surmakirjete puhul dokumenteerimata, miks surm algselt kirja pandi või miks see eemaldati, kuigi ametipoliitika nõuab seda. Valede kirjete kaks allikat auditi järgi: ametniku sisestusviga (vale number õigest surmateatest) ja vale surmateade ise (esindaja, sugulane, teine ametkond, pank).

**Loogika-tuletus:** automaatse teataja viga ei ole ainult määr 0,22%, vaid ka paranduse jälg: peaaegu pooltes parandustes ei tea süsteem ise, kust viga tuli. Agendikoodi jaoks on see sama küsimus kui atlase vea nähtavus: kui agent peatab toimingu vale surma peale ja keegi ei kirjuta põhjust, ei saa järgmine agent samast veast õppida. Teataja, tõend ja vale teate hind vajavad neljandat: paranduse põhjuse kirje.

## 2. TsÜS § 125 algtekst käes, VÕS § 632 ikka teisene

**Fakt:** Riigi Teataja ingliskeelne algtekst kinnitab: volitus lõpeb muu hulgas esindatava surmaga (§ 125 lg 2 p 9) ja volitus ei lõpe esindatava surmaga, kui esindamise aluseks olev käsundusleping ei lõpe (§ 125 lg 3). Faili 145 väide pidas sõna-sõnalt. Allikas: riigiteataja.ee (allpool).

**Tõenäoline:** VÕS § 632 lg 1 (eeldatakse, et käsundusleping ei lõpe käsundiandja surmaga) jäi ka sel käigul teiseseks: otsing tõi Riigi Teataja vanad redaktsioonid ja teisesed kokkuvõtted paragrahviga, mitte kehtiva algteksti paragrahvi. Kaardi silt jääb seega Tõenäoliseks, aga algallikas vahetati teisese kokkuvõtte pealt Riigi Teataja peale ja vana link jäi `algallikas_eelmine` väljale nähtavale.

**Loogika-tuletus:** kahe paragrahvi paar on tugevam kui kumbki üksi: § 125 lg 3 teeb surma lõppemise sõltuvaks aluslepingust ja VÕS § 632 paneb vaikeseade kestmise poole. Kui VÕS algtekst kord käes on, tõuseb kogu kaart Faktiks; seni on aus silt Tõenäoline koos nähtava põhjusega, kumb pool on kinnitatud.

## 3. Facebooki algallikas: kolmas katse, ikka leidmata

**Fakt:** otsing „Meta Facebook legacy contact memorialization settings help center" tõi 18.12.2026 ainult teisesed juhendid (socialappfix, proceedly, androidpolice, lilachbullock, legacyhelp), mitte facebook.com/help alglehte. Teisesed kokkuvõtted ühtivad omavahel: menüütee Accounts Center kaudu, legacy contact ei saa sisse logida ega sõnumeid lugeda, valik ainult põhikonto kohta, vanus vähemalt 18. Silt jääb **Tõenäoline** ja kaarti ei tehtud — sama reegel nagu failides 140 ja 143.

**Loogika-tuletus:** platvormi menüü, mis võidab testamendi (RUFADAA, fail 145), on ise kõige raskemini algallikast loetav: menüü elab konto sees, abi-leht ei indekseeru. See on menüü-omaniku võimu teine pool — omanik otsustab ka selle, kas reegel on väljast nähtav. Agendikoodi reegel peab olema loetav ilma kontota, muidu kordab riik platvormi viga.

## 4. Sõnavara võlg: 27 kaarti väljaspool sõnavara

**Fakt:** kõigi kaartide kontroll sõnavarade vastu (235 kaarti, `kaardid.json` v110): `alamkiht` lühivormid „7a" (4 kaarti) ja „7b" (2 kaarti) ei olnud sõnavaras; `kiht` väärtus „keel" (1 kaart, viipekeele tõlge) ei olnud sõnavaras; `suhe` väärtused „süntees" (6 kaarti) ja „poliitika" (2 kaarti) ei olnud sõnavaras; `tüüp` väärtused „uuring" (5), „süntees" (5), „mõõtmine" (1) ja „värav" (1) ei olnud sõnavaras. Kokku 27 kaarti, mille väärtus oli kasutusel enne, kui sõnavara selle üles kirjutas. `silt` oli ainus täielikult puhas väli.

**Fakt:** parandus sel käigul: alamkihi lühivormid ühtlustati pikkade vormide peale (6 kaarti), sõnavaradesse lisati tegelikult kasutatud väärtused (kiht +keel; suhe +süntees, +poliitika; tüüp +uuring, +süntees, +mõõtmine, +värav). Ühtegi kaarti ei kustutatud, vana JSON koopia alles.

**Loogika-tuletus:** sõnavara võlg on atlase enda versioon paranduste seadusest: pealkirja-arv jääb, tähendus parandatakse — siin jäi kaart, sõnavara parandati. Võlg tekkis samamoodi nagu maailmas: kasutamine jookseb reeglist ees. Kontrollkäik peab sõnavara auditi iga kord kaasa võtma, muidu kasvab võlg vaikides nagu SSA dokumenteerimatus.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v111: 2 uut kaarti algallikaga (SSA vale surm 12 504 / 5,6 miljonit ja SSA paranduse dokumenteerimatus 45%, mõlemad Audit 032311), TsÜS kaardi algallikas vahetatud Riigi Teataja peale, sõnavara võlg parandatud 27 kaardil, 237 kaarti, värav 202/237 (ilma algallikata on sünteesikaardid). Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-18-0713.json` ja `portaal-prototuup_old_2026-12-18-0713.html` alles. Vastuolu korral kehtib fail 146.

## Kuumad leiud sellest käigust

1. **Fakt:** SSA 12 504 valet surmakirjet 2025. aastal on nüüd algallikaga (Audit 032311, 0,22% 5,6 miljonist). Miks oluline: faili 145 keskne arv ei ole enam teiseselt vahendatud.
2. **Fakt:** 45% valede surmakirjete parandustest jäi põhjuse kirjeta. Miks oluline: automaatse teataja viga on ka jälje puudumine, mitte ainult määr.
3. **Fakt:** TsÜS § 125 lg 2 p 9 ja lg 3 pidasid algtekstis; VÕS § 632 algtekst ikka leidmata. Miks oluline: surnu agendi kestmine Eestis on ühe paragrahvi kaugusel Faktist, aga ausalt veel Tõenäoline.
4. **Fakt:** 27 kaarti kasutas väärtusi, mida sõnavaras ei olnud. Miks oluline: atlas teeb sama viga, mida ta maailmas mõõdab — kasutamine enne reeglit.

## Järgmine järjekord (uuendatud 2026-12-18 07:13 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Süntees 37** — teataja neljanda teljena peatamise klassi ja loogika kõrvale; paranduse jälg viienda küsimusena.
4. **Far-out 38** — uued nurgad teataja ja jälje raamis.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE I lugemine läbitud: https://www.riigikogu.ee/pressiteated/riigikogu-vottis-vastu-uheksa-seadust/
- TI-Hüpe, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026 lõpuks: https://estonia.europeedureview.fyi/news/2732386fef0fca9c7f502254/
- SSA OIG Audit 032311, vale surm 12 504 / 5,6 miljonit ja 45% dokumenteerimata parandusi: https://oig.ssa.gov/news-releases/2026-07-02-audit-finds-social-security-administration%E2%80%99s-employees-did-not-always-document-reasons-for-removing-beneficiaries%E2%80%99-incorrect-death-postings
- TsÜS § 125 algtekst, Riigi Teataja: https://www.riigiteataja.ee/en/akt/518122023003
- VÕS § 632 teisene kokkuvõte paragrahviga: https://legalwise.ee/en/juhendid/power-of-attorney-in-estonia-how-to-give-one-and-when-you-need-a-notary
- Facebook legacy contact teisesed kokkuvõtted (Meta algallikas leidmata): https://socialappfix.com/facebook/memorialized-account/ ja https://www.androidpolice.com/facebook-add-legacy-contact-tutorial/

*Uuendatud: 2026-12-18 07:13 EET käik, Muse. Fail lisandus, `kaardid.json` v111 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
