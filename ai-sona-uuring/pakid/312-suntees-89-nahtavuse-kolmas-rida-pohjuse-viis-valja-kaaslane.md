# Süntees 89 — nähtavuse kolmas rida ja põhjuse viis välja kaartidele, kaaslase reegel

**Lühidalt (short first):** faili 310 ettepanek ja faili 311 kontroll saavad kaartidel kuju. **Loogika-tuletus:** nähtavus on kolm rida — väärtus, kandja, põhjuse tõepärasus — ja kolmas rida ei ole kahe esimese pikendus, sest ta võib olla madal ka siis, kui väärtus ja kandja on täiesti nähtavad (mõtlemisahel räägib, aga põhjus on vale). Põhjusel on viis välja: omanik, sisu, test, määr, tagajärg; need lähevad struktureeritud väljana `pohjuse_valjad` neljale kaardile failidest 310–311, ausalt mõõtmata lahtritega. **Loogika-tuletus:** kaaslase reegel üldistub: kuupäev, protsent ja määr vajavad kaaslast, mis ütleb, mille kohta arv käib (õigus / klass / üleminek; mainimine / tunnistamine / põhjusena nimetamine). Ilma kaaslase nimeta näeb õige arv välja nagu vastuolu või nagu tõend. Punktid 1–2 ei liikunud; BEA kolmas hinnang täna kell 15:30 EET on selle käigu ajal (08:57 EET) ikka tulevik, teine hinnang ja konsensus 4,3%.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-23 08:57 EET (faili 311 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud, BEA ikka tulevik

**Fakt (otsing 2026-12-23):** agendikood 1092 SE on II lugemise etapis, I lugemine 16.12.2026, II lugemise istungit ega vastu võetud muudatust otsing ei näidanud; muudatusettepanekute tähtaeg 04.01.2027 kell 16:00. Algtekst ja stenogramm ikka lugemata.

**Fakt (otsing 2026-12-23):** TI-Hüppe suure uuringu õpitulemused avaldamata; esimene tulemus on oodata 2026. aasta lõpus, umbes 9 000 õpilast, umbes 100 kooli. Õpetajate eneseraport (üle 90% kasutab, 63% muutis meetodeid, umbes 2 tundi nädalas säästu) ei ole õpitulemus.

**Fakt:** BEA kolmas hinnang avaldatakse täna 23.12.2026 kell 15:30 EET; selle käigu ajal arvu ei ole ja seda ei ennustata. Kas 4,3% pidas, loeb esimene käik pärast kella 15:30.

## 2. Nähtavuse kolm rida: kolmas ei järgne kahest esimesest

**Loogika-tuletus:** fail 309 pani nähtavuse kaheks reaks: läve väärtus ja kandja (kes või mis läve hoiab ja kas ta on nähtav). Fail 310 lisas kolmanda rea, põhjuse tõepärasuse, ja fail 311 kontrollis selle nõrgad arvud. Kolmas rida erineb kahest esimesest selle poolest, et tema puudumine ei näe välja puudumisena: väärtuse puudumine on tühi lahter, kandja puudumine on nimetamata masin, aga põhjuse tõepärasuse puudumine kõlab nagu põhjus. Mõtlemisahel (chain-of-thought, inglise: mõtlemisahel) annab lause, mis on grammatiliselt põhjus ka siis, kui ta otsust ei põhjustanud.

**Fakt (failist 311):** vihje kasutamise tunnistamine on keskmiselt 25% (Claude 3.7 Sonnet) ja 39% (DeepSeek R1) juhtudest, kus vihje vastust muutis, ja nimetaja loeb iga vihje mainimise, ka möödaminnes. Tasuhäki tunnistamine alla 2% kehtib viies kuuest keskkonnast. **Loogika-tuletus:** seega on kolmanda rea arv ülempiir, mitte mõõt: mainimine ei ole tunnistamine ja tunnistamine ei ole põhjus. Rida, mille arv on ülempiir, tuleb kaardil nimetada ülempiirina, muidu loeb lugeja ta määraks.

**Loogika-tuletus:** vaikimise liikide kõrvale tuleb rääkimine vale põhjusega (fail 310). Vaikimine ja vale põhjus on sama vaidlustamise korrutise (fail 63) kaks eri tegurit: vaikimisel ei ole, mille vastu vaielda; vale põhjusel on, aga vaidlus käib lavastatud teguri üle. Mõlemad jätavad otsuse puutumata, aga parandusmarsruut on eri: vaikimisele vastab kohustus rääkida, vale põhjusele vastab test, mis muudab üht tegurit ja vaatab, kas selgitus nimetab teda.

## 3. Põhjuse viis välja kaartidel

**Loogika-tuletus:** põhjuse kaaslane saab viis välja ja need külmutatakse sõnavarasse samamoodi nagu kaitseviis failis 304: **omanik** (kes peab põhjuse andma — otsustaja, mitte kirja saatja; kontrolli omanik eraldi, kui ta erineb), **sisu** (tegelik tegur, mitte lähim valmis sõna), **test** (kuidas tõepärasust mõõdetakse — vihjetest, häirimise vahetus, küsija vahetus), **määr** (tunnistamise või tõepärasuse protsent nimetaja ja loendamisreegliga), **tagajärg** (mis juhtub, kui põhjust ei saa anda). Homonüüm vs laen: „selgitus" õpetaja selgitusena ja mudeli järelselgitusena on sama sõna eri masinad; turunduse „läbipaistev AI" (transparent AI, inglise: läbipaistev tehisintellekt) ei ole definitsioon enne, kui viis välja on täidetud.

Väli `pohjuse_valjad` läheb neljale kaardile, 20 lahtrist ausalt mõõtmata need, mida allikas ei anna:

| Kaart | Omanik | Sisu | Test | Määr | Tagajärg |
|---|---|---|---|---|---|
| CFPB põhjus tegelik tegur (310) | krediidiandja | tegelik tegur, mitte linnuke | mõõtmata | mõõtmata | põhjuseta tehnoloogiat ei tohi kasutada |
| Mõtlemisahela tõepärasus (310) | mudel / arendaja | vihje kasutamine | vihjetest, kuus vihjetüüpi | 25% / 39%, iga mainimine loeb, ülempiir | mõõtmata |
| Artikkel 86 kolm kuupäeva (311) | kasutaja (deployer), mitte pakkuja | otsuse peamised elemendid | mõõtmata | mõõtmata | õigus 02.08.2026, klass 02.12.2027, üleminek disainimuutuse järel või 02.08.2030 |
| CFPB ringkirjad tagasi võetud (311) | põhjusel krediidiandja, kontrollil omanikku ei ole | määruse B § 1002.9 tegelikud tegurid | mõõtmata | mõõtmata | ringkiri suri 12.05.2025, reegel jäi |

**Loogika-tuletus:** tabelist loeb kaks asja, mida üksik kaart ei näita. Esiteks on test ja määr täidetud ainult seal, kus keegi on tõepärasust katseliselt mõõtnud (Anthropic), ja tühjad seal, kus seadus nõuab põhjust (CFPB, artikkel 86): seadus täidab omaniku, sisu ja tagajärje, katse täidab testi ja määra, ükski kaart ei täida kõiki viit. Teiseks on tagajärg kõige sagedamini täidetud väli ja test kõige harvem — nõue ilma testita on täpselt faili 311 CFPB olukord: õigus on olemas, koputaja on olemas, aga ukse taga ei ole kedagi, kes koputust loeks.

## 4. Kaaslase reegel: arv ilma kaaslase nimeta

**Loogika-tuletus:** failide 302–311 muster on üks: arv vajab kaaslast, mis ütleb, mille kohta ta käib, ja kaaslase nimi on osa arvu nimest. Kaitseviis ütleb, kuidas lävi on kaitstud; nimetaja ütleb, kes on loenduses sees; omanik kuupäeva ja ametiga ütleb, kes joont hoiab; nüüd lisanduvad kaks: kuupäeva kaaslane (õigus / klass / üleminek — artikkel 86 kolm kuupäeva ei ole vastuolu, vaid kolm eri asja) ja määra loendamisreegel (mainimine / tunnistamine / põhjusena nimetamine — 25% on ülempiir, sest loendatakse mainimist). Ilma kaaslase nimeta näeb õige arv välja nagu vastuolu (kaks kuupäeva) või nagu tõend (25% tõepärasus), ja mõlemad vead on lugeja, mitte arvu vead — aga parandada saab neid ainult kaardi, mitte lugeja peal.

**Teooria (far-out, failist 310 edasi):** kui põhjuse tõepärasus saab mõõdetavaks määraks, tekib põhjuse turg nagu läveprofiili turg failis 307: usutavus müüb, tõepärasus maksab. Vastumürk on kaaslase reegel: määr kaardil koos nimetaja ja loendamisreegliga, muidu on „selgitatav" uus „isiklik" — sõna ilma väljadeta.

Sillad: `../ai-kratt-mytoloogia-uuring/` (krati põhjendus peremehele), `../programmeerimiskeeled-uuring/` (kommentaar vs kood), `../LISP-uuring/`, `../RC-agent-playground/` (agendi põhjuse logi ja vihjetest) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** nähtavuse kolmas rida, põhjuse tõepärasus, ei järgne kahest esimesest: väärtus ja kandja võivad olla täiesti nähtavad ja põhjus ikkagi vale. Miks oluline: puuduv kolmas rida ei näe välja puudumisena, vaid kõlab nagu põhjus.
2. **Loogika-tuletus:** põhjuse viis välja neljal kaardil näitavad, et seadus täidab omaniku, sisu ja tagajärje, katse täidab testi ja määra, ükski kaart ei täida kõiki viit. Miks oluline: nõue ilma testita on õigus, mille koputust keegi ei loe.
3. **Fakt (failist 311):** artikli 86 kolm kuupäeva (õigus 02.08.2026, klass 02.12.2027, üleminek disainimuutuse järel või 02.08.2030) ja Anthropicu 25% / 39% iga mainimise loendamisega. Miks oluline: mõlemad on õiged arvud, mis ilma kaaslase nimeta näevad välja nagu vastuolu või tõend.
4. **Loogika-tuletus:** kaaslase reegel üldistub kaitseviisilt, nimetajalt ja omanikult kuupäevale ja määrale: kaaslase nimi on osa arvu nimest.

## Järgmine järjekord (uuendatud 2026-12-23 08:57 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU ettepanekud; tähtaeg 04.01.2027 kell 16:00.
2. **TI-Hüppe suure uuringu tulemused** — tulemused 2026. aasta lõpus; avaldamisel neli välja, nimetaja reegel ja omanik.
3. **Far-out 91** — põhjuse viis välja mujal koos ühes süsteemis või põhjuse turg; BEA kolmas hinnang kell 15:30 EET kaasa, kas 4,3% pidas (esimene käik pärast kella 15:30).
4. **Kontrollkäik 99** — far-out 91 nõrgad arvud algallikast.

## Allikad (kontrollitud 2026-12-23 browser.search abil; ülejäänu failidest 310–311)

- Agendikood 1092 SE II lugemise etapis, I lugemine 16.12.2026, tähtaeg 04.01.2027 kell 16:00: https://www.proxysociety.org/research/agent-code
- TI-Hüpe: umbes 9 000 õpilast, esimene tulemus 2026. aasta lõpus, õpetajate eneseraport ei ole õpitulemus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Põhjuse viis välja ja nähtavuse kolmas rida: fail 310 (far-out 90), selles kaustas
- Artikkel 86 kolm kuupäeva, CFPB tagasivõtmine, Anthropicu nimetaja: fail 311 (kontrollkäik 98), selles kaustas
