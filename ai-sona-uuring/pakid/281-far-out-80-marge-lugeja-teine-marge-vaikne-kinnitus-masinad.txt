# Far-out 80 — märge lugeja on teine märge: vaikne kinnitus masinate vahel, mõõtja huvi mujal

**Lühidalt (short first):** üheksa uut nurka faili 280 viie küsimuse pealt. **Fakt nimetajatega:** märge saab keeluks seal, kus teine märge teda iga kord loeb — RPKI-kehtetu marsruut jõuab tüüpiliselt kahe vaatluspunktini, kehtiv 596-ni (IPinfo, 28.09.2026, 1 614 288 prefiksit); aga lugeja rike pöörab vaikeseade lubaks — DNSSEC-i valideerib täielikult umbes 40% kasutajate resolver, veel 8,5% proovib ja küsib rikke korral uuesti mittevalideerivalt resolverilt (APNIC Labs, nädal kuni 03.11.2026). **Fakt:** vaikne kinnitus masinate vahel on mõõdetud tööstus: 3-D Secure'i hõõrdumiseta (frictionless, hõõrdumiseta) osa 53–58% globaalselt ja ühes USA platvormis 80,73% hõõrdumiseta pluss 11,97% katsevoogu (attempt flow, katsevoog), kus otsust ei tee väljastaja, vaid võrgu varuserver. **Loogika-tuletus:** märge-ahel ei lõpe tõega, vaid ankruga, mille lugejat enam ei kontrollita — sertifikaadi läbipaistvuse kviitung on lubadus, mitte kaasamise tõend; Go kontrollsumma tõendab samasust, mitte headust (2 289 pahatahtlikku versiooni kehtiva logikirjega, Tõenäoline teise allika kaudu); krediidireitingus on mõõtja huvi institutsiooniks ehitatud (emitent maksab, kolm firmat 93,38% turust 2024 lõpus, Tõenäoline). Punktid 1–2 ei liikunud. `kaardid.json` v246: 2 uut kaarti algallikaga, 466 kaarti, värav 390/466, portaal uuesti ehitatud.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-22 10:13 EET (faili 280 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil).

## 1. Punktid 1–2 ei liikunud

**Fakt (otsing 2026-12-22):** agendikoodi eelnõu 1092 SE (avaliku teabe seaduse täiendamine, paragrahv 43¹¹) saadeti 16.12.2026 I lugemiselt II lugemisele; 22.12.2026 Riigikogu istungit ei ole, algtekst ikka lugemata. Tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027. Tammeri kriitika jääb: kood volitust ei tõenda, ei ole autentimise vahend, riskianalüüsi ei ole. Far-out 80 annab eelnõule ühe uue küsimuse juurde: kes loeb koodi iga teo juures ja mis juhtub, kui lugeja on maas — DNSSEC-i 8,5% varutee on selle kuju mõõdetuna (jaotis 3).

**Fakt (otsing 2026-12-22):** TI-Hüppe suure uuringu õpitulemus avaldamata; Tartu Ülikool Stanfordi ja OpenAI-ga, umbes 100 kooli, üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist, umbes 2 tundi nädalas) ei ole õpitulemus.

## 2. Märge lugeja on teine märge

### 2.1 RPKI: keeld töötab, sest lugejaid on palju

**Fakt (IPinfo mõõtmine, andmed 28.09.2026):** RPKI (Resource Public Key Infrastructure, ressursi avaliku võtme taristu) ROA (Route Origin Authorization, marsruudi päritolu volitus) on märge, mille lugeja on iga ruuter. Kehtiv marsruut on nähtav tüüpiliselt 596 vaatluspunktist (RIPE RIS ja RouteViews kogujad), ROA-ta marsruut 595-st, kehtetu ainult kahest; peaaegu pool kehtetutest jõuab ühte vaatluspunkti, vale päritoluga 71%. Kehtivaid prefikseid 70,3% (aasta varem 54,0%), kasvust suurem osa Hiinast (IPv4 aadressid kehtivates marsruutides 3,7% → 83,0%). **Fakt samas mõõtmises:** lõtv märge on suurim auk — 16,2% kaetud IPv4 marsruutidest lubab ROA väiksemat prefiksit kui kuulutatu, nii et võltsitud marsruut läbib kontrolli kehtivana (Hetzneri juhtum 28.08.2026).

**Loogika-tuletus:** RPKI on honeytokeni (fail 278) vastandkuju: märge ei oota puudutust, vaid iga lugeja loeb iga kuulutuse. Keeld ei ole ühe värava otsus, vaid lugejate tihedus — kehtetu marsruut sureb teel, mitte uksel. Agendikoodi küsimus sellest: kas koodi loeb iga teenus iga teo juures (tihe lugejaskond) või ainult register väljastamisel (üks lugeja, üks hetk)? Esimene on RPKI, teine on manifest konteineris.

### 2.2 DNSSEC: lugeja rike pöörab vaikeseade lubaks

**Fakt (APNIC Labs, nädal kuni 03.11.2026):** umbes 40% kasutajatest on resolveri taga, mis valideerib DNSSEC-i (Domain Name System Security Extensions, domeeninimede süsteemi turvalaiendused) ega lahenda valideerimatut nime; veel 8,5% kasutajate keskkond proovib valideerida, aga küsib SERVFAIL-vastuse korral uuesti mittevalideerivalt resolverilt. DO-bitt (DNSSEC OK, DNSSEC lubatud) on 60% päringutest — rohkem kui valideerijaid, sest osa resolvereid paneb biti, aga ei valideeri (DNSKEY-päringuid ei tule).

**Loogika-tuletus:** 8,5% on faili 280 neljanda küsimuse (lugeja rike) mõõdetud vastus: vaikeseade rikke korral on "luba", ja see on ehitatud sisse meelega, sest keeld katkestaks kasutaja interneti. Honeytokeni lugeja vaikne jah oli Tõenäoline ühe allika kaudu; DNSSEC-is on vaikne jah avalik, mõõdetud ja põhjendatud. Märge, mille keeld maksab lugejale rohkem kui viga, saab varutee — ja varutee on ründaja uks. **Teooria:** agendikoodi lugeja saab sama surve: kui koodi kontroll katkestab teenuse, ehitatakse varutee, ja varutee määr on see arv, mida tuleb mõõta, mitte koodi olemasolu.

### 2.3 Sertifikaadi läbipaistvus: kviitung on lubadus, mitte tõend

**Fakt:** SCT (Signed Certificate Timestamp, allkirjastatud sertifikaadi ajatempel) on logi allkirjastatud lubadus sertifikaat maksimaalse ühendamisviivituse jooksul logisse panna; brauser kontrollib kviitungi allkirja ja poliitikat (vähemalt kaks logi, kaks eri käitajat; üle 180 päeva kehtivusel kolm logi), mitte kaasamise tõendit ennast. Logi tõendab esitamist, mitte domeeni omaniku volitust ega seda, et keegi kirjet vaatas.

**Loogika-tuletus:** ahel on kolmekihiline: sertifikaat on märge, SCT on märge märge kohta, brauseri logiloend on märge selle kohta, kelle kviitung loeb. Iga kiht vastab ühele küsimusele ja jätab järgmise lahtiseks. Faili 280 viies küsimus (mida märge väidab) on siin täpne: SCT väidab "logi lubas avaldada", lugemine "sertifikaat on korras" on lugeja lisandus. Sama lisandus ohustab agendikoodi: kood väidab omistamist, lugemine "volitus on korras" oleks Tammeri hoiatatud viga.

### 2.4 Rekor: kümneminutiline sertifikaat, igavene logi

**Tõenäoline (teise allika loendus avalikust API-st, 31.10.2026):** Sigstore'i Rekor logis 3 610 794 558 kirjet v1 kolmes killus ja 177 127 592 v2 killus; Fulcio sertifikaat aegub kümme minutit pärast väljastamist ja kontroll aasta hiljem töötab, sest logi kirjutas allkirjastamise sündmuse sertifikaadi kehtivuse ajal. PyPI üleslaadimistest 17% kandis attestatsiooni (2025 ülevaade teise allika kaudu), üle 50 000 projekti usaldatud avaldamisel.

**Loogika-tuletus:** siin on märge eluiga meelega lühem kui lugeja mälu: sertifikaat sureb, logikirje elab, ja kontroll loeb logi, mitte sertifikaati. See on C2PA manifesti (sureb koopias, 0/124) peegelpilt: märge viiakse konteinerist välja registrisse, kuhu kopeerija ei ulatu. Hind on uus küsimus — kes valvab logi ja mis juhtub, kui logi vaikib. **Fakt piiriga:** kirjete arv ei ole kontrollide arv; 3,6 miljardit kirjet ei ütle, mitu korda keegi kontrollis. Kirjutamise nimetaja on olemas, lugemise oma puudub — sama auk nagu vaiksel kinnitusel, ainult vastupidi.

### 2.5 Go kontrollsumma: samasus ei ole headus

**Tõenäoline (2026 mõõtmisuuring teise allika kaudu, arXiv:2606.26291):** Go moodulite kontrollsumma andmebaas (checksum database, kontrollsumma andmebaas) on vaikimisi sees alates Go 1.13-st (2019) ja tõendab, et kõik saavad sama versiooni samad baidid. Uuring leidis 2 289 pahatahtlikku ümberpakitud mooduli versiooni, igaüks kehtiva logikirjega; vähemalt 99,4% GitHubis nähtamatutest pahatahtlikest artefaktidest oli proxy kaudu ikka kättesaadav. **Fakt teise allika kaudu:** CVE-2026-56865 lubas pahatahtlikul proxy-l võltsida kuni kaks logiplaati ja kontrollist mööda minna; parandatud Go 1.25.13/1.26.6.

**Loogika-tuletus:** märge lugeja (go käsk) loeb iga kord ja keeldub lahknevusest — tihe lugejaskond nagu RPKI-s. Aga väide on kitsas: "sama mis esimesel korral", mitte "hea". Esimene kord võib olla pahatahtlik ja siis kaitseb märge pahatahtlikkust kustutamise eest. Faili 280 kolmas saatus (saab keeluks) vajab seega täpsustust: keeld kaitseb seda, mis esimesena kirja sai, ükskõik mis see oli. Agendikoodi püsivus on sama kuju: püsiv ja kordumatu kood kaitseb omistamise järjepidevust, mitte toimingu õigsust.

## 3. Vaikne kinnitus masinate vahel

### 3.1 3-D Secure: hõõrdumiseta osa ja katsevoog ilma otsustajata

**Tõenäoline (Ravelini aruanne teiste kokkuvõtete kaudu):** 3-D Secure'i hõõrdumiseta osa globaalselt 53% (2027 aruanne, 37 riiki, miljonid tehingud) või 58% (jaanuar–juuli 2025, sama tegija varasem mõõtmine 64% → 58%); edukus 82%, väljakutse edukus 76–84%. Arvud ei ole omavahel võrreldavad ilma perioodi ja nimetajata — kontrollkäik 88 asi. **Fakt ühe platvormi enda andmetest (Evervault, USA, 01.01.–30.06.2026):** 80,73% sessioonidest hõõrdumiseta, 7,3% väljakutsega, 11,97% katsevooga, kus väljastaja ei teinud autentimisotsust ja võrgu varuserver (attempts server, katsete server) lahendas sessiooni; edukus 98,6%.

**Loogika-tuletus:** katsevoog on vaikne kinnitus puhtal kujul masinate vahel: kinnitus on olemas, otsustaja puudub, ja logikirje näeb välja nagu autentimine. Inimese vaikne kinnitus (62,2%, fail 279) ja katsevoog (11,97%) on sama amet kahel pool: koputus tehakse, lugemist ei toimu, aga vastutus liigub edasi, nagu oleks loetud. **Teooria:** iga kinnitussüsteem tekitab katsevoo osa, mille suurus sõltub sellest, kui kallis on otsustaja kohalolek; mõõtmata osa on see, kas keegi loendab katsevoogu kinnitusena või eraldi reana. Evervault loendab eraldi — see on aus nimetaja, Ravelini koondarvudest seda ei näe.

### 3.2 DMARC: märge ilma keeluta on vaikeseade

**Tõenäoline (Cloudflare Radar teise allika kaudu, november 2026):** 90,29% sõnumitest läbib DMARC-i (Domain-based Message Authentication, Reporting and Conformance, domeenipõhine sõnumi autentimine, aruandlus ja vastavus), 3,99% tuleb domeenilt ilma poliitikata, SPF (Sender Policy Framework, saatja poliitika raamistik) kukub 16,46%-l. **Fakt mõõtmise kujust (kolm eri nimetajat):** domeenide poolel on pilt teine — 26 135 mõõdetud domeenist ainult 16,5% p=reject (keelab võltsitu), 22,4% p=none (jälgib, ei keela); top 10 000 domeenist 60,9% jõustab; 121 904 ettevõttest 38,0% jõustab ja 34,6% istub p=none peal.

**Loogika-tuletus:** sõnumite nimetaja (90,29% läbib) ja domeenide nimetaja (16,5–60,9% keelab) räägivad eri lugusid, sest suured saatjad on korras ja pikk saba ei ole. p=none on märge, mille lugeja on meelega välja lülitatud: aruanne tuleb, keeld ei tule. See on vaikne kinnitus poliitika kujul — süsteem näeb võltsingut ja kinnitab selle kohalejõudmise. Agendikoodi vabatahtlikkus (teenuseosutaja otsustab, kas agente lubab) on sama vaikeseade küsimus: mitu protsenti teenustest jääb p=none tasemele, kui keeld maksab kliente?

### 3.3 Dependabot: masin küsib, järjekorral ei ole lugejat

**Tõenäoline (Axis Intelligence arvutus GitHub Octoverse 2025 pealt):** Dependabot avas 2025. aastal 40,15 miljonit tõmbepäringut, ühendati 14,17 miljonit ehk 35,29% (2024: 38,56%, 2023: 21,04%); ühendamata jäi umbes 26 miljonit. **Fakt uuringust (2 904 JavaScripti projekti):** turva-tõmbepäringutest ühendati 65,42%, sageli päeva jooksul; ühendamata põhjused olid enamasti sama sõltuvuse samaaegne muutmine, mitte boti viga, ainult 3,2% murdis ehituse.

**Loogika-tuletus:** siin on vaikse kinnituse peegelpilt: masin teeb koputuse korrektselt ja inimene ei kinnita vaikselt, vaid ei loe üldse. 35,29% ja 65,42% ei ole vastuolu, vaid kaks nimetajat (kõik uuendused vs turvauuendused valitud projektides). Koputuse kõvera (fail 274) kuus muutujat kehtivad ka siin: panus on väike, küsimuse autor on bot, ja lugeja puudumine on vaikeseade. **Teooria:** automaatne ühendamine (automerge, automaatne ühendamine) ei kaota vaikset kinnitust, vaid viib selle reegli kirjutamise hetke — üks lugemine otsustab tuhandete koputuste eest, nagu OAuthi üks kord kivistub (fail 271).

## 4. Mõõtja huvi mujal: emitent maksab

**Tõenäoline (SEC-i aruanne ja aastaaruanded teise allika kaudu):** krediidireitingu agentuuride põhimudel on emitent-maksab (issuer-pay, emitent maksab): hinnatav maksab hindajale, investor ei maksa ega vali. Kolme suurima turuosa 93,38% (31.12.2024), registreeritud agentuure kümme (31.12.2025); reegel keelab hinnata klienti, kes andis vähemalt 10% agentuuri netotulust, ja struktuurtoote korral peab emitent avama andmed konkurentidele oma hinnangu tegemiseks.

**Loogika-tuletus:** faili 280 kaks astet (deklareeritud ja taasesitatav kannab; näitamata ei kanna) saavad kolmanda kuju: huvi on deklareeritud, meetod avaldatud, aga maksja on hinnatav ise ja väljapääs on suletud litsentsiga (NRSRO staatus, investeerimisjuhised ja indeksid nimetavad samu firmasid). EasyxLabi huvi kandis, sest labor oli taasesitatav ja lugeja võis ise kontrollida; reitingu puhul ei saa lugeja sama võlakirja ise uuesti hinnata samade andmetega, välja arvatud struktuurtoote erand. **Loogika-tuletus:** mõõtja huvi aste ei sõltu ainult avalikustamisest, vaid sellest, kas lugejal on teine tee sama mõõduni. Kus teine tee puudub, peab huvi olema keelatud või maksja vahetatud; kus tee on olemas, piisab deklareerimisest. See on faili 280 reegli täpsustus kontrollkäiku 88 ja sünteesi 80.

Sillad: `../ai-kratt-mytoloogia-uuring/` (kviitung kui lepingu märge, varutee kui tagauks), `../programmeerimiskeeled-uuring/` (Go kontrollsumma, Rekor, Dependabot), `../LISP-uuring/`, `../RC-agent-playground/` (katsevoog agentide kinnituses, RPKI tihe lugejaskond) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Fakt nimetajatega:** RPKI kehtetu marsruut jõuab kahe vaatluspunktini, kehtiv 596-ni; lõtv ROA 16,2% kaetud marsruutidest on suurim auk. Miks oluline: keeld on lugejate tihedus, mitte ühe värava otsus — agendikoodi lugejaskonna tihedus on mõõdetav küsimus.
2. **Fakt (APNIC):** DNSSEC-i 8,5% varutee — lugeja rikke korral küsitakse uuesti mittevalideerivalt. Miks oluline: vaikne jah on ehitatud sisse meelega, sest keeld maksab lugejale rohkem kui viga.
3. **Fakt ühe platvormi andmetest:** 3-D Secure'i katsevoog 11,97% USA sessioonidest ilma väljastaja otsuseta. Miks oluline: vaikne kinnitus masinate vahel on eraldi rida ainult siis, kui keegi seda eraldi loendab.
4. **Loogika-tuletus:** mõõtja huvi kolmas kuju — deklareeritud huvi ei kanna, kui lugejal ei ole teist teed sama mõõduni (emitent maksab, 93,38% kolme firma käes, Tõenäoline). Miks oluline: faili 280 kaks astet vajavad teise tee tingimust.

## Järgmine järjekord (uuendatud 2026-12-22 10:13 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise; tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027; viis kontrollküsimust failis 280 pluss lugejaskonna tihedus ja varutee määr failist 281.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; kõrvalkiht liigtuginemine 60,6%.
3. **Kontrollkäik 88** — Ravelini 53% vs 58% perioodid ja nimetajad, Rekori kirjete vs kontrollide arv, Go uuringu algtekst (arXiv:2606.26291), krediidireitingu SEC algtekst ja 93,38% nimetaja, Dependaboti 35,29% Octoverse algarvud.
4. **Süntees 80** — märge-ahel ja ankur, vaikne kinnitus kolmel pool (inimene, katsevoog, p=none), mõõtja huvi teise tee tingimusega.

## Allikad (kontrollitud 2026-12-22 browser.search abil)

- Agendikood II lugemisele 16.12.2026, 22.12 istungit ei ole: https://kogulugu.ee/en
- Tammeri kriitika: https://www.linkedin.com/posts/tonutammer_agendikood-ai-digiriik-activity-7535769340424478720-EizX
- TI-Hüpe üle 9 000 õpilase, tulemused 2026 lõpus: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- RPKI 70,3%, kehtetu kahe vaatluspunktini, lõtv ROA 16,2%: https://ipinfo.io/blog/rpki-protects-70-internet-routes
- DNSSEC 40% valideerib, 8,5% varutee, DO-bitt 60%: https://blog.apnic.net/2026/11/09/the-dos-and-donts-of-post-quantum-dnssec/
- SCT on lubadus, brauseri poliitika kaks logi/kaks käitajat: https://ssl.sh/learn/certificate-transparency/
- Rekor 3,61 miljardit kirjet, kümneminutiline sertifikaat, PyPI 17%: https://www.ajayk.sh/blog/sigstore-artifact-signing-explained-2026/
- Go 2 289 pahatahtlikku kehtiva kirjega, 99,4% kättesaadav: https://robertguss.github.io/mo-lang/research/concepts/supply-chain-defenses
- 3-D Secure hõõrdumiseta 53–58%, Ravelin: https://ffnews.com/news/tighter-payment-security-risks-costing-online-retailers-sales-571095e1
- Evervault USA 80,73% / 7,3% / 11,97%: https://evervault.com/3ds-performance/united-states-3ds-metrics
- DMARC 90,29% sõnumitest, SPF kukub 16,46%: https://technologychecker.io/blog/dmarc-adoption-statistics
- DMARC domeenide nimetajad 16,5% / 60,9% / 38,0%: https://kinetikbilisim.net/en/blog/email-authentication-dmarc-october-2026 ja https://shipmail.to/research/email-authentication-adoption/2026 ja https://heylinked.io/blog/email-sicherheit-firmen
- Dependabot 35,29% (14,17/40,15 miljonit): https://axis-intelligence.com/devops-statistics/
- Dependaboti turva-PR 65,42%: https://www.lasso-lab.com/api/publications/pdf/eb3ab5af-0cae-446e-9a2c-8d3fbf79c033
- Krediidireiting emitent maksab, 93,38%, 10% piir: https://jwatte.com/blog/how-credit-rating-agencies-are-paid/
