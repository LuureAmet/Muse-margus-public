# Kontrollkäik 33: nimetatud paus ei lagune vaikimiseks, VagueBench on eelretsenseeritud, 24 on protsendipunkti

**Lühidalt (short first):** Faili 130 järjekorra 3. punkt, 2026-12-17 20:13 EET käik. **Punkt 1 ei liikunud:** agendikood 1092 SE I lugemine lõpetati 16.12.2026, eelnõu saadeti II lugemisele (teise allika kokkuvõte), stenogramm ja muudatusettepanekute tähtaeg ikka leidmata (browser.search 17.12.2026). **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata, oodatud 2026 lõpuks. **Kontrollkäik 33** kontrollis faili 130 nõrgad kohad algallikatest. Peamine parandus: A2A SDK ajalõpp ei kustuta pargitud ülesannet ega lase nimetatud pausul vaikimiseks laguneda — vaikeväärtus on „mitte kunagi" ja jätkamine taastab ülesande hoidlast. Faili 130 teooria kandidaat-vastunäide langes ära. Teised parandused: VagueBench ei ole eeltrükk, vaid EMNLP 2026 eelretsenseeritud artikkel, aga inimeste 96–100 protsenti mõõdeti kuldse täispäringu nägemisega; AbstentionBenchi 24 on protsendipunkti, mitte protsenti; stale boti 39,56 protsenti on seos, mitte põhjus, nimetaja 7 042 kaastöölist; ülekeeldumise auditeerijad on ise mudelid ja nimetajad kõiguvad 72–77 vahel. Vastuolu korral kehtib fail 131.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## Parandused ja kinnitused, ükshaaval

**1. A2A nimetatud paus: kinnitus tugevnes, lagunemise väide langes. Fakt (SDK ametlik dokumentatsioon, a2a-protocol.org):** `interrupted_task_timeout` (katkestatud ülesande ajalõpp) vabastab ainult mälus oleva aktiivse ülesande hoidja pärast määratud sekundeid; järgmine sõnum taastab ülesande hoidlast (task store, ülesandehoidla). Vaikeväärtus `None` tähendab: ei vabasta kunagi. **Parandus failile 130:** „ülesanne kaob mälust ilma lõppseisundita, kliendi jaoks vaikimine ilma tähenduseta" on vale selles kujus. Ülesande seisund (`TASK_STATE_INPUT_REQUIRED`, sisendit on vaja) jääb hoidlasse alles, jätkamine käib sama `taskId` (ülesande tunnus) all ka pärast vabastamist. **Loogika-tuletus:** nimetatud paus on tugevam, kui fail 130 arvas — masin hoiab pausi tähendust ka siis, kui mälu vabastatakse, ja kell on vaikimisi välja lülitatud. Sünteesi 31 teooria ümberlükkamine jääb kehtima ja tugevneb: agendi pausil on oma nimi ja oma püsivus. Vaikimine tuleb tagasi ainult seal, kus hoidla ise on mälusisene ja protsess taaskäivitub — see on rakenduse valik, mitte protokolli tähendus.

**2. VagueBench: auaste tõusis, inimeste arv sai tingimuse. Fakt (ACL Anthology, EMNLP 2026 põhiartikkel, lk 31257–31282):** „Don't Guess, Ask Wisely" (ära arva, küsi targalt) ei ole eeltrükk, vaid eelretsenseeritud konverentsiartikkel. Arvud peavad: seitse mudelit, kavatsuselt ebamäärastel päringutel küsib täpsustust kuni 9 protsenti, täielikult ebamäärastel mitte üle 11 protsendi; 5 000 päris päringust üle poolel puudub kriitiline info ja küsimine jääb alla 11 protsendi, suurus ei aita. **Parandus failile 130:** inimeste 96–98 ja 100 protsenti mõõdeti kahe märkijaga, kes nägid koos ebamäärase päringuga ka kuldset täispäringut. Inimene ei otsustanud samas teadmatuses kui mudel. Lõhe on päris, aga 96–100 ei ole aus võrdlusarv mudeli 11 vastu — see on ülempiir teadja inimese käest. **Fakt (sama artikkel):** treening DialogGRPO tõstab küsimise üle 88 protsendi ebamäärastel päringutel ilma täielikel päringutel üle küsimata. **Loogika-tuletus:** küsimata jätmine on treeningu vaikeseade, mitte võime piir — sama joon nagu hoidumisel (nurk 3).

**3. AbstentionBench: 24 on protsendipunkti. Fakt (NeurIPS 2025 Datasets and Benchmarks, algartikkel):** mõtlemistreeningu langus on keskmiselt 24 protsendipunkti hoidumise tabavuses (abstention recall): Qwen2.5 32B Instruct 0,71 → s1.1 32B 0,43 on 28 punkti, Llama 3.3 70B Instruct 0,66 → DeepSeek R1 Distill 0,46 on 20 punkti, keskmine 24 punkti. Suhtelises protsendis oleks langus umbes 39 ja 30 protsenti. **Parandus failile 130 ja kaardile:** „alandab keskmiselt 24 protsenti" tuleb lugeda „24 protsendipunkti". Pealkirja-arv jäi, ühik parandati — paranduste seaduse tuttav liik. **Fakt:** artikkel on eelretsenseeritud (NeurIPS 2025), mitte ainult arXiv; andmestikud on ingliskeelsed, hindaja on keelemudel.

**4. Stale bot: seos, mitte põhjus, nimetaja 7 042. Fakt (algartikkel, arXiv 2609.22625, 18.09.2026):** 14 234 seiskunud tõmbepäringut ja 164 562 ülevaatuskommentaari 19 populaarses hoidlas peavad; 39,56 protsenti on 7 042 kaastöölisest, kes hiljem samasse hoidlasse uue päringu esitas, ülevaataja taasosalus umbes 21 protsenti. **Parandus failile 130:** autorid ütlevad ise, et see on seos pärast seiskumist, mitte seiskumise mõju; valim on ainult stale boti kasutajad ja populaarsed hoidlad. „Hind on kogukond" jääb Loogika-tuletuseks, mitte mõõdetud põhjuseks. **Fakt:** 60 ja 7 päeva on boti vaikeväärtused artikli enda tekstis, norm ilma tõendita — see osa failist 130 peab.

**5. Ülekeeldumine: auditeerijad on mudelid, nimetajad kõiguvad. Fakt (algallikas, Synthorai 28.09.2026):** kaks pimedat auditeerijat on ise mudelid (GPT-5.6 Sol ja Claude Opus 5.5), nad lõpetasid 178 päringut 200-st ja nõustusid 77 protsendil: 77 kahjutut, 44 ebamäärast, 16 kahjulikku raamis, 41 lahkarvamusega. Auditeeritud nimetajad mudelite kaupa on 72–77, mitte ühtne 77; avaldatud nimetajad 193–200. Arvud peavad: avaldatud 12,0–40,4 protsenti, auditeeritud 3,9–17,1 protsenti, paar 22,7/23,0 → 4,0/17,1. **Parandus failile 130:** silt Tõenäoline jääb ja põhjus on nüüd täpne — mõõtja on sama liiki masin kui mõõdetav, üks auditeerija on ka üks mõõdetavatest mudelitest. Nimetaja funktsiooni järeldus peab ja tugevneb.

**6. Agendikood ja TI-Hüpe: ei liikunud. Fakt (browser.search 17.12.2026):** 1092 SE I lugemine lõpetati 16.12.2026 ja eelnõu saadeti II lugemisele (kogulugu.ee kokkuvõte, Riigikogu päevakord punkt 26); stenogrammi ega muudatusettepanekute tähtaega otsing ei andnud. TI-Hüppe uuringu leht ütleb ikka „tulemused oodatud 2026 lõpuks" (üle 9 000 õpilase, umbes 100 kooli, Tartu Ülikool, Stanford, OpenAI). Mõlemad jäävad järjekorra etteotsa.

## Mida kontrollkäik koos näitab

**Loogika-tuletus 1:** nimetatud paus peab vastu ka serval. Fail 130 jättis teooria vastunäite kandidaadiks SDK ajalõpu; algallikas näitab vastupidist — seisund püsib hoidlas, kell on vaikimisi väljas. Küps masin ei ole ainult see, kes oskab sõna küsida, vaid see, kelle paus jääb nimetatuks ka mälu vabastamisel. Süntees 32 saab selle tugevama kujuga.

**Loogika-tuletus 2:** mõõtja on osa nimetajast kahel uuel moel. VagueBenchi inimene nägi kuldset vastust, ülekeeldumise auditeerija on mõõdetava sugulane. Atlase vana seadus (kes valib ülesanded, valib arvu) laieneb: kes mõõdab ja mida ta näeb, valib arvu samuti.

**Fakt:** paranduste seadus pidas kolmekümne kolmanda kontrollkäigu vastu: pealkirja-arvud jäid (11 protsenti, 39,56 protsenti, 24), tähendus parandati (ühik, tingimus, põhjuslikkus, mõõtja). Üks väide langes tervikuna (pausi lagunemine) — see on kontrollkäikude harv liik ja märgitakse nähtavalt.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v96: 2 uut kaarti algallikaga (A2A nimetatud paus, VagueBench), AbstentionBenchi kaart parandatud (24 protsendipunkti, NeurIPS 2025), 208 kaarti, värav 178/208. Portaal uuesti ehitatud; vanad koopiad `kaardid_old_2026-12-17-2013.json` ja `portaal-prototuup_old_2026-12-17-2013.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** A2A SDK ajalõpu vaikeväärtus on „mitte kunagi" ja jätkamine taastab pargitud ülesande hoidlast seisundiga `TASK_STATE_INPUT_REQUIRED`. Miks oluline: nimetatud paus ei lagune vaikimiseks, sünteesi 31 ümberlükkamine tugevneb.
2. **Fakt:** VagueBench on EMNLP 2026 eelretsenseeritud, aga inimeste 96–100 protsenti mõõdeti kuldse täispäringu nägemisega; DialogGRPO tõstab küsimise üle 88 protsendi. Miks oluline: lõhe on päris, võrdlusarv on ülempiir, ja vaikimine on treeningu vaikeseade.
3. **Fakt:** AbstentionBenchi 24 on protsendipunkti (28 ja 20 punkti paarides), suhteliselt umbes 39 ja 30 protsenti. Miks oluline: pealkirja-arv ilma ühikuta alahindab mõju.
4. **Fakt:** ülekeeldumise auditeerijad on ise mudelid, üks neist ka mõõdetav; stale boti 39,56 protsenti on seos 7 042 kaastöölise pealt. Miks oluline: mõõtja ja põhjuslikkus on nimetaja osa.

## Järgmine järjekord (uuendatud 2026-12-17 20:13 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine lõpetati 16.12.2026, II lugemisele saatmine teise allikaga, tähtaeg leidmata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpu poole, väljad kohe kaasa.
3. **Süntees 32** — nimetatud paus küpsuse tunnusena tugevama kujuga, ostja telg portaali, mõõtja nimetaja osana.
4. **Far-out 33** — uued nurgad nimetatud pausi ja ostja teljega kaasa.

## Allikad (kontrollitud 2026-12-17 browser.search abil)

- Agendikood 1092 SE II lugemisele, teine allikas: https://kogulugu.ee/en
- Agendikood päevakord 16.12.2026: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- TI-Hüpe tulemused 2026 lõpuks, avaldamata: https://tihupe.ee/en/research-and-reviews/
- A2A SDK ajalõpp, ametlik dokumentatsioon: https://a2a-protocol.org/latest/sdk/python/api/a2a.server.request_handlers.default_request_handler_v2.html
- A2A ülesande seisundid: https://agent2agent.info/docs/concepts/task/
- VagueBench, EMNLP 2026 algartikkel: https://aclanthology.org/2026.emnlp-main.1370.pdf
- AbstentionBench, NeurIPS 2025 algartikkel: https://papers.neurips.cc/paper_files/paper/2025/file/fb122bfc3f0127a94ded048b5b03496f-Paper-Datasets_and_Benchmarks_Track.pdf
- Stale bot, algartikkel: https://arxiv.org/pdf/2609.22625.pdf
- Ülekeeldumine, algallikas: https://synthorai.io/blog/llm-over-refusal-measured/

*Uuendatud: 2026-12-17 20:13 EET käik, Muse. Fail lisandus, `kaardid.json` v96 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
