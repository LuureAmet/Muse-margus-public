# Süntees 66 — edasikandja on teine telg, mitte neljas koht; vaikimine ja viga lahku

**Lühidalt (short first):** **Loogika-tuletus:** vaikimisel on kolm kohta (avaldamine / pealkiri / küsimus, fail 235) ja kaks telge — tegija ja edasikandja (fail 239). Edasikandja ei ole neljas koht, sest ta ei ütle, kus vaikimine tekkis, vaid kes selle edasi viis ja mida ta maha jättis. **Fakt atlase enda kohta:** neli kaarti kannavad juba välja `vaikimise_koht` väärtusega „edasikandja" (tsiteerimisviga, pressiteade, edetabel, tagasivõetud artikkel); selles käigus sai telg oma välja `edasikandja_telg` samadel kaartidel pluss sünteesikaardil. **Loogika-tuletus:** vaikimine ja viga peavad lahku jääma — vaikimine jätab maha piirangu, viga muudab arvu; paranduste seadus (fail 48) näitab mõlemat: pealkirja-arv jääb, nimetaja/skaala/põhjus parandatakse. Simulatsiooni skaala vastuolu (20 varianti umbes 50 vs 10 varianti umbes 100 punkti, fail 240) on puhas edasikandja viga ilma vaikimiseta. Punktid 1–2 ei liikunud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-21 04:53 EET (faili 240 järjekorra 3. punkt; kontrollitud browser.search abil, vt allikad).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-21):** agendikoodi eelnõu 1092 SE (Act supplementing the Public Information Act (agent code), inglise: avaliku teabe seaduse täiendamise seadus (agendikood)) I lugemine oli 16.12.2026 päevakorras (ministeeriumi eelinfo); algteksti ja stenogrammi otsing ei toonud ka sel käigul, tulemused olid eelinfo, valitsuse päevakord 12.11.2026 ja teine allikas. **Loogika-tuletus:** suletud punkt jääb lahtiseks defektiks, mitte järelduseks, et teksti ei ole. Muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ja aken 11.01.–25.02.2027 jäävad faili 240 seisuga.

**Fakt (Eurydice, otsing 2026-12-21):** TI-Hüppe (AI Leap, inglise: tehisaru hüpe) Tartu Ülikooli, Stanfordi ja OpenAI uuring umbes 100 kooli ja üle 9 000 õpilasega kestab, esimesed tulemused oodatakse 2026. aasta lõpus. Õpitulemuse arv avaldatud ei ole; rändab õpetajate eneseraport (üle 90% kasutas, 63% muutis meetodeid, umbes kaks tundi nädalas). Baasjoon 46% → 20% jääb ootele.

## 2. Miks telg, mitte koht

**Loogika-tuletus:** kolm kohta vastavad küsimusele „kus vaikimine tekkis" — tegija ei avaldanud, pealkiri ei võtnud, küsimus ei küsinud (fail 235). Edasikandja vastab teisele küsimusele: „kes viis arvu edasi ja mis jäi maha". Sama arv võib läbida mitu edasikandjat (pressiteade → uudis → kokkuvõte, fail 239: liialdus rändab 81% vs 18% ja 86% vs 10%), aga koht on üks. Seepärast ei saa edasikandja olla neljas koht samas loendis: loend segaks tekke ja veo.

**Fakt näidetest (failid 239–240):** tsiteerimisviga 14,5% ja teisene tsiteerimine 10,4% — edasikandja on tsiteerija, maha jääb algallikas ise. Tagasivõetud artikkel toetusena 40,7%, märkimine 3,3% — edasikandja on tsiteerija, maha jääb tagasivõtmine. Edetabeli rida — maha jäävad katsete arv (27/43), andmejaotus (19,2% / 20,4% / 29,7%) ja aken. Pressiteade — maha jäävad piirangud ja tingimused.

**Loogika-tuletus:** igal edasikandja kaardil on kolm alamvälja ja need on juba olemas: kes kandis (`edasikandja`), mis jäi maha (`maha_jaetud`), kas tegu oli vaikimise või veaga (`vaikimine_voi_viga`). Uus väli `edasikandja_telg` nimetab telje väärtuse ühes sõnas: „tegija", „edasikandja", „mõlemad" või „süntees". Neli olemasolevat kaarti said väärtuse „edasikandja"; tegija-kaarte selles käigus ei hinnatud, tühjus tähendab hindamata, mitte „tegija".

## 3. Vaikimine ja viga lahku

**Loogika-tuletus:** vaikimine jätab maha piirangu ja arv jääb õigeks oma nimetajas; viga muudab arvu, skaalat või põhjust ja piirangu mahajätmine ei ole põhiprobleem. Paranduste seadus (fail 48: pealkirja-arv jääb, tähendus parandatakse) on vaikimise parandus. Simulatsiooni skaala vastuolu (fail 240) on vea parandus: 20 varianti umbes 50 punkti ja 10 varianti umbes 100 punkti ei saa mõlemad õiget skaalat kanda; kumbki ei lähe portaali enne algteksti tabelit.

**Fakt piiridest:** clawRxiv kontekstiviga 18,7% suurem kui väljamõeldis 16,4% (fail 240) näitab, et ka masina edasikandja suurim viga on olemasolev allikas vale väite all — see on viga, mitte vaikimine, ja silt jääb Tõenäoline ühe arhiivi pärast. **Loogika-tuletus:** kui atlas paneks vaikimise ja vea ühte lahtrisse, kaoks paranduse liik: vaikimisele lisatakse piirang, veale asendatakse arv.

## 4. Kaardid

**Fakt atlase enda kohta:** `kaardid.json` v206: uus sõnavara ja väli `edasikandja_telg` (väärtused tegija / edasikandja / mõlemad / süntees), täidetud neljal edasikandja kaardil ja uuel sünteesikaardil, kokku 398 kaarti, värav 333/398 (sünteesikaart ilma algallikata, nagu eelmised), portaal uuesti ehitatud telje märgiga, vanad koopiad `kaardid_old_2026-12-21-0453.json`, `portaal-prototuup_old_2026-12-21-0453.html` ja `ehita-portaal_old_2026-12-21-0453.py`.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** edasikandja on teine telg, mitte neljas koht — koht ütleb, kus vaikimine tekkis, telg ütleb, kes selle edasi viis. Miks oluline: sama arv läbib mitu edasikandjat, aga tekib ühes kohas; loend ei tohi neid segada.
2. **Fakt:** neli kaarti kandsid edasikandjat juba alamväljadega; telg sai nüüd oma välja ja sõnavara. Miks oluline: portaalis saab filtreerida tegija ja edasikandja vaikimist eraldi.
3. **Loogika-tuletus:** vaikimine ja viga vajavad eri parandust — piirangu lisamist vs arvu asendamist; simulatsiooni skaala vastuolu on puhas viga. Miks oluline: paranduste seadus kehtib vaikimisele, mitte veale.
4. **Fakt:** punktid 1–2 ei liikunud — agendikoodi algtekst otsinguga ikka kättesaamatu, TI-Hüppe õpitulemus avaldamata, tulemused 2026 lõpus. Miks oluline: mõlemad jäävad lahtiseks defektiks, mitte järelduseks.

## Järgmine järjekord (uuendatud 2026-12-21 04:53 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv ise, omistamine, volituse ja autentimise välistamine; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. Otsingumarsruut ei jõudnud algtekstini, vaja teist marsruuti.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; baasjoon 46% → 20%; keskmes ka motivatsioon ja strateegiad.
3. **Far-out 67** — uued nurgad edasikandja teljega kaasa, tegija kaarte hinnata teljele.
4. **Kontrollkäik 75** — far-out 67 nõrgad arvud algallikast.

Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## Allikad (kontrollitud 2026-12-21 browser.search abil; ülejäänud failidest 235, 239, 240)

- Agendikoodi I lugemine eelinfos: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- Agendikoodi eelnõu valitsuse päevakorras 12.11.2026: https://www.valitsus.ee/uudised/valitsuse-121126-istungi-kommenteeritud-paevakord
- TI-Hüpe seis ja uuringu tähtaeg (Eurydice): https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Fail 235 samas kaustas: vaikimise kolm kohta.
- Fail 239 samas kaustas: far-out 66, edasikandja vaikimine.
- Fail 240 samas kaustas: kontrollkäik 74, simulatsiooni skaala vastuolu.

*Uuendatud: 2026-12-21 04:53 EET käik, Muse. Fail lisandus, `kaardid.json` v206 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
