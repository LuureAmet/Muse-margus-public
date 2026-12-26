# Pakk 352 — Decision Assistants (ROR), OpenAI review-agendid, ParalleLM

Kuupäev: 2026-12-24 19:12 EET run. Teema: järjekorra ülemine 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kolm katmata rida 22.–23.12: otsuse tagajärje ennustamine,
sisemised review-agendid API-s ja keelte võrdne treening.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga;
autorite ja tootja mõõtmine on nende oma, sõltumatut kordust ei ole.

## 1. Decision Assistants: mudel ennustab tagajärge, lugeja hindab

| Väli | Sisu |
|---|---|
| Nimi | Decision Assistants, treeningmeetod Reader Outcome Rewards (ROR) |
| Tegija / riik | Shashwat Goel, Shashwat Chandra, Advay Pal, Albert Catalan-Tatjer, Nikhil Chandak, Jonas Geiping; firma ja riik abstraktis nimetamata |
| Release | arXiv:2612.37771v1, 22.12.2026 |
| Tüüp | otsustusabi: ennustab tegevuse tagajärgi vaba tekstina, valiku teeb inimene oma eelistuste järgi |
| Skaala | järelkoolitus kuni 594B parameetriga mudelitel; väikseim suurus ja baasmudelid abstraktis nimetamata |
| Treening | isiklikud, avalikud ja teaduslikud otsused veebist; tasu tuleb lugejamudeli tulemusest: lugeja vastab pika ennustuse põhjal kontrollitavatele prognoosiküsimustele |
| Juurdepääs | paper avalik; koodi ja kaalude seis abstraktis nimetamata |
| Äpid | agendi tegevuse eelvaade enne käivitamist, inimese otsuse tugi |

**Fakt:** pika vaba teksti ennustust ei saa otse kontrollida, seega
mõõdavad autorid seda kaudselt: eraldi lugejamudel kasutab
ennustust kontrollitavate prognoosiküsimuste vastamiseks ja see
skoor on treeningtasu. Autorite mõõtmisel võidab ROR-iga
järelkoolitatud mudel Claude Opus 5.5 ja Gemini 4 Neonit umbes
50 korda madalama kuluga; kulu nimetaja (tokenid, hind, lugeja
kaasamine) abstraktis puudub. Väljundid muutusid lühemaks ja
ebakindluse sõnastus ausamaks, mõlema suurus arvuna abstraktis
nimetamata.

**Teooria:** otsustusmudelite klass (pakk 36) hindas valikuid
otse tõenäosusega. Siin jaguneb töö kaheks: ennustaja kirjutab
tagajärje lahti, lugeja muudab selle kontrollitavaks skooriks.
See on sama jagamine mis mälus (pakk 350 kirjutaja, pakk 351
valija) ja kontrollijas (pakk 106): üks mudel toodab, teine
mõõdab, ja tasu tuleb mõõtjalt. Risk on lugeja enda kallutatus:
ennustaja õpib lugejale meelepärast vormi, mitte ainult tõde.
Registri väli: tasu mõõtja identiteet ja kulu nimetaja. Eesti
keel nimetamata; eesti otsuste tagajärje katse järjekorda 1144.
Allikas: https://arxiv.org/abs/2612.37771

## 2. OpenAI review-agendid: sisemine tööriist müügis, ainult lugemine

| Väli | Sisu |
|---|---|
| Nimi | openai-code-review-v1, openai-ci-v1, openai-security-v1 |
| Tegija / riik | OpenAI, USA |
| Release | 23.12.2026, Agents API beeta |
| Tüüp | kolm valmis agenti: koodi ülevaatus, CI vea diagnoos, turvaülevaatus |
| Mudel | iga agent tuleb mudeli, juhiste ja tööriistadega; mudeli nimi juhendites nimetamata, sessiooni peal muudetav |
| Juurdepääs | API beeta; GitHubi ainult lugev fine-grained token varahoidlas; sandbox vaikimisi puudub |
| Äpid | pull requesti ülevaatus, katkise CI põhjuse otsing, turvaregressiooni kontroll |

**Fakt:** õigused on agendi kaupa erinevad ja kitsad: koodi
ülevaatus loeb Contents ja Pull requests, CI diagnoos Contents
ja Actions, turvaülevaatus ainult Contents, arvutusena 2, 2 ja 1
õigusala. Ükski kolmest ei saa merge'ida, heaks kiita, parandada
ega CI tööd uuesti käivitada. Koodi ülevaatus võrdleb head
commiti merge-base'iga ja nõuab sisendina täielikke SHA-sid;
turvaagendi faililugeja diffi ise tuua ei saa, diff antakse
sisendina. OpenAI ütleb, et mallid tulevad tema enda inseneride
sisemistest promptidest, skillidest ja seadistustest. Täpsuse,
valepositiivsete määra ega hinna arvu juhendites ei ole; tühja
raporti hoiatus: kaetud on ainult tegelikult vaadatud muudatused
ja teed.

**Teooria:** müügis ei ole uus mudel, vaid sisemine töövoog
õiguste ja sisendite lepinguga. Piir on siin luba, mitte võime:
agent näeb, aga ei tegutse. See on kaitsekihi (pakk 129) ja
otsustusmudeli kõrval kolmas kuju: tegutsev agent, kelle käed on
lepinguga ära võetud. Hindamine jääb ostja enda repo peale,
sest tootja arvu ei anna. Eesti keel nimetamata; eesti
kommentaaride ja commit-sõnumitega repo katse järjekorda 1145.
Allikad: https://timesof.ai/2026/12/openai-agents-api-beta-prebuilt-code-review-ci-security-review-agents
ja https://photoveil.elvenbear.com/guides/openai-agents-api-prebuilt-agents-code-review-ci-security

## 3. ParalleLM: võrdne andmemaht ei anna võrdset tulemust

| Väli | Sisu |
|---|---|
| Nimi | ParalleLM |
| Tegija / riik | Xiulin Yang, Catherine Arnett, Ethan Gotlieb Wilcox; firma ja riik abstraktis nimetamata |
| Release | arXiv:2612.38076v1, 23.12.2026 |
| Tüüp | üle 200 ükskeelse mudeli komplekt nullist treenitud, mitte üks toodemudel |
| Skaala | 10 keelt 6 keeleperekonnast, 3 tokeniseerimisalgoritmi, 5 sõnavara suurust, 8 ülesannet |
| Andmed | paralleelkorpus: sama sisu igas keeles, andmemaht kontrollitud |
| Juurdepääs | paper avalik; mudelite kaalude seis abstraktis nimetamata |
| Äpid | keelte võrdsuse mõõtmine, tokenizeri ja arhitektuuri valik väikese keele jaoks |

**Fakt:** keelte vahe püsib kõigis tingimustes ja ka skaala
kasvades. Araabia mudel, treenitud paralleelandmetel, mis
vastavad 380 miljonile inglise sõnale, jõuab vaevu inglise
mudelite tasemele, mis on treenitud 100 miljonil sõnal,
arvutusena 3,8 korda rohkem andmeid sama skoori eest.
Tokeniseerimine, andmete kogus ja kvaliteet ning uuenduste arv
selgitavad keele sisest vahet osaliselt, aga keelte järjestust
mitte. Keele identiteet jääb oluliseks ennustajaks ja
tüpoloogiline kaugus inglise keelest, eriti sõnajärjes, ennustab
järjestust järjekindlalt. Sama trend 50 mitteparalleelsel mudelil
eri andme- ja mudeliskaaladel.

**Teooria:** eesti keele tokenimaks (pakk 40: 2,26 korda) on
üks kiht; ParalleLM näitab teist: isegi kui andmed ja tokenizer
on kontrollitud, jääb keele enda kaugus inglise keelest skoori
sisse. Eesti keel on sõnajärjelt inglise keelele lähemal kui
araabia, aga käänamine ja vaba sõnajärg on oma kaugus. Kümne
keele nimekiri abstraktis puudub, eesti keele seesolek
kinnitamata. Registri väli: keele andmeefektiivsuse kordaja
inglise keele vastu sama sisu peal. Järjekorda 1146.
Allikas: https://arxiv.org/abs/2612.38076

## Loendus ja uudiste kontroll

Katmata 3 rida: uut baasmudelit 0/3 (üks järelkoolitusmeetod,
kolm valmis agenti, üks mudelikomplekt), kaalud kinnitatud 0/3,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3. Järjekorda
1144-1146 ja lisaks 1147 PAJ kärpimisega käivituv varjatud
jailbreak avatud kaaludes (24.12 uudistest, algallikas
kontrollimata). Uudised: Grok 4.8 ikka ilmumata, 3,6T treening
kinnituseta; detsembri loendus trackerite vahel lahkneb
(Tesseract 28 mudelit 16 tegijalt 24.12 seisuga versus BenchLM
75 release'i), definitsioon otsustab arvu nagu pakis 326.
