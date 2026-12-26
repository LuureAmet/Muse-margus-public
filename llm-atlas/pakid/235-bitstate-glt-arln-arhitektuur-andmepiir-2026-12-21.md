# Pakk 235 — kolm detsembri arhitektuuri: BitState, Graph-Looped Transformer, ARLN

Valmis 2026-12-21 03:27 EET. Uudiste kontroll: 20.–21.12 lipulaevad
(Gemini Helium, GPT-Live-1.2, Muse Glimmer 1.5, INTELLECT-4, Cascade-3,
Noetra) on juba pakkides 140–234. Selles pakis kolm katmata detsembri
arhitektuuritööd, mis ründavad sama eeldust kolmest küljest: et mudel
peab olema suur, ujuvkomaga ja sirge kihistiku kujuline.

| Mudel | Autor / labor | Riik | Kuupäev | Parameetrid | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|
| BitState | Shiguang Wu, Quanming Yao | nimetamata | 01.12.2026 arXiv | 8/32/128 Mbit salvestust | paper CC BY, kood GitHubis | ei ole, uurimismudel |
| Graph-Looped Transformer (GLT) | Chen, Dahal, Vegesna; UC San Diego + Q Labs | USA | 15.12.2026 arXiv | 74M–1,1B unikaalset | paper, kood ja andmed GitHubis | ei ole, uurimismudel |
| ARLN | Somesh Verma | nimetamata | 19.12.2026 Zenodo | umbes 50M kavand, 1M piloot | preprint CC BY | ei ole, ettepanek |

## 1. BitState: iga õpitud parameeter on täpselt 1 bitt

**Fakt:** BitState (arXiv:2612.01664, esitatud 01.12.2026) on
autoregressiivne lõpliku olekuga keelemudel, mille iga õpitud parameeter
on rangelt 1-bitine: binaarne tokenikoodiraamat, binaarsed
üleminekumaatriksid ja lõplik diskreetne mälu. Kogu edasikäik tokeni
otsingust sõnavara skoorimiseni käib ainult bitiloogika ja
täisarvuarvutusega, ilma ujuvkoma operatsioonide ja
aktivatsioonifunktsioonideta. Treening käib straight-through
estimation'iga (STE), sest mudel ei ole diferentseeruv. Aeg on
järjestuse pikkuses lineaarne.

**Fakt:** katsed on väikesed ja ausalt piiritletud: TinyStories ja
WikiText-103, salvestuseelarved 8/32/128 Mbit (arvutusena 1/4/16 MB),
treening sihtmärgid 2M/8M/32M tokenit. Valideerimise NLL:
TinyStories 2,65 / 2,12 / 1,77 ja WikiText-103 4,48 / 3,83 / 3,35.
Autorite tabelis on see igal eelarvel madalaim võrreldes
täistäpsuslike, PTQ ja QAT baasjoontega, sealhulgas BitNet b1.58.
Kontekstiekstrapolatsioon: treenitud 128 tokeni akendel, valideerimise
kadu püsib lame kuni 1024 tokenini, samas kui RoPE Transformerid ja
BitNet b1.58 halvenevad järsult.

**Fakt:** ablatsioon 32 Mbit eelarvel näitab mehhanismi: 1-bitine
laiusega 1440 annab TinyStories 2,127 ja WikiText 3,828; ternaarne
1170 laiust 2,154 / 3,866; 2-bitine 1056 laiust 2,175 / 3,894;
3-bitine umbes 876 laiust 2,236 / 3,996. Laius on fikseeritud
salvestuseelarvel väärtuslikum kui kaalu täpsus. Oleku resolutsioon on
eraldi: 8-bitised diskreetsed olekud, kuigi parameetrid on 1-bitised.
Energia on hinnanguline aritmeetikaenergia, mitte mõõdetud riistvara
tarbimine; ühes tabelis BitState kokku 96,847 mikrodzhauli ja
ujuvkoma osa 0,0 protsenti.

**Tõenäoline:** see on pakis 14 (BitNet 1-bit) ja pakis 209 (ternaarne
surumine) liini järgmine samm: mitte "peaaegu 1-bitine koos skaaladega",
vaid skaaladeta. Hind on skaala tõestamatus: suurim katse on 16 MB
salvestust ja 32M tokenit. Kas STE treening peab vastu miljardite
parameetrite juures, on mõõtmata. Eesti keel: nimetamata, tokenizer
on andmestiku oma.

## 2. Graph-Looped Transformer: kihistik ei ole joon, vaid täisgraaf

**Fakt:** GLT (arXiv:2612.23876, esitatud 15.12.2026, UC San Diego ja
Q Labs) paigutab dekodeerijaplokid täisgraafi: iga plokk on sõlm ja
igal järjestatud sõlmpaaril on oma õpitud residuaalserv, ka tagasi-
ja eneseservad. Samad sõlmed ja servad jooksevad mitu tsüklit, nii et
lisatsüklid lisavad arvutust, parameetrite arv jääb samaks. Kood ja
andmed on GitHubis avalikud.

**Fakt:** autorite mõõtmisel fikseeritud tokenieelarvel (30M tokenit)
ja sobitatud parameetrikapil alandab GLT valideerimise kadu igal
suurusel umbes 0,14–0,16 natti; 180M GLT skoorib alla 1,11B
järjestikuse baasjoone (arvutusena 6,2 korda vähem unikaalseid
parameetreid) ja alla rekurrentse sügavuse baasjoone igal suurusel
(74M, 180M, 443M, 1,1B kapid). Baasjoon rekurrentse sügavusega
treeniti 12 kordusega.

**Fakt:** raam on andmepiiratud, arvutusküllane reziim: autorid
väidavad, et arvutusoptimaalne disain ei ole andmeoptimaalne.
Artikkel ei raporteeri abstraktis treeningu FLOPs'i, seinakella aega
ega inferentsi läbilaset; tsüklid maksavad viivituses. Sõltumatut
kordust ei ole.

**Teooria:** GLT on pakis 160 (ALL-Qwen4 latentne rekurrentsus) ja
pakis 141 (looped laine loendus) liini puhtaim vorm: rekurrentsus
mitte ühe ploki kordamisena, vaid graafi topoloogiana. Registri
kaardile tuleb unikaalsete parameetrite kõrvale tsüklite arv ja
efektiivne sügavus, muidu võrdleb register 180M GLT-d 180M sirge
mudeliga, kuigi arvutus tokeni kohta on mitmekordne.

## 3. ARLN: ettepanek, mille piloot lükkas kolm osa neljast tagasi

**Fakt:** Adaptive Recursive Liquid Network (Zenodo, 19.12.2026,
Somesh Verma) on umbes 50M salvestatud parameetriga kavand: üks
kaalujagatud tuumaplokk muutliku läbimiste arvuga, iga läbimine
väravastatud sisendist sõltuva ajakonstandiga (liquid time-constant
vaimus), kompaktne abstraktne mälu tagasisidena, Delta allsüsteem,
mis jälgib varjatud oleku muutust ja rakendab seiskumisel piiratud
madala rankiga päringupõhist uuendust, teekonna raamatukogu,
kohanduv arvutuskontroller ja offline "unenägemise" tsükkel, mis
testib uusi teekondi enne edutamist.

**Fakt:** esimene CPU piloot umbes 1M parameetriga, 54 jooksu ja
3 seemet: varajane väljumine säästis 70 protsenti läbimisi ilma
kaota, aga vedelikvärav, mälu ja Delta kukkusid igaüks oma
eelregistreeritud testi läbi sellel skaalal. Autor ütleb otse, et
täis 55M süsteemi väited jäävad hüpoteesideks.

**Teooria:** ARLN on kolme mudeli seas nõrgima tõendiga ja ausaima
raporteerimisega: eelregistreeritud testid ja läbikukkumised on
paperis sees, nagu pakis 233 Saphire värav. Register vajab tõendi
klassi välja: toode / kaalud väljas / paper mõõtmisega / ettepanek
piloodiga / ettepanek ilma piloodita. Ilma selleta seisab 55M
hüpotees 180M mõõtmise kõrval samas reas.

## Kokku

| Näitaja | BitState | GLT | ARLN |
|---|---|---|---|
| Suurim mõõdetud skaala | 128 Mbit, 32M tokenit | 1,1B kapp, 30M tokenit | 1M piloot |
| Võit | madalaim NLL igal eelarvel, 0 protsenti ujuvkoma | -0,14 kuni -0,16 natti, 180M alla 1,11B | varajane väljumine -70 protsenti läbimisi |
| Maks | STE skaala tõestamata | tsüklite viivitus mõõtmata | 3/4 komponenti kukkus testi läbi |
| Sõltumatu kordus | ei | ei | ei |
| Eesti keel | nimetamata | nimetamata | nimetamata |

**Teooria:** kolm tööd on sama liikumine kolmest nurgast: parameeter
ei ole enam ühik. BitState loeb bitte, GLT loeb unikaalseid
parameetreid tsüklitega, ARLN loeb salvestatud parameetreid
läbimiste ja ajutiste uuendustega. See on pakis 234 (LUCI versus
Comet) välja jätk: register vajab koguarvu kõrvale salvestatud
bittide, unikaalsete parameetrite, tsüklite/läbimiste ja tõendi
klassi välju. Loendusmeetod: kolm detsembri arhitektuuritööd
katmata nimekirjast, 0/3 toodet, 0/3 sõltumatut kordust, 0/3 eesti
keelt.

## Allikad

- https://arxiv.org/abs/2612.01664
- https://arxiv.org/abs/2612.23876
- https://openalex.org/W7252990313
- https://thelatestinai.com/papers/2612.01664
- https://pub-ai.com/radar/papers/2612.23876
