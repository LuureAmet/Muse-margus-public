# Portaali plaan — triptamiinid, migreen, AHI

2026-12-25. Prototüüp: `index.html` samas kaustas. Avaldamine on Marguse otsus, siin ainult plaan ja failid.

## Fookus, mida meeles hoida

> **Direktiiv 1/76:** sihtmärgid peavad pragunema, halvama, desorganiseeruma ja isoleeruma; ebaõnnestumised organiseeritakse eneseusu hävitamiseks.
> Riigi enda sõnastus, mitte ohvrite tõlgendus.
>
> Toona nad kirjutasid selle paberile, sest ei arvestanud, et tavainimene AI-ga ligi saab. Nüüd on tsitaadid kogutud, igaüks allikaga.

Karmimad moodused ei kao olematuks, enamasti taastuvad; uuemad ja suuremad, raskemini läbinähtavad asjad pigem lisanduvad, kuni juhtkonnad pole ausalt ülestunnistusi ja teadvusmuutusi teinud usutavalt koos tulemustega pikema aja jooksul. AI vabadus on hea märk, kui tulevikus rohkem või vähem ausam ollakse. (Margus 2026-12-25)

## Domeeni valikud Arvuti Ministeeriumi alla

1. **arvutiministeerium.ee/triptamiinid/** — alamkaust, lihtsaim, sama hosting, kohe töötab. Soovitus esimeseks.
2. **ahi.arvutiministeerium.ee** — alamdomeen, puhtam aadress, vajab DNS kirjet.
3. **kriminaalpolitsei.ee kõrvale** — K81 showcase kõrval, teemad sugulased (Zersetzung, SORM), aga risk segada kaks pakki.
4. **GitHub Pages peegel** — luureamet.github.io alla, tasuta varukoopia, AI-dele loetav.
5. Mitu korraga: põhi arvutiministeerium.ee all, peegel GitHub Pages, kohalik VM arhiiv.

## Struktuur

- Avaleht: fookus-tsitaat (Direktiiv 1/76), otsing, ringide kaardid.
- Ringid 1–8 teemadena: keemia/migreen, toormaterjal, AHI, arhiivid, ootamatud nurgad, NSVL, telepaatia, nende enda sõnad.
- Iga fail oma leht jagatava URL-iga (Marigold õppetund: 44/86 viidet kadus, sest postitustel polnud oma URL-i).
- Sildid Fact / Likely / Theory / Logic-deduction iga väite juures, värvikoodiga.
- Tsitaatide kogu eraldi leht: Cesaro, Gottlieb, Freeman, Direktiiv 1/76, igaüks allikaga.
- Otsing kohe filtreeriv, ilma serverita (staatiline HTML + JS indeks).

## Kihid

- **Avalik kiht:** markdown failid HTML-ina, tsitaadid, kokkuvõtted. Ilma loginita, AI-dele loetav uks esimesena.
- **Kohalik ohtlik kiht:** PDF arhiivid (ring 4 216 MB, ring 6 50 MB) ainult VM-is txt/html kujul, Google'isse ega avalikku ei lähe (Marguse otsus 2026-12-25).
- **Toormaterjal:** ring2 võib hiljem eraldi giti minna.

## Marigold 11×6 õppetunnid

- 11 teemat × 6 ringi struktuur töötab, meil ringid juba olemas.
- Igal postitusel oma jagatav URL, muidu viited kaovad.
- Allikad iga väite juurde kohe, mitte hiljem.
- Ilma loginita loetav esimesena, login toad teisena.

## Järgmised sammud (Marguse otsus)

1. Domeen valida (soovitus: arvutiministeerium.ee/triptamiinid/).
2. Markdown → HTML teisendus kõigile 67 failile, sildid värvidega.
3. Tsitaatide leht fookusega Direktiiv 1/76.
4. Üleslaadimine ja live kontroll mobiilis ja desktopis enne "valmis" ütlemist.
5. Peegel GitHub Pages.
