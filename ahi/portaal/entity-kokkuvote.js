/*
 * entity-kokkuvote.js — entity popup "Meie kokkuvõte" (.srcbox) sees.
 *
 * Andmed: portaal/entity-baas.md (22 entityt, kontrollitud 2026-12-25).
 * Uus nimi/termin kõigepealt entity-baas.md-sse, siis siia DATA-sse.
 * Ei avaldata eraldi; leht kaasab selle faili pärast mdRender/srcbtn skripti:
 *   <script src="entity-kokkuvote.js"></script>
 * Seejärel tehakse .srcbox-i laetud tekstis nimed/terminid automaatselt
 * klikitavaks (MutationObserver) ja klikk avab info kasti samas kohas:
 * mis, kuupäev, ±1 nädala aken, lingid täis URL-iga.
 * Käsitsi: EntityKokkuvote.linkify(element)
 */
(function () {
  "use strict";

  var DATA = [
  {
    "id": "stasi",
    "name": "Stasi",
    "aliases": [
      "Stasi"
    ],
    "info": "Fact — Saksa DV (Ida-Saksamaa) salapolitsei ja luure, Riikliku Julgeoleku Ministeerium. Jälgis oma inimesi, kogus toimikuid, värbas naabreid pealekaebajateks. Juht 1957–1989 Erich Mielke. Tippajal ~91 000 töötajat + ~189 000 informaatorit.",
    "date": "asutatud 08.02.1950, laiali 13.01.1990.",
    "window": "08.02.1950 ümber — Saksa DV oli asutatud 07.10.1949, Stasi loodi selle kaitseks; 13.01.1990 ümber — Berliini müür oli langenud 09.11.1989, kodanikud olid 15.01.1990 Stasi peakorteris toimikuid päästmas.",
    "links": [
      {
        "label": "Ülevaade, HTML",
        "url": "https://en.wikipedia.org/wiki/Stasi"
      },
      {
        "label": "Stasi manual, HTML",
        "url": "https://www.unredacted.info/espionage/the-stasis-manual-for-controlling-east-germany/"
      }
    ]
  },
  {
    "id": "zersetzung",
    "name": "Zersetzung",
    "aliases": [
      "Zersetzung",
      "Zersetzungi",
      "Zersetzungiga"
    ],
    "info": "Fact — Stasi meetod inimese elu salaja lammutada ilma vahistamise ja kohtuta: maine rikkumine, sõprade/töö äravõtmine, eneseusu hävitamine, isoleerimine. Sõna tähendab lagundamist/lammutamist. Ohvreid hinnanguliselt 300 000–500 000.",
    "date": "kodifitseeritud jaanuaris 1976 Direktiiviga 1/76.",
    "window": "jaanuar 1976 aken — Mielke direktiiv tegi varasema praktika ametlikuks reegliks; samal kümnendil USA-s Church Committee MKULTRA paljastused 1975–1977.",
    "links": [
      {
        "label": "Ülevaade, HTML",
        "url": "https://en.wikipedia.org/wiki/Zersetzung"
      },
      {
        "label": "Psychosecurity, HTML+video",
        "url": "https://www.psychosecurity.ai/zersetzung.html"
      }
    ]
  },
  {
    "id": "mkultra",
    "name": "MKUltra",
    "aliases": [
      "MKUltra",
      "MKULTRA",
      "MKULTRAga"
    ],
    "info": "Fact — CIA salaprogramm 1953–1973 käitumise kontrolli uurimiseks: uimastid (LSD, psilotsübiin alamprojekt 58), hüpnoos, piinamine. 149 alamprojekti, 80 asutust, inimesed sageli teadmata. 1973 hävitati enamik dokumente.",
    "date": "heaks kiidetud 1953, peainspektori raport 26.07.1963, hävitamine jaanuar 1973.",
    "window": "26.07.1963 aken — Earmani raport ühes eksemplaris hoiatas salajase testimise eest teadmatutel kodanikel alates 1955; jaanuar 1973 aken — hävitamine enne Watergate'i paljastusi, Helms/Gottlieb suuline korraldus.",
    "links": [
      {
        "label": "CIA IG raport 1963, HTML",
        "url": "https://theclassifiedrecord.com/documents/mkultra/ig-report-1963"
      },
      {
        "label": "Cryptome peegel, HTML",
        "url": "http://ns.linas.org/mirrors/cryptome.org/2001.11.13/mkultra-0003.htm"
      }
    ]
  },
  {
    "id": "cia",
    "name": "CIA",
    "aliases": [
      "CIA"
    ],
    "info": "Fact — USA välisluure agentuur, asutatud 1947. AHI loos: MKUltra tegija, Moskva signaali uurija, Havana juhtumite üks osapool ja hüvitiste maksja (heakskiit 21% vs teistel agentuuridel 67%).",
    "date": "18.09.1947 asutamine; AHI-s 2016–tänaseni.",
    "window": "2016 Havana algus aken — esimesed juhtumid 2016 lõpp, avalikuks sai 09.08.2017 State Departmenti briifingul.",
    "links": [
      {
        "label": "Gottlieb tunnistus NSA, HTML",
        "url": "https://nsarchive.gwu.edu/briefing-book/dnsa-intelligence/2025-10-30/top-secret-testimony-cias-mkultra-chief-50-years-later"
      }
    ]
  },
  {
    "id": "gru",
    "name": "GRU",
    "aliases": [
      "GRU 29155",
      "GRU"
    ],
    "info": "Fact — Vene sõjaväeluure. Üksus 29155 on salajane üksus, seotud Skripali mürgitamise ja sabotaažiga. Theory — AHI/Havana tegija: Insider/60 Minutes/ Spiegel 31.03.2024 paigutab liikmed juhtumite kohtadesse, lõplik tõestus puudub, ükski kohus pole kinnitanud.",
    "date": "uurimine avaldati 31.03.2024.",
    "window": "31.03.2024 aken — 01.04.2024 Pentagon kinnitas Vilniuse 2023 juhtumi, samal nädalal GRU teema maailma uudistes.",
    "links": [
      {
        "label": "The Insider, HTML",
        "url": "https://theins.org/en/politics/270425"
      },
      {
        "label": "Üksuse ülevaade, HTML",
        "url": "https://en.wikipedia.org/wiki/GRU_Unit_29155"
      },
      {
        "label": "60 Minutes transkript, HTML",
        "url": "https://www.rev.com/transcripts/60-minutes-investigation-into-havana-syndrome"
      }
    ]
  },
  {
    "id": "triptaan",
    "name": "Triptaan",
    "aliases": [
      "triptaanid",
      "triptaane",
      "triptaan",
      "Triptaan"
    ],
    "info": "Fact — migreeniravim (nt sumatriptaan), mis peatab hoo 30–90 minutiga, ei enneta. Enamik triptaane on trüptamiinid, serotoniini/DMT/psilotsiini sugulased, aga disainitud trippi mitte tegema: 5-HT1B/1D selektiivne, 5-HT2A peaaegu mitte. Naratriptaan tehniliselt mitte trüptamiin.",
    "date": "otsing algas Glaxos 1972, sumatriptaan turul Hollandis 1991.",
    "window": "1991 aken — esimene triptaan turul, migreeniravi muutus; patent lõppes 2006–2009, geneerik odav.",
    "links": [
      {
        "label": "Triptan ülevaade, HTML",
        "url": "https://www.edgepedia.org/triptan"
      },
      {
        "label": "Sumatriptan, HTML",
        "url": "https://www.edgepedia.org/sumatriptan"
      },
      {
        "label": "Humphrey MDedge 11.2008, HTML",
        "url": "https://www.mdedge.com/neurology/article/73369/headache-migraine/how-triptans-have-transformed-acute-treatment-migraine"
      }
    ]
  },
  {
    "id": "psilots-biin",
    "name": "Psilotsübiin",
    "aliases": [
      "psilotsübiini",
      "psilotsübiin",
      "Psilotsübiin"
    ],
    "info": "Fact — seente aine, kehas psilotsiin, 5-HT2A retseptor, sama mis LSD-l. Likely — üks doos võib migreeni/klastri eest nädalaid kaitsta (Yale 2021 n=10, p=0.003); garantii aken Theory, Yale 2026 aktiivne platseebo jõudis 8 nädalaga järele. Annustamisjuhiseid siin ei ole.",
    "date": "Hofmann isoleeris 1958; Yale uuring jaanuar 2021.",
    "window": "jaanuar 2021 aken — Schindleri RCT avaldati, migreenipäevad -1.65 vs -0.15 platseebo.",
    "links": [
      {
        "label": "PubMed, HTML",
        "url": "https://pubmed.ncbi.nlm.nih.gov:443/33184743/"
      },
      {
        "label": "Täistekst PMC, HTML",
        "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC8116458/"
      }
    ]
  },
  {
    "id": "lobotoomia",
    "name": "Lobotoomia",
    "aliases": [
      "lobotoomiat",
      "lobotoomia",
      "Lobotoomia"
    ],
    "info": "Fact — ajuoperatsioon, mis lõikas otsmikusagara ühendused, tegi inimesed kuulekaks ja tuimaks. Naisi ebaproportsionaalselt palju: Freeman-Watts 75% naisi, kuigi asutustes oli rohkem mehi. NSVL keelas esimesena 09.12.1950, enne kloorpromasiini 1952.",
    "date": "Freeman artikkel 1937, raamat 1942; NSVL keeld 09.12.1950.",
    "window": "09.12.1950 aken — Giljarovski algatus, sõnastus vastu inimlikkuse põhimõtetele; Läänes tehti edasi 1950ndatel.",
    "links": [
      {
        "label": "Science Based Medicine, HTML",
        "url": "https://sciencebasedmedicine.org/frontal-lobotomy-zombies-created-by-one-of-medicines-greatest-mistakes/"
      },
      {
        "label": "Ajalugu, HTML",
        "url": "https://www.drspeg.com/courses/00-general/lobotomy.html"
      },
      {
        "label": "Naised ja ravi, Omeka HTML",
        "url": "https://womenshistorymentalhealth.omeka.net/treaments"
      }
    ]
  },
  {
    "id": "mikrolained",
    "name": "Mikrolained",
    "aliases": [
      "mikrolainetega",
      "mikrolained",
      "mikrolaine",
      "Mikrolained"
    ],
    "info": "Fact — raadiolained, nagu mikrolaineahi ja wifi, aga võimsus ja pulss loevad. Frey efekt: pulsilised mikrolained peas tekitavad klõpsu heli. National Academies 2020: pulsiline RF on AHI mehhanismina usutav, tegija lahendamata. Igapäeva EMF ei ole sama võimsusklass.",
    "date": "Frey kirjeldas 1961; Cesaro memo 27.09.1967; NAS raport 12.2020.",
    "window": "12.2020 aken — NAS raport avaldati, NPR 06.12.2020 pealkiri mikrolained kõige usutavam põhjus; skeptikute vastuväide 03.2021.",
    "links": [
      {
        "label": "NPR 06.12.2020, HTML",
        "url": "https://www.nprillinois.org/health-harvest/2020-12-06/microwave-radiation-most-plausible-cause-of-diplomats-ailments-report-says"
      },
      {
        "label": "Skeptical Inquirer vastuväide 2021, HTML",
        "url": "https://skepticalinquirer.org/2021/03/nas-report-on-havana-syndrome-mired-in-controversy/"
      }
    ]
  },
  {
    "id": "direktiiv-1-76",
    "name": "Direktiiv 1/76",
    "aliases": [
      "Direktiiv 1/76",
      "Direktiivi 1/76",
      "direktiiv 1/76",
      "1/76"
    ],
    "info": "Fact — Mielke jaanuari 1976 Stasi direktiiv: sihtmärgid peavad pragunema, halvama, desorganiseeruma ja isoleeruma. Riigi enda sõnastus, mitte ohvrite tõlgendus. Ebaõnnestumised organiseeritakse eneseusu hävitamiseks.",
    "date": "jaanuar 1976.",
    "window": "jaanuar 1976 aken — Zersetzung sai ametliku reegli; samal ajal USA-s MKULTRA paljastuste järelkaja.",
    "links": [
      {
        "label": "Inglise tõlge, HTML",
        "url": "https://shibumi.dev/posts/zersetzung/"
      },
      {
        "label": "Täistekst archive.org, txt",
        "url": "https://archive.org/stream/Richtlinie.-1-76-ov/Final.Richtlinie.1-76_ov_djvu.txt"
      }
    ]
  },
  {
    "id": "cesaro",
    "name": "Cesaro",
    "aliases": [
      "Richard S. Cesaro",
      "Cesaro"
    ],
    "info": "Fact — Richard S. Cesaro, ARPA juht; 27.09.1967 memo: käitumise kontroll madala taseme moduleeritud mikrolainetega relvarakenduseks, otsene inimkatse võib olla vajalik. Project BIZARRE/PANDORA.",
    "date": "27.09.1967.",
    "window": "27.09.1967 aken — Moskva signaal käis juba 1953–1977, USA saatkonna inimesi kiiritati madalal tasemel, neile ei öeldud kuni 06.02.1976.",
    "links": [
      {
        "label": "Memo PDF originaal",
        "url": "https://nsarchive.gwu.edu/sites/default/files/documents/rhwvuj-tzy4b/08.pdf"
      },
      {
        "label": "NSA briefing 13.09.2022, HTML",
        "url": "https://nsarchive.gwu.edu/briefing-book/intelligence-russia-programs/2022-09-13/moscow-signals-declassified-microwave"
      }
    ]
  },
  {
    "id": "gottlieb",
    "name": "Gottlieb",
    "aliases": [
      "Sidney Gottlieb",
      "Gottliebi",
      "Gottlieb"
    ],
    "info": "Fact — Sidney Gottlieb, CIA MKULTRA juht. Tema sõnad: eesmärk võis olla panna inimene käituma ebaregulaarselt, et kolleegid kaotaksid usu tema vastutusvõimesse. 1973 hävitati dokumendid tema/Helmsi korraldusel.",
    "date": "tunnistus 15.–18.10.1975 Church Committee, avalikustatud 30.10.2025.",
    "window": "15.–18.10.1975 aken — Church Committee kuulamised, MKULTRA avalikuks; 30.10.2025 aken — tunnistus avalikustati 50 aastat hiljem.",
    "links": [
      {
        "label": "NSA 30.10.2025, HTML",
        "url": "https://nsarchive.gwu.edu/briefing-book/dnsa-intelligence/2025-10-30/top-secret-testimony-cias-mkultra-chief-50-years-later"
      }
    ]
  },
  {
    "id": "mielke",
    "name": "Mielke",
    "aliases": [
      "Erich Mielke",
      "Mielke"
    ],
    "info": "Fact — Erich Mielke, Stasi minister 1957–1989, Direktiivi 1/76 andja. Tema ajal Zersetzung, toimikud, informaatorite võrk.",
    "date": "minister 1957–1989, direktiiv jaanuar 1976, tagasiastumine 07.11.1989.",
    "window": "07.11.1989 aken — 09.11.1989 Berliini müür langes, Stasi lõpp algas.",
    "links": [
      {
        "label": "Direktiivi tõlge, HTML",
        "url": "https://shibumi.dev/posts/zersetzung/"
      },
      {
        "label": "Stasi ülevaade, HTML",
        "url": "https://en.wikipedia.org/wiki/Stasi"
      }
    ]
  },
  {
    "id": "freeman",
    "name": "Freeman",
    "aliases": [
      "Walter Freeman",
      "Freemani",
      "Freeman"
    ],
    "info": "Fact — Walter Freeman, USA lobotoomia populariseerija. Oma sõnad: iga patsient kaotab midagi, spontaansust, sära. Edu mõõt oli osakonna vaikus ja kuulekus. 75% naisi 1942.",
    "date": "1937 artikkel, 1942 raamat Psychosurgery.",
    "window": "1942 aken — raamat kinnistas meetodi; NSVL keeld tuli 09.12.1950.",
    "links": [
      {
        "label": "Science Based Medicine, HTML",
        "url": "https://sciencebasedmedicine.org/frontal-lobotomy-zombies-created-by-one-of-medicines-greatest-mistakes/"
      }
    ]
  },
  {
    "id": "hofmann",
    "name": "Hofmann",
    "aliases": [
      "Albert Hofmann",
      "Hofmanni",
      "Hofmann"
    ],
    "info": "Fact — Albert Hofmann, Sandozi keemik. LSD süntees 16.11.1938 ergotamiini migreenikeemia kõrvalsaadusena, toime avastus aprill 1943; psilotsübiin isoleeritud 1958. Ühendav isik migreeni ja seente vahel.",
    "date": "1938, 1943, 1958.",
    "window": "aprill 1943 aken — jalgrattasõit LSD mõju all, kuulus lugu; 1958 aken — Wassoni seened, Sandoz sai materjali.",
    "links": [
      {
        "label": "Britannica, HTML",
        "url": "https://www.britannica.com/biography/Albert-Hofmann"
      },
      {
        "label": "Ülevaade, HTML",
        "url": "https://en.wikipedia.org/wiki/Albert_Hofmann"
      }
    ]
  },
  {
    "id": "hughes",
    "name": "Hughes",
    "aliases": [
      "Chase Hughes",
      "Hughesi",
      "Hughes"
    ],
    "info": "Fact — Chase Hughes, Rogan #2278. Rääkis temporaalsagara epilepsiast, mitte peavalust/migreenist (transkriptis headache 0, migraine 0). Väide SSRI+metüleensinine uuringute tagasivõtmisest vale, FDA hoiatus kehtib. Nõrk tunnistaja, haigus võib olla tõeline.",
    "date": "25.02.2025.",
    "window": "25.02.2025 aken — episood avaldati, metüleensinise müügilugu levis; kontroll transkriptist näitas epilepsia, mitte migreen.",
    "links": [
      {
        "label": "Transkript Podscripts, HTML",
        "url": "https://podscripts.co/podcasts/the-joe-rogan-experience/2278-chase-hughes"
      },
      {
        "label": "Transkript HappyScribe, HTML",
        "url": "https://podcasts.happyscribe.com/the-joe-rogan-experience/2278-chase-hughes"
      }
    ]
  },
  {
    "id": "schindler",
    "name": "Schindler",
    "aliases": [
      "Emmanuelle Schindler",
      "Schindleri",
      "Schindler"
    ],
    "info": "Fact — Emmanuelle Schindler, Yale neuroloog. 2021 psilotsübiini migreeni RCT n=10 p=0.003; 2026 aktiivne platseebo uuring n=18, erinevus mitte oluline p=0.102, 8 nädalaga kõik rühmad ~50% langus.",
    "date": "jaanuar 2021; 2026 epub 29.12.2025.",
    "window": "jaanuar 2021 aken — esimene kontrollitud signaal; 29.12.2025 aken — tugevam vastutõend garantii aknale, suund jäi samaks.",
    "links": [
      {
        "label": "PubMed, HTML",
        "url": "https://pubmed.ncbi.nlm.nih.gov:443/33184743/"
      },
      {
        "label": "Täistekst PMC, HTML",
        "url": "https://pmc.ncbi.nlm.nih.gov/articles/PMC8116458/"
      }
    ]
  },
  {
    "id": "newland",
    "name": "Newland",
    "aliases": [
      "John Newland",
      "Newlandi",
      "Newland"
    ],
    "info": "Fact — John Newland, One Step Beyond juht. 24.01.1961 episood The Sacred Mushroom: sõi seeni kaamera ees, kaarditest 5/50 enne, 12/50 pärast, pilditest 0/8 → 6/8. Väide, mitte tõestus, üks inimene pimestamata. Osa allikaid ütleb 04.01.1961, lahknevus märgitud.",
    "date": "24.01.1961 ABC.",
    "window": "jaanuar 1961 aken — mustvalge TV, sponsor Alcoa pidas Mehhiko materjali liiga imelikuks, labor lisati; episood jäeti hiljem kordustest välja.",
    "links": [
      {
        "label": "Muir intervjuu, HTML",
        "url": "https://johnkennethmuir.com/JohnKennethMuirsRetroTVFile_onestepbeyond.html"
      },
      {
        "label": "ScienceBlogs 17.07.2008, HTML",
        "url": "https://scienceblogs.com/neurophilosophy/2008/07/17/selfexperimenting-with-magic-mushrooms"
      },
      {
        "label": "TV IV episood, HTML",
        "url": "http://tviv.org/One_Step_Beyond/The_Sacred_Mushroom"
      }
    ]
  },
  {
    "id": "puharich",
    "name": "Puharich",
    "aliases": [
      "Andrija Puharich",
      "Puharich"
    ],
    "info": "Fact — Andrija Puharich, parapsühholoog, The Sacred Mushroom 1959, Beyond Telepathy 1962, 1961 Newlandiga TV-s. Väited psi tugevnemisest on väited, mitte kontrollitud tõestus. CIA alamprojekt 58 jälgis seeni.",
    "date": "1959, 1961, 1962.",
    "window": "1961 aken — TV episood Newlandiga; samal ajal CIA seente huvi Wassoni 1956 loo järel.",
    "links": [
      {
        "label": "Beyond Telepathy raamat, HTML",
        "url": "https://www.simonandschuster.com/books/Beyond-Telepathy/Andrija-Puharich/9781644116906"
      }
    ]
  },
  {
    "id": "humphrey",
    "name": "Humphrey",
    "aliases": [
      "Patrick Humphrey",
      "Humphrey"
    ],
    "info": "Fact — Patrick Humphrey, Glaxo farmakoloog. 1972 alustas migreeni- ravimi otsingut IV serotoniini toimest, sumatriptaan turul 1991. Triptaan disainitud trippi mitte tegema.",
    "date": "1972 algus, 1991 turule.",
    "window": "1991 aken — sumatriptaan Hollandis turul, USA 1993.",
    "links": [
      {
        "label": "IHS isikuleht, HTML",
        "url": "https://ihs-headache.org/people/patrick-p-a-humphrey/"
      },
      {
        "label": "Triptaanide areng, HTML",
        "url": "https://en.wikipedia.org/wiki/Discovery_and_development_of_triptans"
      }
    ]
  },
  {
    "id": "havana",
    "name": "Havana",
    "aliases": [
      "Havana syndrome",
      "Havannas",
      "Havana",
      "Havanna"
    ],
    "info": "Fact — 2016 lõpp USA ja Kanada diplomaadid Havannas: äkiline heli, surve peas, kõrvavalu, pearinglus, hiljem mälu/tasakaalu häired. USA 24–26, Kanada 14 inimest. Kolm telge: vigastus real, mehhanism pulsiline RF usutav, tegija lahendamata.",
    "date": "2016–2017 juhtumid, avalik 09.08.2017.",
    "window": "09.08.2017 aken — State Department tunnistas avalikult; 2018 Guangzhou, 2021 Viin/Bogota/Hanoi, 2023 Vilnius.",
    "links": [
      {
        "label": "NPR NAS 06.12.2020, HTML",
        "url": "https://www.nprillinois.org/health-harvest/2020-12-06/microwave-radiation-most-plausible-cause-of-diplomats-ailments-report-says"
      },
      {
        "label": "Skeptical Inquirer vastuväide, HTML",
        "url": "https://skepticalinquirer.org/2021/03/nas-report-on-havana-syndrome-mired-in-controversy/"
      }
    ]
  },
  {
    "id": "vilnius",
    "name": "Vilnius",
    "aliases": [
      "Vilniuses",
      "Vilniuse",
      "Vilnius"
    ],
    "info": "Fact — juuli 2023 NATO tippkohtumine Vilniuses, kõrgem USA kaitseministeeriumi ametnik sai AHI sarnased sümptomid, Pentagon kinnitas 01.04.2024. Theory — GRU tegija, tõestus puudub.",
    "date": "tippkohtumine 11.–12.07.2023, kinnitus 01.04.2024.",
    "window": "11.–12.07.2023 aken — NATO tippkohtumine Leedus, Eesti naabruses; 31.03.2024 aken — 60 Minutes GRU uurimine, järgmisel päeval Pentagoni kinnitus.",
    "links": [
      {
        "label": "AP/WCIA 01.04.2024, HTML",
        "url": "https://www.wcia.com/news/politics/ap-politics/ap-us-defense-official-had-havana-syndrome-symptoms-during-a-2023-nato-summit-the-pentagon-confirms/amp/"
      },
      {
        "label": "60 Minutes transkript, HTML",
        "url": "https://www.rev.com/transcripts/60-minutes-investigation-into-havana-syndrome"
      }
    ]
  }
];

  var byId = {};
  var aliasToId = {};
  var aliases = [];
  DATA.forEach(function (e) {
    byId[e.id] = e;
    e.aliases.forEach(function (a) {
      aliasToId[a.toLowerCase()] = e.id;
      aliases.push(a);
    });
  });
  aliases.sort(function (a, b) { return b.length - a.length; });

  function escRe(s) { return s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"); }
  // Sõnapiir Unicode-tähtedele: ees/tagajärjel ei tohi olla tähte ega numbrit.
  var PATTERN = new RegExp(
    "(?<![\\p{L}\\p{N}])(" + aliases.map(escRe).join("|") + ")(?![\\p{L}\\p{N}])",
    "giu"
  );

  function escHtml(s) {
    return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;")
      .replace(/>/g, "&gt;").replace(/"/g, "&quot;");
  }

  function injectStyle() {
    if (document.getElementById("entity-kokkuvote-style")) return;
    var st = document.createElement("style");
    st.id = "entity-kokkuvote-style";
    st.textContent =
      ".ent-kokkuvote{background:none;border:0;border-bottom:1px dotted #7fb2e5;" +
      "color:#a8d4ff;cursor:pointer;font:inherit;padding:0}" +
      ".ent-kokkuvote:hover,.ent-kokkuvote:focus{color:#fff;text-shadow:0 0 10px #38bdf8}" +
      ".entity-popup{position:fixed;z-index:9999;max-width:min(92vw,460px);" +
      "max-height:80vh;overflow:auto;background:#07111f;color:#e6f4ff;" +
      "border:1px solid #2e6fb7;border-radius:10px;padding:14px 16px;" +
      "box-shadow:0 10px 40px rgba(0,0,0,.7);line-height:1.55;font-size:15px}" +
      ".entity-popup h4{margin:0 28px 8px 0;color:#fff}" +
      ".entity-popup p{margin:6px 0}.entity-popup ul{margin:6px 0;padding-left:18px}" +
      ".entity-popup a{color:#7dd3fc;word-break:break-all}" +
      ".entity-popup .ent-close{position:absolute;top:6px;right:10px;background:none;" +
      "border:0;color:#a8d4ff;font-size:20px;cursor:pointer}";
    document.head.appendChild(st);
  }

  var popup = null;
  var popupFor = null;

  function closePopup() {
    if (popup) popup.remove();
    if (popupFor) popupFor.setAttribute("aria-expanded", "false");
    popup = null;
    popupFor = null;
  }

  function openPopup(btn, entity) {
    injectStyle();
    if (popupFor === btn) { closePopup(); return; }
    closePopup();
    popup = document.createElement("div");
    popup.className = "entity-popup";
    popup.setAttribute("role", "dialog");
    popup.setAttribute("aria-label", entity.name);
    var links = entity.links.map(function (l) {
      return '<li>' + escHtml(l.label) + ' — <a href="' + escHtml(l.url) +
        '" target="_blank" rel="noopener">' + escHtml(l.url) + "</a></li>";
    }).join("");
    popup.innerHTML =
      '<button class="ent-close" aria-label="Sulge">×</button>' +
      "<h4>" + escHtml(entity.name) + "</h4>" +
      "<p>" + escHtml(entity.info) + "</p>" +
      "<p><b>Kuupäev:</b> " + escHtml(entity.date) + "</p>" +
      (entity.window ? "<p><b>±1 nädal:</b> " + escHtml(entity.window) + "</p>" : "") +
      "<ul>" + links + "</ul>";
    document.body.appendChild(popup);
    var r = btn.getBoundingClientRect();
    var left = Math.max(8, Math.min(r.left, window.innerWidth - popup.offsetWidth - 8));
    var top = r.bottom + 6;
    if (top + popup.offsetHeight > window.innerHeight - 8) {
      top = Math.max(8, r.top - popup.offsetHeight - 6);
    }
    popup.style.left = left + "px";
    popup.style.top = top + "px";
    popupFor = btn;
    btn.setAttribute("aria-expanded", "true");
    popup.querySelector(".ent-close").addEventListener("click", closePopup);
  }

  document.addEventListener("click", function (ev) {
    var btn = ev.target.closest ? ev.target.closest(".ent-kokkuvote") : null;
    if (btn) {
      ev.preventDefault();
      openPopup(btn, byId[btn.dataset.ent]);
      return;
    }
    if (popup && !popup.contains(ev.target)) closePopup();
  });
  document.addEventListener("keydown", function (ev) {
    if (ev.key === "Escape") closePopup();
  });

  var SKIP = { A: 1, BUTTON: 1, CODE: 1, PRE: 1, SCRIPT: 1, STYLE: 1, TEXTAREA: 1 };

  function linkify(root) {
    if (!root || root.dataset.entDone) return;
    injectStyle();
    var walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT, {
      acceptNode: function (node) {
        var p = node.parentElement;
        while (p && p !== root) {
          if (SKIP[p.tagName] || p.classList.contains("entity-popup")) {
            return NodeFilter.FILTER_REJECT;
          }
          p = p.parentElement;
        }
        PATTERN.lastIndex = 0;
        return PATTERN.test(node.nodeValue)
          ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_REJECT;
      }
    });
    var nodes = [];
    while (walker.nextNode()) nodes.push(walker.currentNode);
    nodes.forEach(function (node) {
      var frag = document.createDocumentFragment();
      var last = 0;
      var m;
      PATTERN.lastIndex = 0;
      while ((m = PATTERN.exec(node.nodeValue)) !== null) {
        frag.appendChild(document.createTextNode(node.nodeValue.slice(last, m.index)));
        var btn = document.createElement("button");
        btn.type = "button";
        btn.className = "ent-kokkuvote";
        btn.dataset.ent = aliasToId[m[1].toLowerCase()];
        btn.setAttribute("aria-haspopup", "dialog");
        btn.setAttribute("aria-expanded", "false");
        btn.textContent = m[1];
        frag.appendChild(btn);
        last = m.index + m[1].length;
      }
      frag.appendChild(document.createTextNode(node.nodeValue.slice(last)));
      node.parentNode.replaceChild(frag, node);
    });
    root.dataset.entDone = "1";
  }

  function init() {
    document.querySelectorAll(".srcbox").forEach(linkify);
    // "Meie kokkuvõte" kast täidetakse fetch-iga pärast klikki:
    // jälgi uusi .srcbox-e ja nende sisu muutumist.
    var observer = new MutationObserver(function (mutations) {
      mutations.forEach(function (mu) {
        var el = mu.target.nodeType === 1 ? mu.target : mu.target.parentElement;
        var box = el && el.closest ? el.closest(".srcbox") : null;
        if (box && box.textContent.trim() && box.textContent.trim() !== "Laen...") {
          delete box.dataset.entDone;
          observer.disconnect();
          linkify(box);
          observer.observe(document.body, { childList: true, subtree: true });
        }
      });
    });
    observer.observe(document.body, { childList: true, subtree: true });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }

  window.EntityKokkuvote = { data: DATA, linkify: linkify, close: closePopup };
})();
