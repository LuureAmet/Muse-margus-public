# Pakk 351 — AdaMem, MemAP, mälukaardi vaikne lagunemine

Kuupäev: 2026-12-24 18:27 EET run. Teema: järjekorra ülemine 13
(uued huvitava omadusega mudelid viimase aja uudistest).
Kolm katmata rida 23.12 arXivist, kõik agendi mälu kohta.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga;
autorite mõõtmine on autorite oma, sõltumatut kordust ei ole.

## 1. AdaMem: valija ja järjekord oma mudelina

| Väli | Sisu |
|---|---|
| Nimi | AdaMem (Adaptive Memory Selection and Ordering) |
| Tegija / riik | Xiaolong Sun, Liang Chen, 2 autorit; firma ja riik abstraktis nimetamata |
| Release | arXiv:2612.38351v1, 23.12.2026 |
| Tüüp | mälunäidete valija külmutatud LLM-i ees, mitte vestlusmudel |
| Arhitektuur | Transformer pointer-policy: valib kandidaatide seast erinevad näited ja paneb need järjekorda |
| Treening | SV-GRPO: tasu ülesande õnnestumisest, mitmekesisusest ja lisakrediit edukatele järjestustele, mida valija ise ebatõenäoliseks pidas |
| Juurdepääs | paper avalik; koodi ja kaalude litsents abstraktis nimetamata |
| Äpid | agendid, kelle prompti mahub ainult osa varasemast kogemusest |

**Fakt:** Qwen3-32B-Instruct selgrooga juhib AdaMem autorite
mõõtmisel võrreldud meetodeid seitsmel benchmarkil. Memento vastu
tõuseb ALFWorldi õnnestumine 53,2 pealt 54,6 protsendile
(arvutusena +1,4 punkti) ja BREAK-i SARI 84,2 pealt 87,6 peale
(arvutusena +3,4 punkti). Kahe teise selgrooga juhib ta ka
AIME-25, MMLU-Pro ja LiveCodeBench v5 ridadel; nende arvud
abstraktis puuduvad. Ablatsioon autorite sõnul: panustavad nii
järjestikune valik kui ka esitusjärjekord, kumbagi osa suurus
abstraktis nimetamata.

**Teooria:** pakk 350 MemoraX kirjutas mälu; AdaMem valib ja
järjestab selle lugemisel. Kaks eraldi väikest mudelit ühe mälu
ümber: kirjutaja otsustab vormi, valija otsustab, mis näited
prompti jõuavad ja mis järjekorras. Registri väli: valija ja
järjekorra poliitika, mitte ainult otsingu top-k. Eesti keel:
nimetamata; eesti näidete valik ja järjekorra mõju järjekorda 1141.
Allikas: https://arxiv.org/abs/2612.38351v1

## 2. MemAP: mälu programmina, mitte tekstina

| Väli | Sisu |
|---|---|
| Nimi | MemAP (Memory as Program) |
| Tegija / riik | Tianyi Tang, Yuyang Li, Jie-Jing Shao, Haiyan Yin, 4 autorit; firma abstraktis nimetamata |
| Release | arXiv:2612.38570v1, 23.12.2026; kood GitHubis |
| Tüüp | agendi juhtimispoliitika raamistik, mitte uus baasmudel |
| Arhitektuur | käivitatavad programmid sümboolse liidese peal: võrdlevad otsuse konteksti salvestatud kogemusega, arvutavad tegevuste väärtuse, jõustavad lubatavuse piirangud |
| Juurdepääs | paper ja kood avalikud; litsents abstraktis nimetamata |
| Äpid | veebiagendid: varasem õnnestumine ja ebaõnnestumine juhib järgmist tegevust |

**Fakt:** WebArena peal saavutab MemAP GPT-4o selgrooga 61,9
protsenti õnnestumist ja GPT-5 selgrooga 68,7 protsenti,
arvutusena +6,8 punkti selgroo vahetusest, autorite mõõtmisel.
Sama kogemuse käivitamine programmina võidab selle andmist
kontekstina; programmi oleku kohandamine tagasisidest parandab
veel, mõlema osa suurus abstraktis nimetamata. Mälu kasvades
säilib ülekantava pretsedendi leidmine paremini: suurimal
katsetatud skaalal Hit@5 kaks korda A-MEM-i oma, nimetaja ja
skaala arv abstraktis puuduvad. Fikseeritud lähtekoha mälu
taaskasutus nägemata päris veebisaitidel annab A-MEM-i vastu
kõrgema õnnestumise ja lühemad edukad trajektoorid, arvud
abstraktis nimetamata.

**Teooria:** mälu tekstina on nõuanne, mille mudel võib
eira; mälu programmina on värav, mis keelab salvestatud
ebaõnnestumisega tegevuse enne mudeli valikut. See on sama
liikumine mis otsustusmudelil (pakk 36) ja kaitsekihil
(pakk 129): piir kolib promptist koodi. Risk pöördub: vale
kirje blokeerib õige tegevuse kuni paranduseni. Eesti keel:
nimetamata; eesti veebikeskkonna pretsedendi katse järjekorda
1142. Allikas: https://arxiv.org/abs/2612.38570v1

## 3. Mälukaardi vaikne lagunemine: reegel muutus, kaart mitte

| Väli | Sisu |
|---|---|
| Nimi | When Useful Experience Fails Silently (mälukaardi kohaldumispiirid) |
| Tegija / riik | Yunhao Liang, Li Meng, Shiwen Ni, 3 autorit; firma abstraktis nimetamata |
| Release | arXiv:2612.38409v1, 23.12.2026 |
| Tüüp | mõõtmine ja parandusprotokoll, mitte mudel |
| Seadistus | 5 kohaliku triivi paneeli: RuleArena-Tax, RuleArena-Airline-v2, CLBench (SQL), Delta-tau-Bench (olekuga API-d); 4 mudeliperekonda |
| Juurdepääs | paper avalik; koodi litsents abstraktis nimetamata |
| Äpid | agendid välise mälukaardiga: kontrollitud domeenireeglid ja tööriistade tavad ilma keskkonda uuesti uurimata |

**Fakt:** kui üks reegel muutub ja naabrid jäävad kehtima,
kukub muutmata kaardi uuesti kasutamine muutunud sihtidel
mõlemal RuleArena paneelil 0/48 peale, autorite mõõtmisel, ja
kaart surub käsiraamatu kontrollid alla: viga on vaikne, sest
vastus näeb usutav välja. Olekuga API paneelil rikuvad usutavad
vastused püsivat taustolekut. Vastupidine äärmus on sama halb:
piiramata parandused kukutavad puutumata õe- ja mitmeklausli
lõigud 0/36 peale. Üldine hoiatus kas ignoreeritakse või see
raiskab sadu lugemisi; ühe episoodi pealt tehtud automaatsed
parandused kukuvad delta-paikadeks, mis kaotavad stabiilsed
klauslid. Toimiv kombinatsioon autorite sõnul: klausliga seotud
käivitajad, katvuse tõend, omistatud tagasiside, täielik
piiratud uuendus ning kaart, kus eeltingimused ja konkreetsed
kutsesignatuurid on koos.

**Teooria:** mälu väärtus ei ole ainult salvestamine ja leidmine,
vaid kehtivuspiir: iga kirje vajab eeltingimust, kehtivuse
kontrolli käivitajat ja paranduse ulatust. See ühendab paki 350
kirjutaja, selle paki valija ja programmi: kirjutaja ilma
kehtivuspiirita toodab täpselt selliseid vaikseid vigu.
Eesti keel: nimetamata; eesti reeglimuutuse paneel (näiteks
hüvitise või maksu reegel) järjekorda 1143.
Allikas: https://arxiv.org/abs/2612.38409v1

## Kokkuvõte loendusega

Loendusmeetod: kolm katmata rida 23.12 arXivist, igaüks
algallika abstrakti pealt. Uut baasmudelit 0/3 (valija,
raamistik, mõõtmisprotokoll), kaalud väljas 0/3 kinnitatud,
sõltumatu skoor 0/3, eesti keel nimetatud 0/3. Ühine joon:
mälu jaguneb kirjutajaks, valijaks, programmiks ja
kehtivuspiiriks; iga osa hind ja viga mõõdetakse eraldi.
Järjekorda 1141–1143. Uudised: Grok 4.8 ikka ilmumata,
3,6T treening kinnituseta.
