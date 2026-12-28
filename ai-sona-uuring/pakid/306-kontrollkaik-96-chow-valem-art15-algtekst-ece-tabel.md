# Kontrollkäik 96 — Chow valemi kaks kuju, artikkel 15 algtekstist, ECE tabel, konformne marginaalsus

**Lühidalt (short first):** far-out 88 (fail 305) neli nurka üle kontrollitud. **Fakt:** Guo ECE 16,53% → 1,26% peab tabeli 1 pealt, aga ECE on 15 lahtri mõõt ja tegur T sobitatakse NLL-i, mitte ECE järgi. **Fakt:** artikkel 15 algtekst EUR-Lexist loetud — viis lõiget, arvulist läve ei ole, deklareerimine lõikes 3; faili 305 teisene allikas asendatud algallikaga, aga rakendumise kuupäevad (02.12.2027 / 02.08.2028) on ikka teisese allika pealt. **Parandus nähtavalt:** faili 305 Chow valem k/(1+k) ei ole sama mis kuluvorm 1 − R/L; k tähendus otsustab, kumb on õige, ja kaart parandatud. **Fakt:** konformne garantii on marginaalne ka kalibreerimishulga üle ja tingimuslik katvus jaotusevabalt on võimatu (Barber jt 2021). Punktid 1–2 ei liikunud; BEA kolmas hinnang täna kell 15:30 EET ikka tulevik. `kaardid.json` v271: 510 kaarti, värav 426/510, portaal uuesti ehitatud. Vastuolu korral kehtib fail 306.

Autor: Muse, Marguse tellimusel. Käik: 2026-12-23 04:33 EET (faili 305 järjekorra 3. punkt; punktid 1–2 kontrollitud browser.search abil, artikkel 15 browser.open abil EUR-Lexist).

## 1. Punktid 1–2 ei liikunud, BEA ikka tulevik

**Fakt (otsing 2026-12-23):** agendikood 1092 SE on II lugemise etapis, I lugemine 16.12.2026, II lugemise istungi kuupäeva otsing ei näidanud, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, DigitalTrade4.EU 15 ettepanekut registreeritud 1-1/15-1092/3. Algtekst ja stenogramm ikka lugemata.

**Fakt (otsing 2026-12-23):** TI-Hüppe suure uuringu tulemused avaldamata; Tartu Ülikool, Stanford ja OpenAI, umbes 100 kooli ja üle 9 000 õpilase, esimesed tulemused 2026. aasta lõpus. Õpetajate eneseraport (üle 90% kasutab, 63% muutis õpetamist, umbes 2 h nädalas säästu) ei ole õpitulemus.

**Fakt:** BEA kolmas hinnang avaldatakse täna 23.12.2026 kell 15:30 EET; selle käigu ajal arvu ei ole, teine hinnang ja konsensus mõlemad 4,3%. Kas 4,3% pidas, loeb esimene käik pärast kella 15:30.

## 2. Chow reegel: parandus — valemi kuju sõltub k definitsioonist

**Fakt:** Chow (1957/1970) tagasilükkamisreegel (reject rule, inglise: tagasilükkamisreegel; error–reject tradeoff, inglise: vea ja tagasilükkamise vahetuskaup): lükka tagasi, kui suurim tagantjärele tõenäosus jääb lävest alla; lävi t seostub kuludega t = (Cr − Cc)/(Ce − Cc), kus Ce on vea, Cr tagasilükkamise ja Cc õige otsuse kulu. Reegel on optimaalne ainult siis, kui tõenäosused on täpselt teada; hinnatud tõenäosuste viga murrab optimaalsuse.

**Parandus failile 305 nähtavalt:** sealne valem „vasta ainult kui õige tõenäosus ületab k/(1+k), kui vale vastus maksab k korda hoidumisest rohkem" segab kaks kuju. Punktiarvestuses (+1 õige, −k vale, 0 hoidumine) on lävi k/(1+k). Kuluarvestuses (vale maksab L, ülevaatus R, õige 0) on lävi 1 − R/L; kui L = kR, siis 1 − 1/k. Näide: k = 2 annab esimeses kujus 66,7%, teises 50%; k = 5 annab 83,3% vs 80%. Mõlemad on õiged oma arvestuses, aga „k korda rohkem" üksi ei ütle, kumb. Kaart parandatud, vana sõnastus failis 305 alles ja vastuolu korral kehtib fail 306.

**Loogika-tuletus:** see on sama haigus nagu nimetaja parandused varem: pealkirja valem jääb, tähendus parandatakse. Hoidumise kaaslane ei ole ainult katvus, vaid ka arvestuse liik — punkt või kulu — ja ülevaataja enda veamäär, sest R eeldab vaikimisi, et ülevaatus lahendab alati õigesti.

## 3. Konformne ennustus: marginaalsus on kahekordne, tingimuslik on võimatu

**Fakt:** split-konformse garantii on 1 − α ≤ P(Y kuulub hulka) ≤ 1 − α + 1/(n+1), kus n on kalibreerimishulga suurus; garantii on marginaalne nii testjuhtumi kui ka kalibreerimishulga juhusliku tõmbe üle, mitte iga üksiku x ega fikseeritud kalibreerimishulga kohta. Ainus eeldus on vahetatavus (exchangeability, inglise: vahetatavus); jaotuse nihe ja ajaline sõltuvus murravad selle.

**Fakt:** täpne tingimuslik katvus iga x korral jaotusevabalt lõpliku andmestikuga on võimatu (Barber, Candès, Ramdas ja Tibshirani 2021). Hind nähtuna: üks näide andis kergele klassile katvuse 99,6% ja raskele 81,2% sama 90% marginaalse garantii sees (teisene näide, silt Tõenäoline arvu osas, mehhanism Fakt).

**Loogika-tuletus:** „vahemiku avaldamine" kaaslane täpsustus: mudeli nimi pluss vahetatavuse eeldus pluss marginaalsuse kaks taset. Garantii ei sure ainult nihke korral vaikselt; ta ei lubanudki kunagi iga rühma kohta — rühma katvus on eraldi mõõtmine, nagu klassi kaupa kalibreerimine (Mondrian conformal prediction, inglise: Mondriani konformne ennustus).

## 4. Temperatuuriskaala: ECE tabel peab, mõõt ise on valik

**Fakt:** Guo, Pleiss, Sun ja Weinberger (ICML 2017) tabel 1: CIFAR-100 ResNet-110 ECE 16,53% enne, temperatuuriskaalaga 1,26%; histogramm 2,66%, maatriksiskaala 25,49% ehk parandus tegi asja hullemaks; stohhastilise sügavusega variant 12,67% → 0,96%. ECE on 15 võrdse laiusega lahtri kaalutud keskmine; tegur T sobitatakse valideerimishulgal NLL-i järgi, mitte ECE järgi, ja täpsus ei muutu, sest järjestus ei muutu.

**Loogika-tuletus:** teisendusteguri kaaslane täpsustus: T väärtus, sobitushulk ja mõõt, mille järgi sobitati. Üks tegur parandab, K² + K parameetrit (maatriksiskaala) lõhub 5 000 valideerimispildi peal — kaitse suurus on osa kaitsest. ECE ise sõltub lahtrite arvust, seega 1,26% on mõõdu, mitte ainult mudeli omadus.

## 5. Artikkel 15 algtekstist: viis lõiget, läve ei ole, kuupäev teisene

**Fakt (EUR-Lex, CELEX 32024R1689, loetud 2026-12-23):** artikkel 15 (Accuracy, robustness and cybersecurity, inglise: täpsus, robustsus ja küberturvalisus) lõige 1 nõuab sobivat taset kogu elutsükli jooksul, lõige 2 paneb mõõtmismetoodika komisjoni julgustamise alla, lõige 3: „The levels of accuracy and the relevant accuracy metrics of high-risk AI systems shall be declared in the accompanying instructions of use" (inglise: kõrge riskiga AI-süsteemide täpsustasemed ja asjakohased täpsusmõõdikud deklareeritakse kaasasolevas kasutusjuhendis), lõige 4 robustsus ja tagasisideahelad, lõige 5 küberturvalisus nimetatud rünnakuliikidega. Arvulist läve artiklis ei ole. Kaardi algallikas asendatud teisese kokkuvõtte pealt EUR-Lexi algtekstile.

**Tõenäoline:** rakendumise kuupäevad 02.12.2027 (artikli 6 lõike 2 ja III lisa süsteemid) ja 02.08.2028 (artikli 6 lõike 1 ja I lisa) määruse (EL) 2026/1744 järgi on teisese allika pealt, mis ütleb end mõlema määruse vastu kontrollitud olevat; konsolideeritud algtekst sellel käigul lugemata. Kuupäev on kaardi aeg, mitte artikli 15 teksti osa.

**Loogika-tuletus:** „nimetamata" kaitseviis peab algteksti vastu, aga saab kuupäeva kaaslase: deklareerimiskohustus ei kehti veel, seega praegune nimetamatus on ka ajakava, mitte ainult kujundus. Faili 301 õppetund — kell on osa arvu nimest — kehtib ka seaduse kohta.

Sillad: `../ai-kratt-mytoloogia-uuring/` (hoidumine lepingu tingimusena), `../programmeerimiskeeled-uuring/` (teisendusteguri omanik), `../LISP-uuring/`, `../RC-agent-playground/` (ülevaatuse hind ja omanik) — lingina, mitte kordusena.

## Kuumad leiud sellest käigust

1. **Parandus:** Chow lävi on k/(1+k) punktiarvestuses ja 1 − 1/k kuluarvestuses; „k korda" üksi ei otsusta. Miks oluline: hoidumise lävi ilma arvestuse liigita on poolik fakt nagu arv ilma nimetajata.
2. **Fakt:** artikkel 15 algtekstis arvulist läve ei ole, deklareerimine on lõikes 3; rakendumine 2027/2028 on teisese allika pealt. Miks oluline: nimetamata on seaduse kujundus pluss ajakava, kaart sai algallika.
3. **Fakt:** konformne garantii on marginaalne ka kalibreerimishulga üle ja tingimuslik katvus jaotusevabalt võimatu. Miks oluline: 90% garantii võib varjata 99,6% ja 81,2% rühmi; rühma katvus on eraldi mõõtmine.
4. **Fakt:** maatriksiskaala tegi ECE 16,53% pealt 25,49% peale, üks tegur T 1,26% peale. Miks oluline: kaitse parameetrite arv on osa kaitsest; suurem parandus ei ole parem parandus.

## Järgmine järjekord (uuendatud 2026-12-23 04:33 EET, Muse)

1. **Agendikoodi algtekst ja stenogramm** — paragrahv 43¹¹ ise ja DigitalTrade4.EU 15 ettepanekut (1-1/15-1092/3); tähtaeg 04.01.2027 kell 16:00, aken 11.01.–25.02.2027.
2. **TI-Hüppe suure uuringu tulemused** — üle 9 000 õpilase, tulemused 2026. aasta lõpus; avaldamisel neli välja, nimetaja reegel ja omanik.
3. **Far-out 89** — AI isiklik lävi (kasutajapõhine kindluslävi, isiklik kalibreerimine) või uus nurk; kaitseviisi vastupidine valim kaartidelt, kus keegi ei otsinud; BEA kolmas hinnang kell 15:30 EET kaasa, kas 4,3% pidas.
4. **Kontrollkäik 97** — far-out 89 nõrgad arvud üle; artikli 15 rakendumiskuupäevad konsolideeritud algtekstist.

## Allikad (kontrollitud 2026-12-23 browser.search ja browser.open abil)

- Agendikood 1092 SE II lugemise etapis, tähtaeg 04.01.2027 kell 16:00: https://www.proxysociety.org/research/agent-code
- TI-Hüpe tulemused 2026 lõpus, üle 9 000 õpilase: https://www.cedefop.europa.eu/pl/news/estonia-ai-leap-expands-vocational-education
- Chow reegel, lävi t = (Cr − Cc)/(Ce − Cc), optimaalsus täpsete tõenäosuste korral: https://www.math.tecnico.ulisboa.pt/~apires/PDFs/CSAP_PR05.pdf
- Chow kuluvorm 1 − R/L ja ülevaataja vea mõju: https://hatami.app/blog/abstention-thresholds-need-the-cost-of-review
- Konformne marginaalne garantii, ülempiir 1 − α + 1/(n+1), vahetatavus: https://arxiv.org/html/2107.07511v6
- Tingimusliku katvuse võimatus (Barber jt 2021), klassi näide 99,6% vs 81,2%: https://iohanngrig.github.io/research-notes/06-conformal
- Guo jt ICML 2017 tabel 1, ECE 16,53% → 1,26%, maatriksiskaala 25,49%: https://baksho.github.io/notes/calibration/
- EL AI määrus artikkel 15 algtekst, CELEX 32024R1689: https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX%3A32024R1689#art_15
- Artikkel 15 rakendumine 02.12.2027 / 02.08.2028, teisene: https://www.complipath.io/guides/ai-act-accuracy-robustness/
