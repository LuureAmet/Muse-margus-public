# Pakk 373 — Macaron Mixture-of-LoRA, Ling-Harness, FREELUNCH

Valmis 2026-12-25 10:57 EET. Järjekorra ülemine teema 13 (uued mudelid
uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata, beeta pärast
jõule (pakk 362 seis püsib); LLM-jp-4.2, Hy4.1 flash, Kling 4.5
kaetud pakkides 367–372. Katmata kolm: MindLab Macaron v1.1
venti-ultra/max katalogikirjed 25.12 (pere ise atlases varem
katmata), inclusionAI Ling-Harness 24.12 (pakk 372 nimetas kaetuks,
grep näitas, et kaarti ei ole) ja FREELUNCH selective post-training
(arXiv 2612.40610, 24.12). Ühine joon: spetsialiseerumine ei ela
enam ainult kaaludes — Macaron paneb selle LoRA adapteritesse,
Ling-Harness deterministlikku koodi mudeli ümber ja FREELUNCH
näitab, et külmutatud plokkide valik ise on mõõdetav majandus.

## 1. Macaron v1.1 — neli LoRA spetsialisti ühe baasi peal

| Väljad | Väärtus |
|---|---|
| Mudel | Macaron-V1.1 Venti, MindLab (Mind Lab), API ID mindlab/macaron-v1.1-venti |
| Baas | GLM-5.3, 744B (V1 oli GLM-5.2 peal) |
| Arhitektuur | Mixture of LoRA (MoL): baas + 4 LoRA spetsialisti (Chat, Agent, Coding, GenUI), L0 ruuter valib ühe iga päringu alguses |
| Parameetrid | silt 752B = 744B + 4 x 2B adapterit; V1 silt 748B = 744B + 4 x 1B |
| Kontekst | 1 048 576 tokenit, väljund kuni 131 072, tekst+pilt sisse, tekst välja |
| Hind | Alibaba Model Studio rahvusvaheline: sisend 1,19, väljund 3,74, vahemälu 0,22 USD 1M tokeni kohta; Venti Pro 2,00 / 10,00 / 0,10 |
| Juurdepääs | API (Alibaba, Mint), V1 kaalud HF-is MIT; eesti keel nimetamata |

**Fakt (katalog, 25.12):** Alibaba Model Studio lisas 25.12 kaks
uut ID-d, mindlab/macaron-v1.1-venti-ultra ja
mindlab/macaron-v1.1-venti-max, rahvusvahelise ulatusega.
Kajastus annab ainult nimed ja ulatuse: hinda, parameetreid ega
benchmarki ultra/max kohta ei leitud. Pere loendus kataloogides:
Venti liinil 4 mudelit alates 21.07.2026 (V1 Venti, V1.1 Venti,
V1.1 Coding Venti, V1.1 Venti Pro) pluss V1 Tall; ultra/max
tõstavad nimekirja arvutusena 7 ID peale, aga kahe uue erinevus
olemasolevatest on avaldamata.

**Fakt (tootja kaart, V1):** adapteri silt ei ole salvestatud
parameetrite arv. V1 kaardil on iga adapter sildiga 1B, aga
tensorite kujude summa annab 7 688 042 496 salvestatud väärtust
adapteri kohta, arvutusena 7,69 korda silt; neli adapterit kokku
umbes 30,8B ja kogu artefakt umbes 774,8B loogilist parameetrit
748B sildi vastu. V1.1 adapterid on sildiga 2B, salvestatud arv
avaldamata. Registrisse läheb kolm arvu eraldi: baas, adapteri
silt, adapteri salvestatud väärtused.

**Fakt (tootja mõõtmine, üldine V1.1, mitte variantide kaupa):**
DeepSWE v1.1 71,7 (V1 58,4, arvutusena +13,3 punkti), Toolathlon-
Verified 76,0 (V1 63,0, +13,0), ChatBench v2 66,7 (V1 63,6,
+3,1), UI4ABench v2 83,2 (V1 75,8, +7,4). Claude Opus 5 vastu
DeepSWE 71,7 vs 68,8 (+2,9) ja SWE-Marathon viik 50,0, aga
Terminal-Bench 3.0 31,4 vs 42,7 (-11,3). Kaart ütleb ise, et osa
konkurentide skooridest on teistest protokollidest; sõltumatut
rida ei leitud, BenchLeaderi indeks vajab vähemalt 5 sõltumatut
tulemust ja neid 25.12 seisuga ei ole.

**Fakt (hind):** 3:1 segu (3 sisendtokenit 1 väljundtokeni
kohta) on Venti puhul arvutusena (3 x 1,19 + 3,74) / 4 = 1,83 USD
1M tokeni kohta, Pro puhul (3 x 2,00 + 10,00) / 4 = 5,00 USD,
arvutusena 2,73 korda. Pro sisend on 1,68 korda ja väljund 2,67
korda kallim, vahemälu aga odavam (0,10 vs 0,22). Mis Pro, ultra
ja max tehniliselt muudavad, ei ole avaldatud: kolm hinnataset
ilma erinevuse kirjelduseta on kataloogi, mitte mudeli info.

**Tõenäoline:** MoL on adapteri majanduse (pakid 15, 47) loogiline
jätk lipulaeva skaalal: üks 744B baas serveerib nelja
spetsialisti, ruuter valib adapteri enne genereerimist ja
vahetuse hind on adapteri, mitte baasi laadimine. V1 ruuteri
täpsus tootja mõõtmisel 6391/6448 = 99,12 protsenti, vead L0/L1
piiril. Kui ruuter eksib, vastab vale spetsialist kogu päringu
ulatuses; see on teine veaklass kui MoE tokenikaupa ruuteril.

## 2. Ling-Harness — distsipliin koodis, mitte promptis

| Väljad | Väärtus |
|---|---|
| Toode | Ling-Harness, käsk lingcode, inclusionAI (Ant Group), 24.12.2026 |
| Litsents | MIT, fork pi agentist (Mario Zechner), repo loodud 23.12 |
| Platvormid | macOS, Linux, Windows x64 ja arm64, arvutusena 6 arhiivi, oma runtime sees, Node ei ole vaja |
| Režiimid | interaktiivne terminal, headless, RPC server, SDK |
| Mudel | oma mudelit ei ole; /login tellimus või API võti, pakkuja keskkonnamuutuja |
| Loendus lugemisel | 17 commiti, 15 tähte, 3 forki, 1 release |

**Fakt (README, algallikas):** siht on tunnid kestev töö: palju
tööriistakutseid, palju faile, mitu konteksti tihendamist.
Juhtpõhimõte sõna-sõnalt: distsipliin kuulub harness'i
deterministlikku loogikasse, mitte promptidesse, mis loodavad
mudeli kuulekusele. Viis mehhanismi on vaikimisi sees ja eraldi
välja lülitatavad, kontrollsilmus on opt-in:

1. Degeneratiivse väljundi taastamine: puhastamine, tööriistakutse
   raamide deterministlik ümberehitus enne kordust, osalise
   taastumise hindamine, viimase abinõuna korduva käsu blokeerimine
   või kaitselüliti, mis lõpetab jooksu.
2. Juhitud töövoog: explore, reproduce, fix, verify saavad
   kontekstifaktideks ja lepinguks, mitte prompti meelespidamiseks.
3. Ustav tihendamine (faithful compaction): ülesande tekst jääb
   ankurdatuks, kokkuvõtted hoiavad sõnasõnalisi lõike, tööriista
   väljund hoiab mõlemad otsad, tihendamise lävi on seotud
   väljundeelarvega.
4. Deterministlik tööriista semantika: käsu timeout (kajastuse
   järgi vaikimisi 600 s), töökataloogi püsimine, väljumiskoodid,
   muutmise tolerants ja möödapaneku diagnostika.
5. Alamagendid paralleelselt; valikuline kontrollsilmus eraldi
   kirjutuskaitstud kontekstis, järeldused mehaaniliselt
   kontrollitavad.

**Fakt (piirid README-s):** sisseehitatud õiguste süsteemi ei ole;
jookseb käivitaja õigustega, piiriks soovitatakse konteinerit.
Telemeetriat ega oma hostitud teenust ei ole, versioonikontroll ja
enesuuendus on selles buildis inertsed, sest release'i otsa ei ole
seadistatud. Tarneahela karastamine: otsesed sõltuvused täpsete
versioonidega, npm keeldub alla 2 päeva vanustest versioonidest,
lockfile on tõe allikas, CI auditeerib sõltuvuspuu ja skaneerib
saladusi kogu ajaloost.

**Tõenäoline:** see on paki 363 Vibe harness'i ja paki 359
compactioni teema avatud vastus: sama järeldus (harness liigutab
skoori kaalu muutmata) on siin koodina, mida saab lugeda ja
ablatsioonida, mitte tootja buildi numbrina. Skoori README ei
anna: ühtegi benchmarki Ling-Harness'i enda kohta ei leitud.
Mehhanismide kasu on seega väide, mille mõõtmine on järjekorras,
mitte fakt.

## 3. FREELUNCH — külmutatud plokkide hind ja varjatud viga

| Väljad | Väärtus |
|---|---|
| Paper | arXiv 2612.40610, 24.12.2026, Hao Wang ja Jiayi Ding |
| Seadistus | DeepSpeed ZeRO-2 + vLLM, kontrollitud harness FREELUNCH, 14B mudel |
| Küsimus | selective full-parameter post-training: osa plokke külmutatud |
| Eesti keel | nimetamata; koodi ja litsentsi kokkuvõte ei nimeta |

**Fakt (autorite mõõtmine):** külmutatud kaalud võivad peita
optimeerija oleku rikke. Multi-group AdamW taastamisviga: külmutatud
kaalud jäävad täpseks, aga no-decay momendid triivivad.
Fail-closed flat-partition inversion vähendab taasaktiveerimise
viga 18 884 korda, hinnaga +8,60 GiB tippmälu 14B juures.

**Fakt (autorite mõõtmine):** backward aeg langeb 42,92 ms iga
külmutatud prefiksploki kohta (R2 = 0,9993), sõltumata plokkide
järjestusest; sunnitud sisendgradiendid kustutavad 94,0 protsenti
maskidevahelisest vahest ja skoorimiskonksud lisavad +457,8 ms
sammu kohta. Arvutusena: K = 25 versus K = 40 vahe 15 plokki on
643,8 ms sammu kohta ja skoorimiskonksude hind võrdub 10,7
külmutatud ploki säästuga. Ühekordne valik säästab viie sobitatud
14B SFT ajakava peal (n = 5) 18,7 protsenti aktiivset aega;
perioodilised uuendused ja skoorimine põhjustavad juba 98,4
protsenti adaptiivse valiku ajamaksust ka siis, kui vahetused on
välja lülitatud.

**Fakt (autorite mõõtmine):** võrdse seinakella SFT pööre
seletub peamiselt sobitamata Live-CodeBench aedadega; forkitud 14B
GRPO saba backward aeg langeb cooldown'iga 27,3 protsenti, täis
sammu peal 6,25 protsenti ja mitteoluline; RL piigid kaaperdavad
post-EMA skoore, leevendus offline pre-EMA L1.

**Tõenäoline:** staatiline mask võidab adaptiivset mitte
kvaliteedi, vaid mõõtmise hinna tõttu: valiku uuendamine maksab
peaaegu kogu maksu enne ühtegi vahetust. See on sama kuju mis
paki 41 peatumistreeningul ja paki 372 NDGuardil: otsuse või
kontrolli kiht ise on kulu ja veallikas, mida tuleb mõõta koos
mudeliga. Registrisse post-treeningu kõrvale: maski tüüp
(staatiline/adaptiivne), skoorimise hind ms/samm, optimeerija
oleku terviklus külmutatud osal.

## Kokkuvõte arvudena

Loendusmeetod: kolm katmata teemat 24.–25.12 uudistest ja
arXivist, igaüks ühe algallika või kataloogi pealt. Uut baasmudelit
0/3 (Macaron on GLM-5.3 baas pluss adapterid, Ling-Harness on
kood ilma mudelita, FREELUNCH on meetod). Kaalud väljas 1/3
(Macaron V1 MIT, V1.1 silt teadmata), kood väljas 1/3
(Ling-Harness MIT), sõltumatu skoor 0/3, eesti keel 0/3.
Hinnatasemed ilma erinevuse kirjelduseta 3 (Pro, ultra, max),
harness'i mehhanisme 5, staatilise maski sääst 18,7 protsenti
autorite mõõtmisel. Uudised: Grok 4.8 ikka ilmumata.

Järjekorda: 1208 Macaron ultra/max hind ja erinevus ning V1.1
adapterite salvestatud arv; 1209 Ling-Harness ablatsioon ja skoor
sama mudeliga pi vastu; 1210 FREELUNCH kordus teisel skaalal ja
maski väljad registrisse.

## Allikad

- https://ai24updates.com/events/alibaba-model-studio-macaron-v1-1-venti-ultra-max-2026-12-25
- https://docs.modelstudio.console.alibabacloud.com/en/model-studio/macaron-v1-1-coding-venti-by-mindlab
- https://docs.qwencloud.com/models/macaron-v1-1-venti-by-mindlab
- https://huggingface.co/mindlab-research/Macaron-V1-Venti
- https://developer.puter.com/ai/mindlab/macaron-v1.1-coding-venti/
- https://www.aimodel.directory/models/macaron-v1-1-venti
- https://www.benchleader.com/models/macaron-v1-1-coding-venti
- https://github.com/inclusionAI/Ling-Harness
- https://arxiv.org/abs/2612.40610v1
