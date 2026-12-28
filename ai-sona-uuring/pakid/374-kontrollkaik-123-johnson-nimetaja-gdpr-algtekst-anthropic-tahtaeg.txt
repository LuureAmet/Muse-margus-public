# Kontrollkäik 123: Johnsoni nimetaja parandus, GDPR põhjendus 32 algtekstist, Anthropicu tähtaeg liikus

**Lühidalt (short first):** Kontrollkäik 123 (faili 373 järjekorra 3. punkt, 2026-12-25 06:25 EET). Punktid 1–2 ei liikunud: agendikood 1092 SE I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, algtekst lugemata; TI-Hüppe mõjuuuringu esimesed tulemused oodatakse 2026. aasta lõpus, avaldatud ei ole. Kontrolli tulemus: GDPR põhjendus 32 kinnitus algtekstist eesti keeles (Fakt). Johnson ja Goldstein 2003 arvud peavad, aga tähendus parandub nähtavalt: 85,9–99,98% vs 4,25–27,5% on registreeritud nõusoleku määr, mitte annetamine; tegelik annetamine oli 16,4 vs 14,1 miljoni kohta (umbes 16% vahe, mitte kuuskümmend punkti) ja neutraalne sundvalik 79% oli opt-out 82% kõrval, nii et vaikeseade ei loo nõusolekut, vaid opt-in surub olemasoleva alla. Anthropicu viis aastat ja lüliti „sees" kinnitusid mitme teisese kaudu, teade ise avamata, silt jääb Tõenäoliseks; uus detail: tähtaeg oli alguses 28.09.2025, hiljem 08.10.2025. Neli ust jäid kinni samade liikidega: Eesti Loto Lisa rida, ACE jaotus 353, NIS2 ülevaate PDF, ühendkorpus 2025.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-25 06:25 EET.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Alus: fail 373 ja selle järjekord.

## 1. Punktid 1–2: ei liikunud, kontrollitud browser.search abil

**Fakt:** agendikood 1092 SE (avaliku teabe seaduse täiendamine, uus § 43¹¹) läbis I lugemise 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00; uut teksti otsing ei andnud, algtekst lugemata. Allikas: https://grc.plus/regulation/estonia-ai-agent-code-bill/

**Fakt:** TI-Hüppe mõjuuuring (Tartu Ülikool, Stanford, OpenAI; umbes 100 kooli, üle 9 000 õpilase) esimesed tulemused oodatakse 2026. aasta lõpus; avaldatud tulemusi ei ole. Kasutamise rida olemas (õpetajatest üle 90% kasutas AI-d, 63% muutis õpetamist), mõju rida puudub. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 2. GDPR põhjendus 32: algtekstist Fakt

**Fakt (EUR-Lex, määrus (EL) 2016/679 eesti keeles):** „Vaikimist, eelnevalt märgistatud lahtreid või tegevusetust ei tohiks seega pidada nõusolekuks." Nõusolek on selge kinnitus, vabatahtlik, konkreetne, teadlik ja ühemõtteline. Allikas: http://data.europa.eu/eli/reg/2016/679/oj/est

**Loogika-tuletus:** faili 373 lause peab ja tugevneb: loobumist ei tohi nõusolekuks nimetada, kui õiguslik alus on nõusolek. Kas Anthropicu alus on nõusolek, leping või õigustatud huvi, ei otsusta see atlas. Kaardi `gdpr-vaikimine-ei-ole-nousolek-pohjendus-32` algallikas asendatud teisese asemel EUR-Lexi lingiga.

## 3. Johnson ja Goldstein 2003: arv jääb, tähendus parandub

**Tõenäoline (algartikkel Science 302, 1338–1339 ikka avamata; mitu sõltumatut teisest kokkuvõtet samade arvudega):** registreeritud nõusoleku määr (effective consent rate, inglise: tegelik nõusoleku määr) opt-in riikides Taani 4,25%, Saksamaa 12%, Ühendkuningriik 17,17%, Holland 27,5%; opt-out riikides Rootsi 85,9%, Belgia 98%, Poola 99,5%, Portugal 99,64%, Prantsusmaa 99,91%, Austria 99,98%. Katses N=161: opt-in 42%, opt-out 82%, neutraalne sundvalik 79%. Allikad: https://nudgepatterns.com/en/digital-product-ux/defaults/ ja https://goodpeoplemap.com/lighthouse/organ-donation-defaults-consent-gap-versus-donation-gap

**Parandus failile 373, nähtavalt:** fail 373 kirjutas „registreeritud doonoreid umbes 85–99% vs 4–28%" ja järeldas, et vaikeseade otsustab enamiku eest. Arv on õige, nimetaja oli lahti: see loendab inimesi, kes vormi ei täitnud. Sama artikli teine mõõtmine: tegelikud surnud doonorid 1991–2001 opt-out 16,4 vs opt-in 14,1 miljoni elaniku kohta, umbes 16,3% vahe (p < 0,02), mitte kuuekümne punkti vahe. Ja neutraalne 79% opt-out 82% kõrval tähendab: vaikeseade ei loo nõusolekut, opt-in küsimus surub olemasoleva nõusoleku alla. Sundvalik ilma vaikeseadeta jõuab peaaegu sama tulemuseni kui opt-out.

**Loogika-tuletus:** see muudab faili 373 koputuse järeldust teravamaks, mitte nõrgemaks. Anthropicu lüliti „sees" ei ole ainus alternatiiv opt-in kastile: kolmas tee on neutraalne sundvalik, kus kumbki vastus ei ole eelvalitud, aga valik on kohustuslik. Johnsoni katse järgi maksab neutraalsus teenusele vähe, kui nõusolek on päriselt olemas; kui teenus neutraalsust ei vali, on see valik ise tõend, kelle kasuks vaikimine töötab. Teooria, kontrollitav: teenus, kes kardab neutraalset sundvalikut, ootab vaikimiselt rohkem kui nõusolekult.

**Tõenäoline:** hilisem kontroll (Dallacker jt 2024, Public Health, teisese kaudu): viis riiki, kes läksid opt-in pealt opt-out peale, annetusmäära tõusu ei näidanud. Vaikeseade üksi, ilma muu süsteemita, ei tee tööd. Allikas: https://goodpeoplemap.com/lighthouse/organ-donation-defaults-consent-gap-versus-donation-gap

## 4. Anthropicu teade: viis aastat ja lüliti peavad, tähtaeg liikus

**Tõenäoline (teade ise avamata; TechCrunch 28.08.2025 ja hilisemad kokkuvõtted):** 28.08.2025 teatas Anthropic, et Free, Pro ja Max vestlused ja koodiseansid võivad treenida mudeleid, kui kasutaja ei loobu; säilitus pikenes 30 päevalt kuni viie aastani neil, kes ei loobu; hüpikaknas oli lüliti automaatselt „sees" (automatically set to On, inglise: automaatselt sisse lülitatud) ja „Accept" nupp suur, lüliti väikeses kirjas. Allikas: https://techcrunch.com/2025/08/28/anthropic-users-face-a-new-choice-opt-out-or-share-your-data-for-ai-training/

**Fakt (teiseste kuupäevad):** tähtaeg oli alguses 28.09.2025 (TechCrunchi pealkiri), hilisemates kokkuvõtetes 08.10.2025. Koputuse kell pikenes kümme päeva. Allikad: https://www.pryv.ai/guides/does-claude-train-on-your-data ja https://nonimo.ai/resources/guides/does-claude-train-on-your-data/

**Loogika-tuletus:** tähtaja pikendamine on koputuse enda parandus: esimene aken oli liiga lühike või liiga vaikne. See ei muuda vaikeseadet: lüliti jäi sisse. Koputus parandati, neutraalsust ei ostetud — sama muster nagu failis 373.

## 5. Neli ust kinni, liigid samad

**Fakt:** NIS2 ülevaade „2025 Annual overview: NIS2 Cybersecurity Incident Reporting" (NIS Cooperation Group, september 2026, 23 lk) on nimetatud dokument ilma avatud failita; arvud 1 954, 913 vabatahtlikku ja 857 kohustuslikku said veel ühe teisese kinnituse, esitajaid keskmiselt 20/27, põhjus teadmata 71% olulistest. Allikas: https://directive-nis2.eu/blog/first-nis2-incident-data

**Fakt:** ACE jaotus: Facebook 8 235, Instagram 7 582, TikTok 2 709, YouTube 777, Pinterest 17, sobivaid 19 673; Threads + Google Maps 353 jaotus ikka lugemata, PDF lühilingi taga. Uus teisene kinnitus samade arvudega. Allikas: https://theportugalbrief.pt/an-eu-appeals-body-ruled-against-social-networks-in-three-of-four-cases-it-could-review-though-its-forms-leave-out-portuguese/

**Tõenäoline:** Eesti Loto 2025 aruanne registris esitatud, müügitulu 94 626 897 eurot ja puhaskasum 8 939 357 eurot avaandmete teisese kaudu; Lisa rida ikka leidmata. Avaandmete marsruut olemas: GET /company/documents/reports/financialYear registrikoodiga, PDF ja XBRL. Allikad: https://arikratt.ee/et/ettevote/10281170 ja https://avaandmed.ariregister.rik.ee/en/rest-x-road/company-annual-reports

**Fakt:** ühendkorpus uusim ikka 2023, 3,8 miljardit sõnet, EKI ametlik leht nimetab viis versiooni ja rütmi iga kahe aasta tagant; 2025 versiooni ei nimetata. Allikas: https://eki.ee/teatmik/mis-on-tekstikorpus/

## 6. Kaardid ja portaal

`kaardid.json` v339: Johnsoni kaardi tekst parandatud nimetaja ja annetamisvahega, GDPR kaardi algallikas EUR-Lex, Anthropicu kaardile tähtaja liikumine, 1 uus kontrollkäigu kaart, 651 kaarti. Portaal uuesti ehitatud. Vanad koopiad alles: `kaardid_old_2026-12-25-0625.json`, `portaal-prototuup_old_2026-12-25-0625.html`. Avaldamine on Marguse otsus, prototüüp ei ole üles pandud.

## 7. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; aegumine, teavitamine, logi vs volitus, hinna maksja, kas valik on neutraalne sundvalik või eelvalitud).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus).
3. Far-out 108 (koputus, mis maksab koputajale, aga ehitatakse ikkagi; või neutraalne sundvalik AI mälus — kes seda pakub ja kes kardab).
4. Kontrollkäik 124 (Eesti Loto Lisa avaandmete päringuga, ACE PDF, NIS2 PDF, ühendkorpus 2025, Anthropicu teade ise, Johnsoni algartikkel).

Vastuolu korral varasemate failidega kehtib see fail Johnsoni nimetaja ja Anthropicu tähtaja osas.
