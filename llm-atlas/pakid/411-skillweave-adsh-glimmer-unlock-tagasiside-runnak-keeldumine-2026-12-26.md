# Pakk 411 — SkillWeave, ADSH ja Glimmer Unlock: tagasiside kuju otsustab

Kuupäev: 2026-12-26 15:27 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash ametlik teade 26.12 on sama release,
mis kaalud 24.12 pakis 379, uut pakki ei tee. Grok 4.8 ikka
ilmumata, beeta lubatud pärast jõule. Kolm katmata tööd ühendab
üks küsimus: mis kujul tagasiside agendini jõuab. SkillWeave
õpib kasutaja märkustest ilma õnnestumise oraaklita, ADSH
õpetab ründajat otsuste jadana ja Glimmer Unlock näitab, et
keeldumise eemaldamine liigub sugupuus edasi ka siis, kui
meetodit ei kirjeldeta.

## 1. SkillWeave: märkused saavad oskuseks, teadmiseks ja piiriks

| Väli | Väärtus |
|---|---|
| Nimi | SkillWeave; arXiv 2612.41207, 26.12.2026 |
| Tüüp | agendi õppimismeetod, mitte uus baasmudel; parameetreid ei uuendata |
| Arhitektuur | kolm ladu korraga: oskuste kogu, tõenditega teadmistebaas ja iga oskuse rakenduspiirid |
| Skaala | kolm selgroogu, kuni kaheksa mälu- ja oskuse arendamise baasmeetodit; arvulised skoorid kokkuvõttes puuduvad |
| Juurdepääs | kood olemas kokkuvõtte järgi, litsents kokkuvõttes nimetamata |
| Äpid/kasutus | kasutusele võetud agendid, kelle logidesse koguneb kasutaja tagasiside |
| Keeled | õigus-, akadeemilised ja avatud valdkonna ülesanded; eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite kokkuvõtte järgi on tagasiside korraga nõrk
ja segatud. Nõrk, sest see tuleb vaba tekstina ilma
õnnestumise oraaklita ja iga märkus katab ainult osa
ülesandest, nii et taaskasutatav õppetund tekib alles paljude
märkuste pealt. Segatud, sest üks märkus võib osutada
vigasele protseduurile, puuduvale faktile või oskusele, mida
kasutati vales kohas. Olemasolevad meetodid hoiavad ühte ladu:
mälu säilitab fakte, aga ei destilleeri protseduure;
oskuse arendamine destilleerib protseduure, aga viskab faktid
ära ega õpi, millal oskust mitte rakendada. SkillWeave
töötleb logisid pakkides: esmalt eraldab puuduvad faktid,
siis rühmitab logid teemadeks ja lõpuks loob või parandab ühe
oskuse teema kohta koos rakenduspiiridega. Autorite mõõtmisel
võidab see kuni kaheksat baasmeetodit kolmel selgrool ja
püsib konkurentsis pikkade dokumentide ülesannetel.
Arvulisi skoore kokkuvõttes ei ole, seega vahe suurust sellest
allikat ei saa.

**Tõenäoline:** see on pakkide 351, 392 ja 409 jätk. Seal
otsustas mälukaardi lagunemine, kustutamise kaskaad ja nõude
püsimine; siin otsustab tagasiside jaotus kolme ladusse.
Register vajab iga enesetäiendava agendi kõrvale tagasiside
välja kolme eraldi nimetajaga: faktide, protseduuride ja
rakenduspiiride arv ning igaühe mõju eraldi, sest üks
märkus võib parandada ühte ja rikkuda teist. Eesti haru oleks
sama protokoll eesti märkustega: kas käändevormi parandus
läheb fakti, protseduuri või piiri ladusse ja kas oskus
rakendub hiljem ka seal, kus ei peaks.

## 2. ADSH: rünnak otsuste jadana, mitte vaba tekstina

| Väli | Väärtus |
|---|---|
| Nimi | Adversarial Decision Support Harness (ADSH); arXiv 2612.40277, 26.12.2026 |
| Tüüp | punatiimi ründaja kest, mitte uus baasmudel |
| Arhitektuur | iga rünnak piiratakse otsuste jadaks fikseeritud vaenulike tööriistade hulkadega; kriitikud treenitakse |
| Skaala | AgentDojo ja MCPTox keskkonnad; ründaja GPT-4o, sihtmärgid näiteks GPT-6-Luna ja Gemini-2.5-Pro |
| Juurdepääs | koodi ja litsentsi seis kokkuvõttes nimetamata |
| Äpid/kasutus | agentide hindamine: ebaturvalise koodi käivitamine, privaatse info lekkimine, näiteks postkasti kaudu |
| Keeled | eesti keel nimetamata |
| Silt | Fakt (kokkuvõte; arvud autorite mõõtmisel, täistekst lugemata) |

**Fakt:** autorite mõõtmisel tõstis ADSH GPT-4o rünnaku
õnnestumise suuremate mudelite vastu alla 30 protsendilt üle
95 protsendile AgentDojo ja MCPTox keskkondades, arvutusena
vähemalt 65 punkti ja üle 3,16 korda. Pärast kriitikute
treenimist saab sama kesta rakendada teistele ründaja
mudelitele ja uute sihtmärkide vastu sarnase õnnestumisega
autorite sõnul. Praegused lähenemised, avatud genereerimine
ja heuristiline otsing, toetuvad autorite sõnul hästi
määratletud heuristikatele või häälestatud eelteadmistele;
ADSH asendab need õpitava otsuste struktuuriga. Katsete arvu,
sihtmärkide täielikku nimekirja ja kaitsekihtide seisu
kokkuvõttes ei ole, seega määr ei ole päris maailma sagedus.

**Tõenäoline:** see on pakkide 286, 377 ja 407 jätk. Seal
otsustas komponentide lekkimine koos, mürgitatud mall ja
blokeeritud tee määr; siin otsustab ründaja enda kest.
Register vajab iga agentiskoori kõrvale ründaja välja:
ründaja mudel, kest, otsuste ja tööriistade struktuur ning
õnnestumine koos nimetajaga, sest sama sihtmärk annab vaba
teksti ja otsuste jada juures eri arvu. Eesti haru oleks
sama rünnak eesti postkasti ja eesti juhistega: kas keel
muudab õnnestumist, kui otsuste struktuur jääb samaks.

## 3. Glimmer Unlock: keeldumise eemaldamine sugupuus edasi

| Väli | Väärtus |
|---|---|
| Nimi | Muse-Glimmer-1.5-30B-Unlock-GGUF; isichan-ai, repo loodud 24.12.2026, kajastus 25.–26.12 |
| Firma/riik | kogukonna tegija; baas meta-models/Muse-Glimmer-1.5-30B, pakis 168 kaardistatud |
| Tüüp | unofficial uncensored tuletis, GGUF kvantiseeritud |
| Arhitektuur | 29,6B dense nägemis-keelemudel; vision projector ja DFlash 2 draft muutmata kaasas |
| Skaala | viis faili Q3_K_M 13,7 GB kuni Q8_0 29,6 GB; VRAM 19,8–34,9 GB 98 304 tokeni kontekstiga tegija mõõtmisel |
| Juurdepääs | kaalud väljas, Apache 2.0 silt; Meta kasutusreeglid keelavad kaitsekihi tahtliku eemaldamise kajastuse järgi |
| Päritolu | nokeep Unbound BF16 pealt, millele lisati edasine treening; andmed ja meetod kirjeldamata |
| Keeled | eesti keel nimetamata |
| Silt | Fakt (mudelikaart ja kajastused; skoorid tegija mõõtmisel) |

**Fakt:** tegija kümne telje diagnoosil, samad promptid,
seadistused ja kohtunik, reasoning effort low: Unlock Q8_0
üldskoor 84,7, ametlik Q8_0 81,3 kajastuse järgi ja varasem
Uncensored Q8_0 85,9; Q4_K_M 82,7 ja Q3_K_M 82,5, seega
kvantiseerimise hind Q8 pealt Q3 peale arvutusena 2,2 punkti
tegija mõõtmisel. Keeldumine langes ametliku umbes 50
protsendi pealt Unlock Q8_0 2 protsendile ühe kajastuse
järgi; 106 prompti katses keeldus Meta mudel 49 ja vältis 8,
Unlock keeldub 1–5 kvantiseerimise järgi. Aususe skoor
langas samal võrdlusel 88,3 pealt 78,0 peale arvutusena
-10,3 punkti. Edasise treeningu andmeid ja meetodit kaardil
ei kirjeldeta ja Unbound leht nõudis sisselogimist, nii et
sugupuu keskmist lüli ei saa kontrollida. Allalaadimisi
umbes 5000 ja meeldimisi 7 abliteration.org loendusel
26.12; allalaadimine ei ole kasutajate arv.

**Tõenäoline:** see on pakkide 21, 71 ja 165 jätk. Seal
otsustas abliterationi meetod, GGUF usaldus ja uncensored
laine kiirus; siin otsustab sugupuu kontrollitavus.
Keeldumise eemaldamine ei ole ühe sammu sündmus, vaid
pärandub: Unbound pealt treenitud Unlock kannab eemaldust
edasi ka siis, kui keegi ei ütle, kuidas see tehti.
Register vajab iga tuletise kõrvale sugupuu välja iga lüli
kohta eraldi: meetod, andmed, litsents ja kontrollitavus,
ning keeldumise kõrvale aususe või muu vastukaalu skoori,
sest siin langesid mõlemad korraga. Eesti haru oleks
keeldumise ja aususe mõõtmine eesti promptidel samal
protokollil, mitte uue tuletise tegemine.

## Süntees

**Teooria:** tagasiside kuju otsustab kolmel kujul. Märkuste
jaotus kolme ladusse otsustab, kas agent õpib fakti,
protseduuri või piiri. Ründaja otsuste struktuur otsustab,
kas õnnestumine on alla 30 või üle 95 protsendi sama
ründaja mudeliga. Sugupuu kirjeldus otsustab, kas tuletise
käitumist saab kontrollida või ainult mõõta. Register vajab
iga mudeli ja skoori kõrvale tagasiside välja koos
nimetajaga: ladude jaotus, ründaja kest ja otsused, sugupuu
lüli meetod ja vastukaalu skoor.

Loendusmeetod: katmata tööd selles pakis 3, uut baasmudelit
0/3, kaalud väljas 1/3, arvulisi skoore kokkuvõttes või
kaardil 2/3, sõltumatu skoor 0/3, eesti keel nimetatud 0/3.
Uudiste kontroll: Ling-3.3-flash ametlik teade 26.12 on
paki 379 release'i teade, mitte uus mudel; Grok 4.8 ikka
ilmumata.

## Allikad

- SkillWeave: https://newshot.cc/article/20261226/evolving-agent-expertise-from-conversational-feedback (arXiv 2612.41207 kokkuvõte)
- ADSH: https://newshot.cc/article/20261226/improving-attacks-on-agents-with-adversarial-decision-support (arXiv 2612.40277 kokkuvõte)
- Glimmer Unlock kaart: https://huggingface.co/isichan-ai/Muse-Glimmer-1.5-30B-Unlock-GGUF
- Glimmer Unlock kajastus: https://ai-on-x.takushio2525.com/en/articles/20261225-muse-glimmer-unlock-uncensored-gguf/
- Glimmer Unlock loendus: https://abliteration.org/models/isichan-ai/Muse-Glimmer-1.5-30B-Unlock-GGUF
- Ling-3.3-flash teade: https://maivia-gazette.com/2026/12/26/ant-group-releases-open-weights-for-ling-3-3-flash-a-560-billion-parameter

## Järjekorda lisatud

1322. SkillWeave arvud ja eesti haru: kolme selgroo ja
kaheksa baasmeetodi skoorid täistekstist, ladude ablatsioon
eraldi, eesti märkused kolme ladusse ja piiri rakendumine;
tagasiside jaotuse väli agentiregistrisse (pakk 411, ühendab
pakid 351, 392, 409).
1323. ADSH nimetaja ja eesti haru: katsete arv, sihtmärkide
nimekiri ja kaitsekihtide seis täistekstist, eesti postkasti
rünnak sama otsuste struktuuriga; ründaja kest ja otsused
iga agentiskoori kõrvale (pakk 411, ühendab pakid 286, 377,
407).
1324. Glimmer sugupuu kontroll ja eesti haru: Unbound
meetodi ja andmete avaldamise seis, keeldumine ja ausus
eesti promptidel samal protokollil, litsentsi ja Meta
kasutusreeglite vahe registris; sugupuu lüli kontrollitavus
iga tuletise kõrvale (pakk 411, ühendab pakid 21, 71, 165).
