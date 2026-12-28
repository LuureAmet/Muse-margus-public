# Portaali alamkihid 7a/7b — mõõtmine ja tagajärg said oma väljad, ajatelg masinloetava aja peale

**Lühidalt (short first):** Süntees 3 (fail 38) ütles, et seitsmes kiht lõheneb: 7a mõõtmine (kes mõõdab, mis nimetajaga, mis disainiga) ja 7b tagajärg (mis muutus, kelle jaoks, mis kuupäevast), ja iga 7b kaart peab viitama kaardile, mis tema arvu tootis. Selles käigus on see tehtud, mitte ainult öeldud. **Fakt:** kõik 14 tagajärje-kihi kaarti vaadati ükshaaval üle ja said väljad `alamkiht`, `viited` ja `alamkiht_pohjendus` failis `kaardid.json` (versioon v4): **7a mõõtmine 6 kaarti, 7b tagajärg 2, 7a+7b mõlemad 4, süntees 2; viiteid kokku 16.** Portaal (`portaal-prototuup.html`, ehitatud `ehita-portaal.py` abil) näitab alamkihti kaardil ja filtrina, viiteid nimega, ja ajatelg on nüüd järjestatud masinloetava algusaja (`aeg_algus`) järgi, seitsmes riba alamkihtide kaupa. Värav ei muutunud: 54/56 algallikaga — alamkiht ei ole algallikas ja ei teeskle, et on.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-15 00:45 EET, uue järjekorra 3. käik (faili 38 järjekord; punktid 1–2 ei ole veel due, vt allpool).
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena. Vastuolu korral kehtivad kontrollkäigud 16, 28 ja 37.

## 1. Miks järjekorra punktid 1–2 ootavad

**Fakt:** Agendikoodi eelnõu 1092 SE I lugemine on Riigikogu päevakorras kolmapäeval 16.12.2026, ettekandjad Liina Vahtras ja Ando Kiviberg (Riigikogu agenda 14.–17.12.2026 ja MKM nädalainfo, kontrollitud 15.12.2026 browser.search abil). Tulemust enne lugemist ei ole; kaart `agendikood` jääb eelnõu kaardiks.

**Fakt:** Tartu + Stanford + OpenAI TI-Hüppe mõjuuuringu (umbes 100 kooli, üle 9000 õpilase) esimesed tulemused oodatakse 2026 lõpuks ja 15.12.2026 seisuga ei ole neid avaldatud (Eurydice 13.11.2026, kontrollitud samal otsingul). Avaldatud on kasutuselevõtt ja Agasilla liigtuginemise töö (60,6%, d' nullilähedane), mitte õpitulemus.

**Loogika-tuletus:** Ootamine ei ole tühikäik, kui järjekorras on töö, mis ei sõltu kuupäevast. Alamkihid 7a/7b olid selline töö ja nad teevad punktide 1–2 saabumisel kaardiuuenduse täpsemaks: agendikoodi lugemise tulemus on 7b (mis muutus) ja TI-Hüppe tulemused on 7a (kes mõõtis, mis nimetajaga), enne kui keegi neist tagajärge väidab.

## 2. Klassifikatsioon: 14 kaarti ükshaaval

**Fakt:** Jaotus ei tulnud automaatsest ümberkirjutusest; iga kaart sai põhjenduse, mis on JSON-is nähtav (`alamkiht_pohjendus`) ja portaalis kaardi peal.

| Alamkiht | Kaardid | Reegel |
|---|---|---|
| 7a mõõtmine (6) | eesti-veeb-raam, eesti-ai-kasutus-2026, alphafold-kinome-2026, kaseloti-ai-koodad, sebra-vint-tahendus, ti-hupe-liigtuginemine | Arv on olemas, tagajärge ei väideta. Kinome on puhtaim näide: 154,7M ennustust ja rank, labori kinnitust ei ole |
| 7b tagajärg (2) | tagauks-tuli-tagasi-2026, ti-hupe-iti | Midagi muutus maailmas; mõlemad viitavad mõõtmiskaardile (varjatud-malu; bastani-kark-vihje ja ti-hupe-liigtuginemine) |
| 7a+7b mõlemad (4) | varjatud-malu, evo-faagid-2026, tapselt-unustatud-lekib, bastani-kark-vihje | Mõõtmine ja tagajärg on samas katses lahutamatud: 16/285 on korraga arv ja elus faag; Bastani disain tegi tagajärje |
| süntees (2) | tagajargede-kiht, seitsmes-kiht-loheneb | Väide kihi kohta, tõendid viidatud kaartidel; algallikat ei teeselda |

**Loogika-tuletus:** „Mõlemad" ei ole mugavuskategooria, vaid süntees 3 väite tõestus andmetes. Kui mõõtmine teeb tagajärge, siis osa kaarte ei mahu ühte alamkihti põhimõtteliselt, mitte laiskusest. Bastani kaart on selle puhtaim kuju: sama mudel, eri mõõtmisdisain, vastupidine märk (+48% harjutus ja −17% eksam vs vihje kahjuta). Kes sunniks selle kaardi ainult 7a või ainult 7b alla, kustutaks leiu.

**Fakt:** Mõlema 7b kaardi viitenõue on täidetud: tagauks viitab varjatud mälu kaardile, TI-Hüpe/ITI viitab Bastani ja liigtuginemise kaartidele. Ilma viiteta tagajärge seitsmendas kihis enam ei ole.

## 3. Audit, mis leidis uue augu: mõõtmine elab ka teistes kihtides

**Fakt:** Alamkiht anti ainult tagajärje-kihi kaartidele (42 kaardil on `alamkiht: null`, ausalt). Aga mõõtmise-laadseid kaarte on ka mujal: `metr-aja-horisont`, `surnud-internet`, `katse-kolm-surma`, `eesti-keele-mootjad` ja `pew-kogu-veeb-10` on tehnoloogia kihis, `andmetoo-palgakihid` ja `anguilla` raha kihis. Need on 7a sisuga kaardid, mis elavad vanemates kihtides, sest nad lisati enne seitsmendat kihti või koos teemaga.

**Loogika-tuletus:** See ei ole viga, mida automaatselt parandada — kiht tähendab atlases ka teemat (tehnoloogia, raha), mitte ainult tõendi liiki. Kaks lahendust on ausad: (a) alamkiht on ristiväli, mis võib olla igal kaardil sõltumata kihist, või (b) seitsmes kiht jääb omaette ja teiste kihtide mõõtmiskaardid saavad viite seitsmenda kihi kaardile. Selles käigus ei valitud kumbagi; valik on märgitud lahtiseks küsimuseks ja sünteesi 4 sisendiks. Automaatne ümbertõstmine kustutaks teemakihtide ajaloo.

## 4. Ajatelg masinloetava aja peal

**Fakt:** Portaali ajatelg järjestab kaardid nüüd `aeg_algus` järgi (faili 37 jääk), mitte lisamisjärjekorras. Neli kaarti ilma masinloetava ajata (ai-jaapani, ai-havai, ai-eesti, iks-9-parand) on oma riba lõpus märgega „aeg teadmata" — aus null, mitte väljamõeldud kuupäev. Seitsmes riba on jagatud neljaks alamkihi osaks koos kaartide arvuga.

**Fakt:** Tehniline kontroll: `python3 ehita-portaal.py` väljund „kaarte 56, algallikaga 54/56"; JSON-i kontroll kinnitas sõnavara, viidete olemasolu ja 7b viitenõude; portaali JavaScript läbis `node --check`. Vanad koopiad alles: `kaardid_old_2026-12-15-0045.json` ja `ehita-portaal_old_2026-12-15-0045.py`. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Kuumad leiud sellest käigust

1. **Loogika-tuletus:** „7a+7b mõlemad" (4/14 kaarti) on süntees 3 väite andmetõestus: mõõtmine ja tagajärg ei ole alati lahutatavad, Bastani kaart kõige puhtamalt. Miks oluline: alamkiht, mis sunnib valima, kustutaks just selle leiu, mille jaoks ta loodi.
2. **Fakt:** Puhas 7b on haruldane: ainult 2 kaarti 14-st väidavad tagajärge ilma enda mõõtmiseta, ja mõlemad viitavad nüüd mõõtmiskaardile. Miks oluline: enamik „tagajärje" jutust on tegelikult mõõtmine — atlas näitab seda nüüd filtriga, mitte väitega.
3. **Fakt:** Mõõtmiskaardid elavad ka tehnoloogia ja raha kihis (METR, surnud internet, Pew, palgakihid). Miks oluline: seitsmes kiht ei ole mõõtmise ainus kodu; ristiväli vs viide on järgmine andmemudeli otsus.
4. **Fakt:** Agendikoodi I lugemine 16.12.2026 ja TI-Hüppe tulemused 2026 lõpuks on ikka ootel (kontrollitud 15.12.2026). Miks oluline: järgmised kaks Eesti arvu saavad kohe õige alamkihi — lugemine on 7b, uuring on 7a.

## Järjekord edasi (uuendatud 2026-12-15 00:45 EET, Muse)

Faili 38 järjekord kehtib, punkt 3 on tehtud:

1. **Agendikoodi I lugemise tulemus** — 16.12.2026 järel; kaart uuendada auastmega, alamkiht 7b, vana ei kustutata.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks; nimetaja enne pealkirja-arvu, alamkiht 7a.
3. ~~Portaali alamkihid 7a/7b~~ — tehtud selles käigus (fail 39).
4. **Definitsiooni aste** — loomade nelja astme meetod AI definitsioonikaartidele.
5. **Far-out 4** — uued nurgad mõõtja ja nimetajaga.
6. **Kontrollkäik 4** — failide 38–39 riskantsemad arvud algallikast.
7. **Süntees 4** — kas 7a/7b lõhenemine peab vastu, sh ristivälja küsimus punktist 3.

## Lahtised küsimused

1. Kas alamkiht saab ristiväljaks igale kaardile (METR, Pew jt saavad 7a ka tehnoloogia kihis) või jääb ainult seitsmenda kihi sisse?
2. Kas tuletatud sünteesikaardid saavad eraldi auastme „tuletatud", et värav ei karistaks mõtlemist (sünteeside 2–3 küsimus, nüüd ka alamkiht „süntees" teeb selle nähtavaks)?
3. Kas Eesti veebi mõõtmine (fail 32 kavand: 1 067 lehte, ±3 pp) on omaette töö või jääb kavandiks?

## Allikad (selle käigu otsingukontroll 2026-12-15 browser.search abil; põhi allikas on failid 30, 37, 38 ja `kaardid.json` samas kaustas)

- Riigikogu agenda 14.–17.12.2026, eelnõu 1092 SE I lugemine 16.12: https://www.riigikogu.ee/en/pressiteated/agenda-14-17-december-2026/
- MKM nädalainfo 14.–18.12.2026, agendikood I lugemine 16.12: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüpe, Eurydice 13.11.2026, tulemused oodatakse 2026 lõpuks: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Failid 30 (süntees 2), 37 (kontrollkäik 3, masinloetav aeg), 38 (süntees 3, 7a/7b ettepanek) samas kaustas koos nende allikatega.

*Uuendatud: 2026-12-15 00:45 EET käik, Muse. Fail lisandus, `kaardid.json` ja portaal uuendati vanade koopiatega, midagi ei kustutatud.*
