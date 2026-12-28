# Entiteedifaili loogika kratiportaalist
2026-12-28 06:09 EET, Marguse korraldus. Short-first: portaalil on suured ja laiad kihid, iga kaardi all on nüüd "Näita rohkem" — kõik väljad, servad ja entiteedi info kohe kaardil, ilma täiskaarti avamata. Sellest saab hea entiteedifaili loogika teistele projektidele.

## Loogika
- Kaart on entiteet: püsiv ID, nimi, liik/osa, tuum või piir, allikasfail, väljad (koht/keel, keha, elustamine, töö, hind, oht, seiskamine, tõend, üllatus, nõrk koht).
- Serv on seos: tüüp, silt Fakt/Tõenäoline/Teooria/Loogika-tuletus, teljed, märkus, allikpakk. Hüperserv ei tekita paarikaupa sugulust.
- Show more kiht: lühike kaart loetav, sügav info ühe klõpsuga samal kaardil, täiskaart eraldi vaates. Info ei kao, vaikimisi ei uputa.
- Entiteedifail: entities/<id>.json iga entiteedi kohta, entities-index.json juurfailina. Välisvõtmed ATU, Thompsoni motiiv, Wikidata Q, ERA — tühi väli tähendab lisamata, mitte puudumist.
- Artefakt suurema reeglina mitte elus, sündmus võib elusast olla, entiteet elus/intelligentne. Iga väite juurde allikas ja silt, versioonid lisanduvad, edit log all.
- Kogunenud info lisandub kaardile kihtidena: uus pakk lisab välja või serva, vana jääb, parandus edit logisse põhjusega.
