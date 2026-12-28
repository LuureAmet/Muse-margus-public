# Pakk 452 — värav otsustab: BYD astmed, DeepSeek Harness kanal ja GitHubi push-kaitse

Kuupäev: 2026-12-27 22:12 EET. Järjekorra teema 13: uued
mudelid ja kasutused uudistest. Kolm katmata leidu
jagavad sama kuju: võimekus on olemas, aga värav
otsustab, kes selle kätte saab ja millistel tingimustel.
BYD annab linna navigeerimise umbes 3 miljonile
sisseastme autole eluks ajaks tasuta, aga
vastutusgarantii jääb ainult ülemistele astmetele.
DeepSeek Harness 0.4.0-rc.1 on väljas, aga vaikimisi
kanal installib ikka vana versiooni ja abimudelite
vaikimisi valik suunab vestluse sisu teise kohta.
GitHub lisas kuus saladuse detektorit, aga pushi
blokeerib vaikimisi ainult kolm Anthropicu tüüpi ja
sedagi ainult siis, kui kaitse on sisse lülitatud.
Ling-3.3-flash, Hy4.1 Flash, Dory 2.0, LLM-jp-4.2,
Neutrino-2, ETA-RL-27B, MultiVerse, PoirotBench,
KVBits, Superintelligence 1, Neo-Omni, Opus
valgujärjestused, gBench, Dripwriter, Pangram,
Qwen3.8-27B-16x, Kestrel-zero, QunYou v6.6, Basil,
TinyModelMake, MoGe-4D, Netflix, väljamõeldud viited,
meditsiininõu, KV-kristall, hkv_cuda_l4 ja Drama 3
GGUF on juba kaetud, Grok 4.8 ikka ilmumata.

Sildid: **Fakt** = algallikas või mitu sõltumatut
kajastust sama arvuga. **Tõenäoline** = üks kajastus või
arvutus nimetatud eeldusega. **Teooria** = minu järeldus,
kontrollitav järgmises pakis. Arvutused on märgitud
sõnaga arvutusena.

## 1. BYD MoE-B6 ja God's Eye astmed: funktsioon tasuta, vastutus mitte

| Väli | Sisu |
|---|---|
| Nimi | God's Eye B6 / MoE-B6 foundation model, God's Eye C City Navigation (Vision Edition) |
| Firma / riik | BYD, Hiina; kiip Horizon Robotics Journey 6M, oma kiip Xuanji |
| Kuupäev | 27.12.2026 õhtune intelligentiseerimise üritus, OTA algas samal päeval |
| Astmed | C: puhas nägemine, umbes 100 TOPS, pilvemudel 7B; B: LiDAR, 300 TOPS, 30B; A: LiDAR, 600 TOPS, 30B |
| Ulatus | umbes 3 miljonit kasutajat Hiinas, kolm partiid: 27.12 viis mudelit, jaanuari lõpp 13 mudelit, veebruari lõpp 16 mudelit |
| Hind | C linna navigeerimine eluks ajaks tasuta |
| Garantii | ühe aasta linna navigeerimise vastutusgarantii ainult A ja B; C saab eluaegse parkimisgarantii |
| Tase | Level 2, käed roolil, juht peab üle võtma |
| Eesti keel | nimetamata, Hiina turg |

**Fakt:** BYD teatas 27.12, et God's Eye C linna
navigeerimise visiooniversioon hakkab OTA kaudu
jõudma umbes 3 miljoni kasutajani kolmes partiis
kuni 2027. aasta veebruari lõpuni, ja funktsioon on
eluks ajaks tasuta. Esimene partii (27.12) katab viis
mudelit, teine (jaanuar 2027 lõpp) 13 ja kolmas
(veebruar 2027 lõpp) 16 mudelit, kokku arvutusena
34 mudelit kolmes partiis. Isegi teise põlvkonna
Seagull alghinnaga 65 900 RMB on nimekirjas.

**Fakt:** astmete vahe on arvudes kirjas. C on puhas
nägemine ilma LiDARita ja ilma HD-kaardita, umbes
100 TOPS arvutusvõimsust ja 7B parameetriga
pilvemudel, mille surutud versioon autosse läheb.
B ja A kasutavad LiDARi, 300 ja 600 TOPS ning 30B
pilvemudelit, arvutusena 4,3 korda suuremat kui C.
MoE-B6 on mixture-of-experts alusmudel, mis aktiveerib
korraga ainult osa võrgust. BYD tunnistas ise, et C on
tugevas vihmas ja väga nõrgas valguses nõrgem.

**Fakt:** värav on vastutuses, mitte funktsioonis.
Ühe aasta linna navigeerimise ohutusgarantii saavad
ainult A ja B kasutajad; C kasutajad saavad eluaegse
targa parkimise garantii, aga mitte linna
navigeerimise oma. Süsteem jääb Level 2 tasemele:
juht hoiab käed roolil ja on valmis üle võtma.
Sõltumatut teekatset kajastustes ei ole, kõik arvud
on BYD omad ürituselt.

**Fakt:** kõrval seisis kiibi värav. BYD tütarfirma
Golden Link märgib Horizon Roboticsi aktsiaid umbes
390 miljoni HK dollari eest, warrantitega kuni
arvutusena 780 miljonini, ja viis aastat strateegilist
raamlepingut sõidu, kokpiti, autokiipide ja kehastunud
AI peale. Koostöö katab juba üle 30 seeriatootmises
mudelit. A ja B saavad 2027. aasta teisest kvartalist
parkimiskohast parkimiskohani funktsiooni ja sõiduki
rändlusrežiimi.

**Teooria:** siin on mudeli kaart astme kaart.
Sama funktsiooni nimi, linna navigeerimine, tähendab
kolme eri asja: 7B või 30B pilvemudel, 100 või
600 TOPS, garantii või garantii puudumine. Register,
mis kirjutab ainult mudeli nime ja parameetrid,
kaotab selle, mis kasutaja jaoks otsustab: milline
aste, milline garantii ja milline ilmapiirang.
Eesti nurk: ükski arv ei ütle, kas süsteem töötab
Eesti teedel, talvel või eesti liiklusmärkidega;
see on mõõtmata, mitte eitav.

## 2. DeepSeek Harness 0.4.0-rc.1: kanal ja abimudeli vaikimisi valik

| Väli | Sisu |
|---|---|
| Nimi | DeepSeek Harness (dsh) 0.4.0-rc.1 |
| Firma / riik | DeepSeek, Hiina |
| Kuupäev | GitHub 26.12.2026 16:14 UTC, npm 16:31 UTC |
| Staatus | prerelease, esimene 0.4.0 kandidaat, stabiilne ei ole |
| Kanalid | latest 0.3.0-rc.5, next 0.4.0-rc.1, alpha 0.4.0-alpha.3 |
| Litsents | MIT, repo umbes 300 976 tähte ja 37,9k fork'i 27.12 seisuga |
| Uued funktsioonid | sessioonide täistekstiotsing, abimudel ülesande kaupa, mitme kaustaga tööruumid |
| Eemaldatud | workflow ja Ralph tööriistad, subagendi struktureeritud väljundi protokoll |
| Eesti keel | nimetamata |

**Fakt:** 0.4.0-rc.1 ilmus 26.12 GitHubis ja npm-is,
aga vaikimisi installitee annab ikka 0.3.0-rc.5, sest
latest silt ei liigu. Uue liini saamiseks peab
kasutaja valima next sildi või täpse versiooni.
Release'i märkmed loendavad 70 muudatust neljas
rühmas: 3 uut funktsiooni, 13 parandust, 22 veaparandust
ja 32 muud, 25 kaastöö tegija käepidemega. Eelmine
kandidaat 0.3.0-rc.5 ilmus 23.12, alpha.1 samal
päeval, alpha.2 ja alpha.3 26.12 enne rc.1-t,
arvutusena neli eelversiooni nelja päevaga.

**Fakt:** kolm kasutajafunktsiooni: külgriba otsib
sessiooni pealkirju, sõnumiteksti, mõtlemist ja
tööriistakutseid ühest indeksist, mida ka mudeli
otsingutööriist loeb; pealkiri, tõlge, ajatelje raport
ja automaatne ülevaatus saavad igaüks oma mudeli;
üks tööruum saab osutada mitmele kohalikule kaustale.
Lisaks MCP import Kimi Code'ist, ZCode'ist ja
Antigravityst ning Windowsi ARM64 pakendamine.

**Fakt:** vaikimisi abimudeli valik on koht, kus
värav vaikides liigub. Üks ühine vaikimisi seadistus
automatic tähendab: pealkirjad, ajatelje raportid ja
valitud mudeliga tõlge eelistavad sisselogitud konto
DeepSeek Flashi, siis API-võtmega Flashi, siis
põhimudelit. Kes uuendab ega seadistust loe, saadab
oma sessioonide sisu abitegevusteks teise kohta kui
enne. Konteksti tihendamine kirjutati ümber: käivitub
hiljem, kokkuvõte tehakse käivituse hetkel,
tööriistatulemused jäävad terveks ja vastatud ajalugu
asendatakse kontrollpunkti pluss viimaste voorudega.

**Fakt:** arendaja muutused on suuremad kui
pealkirjad. workflow ja Ralph tööriistad eemaldati,
subagendi struktureeritud väljundi protokoll kadus ja
kutsuja loeb lõppvastust, pi-ai sõltuvus liikus
versioonile 1.11.0, mis eemaldab 57 vestlusmudeli
kirjet ja langetab 30 mudeli mahtu. Vaikimisi
kompilaator on TypeScript 7.1, 6 jääb varuvariandiks.
README hoiatab otse, et tulevad ühilduvust murdvad
muudatused. Uut mudelit kaasas ei ole: DeepSeeki API
muudatuslogi viimane mudelikirje on 14.12
DeepSeek-V4.1-Flash-1214 ja 25.12 lisandus ainult
pildiotsing Search API-le. Ühe vaatleja ennustus
rc.2 ja uue mudeli kohta esmaspäeval on ühe inimese
postitus, DeepSeeki teadet ei ole.

**Teooria:** harness on värav mudeli ees. Kanal
otsustab, milline versioon kasutaja tegelikult saab;
abimudeli vaikimisi valik otsustab, kuhu sessiooni
sisu abitegevustes läheb; eemaldatud tööriistad
otsustavad, millised vanad vood katkevad. Mudel ise
ei muutunud üldse, aga käitumine muutus kolmes
kohas. Register vajab harness'i versiooni, kanali ja
abimudeli marsruudi iga agendiskoori kõrvale, muidu
võrreldakse eri väravaid ühe nime all.

## 3. GitHubi saladuste skaneerimine: kuus detektorit, kolm blokeerib

| Väli | Sisu |
|---|---|
| Nimi | GitHub secret scanning + push protection laiendus |
| Firma / riik | GitHub (Microsoft), USA |
| Kuupäev | 26.12.2026 changelog |
| Uued detektorid | 6 tüüpi: 3 Anthropic OAuth, Baseten API võti, LogicMonitor SCIM, Stone Pagamentos PRD võti |
| Blokeerib vaikimisi | ainult 3 Anthropicu tüüpi, ja ainult kui push protection on sisse lülitatud |
| Hind | avalikes repodes tasuta; organisatsiooni privaatsetes vajab GitHub Secret Protectioni |
| Eesti keel | nimetamata, keelekiht puudub |

**Fakt:** 26.12 lisas GitHub kuus saladuse tüüpi
skaneerimisse: anthropic_oauth_access_token,
anthropic_oauth_refresh_token,
anthropic_oauth_client_secret, baseten_api_key,
logicmonitor_scim_token ja transactional_prd_api_key.
Push protectioni vaikimisi blokeerimisnimekirja
läksid ainult kolm Anthropicu tüüpi, arvutusena
pool uutest. Baseten, LogicMonitor ja Stone on
ainult hoiatuse tasemel: lekkinud võti leitakse
pärast pushi, mitte ei peatata uksel.

**Fakt:** blokeerimine on tingimuslik. Changelog
ütleb: kui push protection on sisse lülitatud,
blokeeritakse need saladused vaikimisi. Uuendus ei
lülita kaitset sisse repos, kus see oli väljas.
Avalikes repodes on detektorid tasuta;
organisatsiooni privaatsetes ja sisemistes repodes
vajab see GitHub Secret Protectioni litsentsi, nii et
privaatne monorepo ei saa midagi juurde enne ostu.
GitHub skaneerib kogu git ajalugu kõigil harudel ja
skaneerib perioodiliselt uuesti, kui uusi tüüpe
lisandub, aga kuue uue tüübi uuesti skaneerimise
lõppu ei teatatud: tühi hoiatuste nimekiri täna ei
tähenda puhast ajalugu.

**Fakt:** kahe Anthropicu tüübi eluea vahe on
suurusjärk. Anthropicu dokumentatsiooni järgi kestab
OAuth access token kõige rohkem ühe tunni ja refresh
token kuni ühe aasta koodivahetusest, ilma et
värskendamine seda pikendaks, arvutusena 8760 tundi
ehk 8760 korda access tokeni elu. Seepärast on
refresh tokeni blokeerimine uksel olulisem kui
access tokeni oma, kuigi mõlemad on samas
nimekirjas. Tühistamine käib eraldi lõpp-punkti kaudu
ja lõpetab ühenduse tokenid; ainult roteerimine ei
pruugi vana volitust tappa. Changelog nimetab
partnerihoiatuste osas ainult Basetenit, kuigi
mustritabel märgib ka Anthropicu tüübid partneri
juures jah-ks: kaks ametlikku pinda ei ütle sama.

**Teooria:** siin on värav kolme astmega: detektor
teab, blokeerimine peatab, litsents lubab. Kuuest
uuest tüübist läbib kõik kolm astet ainult osa
kasutajaid: need, kellel on avalik repo või ostetud
kaitse ja sisse lülitatud push protection. Ülejäänud
saavad hoiatuse pärast fakti. Mudelite maailmas on
see sama kuju nagu kaalude lubadus: nimi on väljas,
aga kas see sind kaitseb, sõltub seadistusest, mida
pealkiri ei näita. Register vajab iga kaitseväite
kõrvale värava välja: detektor, blokeerimine,
seadistus ja litsents eraldi.

## Kokkuvõte: värav otsustab

| Leid | Värav | Mis liigub värava vahetusel |
|---|---|---|
| BYD God's Eye | aste C/B/A | pilvemudel 7B vs 30B, 100 vs 600 TOPS, linna garantii ainult A/B |
| DeepSeek Harness rc.1 | kanal ja abimudeli vaikimisi valik | latest annab vana versiooni, automatic suunab abitegevused Flashile |
| GitHub push-kaitse | detektor, blokeerimine, litsents | 6 tüübist blokeerib 3, ainult sisse lülitatud kaitsel, privaatses tasuline |

Loendus: katmata 3, uut baasmudelit 0/3, funktsioon
või kood avalik 3/3, arvulisi skoore 1/3 (BYD astmete
arvud, sõiduki testiskoori ei ole), sõltumatu kordus
0/3, eesti keel 0/3, järjekorda 1481-1484.

**Teooria:** kolmes kohas otsustab värav, mitte
mudel. BYD annab funktsiooni 3 miljonile tasuta,
aga vastutus jääb ülemistele astmetele. DeepSeek
annab uue harness'i välja, aga kanal ja vaikimisi
abimudel otsustavad, mis kasutaja saab ja kuhu sisu
läheb. GitHub teab kuut uut saladuse tüüpi, aga
uksel peatab kolm ja sedagi seadistuse peal.
Register vajab iga väite kõrvale värava välja astme,
kanali, seadistuse ja litsentsiga koos nimetajaga.

## Allikad

- BYD God's Eye C: https://timesof.ai/2026/12/byd-free-city-navigation-gods-eye-c-3-million-users
- BYD OTA partiid: https://24topnews.com/en/news/company/byd-launches-largest-ota-update-bringing-urban-navigation-to-five-models-6cc6c2ee
- BYD ja Horizon: https://www.ad-hoc-news.de/boerse/news/unternehmensnachrichten/byd-hands-city-assist-to-3-million-owners-free-of-charge-as-horizon-stake-and-highway-charger/70703445
- DeepSeek Harness rc.1: https://jiazhuangai.com/articles/deepseek-harness-0-4-0-rc1-session-search-aux-model-2026-en
- DeepSeek Harness abimudel: https://poixeai.github.io/blog/posts/en/deepseek-harness-0-4-0-rc1/
- DeepSeek Harness kanalid: https://siagentnews.com/articles/deepseek-harness-0-4-0-rc-1-reaches-npm-as-a-watcher-predicts-a-new-e653cf.html
- GitHub changelog 26.12: https://blog.github.com/changelog/2026-12-26-secret-scanning-adds-anthropic-and-baseten-detectors/
- GitHub detektorite tabel: https://kartalio.app/kartaworld/pulse/secret-scanning-adds-anthropic-and-baseten-detectors-be98320e88
- GitHub push-kaitse seis: https://upinel.com/2026/12/27/github-push-protection-anthropic-oauth-tokens-december-2026/
