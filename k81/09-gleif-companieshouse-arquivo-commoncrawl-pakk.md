# Pakk 09 — GLEIF + Companies House + Arquivo.pt + Common Crawl

Margus 2026-12-22 23:36 EET, faili 07 §9 punktid 3–4. Entiteedid
`sorm/protei-entities/INDEX.md` pealt, domeenid entiteetide
failidest grepiga. Raha/kontot ei tehtud, võtit ei kasutatud.
Fact/Likely täpselt; negatiivne tulemus koos meetodiga, mitte
"ei ole olemas".

## Lühivastus

- **Fact, uus leid:** PROTEI EUROPA OU-l on LEI
  `25490086V0SF48H8GM67`, EE, reg 14162440, entity ACTIVE, aga
  registratsioon **LAPSED**, viimati uuendatud 2026-12-14
  (GLEIF golden copy 2026-12-22 16:00 UTC). Omanikuahelat GLEIF
  ei näita (associatedEntity tühi).
- **Fact:** ülejäänud klastri firmadel LEI-d ei leitud selle
  meetodiga — see tähendab "LEI puudub", mitte "firmat ei ole".
  Ainult Rostelecomil on LEI (LAPSED). Nimekokkupõrked
  (NEOS/Citadel/Bastion/TENET/MTS) on võõrad firmad, mitte meie
  entiteedid.
- **Fact:** Companies House API ilma võtmeta = 401
  "Empty Authorization header". Veebiotsing töötab ilma võtmeta:
  SEARCHINFORM LIMITED 07207261 (asutatud 30.03.2010, dissolved
  24.05.2016 — kinnitab INDEX-i UK shell 2010–2016),
  ALOE SYSTEMS LIMITED 03733226 kandidaat (kontrollimata, kas
  sama ALOE). Nexign UK-s 0 tulemust veebiotsingus.
- **Fact:** Arquivo.pt täistekst töötab ja annab SORM-seoseid:
  "СОРМ" + Protei = 9 hinnangulist tulemust (Novaya Gazeta 2023
  WhatsApp-jälgimise lugu, Freedom House Russia 2011/2012);
  "Protei Europa" = 5 (Äriregister 2023, AfricaCom 2024, MWC
  2020). "Silat" + Protei 56 tulemust on peamiselt müra.
- **Fact, piirang:** Common Crawl CDX indeksiserver oli
  2026-12-22 õhtul suures osas maas — CC-MAIN-2026-51 ja
  2026-47 kõik 504, CC-MAIN-2025-30 osaliselt: 16 domeenist
  3×200 (protei.ru, searchinform.com, speechpro.com),
  2×404 No Captures (itglobal.com, aloe-systems.com),
  11×504/katkestus. 504 ei ole negatiivne tulemus, see on
  kontrollimata. Kordus vajalik.

## 1. GLEIF API (api.gleif.org, ilma võtmeta)

Meetod: `GET /api/v1/lei-records?filter[fulltext]=<nimi>&page[size]=10`,
25 firmanime INDEX-ist, ~1,1 s vahe. Fulltext otsib kõigist
väljadest, seepärast nimekokkupõrked suured (Citadel 458,
MTS 510) — esimesed 10 loetud, ükski ei olnud meie entiteet
(jurisdiktsioon/registrikood ei klappinud).

| Entiteet | total | Tulemus | Silt |
|---|---|---|---|
| Protei Europa | 1 | **PROTEI EUROPA OU, LEI 25490086V0SF48H8GM67, EE, regAs 14162440, entity ACTIVE, reg LAPSED, lastUpd 2026-12-14** | Fact |
| Rostelecom (kontekst) | 1 | ПАО Ростелеком, LEI 2534001D752JPNM0H170, RU, regAs 1027700198767, ACTIVE, reg LAPSED, lastUpd 2026-02-17 | Fact |
| NTC Protei | 0 | LEI puudub selle nimevormiga | Fact meetodi kohta |
| Protey Spetstekhnika | 0 | LEI puudub | Fact meetodi kohta |
| Comunitat de la Generacio | 0 | LEI puudub | Fact meetodi kohta |
| Nexign | 0 | LEI puudub | Fact meetodi kohta |
| NtechLab | 0 | LEI puudub | Fact meetodi kohta |
| VAS Experts | 0 | LEI puudub | Fact meetodi kohta |
| Norsi-Trans | 0 | LEI puudub | Fact meetodi kohta |
| ITGLOBAL.COM | 0 | LEI puudub | Fact meetodi kohta |
| Silat Tech | 0 | LEI puudub | Fact meetodi kohta |
| SearchInform | 0 | LEI puudub | Fact meetodi kohta |
| ALOE Systems | 0 | LEI puudub | Fact meetodi kohta |
| Clementvale Baltic | 0 | LEI puudub | Fact meetodi kohta |
| Kaisant | 0 | LEI puudub | Fact meetodi kohta |
| SpeechPro | 0 | LEI puudub | Fact meetodi kohta |
| MFI Soft | 0 | LEI puudub | Fact meetodi kohta |
| NEOS LLC | 26 | kõik NEOS ETF-id (US-DE), meie NEOS ei ole | Fact |
| Citadel | 458 | esimesed 10 NL holdingud, meie Citadel ei ole; täisloend läbi käimata | Likely: LEI puudub, RU firma |
| Bastion | 174 | esimesed 10 võõrad, meie Bastion ei ole | Likely: LEI puudub |
| TENET | 36 | võõrad (Tenet Healthcare jt), Kazan TENET ei ole | Fact esikümne kohta |
| VisionLabs | 1 | SimilarityAI B.V. NL — nimekokkupõrge, mitte VisionLabs RU | Fact |
| Global Voice Group | 1 | euNetworks Group SG — kokkupõrge | Fact |
| Argus-M | 2 | SE/BM võõrad | Fact |
| MTS | 510 | esimesed 10 võõrad; MTS RU LEI selle meetodiga kinnitamata | kontrollimata |

**Logic-deduction:** GLEIF annab klastrile ainult ühe rea
(Protei Europa, lapsed) + Rostelecomi konteksti. Omanikuahel
(Comunitat → Protei Europa) GLEIF-is ei ole; Andorra omanik
LEI-ta. Järgmine samm: Protei Europa LEI kirje täisdetail
(parent relationship endpoint) üks kord, siis GLEIF suletud
selle klastri jaoks.

## 2. Companies House (UK)

Meetod: API ilma võtmeta test + veebiotsing
find-and-update.company-information.service.gov.uk/search/companies,
7 nime. API: **Fact 401** `{"error":"Empty Authorization header"}` —
võti vajalik, konto tegemine on Marguse otsus, ei tehtud.

| Otsing | Veebi tulemus | Silt |
|---|---|---|
| Protei | ainult PROTEIN-* firmad, Protei UK firmat ei ole esilehel | Fact meetodi kohta |
| Silat | SILAT LTD 15642434, SILAT SENDENG, SILAT SENI GAYONG UK, SILATEC.COM — **Likely** võitluskunsti/muu, Silat Tech Lewes DE seos tõendamata | Likely |
| SearchInform | **SEARCHINFORM LIMITED 07207261, incorporated 30.03.2010, dissolved 24.05.2016** (firma leht loetud) + SEARCH INFORM SOFT LTD 10347297 kandidaat | Fact |
| Global Voice Group | ainult sarnased nimed (Global Voices/Voice), GVG UK firmat ei ole esilehel | Fact meetodi kohta |
| ALOE Systems | **ALOE SYSTEMS LIMITED 03733226** esimene tulemus — kas sama kui Citadel/MFI Soft ALOE (Markham/Toronto), kontrollimata | Likely kandidaat |
| Nexign | 0 tulemust | Fact meetodi kohta |
| ITGLOBAL | K&K ITGLOBAL LTD 06856918, ITGLOBAL.US LTD 12386873 — seos ITGLOBAL.COM grupiga tõendamata | Likely kandidaat |

Järgmine samm: ALOE SYSTEMS LIMITED 03733226 ja ITGLOBAL.US
12386873 firma lehed + officers/PSC veebist (ilma võtmeta
võimalik), võrdlus entiteedifailidega. Omanik: teine AI.

## 3. Arquivo.pt täistekstiotsing

Meetod: `arquivo.pt/textsearch?q=<päring>&maxItems=5`, 10 päringut,
2 s vahe. estimated = Arquivo hinnang, mitte täpne arv.

| Päring | estimated | Esimesed tulemused (tstamp, URL) | Silt |
|---|---|---|---|
| "СОРМ" Protei | 9 | 20230722 novayagazeta.eu WhatsApp-jälgimise lugu; 20190907 freedomhouse.org Russia 2011/2012 | Fact |
| "СОРМ" "НТЦ Протей" | 9 | 20221113/20230208 vasexperts.ru DPI võrdlus; 20220528/20231211 niits.ru softswitch raamat | Fact |
| "Protei" SORM | 200 | 20241031 dialogo-americas.com Nicaragua; 20241031 cepa.org Russia exports digital surveillance; ülejäänu müra (string-db proteiin) | Fact |
| "Norsi-Trans" | 506 | 20210922 tadviser.com projekt; 20231206 theregister.com Loongson sanktsioon; 20200904 huawei.com JV | Fact |
| "VAS Experts" DPI | 284 | vasexperts.ru/products/skat mitu snapshotti 2022–2023 | Fact |
| "Citadel" СОРМ | 17 | 20240202 ctdl.ru vakants (Citadel enda domeen!); 20230722 novayagazeta.eu | Fact |
| "Nexign" СОРМ | 17 | peamiselt ru.wikipedia СОРМ viited, meduza.io Cherepennikov 2023 | Fact |
| "Silat" Protei | 56 | peamiselt müra, seost ei näidanud esiviisik | Fact meetodi kohta |
| "Protei Europa" | 5 | 20230327 ariregister.rik.ee 14162440; 20240821 africatechfestival.com AfricaCom 2024 exhibitor; 20200113 MWC Barcelona 2020 | Fact |
| "SearchInform" | 4538 | br/es.searchinform.com 20201002, softonic, ru.wikipedia | Fact |

**Logic-deduction:** Arquivo väärtus on kustutatud/vanade lehtede
täistekst — ctdl.ru vakants ja vasexperts.ru DPI võrdlus on
sellised, mida Wayback URL-otsing ei anna. Järgmine samm:
"СОРМ" + iga firma kirillitsa nimi eraldi (Цитадель, Норси-Транс,
ВАС Экспертс, Нексайн) + domeenide versionHistory pakk.
Omanik: teine AI.

## 4. Common Crawl CDX

Meetod: `index.commoncrawl.org/<indeks>-index?url=<domeen>&output=json&limit=3`,
16 domeeni entiteetide failidest, 2,5 s vahe, timeout 40 s.
Indeksid: CC-MAIN-2026-51 (dets 2026, collinfo järgi uusim),
2026-47, 2025-30.

**Fact:** 2026-51 kõik 16 domeeni 504 Gateway Time-out (üks
RemoteDisconnected); 2026-47 protei.ru 504; 2025-30 osaliselt
töötas. Indeksiserver oli 2026-12-22 õhtul üle koormatud/maas —
504 = kontrollimata, mitte "capture puudub".

CC-MAIN-2025-30 tulemused:

| Domeen | HTTP | Tulemus |
|---|---|---|
| protei.ru | 200 | 20250714030506 https://protei.ru/ status 200, lang rus,eng |
| searchinform.com | 200 | 20250711220828 status 200, lang eng (2 rida limit 3 sees) |
| speechpro.com | 200 | 20250716233911 status 200, lang eng |
| itglobal.com | 404 | No Captures found (ainult juurdomeen, alamdomeenid kontrollimata) |
| aloe-systems.com | 404 | No Captures found (sama piirang) |
| protei.com, protei.ee, silattech.com, vasexperts.com, ntechlab.com, norsi-trans.com, bastion-tech.ru, mfisoft.ru | 504 | kontrollimata |
| protei-st.ru, comunitat.tech, nexign.com | katkestus | kontrollimata |

Järgmine samm: kordus teisel ajal ainult 504/katkestuse
domeenidele, üks indeks korraga, `url=<domeen>/*&collapse=urlkey`
kui server vastab; bulk jaoks Columnar Index, mitte CDX
põmmutamine. Omanik: teine AI.

## 5. Kokkuvõte omanikuahelate ja arhiivi kohta

- Omanikuahel: GLEIF + Companies House annavad klastrile 2
  kinnitatud rida (Protei Europa LEI lapsed; SearchInform UK
  dissolved 2016) ja 3 kandidaati kontrolliks (ALOE SYSTEMS
  LIMITED, ITGLOBAL.US, SILAT LTD). Ülejäänu LEI/UK puudub
  selle meetodiga — Andorra/RU ahel jääb RIK/EGRUL/ICIJ kanda.
- Arhiiv: Arquivo.pt töötab ja annab täisteksti seoseid juba
  esimeses pakis; Common Crawl CDX on täna serveri tõttu
  poolik, kordus võlgu. Kolm arhiivi koos (Wayback + Arquivo +
  Common Crawl) jääb eesmärgiks, täna tõestatud 1/3 uuest osast.
