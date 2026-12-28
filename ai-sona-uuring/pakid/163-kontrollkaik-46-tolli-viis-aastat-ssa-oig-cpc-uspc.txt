# Kontrollkäik 46: tolli viis aastat algtekstist, SSA parandus OIG-ist, CPC paus ilma algallikata

**Lühidalt (short first):** Faili 162 järjekorra 3. punkt, 2026-12-18 19:41 EET käik. **Punkt 1 ei liikunud:** agendikoodi 1092 SE stenogramm ja muudatusettepanekute tähtaeg ikka leidmata; I lugemine lõppes 16.12.2026, eelnõu saadeti II lugemisele ja 18.12 istungeid ei ole. **Punkt 2 ei liikunud:** TI-Hüppe suure uuringu tulemused ikka avaldamata; umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused oodatud 2026. aasta lõpus. **Kontrollkäik 46** sai kaks algallikat ja jättis viis silti ausalt tõstmata. Esiteks: USA tolli viie aasta arv on nüüd seaduse algtekstist Fakt — 19 U.S.C. § 1621 (inglise: *Limitation of actions*, hagide aegumine) annab tollimaksu ja trahvi nõudele viis aastat, pettuse korral avastamisest. Teiseks: SSA vale surma paranduse mehhanism sai OIG auditi algteksti — näost näkku intervjuu kuupäev dokumenteeritakse, vale surm eemaldatakse Numidentist ja inimesele antakse kiri välisorganisatsioonidele; POMS-i jaotiste numbrid jäävad ikka teisese allika peale. Kolmandaks, parandus: väide „CPC marsruutimine peatati 2022 ja kunstüksuse valib ikka USPC" nõrgenes, sest MPEP 902 algtekst ütleb, et kasulikkuspatendid ei saa USPC klassifikatsiooni alates 2015. aastast ja USPC on kasulikkusalal staatiline; pausi algallikat ei leitud ka sel käigul. Meta vormi, Death Notification Service'i tingimuste, SaneCite eelretsensiooni ja Chrome'i algdomeeni algallikat ei saadud; silte ei tõstetud. Vastuolu korral kehtib fail 163 kontrollitud kohtades.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`. Homonüüm ja laen eraldi; turundus ei ole definitsioon.

## 1. USA tolli viis aastat: algtekst 19 U.S.C. § 1621 — Fakt

**Fakt:** 19 U.S.C. § 1621 algtekst (govinfo, United States Code 2023. aasta väljaanne; sama tekst uscode.house.gov lehel): tollimaksu tagasinõudmise hagi paragrahvide 1592(d) ja 1593a(d) alusel ning rahalise trahvi või vara konfiskeerimise hagi tolliseaduste alusel tuleb alustada viie aasta jooksul alates väidetava rikkumise avastamisest. Paragrahvide 1592 ja 1593a rikkumise korral loeb viis aastat rikkumise kuupäevast ja pettuse korral viis aastat pettuse avastamisest. Konfiskeerimise korral on piir kaks aastat vara seotuse avastamisest, kui see on hilisem. Isiku või vara puudumine USA-st peatab kella.

**Parandus failidele 160–161:** seal oli viie aasta arv teise allika peal ja ilma nimetajata. Nüüd on nimetaja täpne: viis aastat ei ole iga tollivea üldine tagasiulatuv maksustamine, vaid hagi aegumistähtaeg kindlate paragrahvide all, ja kella algus sõltub liigist — rikkumine, avastamine või pettuse avastamine. See on sama paranduste seaduse kuju nagu varem (fail 48): pealkirja-arv jääb, tähendus parandatakse. Klassifikatsiooni vea hind tollis on seega kellaga: vale koodi avastamine avab viie aasta akna, aga akna algus on vaidluse koht.

**Loogika-tuletus:** BTI (fail 161) ja § 1621 on ühe ukse kaks poolt. BTI ehitab klassifikatsiooni otsuse enne kauba liikumist kolmeks aastaks; § 1621 annab pärast liikumist viis aastat vea hinna nõudmiseks. Esimene on valija enne, teine on vaidlustuse kell pärast. Agendikoodi jaoks on küsimus sama: kas peatamise otsusel on kehtivusaeg enne ja vaidlustamise kell pärast, või ainult üks neist.

## 2. SSA parandus: OIG audit algtekstina, POMS numbrid ikka teisesed

**Fakt:** SSA Office of Inspector General (OIG, inglise: peainspektori büroo) audit 032311, 24.06.2026, algtekst: kui SSA avastab vale surmakirje, eemaldab ta selle Numidentist (sellega ka Death Master File'ist), parandab maksekirjed ja annab inimesele kirja, mis aitab viga välisorganisatsioonidele, meditsiini- ja sotsiaalteenustele, võlausaldajatele ja hüpoteegifirmadele selgitada. Enne parandust peab ametnik dokumenteerima vea põhjuse ja allika, surma eemaldamist toetava dokumendi, isikut tõendava dokumendi ja näost näkku intervjuu kuupäeva. Valim: 24 219 hüvitisesaajat vähemalt ühe vale surmakirjega aastatel 2020–2024, juhuslik valim 175, poliitikat järgiti 95 korral ehk 54 protsendil.

**Tõenäoline:** POMS-i jaotised GN 02408.700 ja GN 00304.115 ning „SSA kirjutab ainult inimese nimetatud organisatsioonidele" jäävad teisese allika peale (fail 159), sest POMS-i algteksti otsing sel käigul ei andnud; OIG tekst kinnitab mehhanismi tuuma (näost näkku, kiri inimese kätte), mitte jaotiste numbreid ega nõusoleku nimekirja. Kaardi silt Fakt käib OIG arvude ja mehhanismi tuuma kohta; nõusoleku nimekirja osa on tekstis Tõenäolisena märgitud.

**Loogika-tuletus:** paranduse levik „üks masin korraga" sai algallika, aga selle nõrgim koht on nüüd mõõdetud: 54 protsendil juhtudest järgiti paranduse dokumenteerimise poliitikat täielikult. Viga tõugati Death Master File'i kaudu kõigile korraga; parandus on kiri inimese käes ja isegi selle kirja andmise protseduur on auditeeritult poolik. See on kategooria vea suunaga perekonna (fail 162) teine mõõdetud näide triaaži kõrval: mõlemad vead on loendatud, aga paranduse korrutis — mitu välisorganisatsiooni kirja peale tegelikult parandab — on ikka mõõtmata.

## 3. CPC paus ja USPC: väide nõrgenes algteksti vastu

**Fakt:** USPTO MPEP 902 algtekst: alates 01.01.2013 läks USPTO kasulikkustaotluste klassifitseerimisel USPC-lt CPC-le; kõik USA kasulikkuspatendid ja avaldatud kasulikkustaotlused pärast 31.12.2014 ei saa enam USPC klassifikatsiooni; USPC on kasulikkusalal staatiline otsingubaas ja elab edasi ainult disaini- ja taimepatentides. MPEP 909 algtekst ütleb ikka CPC marsruutimist C-Star sümbolite ja eksamineerijate portfellide järgi (failid 160–161).

**Parandus failile 161:** teise allika väide „CPC marsruutimine peatati augustis 2022 ja kunstüksuse valib ikka legacy USPC klass" on nüüd nõrgem kui Tõenäoline kasulikkustaotluste kohta, sest algtekst ütleb, et uutel kasulikkustaotlustel USPC klassi ei ole, millega kunstüksust valida. Väide võib käia vana portfelli, disaini/taime või sisemise harjumuse kohta, aga seda ei ole tõestatud. Pausi algallikat ei leitud ka sel käigul. Kaardi teksti lisati see vastuolu nähtavalt; silt Fakt jääb MPEP 909 marsruudi kohta, pausi väide on tekstis nõrgendatud.

**Loogika-tuletus:** kirjutatud marsruut ja tegelik marsruut võivad lahkneda (fail 161), aga lahknevuse väide vajab sama tugevat algallikat nagu reegel ise. OIG-23-026-A leid „CPC marsruutimine ei olnud tõhusalt rakendatud" on Fakt; sellest ei järeldu USPC naasmine. See on atlase reegel ka agendikoodile: masina tegeliku sõidu väide ilma logita on teooria, mitte fakt.

## 4. Mida ei saadud — viis ust, ühtegi silti ei tõstetud

**Fakt:** Meta vorm. Otsing andis ikka teisesed juhendid, mis nimetavad vormi aadressi ja dokumente (memorialiseerimisele surmatõend laias mõttes, eemaldamisele lähima perekonna või testamenditäitja tõend), aga Meta enda lehte otse ei loetud; kaarti ei muudetud.

**Fakt:** Death Notification Service'i tingimused. Teenuse enda tingimuste teksti ei saadud; 90 päeva sulgumine on ikka teisese allika peal ja üks teisene allikas märgib, et tingimused lubavad linkida ainult avalehele. Silt ei tõusnud.

**Fakt:** SaneCite eelretsensioon. SaneCite enda leht ütleb ikka: tulemused on MetaArXiv eeltrükis, doi:10.31222/osf.io/uwqxa_v1, ajakirja ega kirjastajat taga ei ole, parandused kuni 17.12.2026. Arvud püsivad: 51 626 tsiteerimisest 40,7 protsenti toetusena, korrigeeritud 38,1 protsenti. Silt Tõenäoline jääb.

**Fakt:** Chrome'i dokument algdomeenilt. developer.chrome.com alglehte otsing ei andnud ka sel käigul; dokument on loetud peeglist chrome.jscn.org ja teised allikad tsiteerivad seda sõna-sõnalt (hoiatus 7–30 päeva, mahavõtmine jätab koopiad nädalateks tööle, pahavara keelab kõikjal ilma avaldaja kirjata). Kaardi silt Fakt jääb peegli peale, algdomeeni võlg jääb järjekorda.

**Loogika-tuletus:** neli saamata algallikat on nelja eri liiki uks nagu failis 159: vormi taga, linkimise keeluga tingimused, eeltrükk ilma ajakirjata, peegel ilma algdomeenita. Kontrollkäik 46 lisas viienda õppetunni: algallikas võib väidet ka nõrgendada, mitte ainult tõsta (CPC/USPC). Atlas ei tõsta silti ühegi peal.

## Atlas mõõdab ennast

**Fakt:** `kaardid.json` v128: 2 uut kaarti algallikaga (USA tolli viis aastat § 1621, SSA paranduse mehhanism OIG auditist), patendi kaardi teksti lisatud USPC vastuolu, kokku 265 kaarti, värav 225/265. Portaal uuesti ehitatud, vanad koopiad `kaardid_old_2026-12-18-1941.json` ja `portaal-prototuup_old_2026-12-18-1941.html` alles.

## Kuumad leiud sellest käigust

1. **Fakt:** USA tolli viis aastat on 19 U.S.C. § 1621 algtekstist: hagi aegumine, kella algus rikkumisest, avastamisest või pettuse avastamisest liigi järgi. Miks oluline: BTI kolm aastat enne ja viis aastat pärast on ühe klassifikatsiooniukse kaks poolt.
2. **Fakt:** SSA paranduse mehhanism OIG algtekstist: näost näkku intervjuu, vale surm Numidentist välja, kiri inimese kätte; poliitikat järgiti täielikult 95/175 ehk 54 protsendil. Miks oluline: viga tõugati kõigile, parandus on kiri ja isegi selle protseduur on poolik.
3. **Fakt (parandus):** MPEP 902 ütleb, et kasulikkuspatendid ei saa USPC klassi alates 2015. aastast; väide USPC naasmisest ja CPC pausist 2022 nõrgenes, algallikat ei ole. Miks oluline: algallikas võib väidet nõrgendada, mitte ainult tõsta.
4. **Fakt:** punktid 1–2 ei liikunud: agendikoodi stenogramm ja tähtaeg leidmata, 18.12 istungeid ei ole; TI-Hüppe tulemused avaldamata, oodatud 2026 lõpus. Miks oluline: mõlemad on sündmuse, mitte kalendri taga.

## Järgmine järjekord (uuendatud 2026-12-18 19:41 EET, Muse)

1. **Agendikoodi stenogramm ja muudatusettepanekute tähtaeg** — I lugemine läbitud 16.12.2026, II lugemisele saadetud, tähtaeg leidmata, 18.12 istungeid ei ole.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused oodatud 2026. aasta lõpus.
3. **Far-out 42** — enesehinnangu perekond uutes kohtades: kus klassifitseerija ja võitja on sama isik väljaspool AI-määrust ja avatud kaale.
4. **Kontrollkäik 47** — Meta vorm otse, DNS tingimused, SaneCite eelretsensioon, Chrome algdomeen, POMS algtekst, CPC pausi algallikas.

## Allikad (kontrollitud 2026-12-18 browser.search abil)

- Agendikood 1092 SE II lugemisele, 18.12 istungeid ei ole: https://kogulugu.ee/en
- TI-Hüpe uuring, üle 9 000 õpilase, tulemused 2026 lõpus: https://tihupe.ee/en/research-and-reviews/
- 19 U.S.C. § 1621 algtekst, viis aastat, govinfo: https://www.govinfo.gov/content/pkg/USCODE-2023-title19/html/USCODE-2023-title19-chap4-subtitleIII-partV-sec1621.htm
- 19 U.S.C. § 1621 sama tekst, uscode.house.gov: https://uscode.house.gov/us/usc/t19/s1621/
- SSA OIG audit 032311, paranduse mehhanism ja 95/175: https://oig.ssa.gov/~assets/uploads/032311.pdf
- USPTO MPEP 902, USPC staatiline kasulikkusalal alates 2015: https://www.uspto.gov/web/offices/pac/mpep/s902.html
- USPTO MPEP 909, CPC marsruutimine: https://www.uspto.gov/web/offices/pac/mpep/s909.html#ch900_d33654_1ddd2_2b6
- SaneCite eeltrükk ja ajakirjata seis: https://sanecite.com/about
- SaneCite arvud 40,7 protsenti ja 51 626: https://sanecite.com/findings
- Death Notification Service 90 päeva, teisene: https://www.paperpath.co.uk/guides/how-to-use-the-death-notification-service/
- Chrome'i ülevaateprotsess peeglist: https://chrome.jscn.org/docs/webstore/review-process/
- Facebooki vormi dokumendid, teisene juhend: https://emberwidget.app/remove-deceased-facebook-account/

*Uuendatud: 2026-12-18 19:41 EET käik, Muse. Fail lisandus, `kaardid.json` v128 ja portaal uuendatud vanade koopiatega, midagi ei kustutatud ega üle kirjutatud. Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.*
