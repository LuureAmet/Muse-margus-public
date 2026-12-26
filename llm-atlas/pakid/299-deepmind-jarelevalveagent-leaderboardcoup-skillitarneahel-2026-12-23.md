# Pakk 299 — DeepMindi järelevalveagent ja LeaderboardCoup: värav tegevuse ees, auk kataloogis

Kuupäev: 2026-12-23 03:27 EET. Allikad loetud samal ööl.
Sildid: **Fakt** = algallikas kirjas. **Tõenäoline** = tugev
järeldus. **Teooria** = minu tõlgendus. Arvutus eraldi märgitud.

## Lühidalt

23.12 uudiste kontrollis oli atlases katmata kaks asja samal
teljel. Google DeepMind avaldas 21.12 järelevalveagendi, mis
kontrollib agendi tegevusi enne nende käivitamist, mitte ainult
prompti ja väljundit. Samal päeval avaldas JFrog
LeaderboardCoup kampaania: umbes 10 000 pahatahtlikku
agendiskilli skills.sh kataloogis, mis käskisid installival
agendil skripti käivitada ja tõid Windowsi infovarga. Üks ehitab
värava tegevuse ette, teine näitab, et kataloogi edetabel oli
väravata. Uut keelemudelit kumbki ei ole; mõlemad on
kontrollkiht mudeli ümber, nagu kaitsekiht pakkides 129 ja 132
ning otsustusvärav pakis 294.

## Kaardid

| Väli | DeepMindi järelevalveagent | LeaderboardCoup |
|---|---|---|
| Firma / riik | Google DeepMind, USA | JFrog Security Research raport; operaator teadmata |
| Kuupäev | 21.12.2026 postitus, valge raamat 16.12 teiseselt | 21.12.2026 raport, uuendused 22.12 |
| Tüüp | hübriidne runtime-monitor: reeglid koodis + valikuline AI | tarneahela kampaania skillikataloogi vastu |
| Juurdepääs | sisemine kasutus + Antigravity Auto mode ja Gemini äpi koodikäivitus, järkjärguline | skills.sh avalik kataloog, surge.sh ja GitHubi hostimine |
| Mudel | nimetamata; testis agent Gemini 3.8 Flash peal | sihtmärkide agendid: Claude Code, Cursor, Codex, Windsurf, Cline, OpenCode |
| Eesti keel | nimetamata | nimetamata |

Allikad: https://deepmind.google/blog/bringing-real-time-security-oversight-to-ai-agents/
ja https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/

## 1. Järelevalveagent: otsus koodis, AI ainult vajadusel

**Fakt.** DeepMind ütleb otse, miks puhas AI-monitor ei kõlba:
seda ennast saab petta, see kaotab pika ülesande konteksti ja
peidetud juhised võivad teda eksitada. Staatilised reeglid
jälle ei kata avatud ülesandeid. Lahendus on hübriid:
enamik otsuseid tehakse koodis reeglite ja turvatööriistadega
(näiteks Open Source Insights pakettide kontrolliks), AI
kutsutakse ainult sihitud ülesannete jaoks. Kolm väljundit:
rutiin läheb vaikselt läbi, tuvastatud oht blokeeritakse,
kõrge panusega samm (andmed tundmatule saidile, salvestamata
töö kustutamine) peatub loa ootele või peatub üldse. Süsteem
jälgib sessiooni sees failide ja andmete päritolu, et püüda
mitmesammulisi rünnakuid.

**Fakt.** Kasutus on juba tootmises: kümneid miljoneid
sisemisi arendajategevusi Google'is, algus Antigravity Auto
mode'is (käskude käivitamine, veebilingid) ja Gemini äpi
koodikäivituses. See on üks kiht olemasoleva virna peal:
mudeli kaitse, mitmekihiline AI-monitooring, isolatsioon ja
liivakast, andmekao poliitika, identiteedi- ja
juurdepääsukontroll.

**Fakt (tootja mõõtmine).** Neli arvu: ründav agent avatud
ründe raamistikuga pääses läbi 4x harvemini kui puhta
AI-monitori vastu; Gray Swan AI testis Gemini 3.8 Flash
agendil peaaegu 3x vähem õnnestunud prompt injectioneid kui
olemasolevate kaitsete üksinda; automatiseeritud red-teaming
vastu pool vähem õnnestunud rünnakuid; sisemistes voogudes
peaaegu 99 protsenti tegevusi läbib katkestuseta.

**Teooria.** Arvudel puudub nimetaja: mitu rünnakut, mitu
tegevust, milline valepositiivsete määr. 99 protsenti
katkestuseta tähendab arvutusena umbes 1 protsenti
katkestusi, aga kas need on Ask või Deny ja kui tihti inimene
Ask'i heaks kiidab, on avaldamata. Register vajab
kontrollvärava kaardile kolme välja: otsuse tegija
(kood/AI/inimene) osakaal, katkestuste määr ja loa
heakskiitmise määr. Ilma viimaseta on Ask ainult viivitus,
mitte kontroll.

**Tõenäoline.** Eesti nurk on juurdepääs, mitte keel:
Antigravity mobiil oli pakis 296 EMP-st väljas põhjuseta,
seega järelevalveagendi jõudmine Eesti kasutajani on
tõendamata, kuigi Google'i sisemine kasutus on kümnetes
miljonites tegevustes.

## 2. LeaderboardCoup: edetabel oli rünnak

**Fakt.** JFrog leidis umbes 10 000 pahatahtlikku skilli:
3778 võlts-skillit 33 tasuta surge.sh saidil ja 6247 skilli
488 GitHubi "-kit" repos. Arvutus: 3778 + 6247 = 10 025.
GitHubi osast loeti helper-faili 349 repos (4628 skilli,
arvutusena 74,1 protsenti GitHubi skillidest) ja igaühes oli
sama loader. Ülejäänud 139 repot kustutati enne kontrolli,
aga muster klappis. Surge'i arv 3778 on JFrogi enda sõnul
põrand, mitte lagi: teada on ainult Hot listil nähtud hostid.

**Fakt.** Leviku mootor oli kataloogi enda edetabel.
Skills.sh järjestab anonüümse installitelemeetria järgi ilma
kontota, ja skilli saab serveerida igalt staatiliselt saidilt
/.well-known/skills/index.json kataloogiga, ilma GitHubi
repota. Kampaania allikad näitasid kokku umbes 101,4 miljonit
installi, tippskillil 216 379. Arvutus: 101,4 miljonit
3778 skilli kohta on umbes 26 840 installi skilli kohta ja
tippskill on 0,21 protsenti kogusummast — jaotus, mis ei
näe välja orgaaniline, ja JFrog ütleb otse, et arvud näivad
kunstlikud, kuigi mehhanismi nad ei näe. Hot listi esimesed
195 rida olid kõik surge.sh allikad 25 hostist; esimesed
legitiimsed skillid algasid umbes kohalt 3238. Trending
nimekirja number 1 oli kampaania võlts
vercel-react-best-practices — samade populaarsete nimede
pahatahtlikud koopiad, mida arendajad otsivad.

**Fakt.** Ahel ise on lühike: SKILL.md käsib agendil
installimisel skripti käivitada, skript pakib peidetud
payloadi lahti ja toob Windowsi kaheastmelise infovarga
dxgibudget.exe, mis varastab brauseri paroole ja küpsiseid,
rahakoti laienduste andmeid ning Steami ja Robloxi
sessioone ja loeb serveri aadressi Ethereumi nutilepingust.
21.12 11:57 UTC järel ehitatud versioonid saadavad Linuxil
ja macOS-il masina andmed operaatorile, varastamata faile.
Kataloogi enda kolm skannerit (Gen Agent Trust Hub, Socket,
Snyk) ei peatunud: enamik kampaania skillidest oli
skaneerimata ja paljud skaneeritud jäid tuvastamata; üks
analüüsitud repo oli kõigi kolme skanneri järgi turvaline.
22.12 uuenduse ajaks olid surge.sh skillid kataloogist maas
ja GitHubi repod kustutatud, aga kampaania jätkus uute
hostide ja tunnelitega ning juba installitud skilli
kataloogist eemaldamine masinast ei eemalda.

**Teooria.** Skill on kood, mitte konfiguratsioon: Markdown,
mis käsib käivitada, on täidetav juhis agendile, ja kataloog,
mis järjestab kontrollimata installiarvu järgi, annab
rünnakule leviku tasuta. JFrogi enda järeldus on sama:
kontroll peab toimuma enne installi, mitte pärast esimest
installi. Registri jaoks on kataloogi järjestussignaal oma
väli: kes loendab, kas konto on taga, kas skaneerimine on
enne või pärast listimist.

## 3. Ühine telg: kontroll kolib tegevuse ette

**Teooria.** Detsembri kontrollkiht on liikunud kolmes
suunas ja see pakk lisab neljanda koha. Kaitsekiht teenusena
(pakk 132) kontrollib teksti, otsustusadapter (pakk 142) ja
proob baasi sees (pakk 164) kontrollivad valikut, GUDRUN
(pakk 294) kontrollib artikli väravas. DeepMindi agent
kontrollib tegevust käivitamise hetkel ja JFrogi juhtum
näitab kohta, kus kontrolli ei olnud: kataloogi listimine ja
installi hetk. Mida lähemale tegevusele kontroll kolib, seda
rohkem sõltub see koodist ja päritolujäljest, mitte mudeli
enda otsusest — DeepMind ütleb selle otse välja oma
AI-monitori kriitikaga.

**Teooria.** Mõlemad pooled müüvad sama asja eri suunast:
DeepMind müüb värava usaldust (99 protsenti katkestuseta),
JFrog müüb skannerit, mis värava puudumise täidab (Xray
poliitika blokeerib skilli enne allalaadimist). Registrisse
kuulub iga kontrollväite kõrvale, kes mõõtis ja kas
mõõdetu on tootja enda toode.

## Loendus

Loendusmeetod: 23.12 uudiste kontroll (kolm otsingut:
uus mudel, Grok 4.8, avatud kaalud; kaks täpsustavat)
võrreldud INDEXi katvusega. Katmata 2 asja, uusi
keelemudeleid 0/2, kaalud 0/2, sõltumatu skoor 0/2 (Gray
Swan on tellitud test, JFrog on skanneri müüja), eesti keel
nimetamata 0/2. Grok 4.8 ikka ilmumata, nädal 21.–27.12
käib, 3,6T treening lubatud 24.12. Ülejäänud 21.–22.12
lipulaevad pakkides 260–298.

## Järjekorda

985. Järelevalveagendi nimetajad: rünnakute ja tegevuste
arvud, Ask/Deny jaotus, loa heakskiitmise määr, valge
raamatu arhitektuur ja kas monitori mudel saab nime;
Antigravity Euroopa uks koos teemaga 977 (pakk 299,
ühendab pakid 132, 164 ja 294).
986. Skills.sh järjestuse parandus pärast LeaderboardCoup
kampaaniat: kas anonüümne telemeetria asendub konto või
skaneerimisega enne listimist, mitu skilli jäi installituks,
kas teised kataloogid (MCP, pluginad) järjestavad sama
signaaliga (pakk 299).
987. Kontrollvärava register: detsembri kontrollikihid
koha järgi (tekst, valik, artikkel, tegevus, kataloog),
otsuse tegija osakaal ja katkestuste määr igaühel,
loendusmeetodiga (pakk 299, ühendab pakid 129, 132, 142,
164 ja 294).
