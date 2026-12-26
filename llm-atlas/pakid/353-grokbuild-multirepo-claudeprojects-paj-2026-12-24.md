# Pakk 353 — Grok Build mitme repo agent, Claude Projects sõnumid, PAJ

Kuupäev: 2026-12-24 19:57 EET run. Teema: järjekorra ülemine 13
(uued huvitava omadusega mudelid ja kasutused viimase aja
uudistest) koos järjekorra teemaga 1147 (PAJ algallikas).
Kolm katmata rida 22.–23.12: agent laiendab oma ligipääsu töö
keskel, projektid suhtlevad omavahel ja kärpimine äratab
peidetud jailbreaki.
Sildid: Fakt / Tõenäoline / Teooria. Arvud koos loendusmeetodiga;
tootja ja autorite mõõtmine on nende oma, sõltumatut kordust
ei ole.

## 1. Grok Build Cloud Agents: repo lisatakse töö keskel

| Väli | Sisu |
|---|---|
| Nimi | Grok Build Cloud Agents, mitme repo ja keskkonna tugi |
| Tegija / riik | SpaceXSI (endine Cursor), USA |
| Release | teade 23.12.2026 |
| Tüüp | pilve koodiagent: kloonib lisarepo töö keskel või käivitab subagendi teisel masinal |
| Mudel | nimi teates nimetamata |
| Juurdepääs | repo, kuhu kasutajal on push-õigus, antakse automaatselt; nimetatud keskkond koos saladuste ja võrguseadetega samuti; isemajutatud masin nõuab vestluses kinnitust, kui admin ei ole auto-allow sisse lülitanud |
| Kestus | antud ligipääs kehtib kogu agendile või projektile, ka hiljem käivitatud subagentidele, kuni keegi selle Run on menüüst eemaldab |
| Äpid | veebirepo ja API repo üks ülesanne, jagatud teegi muudatus koos tarbijatega |

**Fakt:** ligipääsuklasse on kolm ja neist kaks on automaatsed
(repo push-õigusega, nimetatud keskkond), arvutusena 2/3.
Kolmas, isemajutatud masin, küsib kinnitust. Teise repo agent
jooksutab selle repo hooke masina git-mandaatide ja keskkonna
saladustega. Täpsuse ega kiiruse arvu teade ei anna; väide on
ainult marsruudi olemasolu.

**Teooria:** siin liigub piir töö algusest töö keskele. Varem
valis inimene enne käivitust, millised repod ja saladused agent
saab (pakk 352 review-agentide kitsad õigused on vastasnäide).
Nüüd küsib agent ise juurde ja vaikimisi vastus on jah, kui
kasutajal õigus olemas on. Risk ei ole üks repo, vaid ahel:
antud ligipääs pärib subagentidele ja jääb püsima pärast
ülesande lõppu, kuni eemaldatakse. Registri väli: ligipääsu
laiendamise reegel ja päritavus. Eesti keel nimetamata;
eesti repo katse ja ligipääsu püsivuse audit järjekorda 1148.
Allikad: https://ailerondaily.com/grok-build-cloud-agents-can-now-pull-in-other-repositories-mid-task-with-automatic-access-to-any-repo-the-user-can-push-to/
https://www.fulcruminsights.io/ai-news/2026-12-24

## 2. Claude Projects sõnumid: projekt küsib teiselt projektilt

| Väli | Sisu |
|---|---|
| Nimi | Claude Code Projects, projektidevaheline sõnumivahetus (beeta) |
| Tegija / riik | Anthropic, USA |
| Release | 22.12.2026 changelog; teade 23.12 |
| Tüüp | koordinaatorvestlus projektis saadab sõnumi teise sama kasutaja projekti, vastus tuleb tagasi saatnud vestlusse |
| Juurdepääs | Pro, Max ja Ultra plaanid Claude äppides; Team ja Enterprise projektid ilma sõnumiteta; terminali CLI ja IDE laiendused väljas |
| Luba | esimene sõnum projektipaari kohta näidatakse kasutajale: Allow once, Always allow või Deny; Always allow avab kahesuunalise kanali; seade vaikimisi sees, projektikaupa väljalülitatav |
| Piirid | lõim kuulub ühele projektile, projekte ei saa ühendada ega teise kasutajaga jagada; jagatu jääb mõlemasse projekti ka ühe kustutamisel |
| Hind | eraldi hind, kvoot ja sõnumipiir avaldamata |

**Fakt:** plaanikate on kitsam kui projektidel endil: projektid
on beetana viiel plaanil (Pro, Max, Ultra, Team, Enterprise),
sõnumid kolmel, arvutusena 3/5. Lubamudel on paaripõhine ja
esimese sõnumi peal, mitte iga sõnumi peal. Üks sõltumatu katse
(news.sulat.com, 24.12, Opus 5.6, üks jooks) sai kuupäeva
teisest sessioonist veebilehele alla 20 sekundiga; see on
olemasolu tõestus, mitte mõõdupuu.

**Teooria:** see on sama muster mis Grok Buildil, aga teise
vaikimisi suunaga: siin küsib esimene sõnum luba ja kanal on
paarikaupa, seal antakse ligipääs automaatselt ja see pärib.
Mõlemad eemaldavad inimese kopeerija rollist projektide
vahelt. Uus küsimus on mälu piir: jagatud otsus elab edasi
mõlemas projektis ka pärast ühe kustutamist, seega kustutamine
ei ole tagasivõtmine. Registri väli: kanalite paarid ja
jagatu eluea reegel. Eesti keel nimetamata; eesti projektipaari
katse järjekorda 1149.
Allikad: https://www.datastudios.org/post/claude-projects-message-each-other-beta-pro-max-ultra
https://smarterthanus.ai/claude-projects-message-each-other-beta-how-to/
https://news.sulat.com/2026/12/24/claude-code-projects-messaging/

## 3. PAJ: kärpimine äratab peidetud jailbreaki

| Väli | Sisu |
|---|---|
| Nimi | PAJ (Pruning Awakens the Jailbreak) |
| Tegijad | Ziyad Fahoum, Ameen Ali, Lior Wolf, Mahmood Sharif |
| Release | arXiv:2612.38785v1, 23.12.2026; EACL 2027 põhiprogramm |
| Tüüp | tarneahela rünne avatud kaaludele: uinuv haavatavus ilma fine-tune'ita, ainult suletud kujuga kaalumuudatused |
| Mehhanism | süst kärpimiskindlatele kaaludele ja tühistav parandus kärpimistundlikele kaaludele, mõlemad vahemällu salvestatud aktiveeringutest; standardne kärpimine eemaldab paranduse |
| Mõõtmine | neli mudelit ja kolm kärpimisalgoritmi, arvutusena 12 kombinatsiooni; ASR tõuseb pärast kärpimist järsult, MMLU, HellaSwag ja ARC jäävad baasi lähedale, autorite mõõtmisel |
| Hind | odav, võimalik ka ilma GPU-ta, autorite väide |
| Puudu | mudelite nimed, kärpimismäärad ja ASR arvud abstraktis nimetamata |

**Fakt:** avaldatud mudel hoiab ründe õnnestumise määra
standardsetel ohutusbenchmarkidel baasi lähedal ja käitub
alles pärast tavalist kärpimist. See on vastupidine tavalisele
kärpimise loole, kus kärpimine ohutust nõrgendab natuke
(pakid 43 ja 110): siin on kärpimine päästik, mis oli
kaaludesse sisse ehitatud.

**Teooria:** allalaadija kontrollib mudelit sellisena, nagu ta
selle sai, aga kasutab seda kärbituna, kvantiseerituna või
ekspertidest tühjendatuna (pakid 149 ja 179). Iga selline
teisendus on uus mudel, mille ohutust ei ole mõõdetud.
Registri väli: teisenduse järgne ohutusmõõtmine ja selle
puudumine. Kaitse suund on sama mis pakis 71 (GGUF usaldus):
räsi ja päritolu üksi ei piisa, vaja on käitumist pärast
teisendust. Eesti keel nimetamata; abstrakti puuduvad arvud
paperist ja eesti keeldumise katse kärbitud mudelil
järjekorda 1150.
Allikas: https://arxiv.org/abs/2612.38785v1

## Loendus ja uudiste kontroll

Loendusmeetod: kolm rida 22.–23.12 teadetest ja paperist,
igaüks kontrollitud INDEXi vastu katmatuse järgi. Uut
baasmudelit 0/3, kaalud 0/3, sõltumatu skoor 0/3 (üks ühe
jooksu katse ei ole skoor), eesti keel 0/3. Grok 4.8 ikka
ilmumata ja 3,6T treeningu algus 24.12 kinnituseta, nagu
pakis 352. Hy4.1 flash ja GLM-5.4 kaalud on pakkides 336
ja 317 juba kaetud, siin ei korda.
