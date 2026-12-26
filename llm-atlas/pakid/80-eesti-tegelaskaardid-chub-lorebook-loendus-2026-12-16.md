# Pakk 80 — Eesti tegelaskaardid Chubis ja mujal: loendus meetodiga

Kuupäev: 2026-12-16 07:57–08:02 EET (Chubi otsene kontroll brauseris,
sisselogimata, kontot loomata). Teema INDEX järjekorrast nr 60 (pakist 23).
Uudiste kontroll samal runil: Gemini Decision 2, BharatGen Param 2 Embedding
ja Genentech BRIDGE on juba järjekorras (teemad 225, 252, 242), uut kaarti
kohe ei lisandu.

## 1. Loendusmeetod (kustutusvastane: arv ilma meetodita ei kehti)

**Fakt:** Chub ei näita kataloogi koguarvu ega otsingu tulemuste arvu.
Tegelased ja lorebook'id tulevad lehekülgedena, 20 kaarti lehel, ainult
Previous/Next nupud. Seega loendasime käsitsi: iga otsingusõna kohta
lehekülg 1 kaardid ja vajadusel lehekülg 2 kontroll, kas rohkem on.

Vaikefiltrid sisselogimata vaates (saidi enda tekitatud URL-ist):
`nsfw=false`, `nsfw_only=false`, `nsfl=false` (ehk SFW-vaade),
`min_tokens=50`, `max_tokens=100000`, `min_tags=2`, keel tühi,
`include_forks=true`, sort "User Default".

**Fakt:** Dokumentatsioon ütleb, et alla kolme sildiga kaardid on otsingus
peidetud, aga vaikefilter URL-is on `min_tags=2`. Kumb piir päriselt kehtib,
ei ole väljast näha — loenduse jaoks tähendab see, et vähe silte kandvad
kaardid võivad olemas olla, aga otsingusse mitte jõuda.

Otsingusõnad: Estonia, Estonian, Eesti, Tallinn, Kalevipoeg, Tartu.
Kaks kataloogi eraldi: Characters ja Lorebooks.

## 2. Tulemus: üks ingliskeelne sari, null eesti lorebook'i

| Otsing | Tegelaskaardid (SFW-vaade) | Lorebook'id | Eesti keeles tekst |
|---|---|---|---|
| Estonia | 9 kaarti lehel 1, leht 2 tühi | 0 ("No results") | 0 |
| Estonian | 2 kaarti | 0 | 0 |
| Eesti | 0 ("No results") | 0 | 0 |
| Tallinn | 8 kaarti lehel 1, leht 2 tühi | 0 | 0 |
| Kalevipoeg | 0 | 0 | 0 |
| Tartu | 0 | 0 | 0 |

**Fakt:** Ainus selgelt Eestiga seotud leid on looja @pashatehink
Lisette-sari: "Lisette", "Lisette (2025)" (sildid: Estonian, OC, Female,
Human) ja "Lisette Johanssen" (sildid: OC, English, Female, Yuri, Future).
Kõigi nähtav tekst on inglise keeles; eesti keelt kaarditekstis ei ole.
Ülejäänud Estonia/Tallinn tulemused on valematch'id: ingliskeelsed kaardid
ilma nähtava Eesti seoseta (nt Seele and Veliona, Bao-Feng, Granny Alisa)
ja üks ingliskeelne saidi geopiirangu teade ("NSFW-NSFL-Missing?",
@Anonymous).

**Fakt:** Sõnad Eesti, Kalevipoeg ja Tartu annavad mõlemas kataloogis
null tulemust. Eesti lorebook'i Chubis selle meetodiga ei leidu: 0 kuue
otsingusõna peale.

**Tõenäoline:** Null ei tähenda "Eesti kaarte pole olemas". See tähendab:
SFW-vaates, vähemalt 50 tokeni ja siltide filtriga, nende kuue sõnaga
otsides ei leidu ühtegi eesti keeles kaarti ega lorebook'i. NSFW-vaade,
alla 50 tokeni kaardid, vähe silte kandvad kaardid ja privaatsed/unlisted
kaardid jäävad selle loenduse alt välja. Otsing otsib nime/silte/teksti —
eesti kaart ilma sõnata Estonia/Eesti/Tallinn sildis või nimes ei tule
välja ka siis, kui ta olemas on.

## 3. Kataloogi suurus: kolm arvu, kolm meetodit

| Arv | Meetod | Kuupäev/allikas |
|---|---|---|
| 38 995 | avalik otsing ilma NSFW/NSFL kaartideta | 20.11.2026, datingfile.com |
| 100 000 (lagi) | sama otsing NSFW-ga: arv põrkas otsingu ülempiiri vastu, koguarv teadmata | 20.11.2026, datingfile.com |
| 60 000+ kuni 200 000+ | ülevaadete hinnangud, meetod avaldamata | 2026 ülevaated |

**Fakt:** Chub ise koguarvu ei avalda; 2026 ülevaated hindavad 60 000 kuni
200 000 kaarti. Meie 9 Estonia-tulemust ja 0 lorebook'i tuleb lugeda selle
taustal: Eesti osa on kataloogis mõõtmisvea suurusjärgus, mitte protsent.

## 4. Kaardi ja lorebook'i vorm: miks eesti keel siin raske on

**Fakt:** Tegelaskaart on JSON, tavaliselt PNG pildi tekstichunki peidetud
(V2: chunk `chara`, V3: `ccv3`, sageli mõlemad). V1 kuus välja: name,
description, personality, scenario, first_mes, mes_example. V2 lisab
system_prompt, post_history_instructions, alternate_greetings, tags,
creator ja `character_book` — lorebook kaardi sees. V3 lisab nickname,
group_only_greetings, assets, creator_notes_multilingual, kuupäevad ja
lorebook'i dekoraatorid. Chub annab kaardi V2 PNG või JSONina; SillyTavern
impordib Chubi, JanitorAI, Pygmalioni, RisuRealm jt linkidest.

**Fakt:** Lorebook töötab märksõnadega: kirje läheb prompti ainult siis,
kui üks tema võtmesõnadest esineb viimastes sõnumites (scan depth), tokeni
eelarve piires. Chub ignoreerib vaikimisi suurtähte ja sobitab terveid
sõnu. Kirje võib olla ka Constant (alati sees).

**Teooria (mehhanismist tuletatud):** Terve sõna sobitus on eesti keelele
halb. Võtmesõna "Tallinn" ei püüa vorme "Tallinnas", "Tallinnast",
"Tallinna". Inglise keeles on sõnavorme vähe ja terve sõna töötab; eesti
keeles peab lorebook'i tegija kas panema iga käändevormi eraldi võtmeks,
kasutama regex-võtmeid (V3/SillyTavern toetab) või tüvepõhist sobitust,
mida vaikeseade ei paku. See on sama käändevormi probleem mis pakis 79
kaaslase mälu juures, aga siin on põhjus nähtav: sobitusreegel ise.

**Tõenäoline:** Eesti lorebook'i puudumine ei ole ainult huvi puudumine.
Ingliskeelne ökosüsteem (sildid, otsing, terve sõna sobitus, näited)
teeb väikese keele kaardi tegemise ja leidmise mõlemad raskemaks: kaart
ilma ingliskeelse sildita "Estonian" ei leidu ja lorebook eesti
käändevormidega ei käivitu usaldusväärselt.

## 5. Mujal: Janitor, Character.AI, GitHub — ja Eesti operaatorid

**Fakt:** Veebiotsing "Janitor AI Estonian character", "Character.AI
Estonian/Kalevipoeg" ja "github character card lorebook Estonian" ei
andnud ühtegi eesti tegelaskaarti ega lorebook'i. Otsingu puudumine ei
ole puudumise tõestus: Janitori ja Character.AI kataloogid ei ole
veebiindeksis kaartide kaupa hästi kaetud. Kataloogide suurusjärk
ülevaadetest: Janitor üle 32 000–40 000+ avaliku tegelase (2026),
Character.AI miljoneid.

**Fakt:** Eesti nurk mujal on operaatori, mitte kaardi kujul. NaughtiAI OÜ
(Tallinn, registrikood 17433306, registreeritud 09.02.2026, tegevusala
andmetöötlus) käitab naughti.ai täiskasvanute lugude platvormi: valmis
kirjutatud lood ja tegelased (ülevaadetes 350+ valmis tegelast), oma
tegelase tegija ülevaadete järgi veel mitte avalik. Samas võrdlusringis
nimetatakse teist Eesti operaatorit Xotic Tech OÜ. Allikad on
konkurentide võrdlussaidid, registriandmed firmaotsing.ee kaudu
Äriregistri avaandmetest; tooteväited on tootja enda ringi omad ja
sõltumatult kontrollimata.

**Tõenäoline:** Eesti keele sisu nendel platvormidel ei ole mõõdetud:
operaator Eestis ei tähenda eesti keele tuge. See on sama muster mis
pakis 52 (Dola Eesti nimekirjas ilma eesti liideseta): riik nimekirjas
või registris ei ole keele number.

## 6. Kuumad leiud

1. **Fakt:** Chubis on SFW-vaates kuue Eesti-otsingusõna peale kokku üks
   ingliskeelne Lisette-sari (@pashatehink), 0 eesti keeles kaarti ja
   0 lorebook'i. Eesti, Kalevipoeg, Tartu = "No results" mõlemas
   kataloogis. Miks oluline: eesti lorebook ei ole "vähe", ta on avalikus
   kataloogis selle meetodiga null — alguspunkt on tühi leht, mitte
   olemasolev kogukond.
2. **Fakt:** Chub ei avalda kataloogi koguarvu ega otsingu tulemuste arvu;
   hinnangud 60 000–200 000, mõõdetud SFW-otsing 38 995 (20.11.2026) ja
   NSFW-ga 100 000 lagi. Miks oluline: iga "mitu kaarti" arv ilma
   meetodita on siin kasutu, nagu mudelite loenduses pakis 11.
3. **Teooria:** Lorebook'i terve sõna sobitus karistab käändekeelt:
   "Tallinn" ei käivita kirjet sõnade "Tallinnas/Tallinnast" peale.
   Eesti lorebook vajab regex- või tüvevõtmeid, mida vaikeseade ei paku.
   Miks oluline: eesti mälu probleem ei ole ainult mudelis, see on ka
   tööriista sobitusreeglis.
4. **Fakt:** Kaart on kaasaskantav fail (V2/V3 JSON PNG sees, lorebook
   `character_book` kaardi sees), mitte platvormi konto osa. Miks
   oluline: eesti kaart + lorebook saaks elada failina ja liikuda
   Chubi, SillyTaverni ja teiste vahel ilma ühegi platvormi loata —
   sama järeldus mis pakis 23 kaardiga kolimise kohta.
5. **Tõenäoline:** Eesti operaatorid (NaughtiAI OÜ, Xotic Tech OÜ) on
   tegelaseplatvormide äris sees, aga eesti keele tuge pole kummalgi
   mõõdetud. Miks oluline: Eesti koht selles ökosüsteemis on praegu
   registris, mitte keeles.

## 7. Allikad

- Chubi kataloog otse, sisselogimata, 2026-12-16: https://chub.ai/characters
  (otsingud saidi enda otsingukasti kaudu; URL muster namespace=characters
  või lorebooks, search=<sõna>, nsfw=false, nsfl=false, min_tokens=50,
  min_tags=2, first=20)
- Chubi suurus ja siltide reegel: https://datingfile.com/reviews/chub-ai/
  (20.11.2026: 38 995 ilma NSFW/NSFL, 100 000 lagi NSFW-ga; alla kolme
  sildi peidetud)
- Chubi ülevaated 60 000–200 000 hinnangutega:
  https://autogpt.net/ai-tool/chub-ai/ ,
  https://flirtally.com/compare/venus-chub-ai-review-2026-pricing-features-the-honest-verdict ,
  https://roleplaya.com/blog/janitor-ai-vs-chub-ai/ (kontrollitud 09.12.2026:
  Chub koguarvu ei avalda, hinnangud 60 000–200 000)
- Kaardi vorm V1/V2/V3 ja lorebook: https://roleplaya.com/blog/character-card-template/ ,
  https://www.nodera.ai/guides/tavern-character-cards ,
  https://yumina.io/blog/how-to-write-a-character-card ,
  https://personachat.app/guides/what-is-a-lorebook/ (Chubi scan depth,
  tokeni eelarve, terve sõna sobitus)
- SillyTaverni import ja kaardi lorebook: https://www.yanmate.com/guides/how-to-add-characters-to-sillytavern
- Janitori suurusjärk: https://aiwiki.ai/wiki/janitor_ai ,
  https://aitoolmapper.com/what-is-janitor-ai-how-to-use/
- NaughtiAI OÜ register: https://firmaotsing.ee/firma/17433306/export.pdf
  (Äriregistri avaandmed); tooteväited konkurentide võrdlussaitidelt:
  https://naughtiaialternative.com/how-naughti-ai-works ,
  https://naughtiaivsjanitorai.com/
