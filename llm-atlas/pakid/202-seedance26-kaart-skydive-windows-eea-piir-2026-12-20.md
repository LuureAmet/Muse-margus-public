# Pakk 202 — Seedance 2.6 kaart ja Skydive Windows/EEA piir

Valmis 2026-12-20 02:42 EET. Järjekorra teema 13 (värsked mudelid uudistest),
koos teemadega 280 (Seedance 2.6 kaart) ja 145 osaliselt (Skydive).
Sildid: Fakt / Tõenäoline / Teooria. Arvutused on märgitud arvutusena.

## 1. Seedance 2.6 ja 2.6 Flash (ByteDance)

| Väli | Seedance 2.6 | Seedance 2.6 Flash |
|---|---|---|
| Firma / riik | ByteDance (Volcano Engine / BytePlus), Hiina | sama |
| Release | teade 16.12.2026 Shanghai FORCE konverentsil; API avatud 18.12 (BytePlus, Dreamina, Runway, fal) | teade 16.12; Dreamina/CapCut sees, BytePlus API "coming soon", lubatud umbes nädala jooksul |
| Tüüp | videomudel heliga, tekst/pilt/video/heli sisend | sama, odavam aste |
| Pikkus | 4–30 s ühe genereerimisega, 24 fps; pikendus 4–30 s mõlemasse otsa | 4–30 s, 24 fps |
| Resolutsioon | 720p / 1080p / 4K, 480p draft puudub | 720p / 1080p |
| Viited | kuni 50 faili: 30 pilti + 10 videot + 10 heli | kuni 20: 10 + 5 + 5 |
| Parameetrid | avaldamata | avaldamata |
| Juurdepääs | kinnine API, kaale ei ole; mudeli ID `dreamina-seedance-2-6-261215` | kinnine, ID `dreamina-seedance-2-6-flash-261215` |
| Hind (ametlik BytePlus, ilma video sisendita) | 0,253 / 0,622 / 1,011 USD sekund 720p/1080p/4K | 0,102 / 0,204 USD sekund 720p/1080p |
| Keeled | nimekiri avaldamata; eesti keel kinnitamata | sama |
| Staatus | elus, API lahti | elus äppides, API ootel |

**Fakt:** enne launchi liikunud väited 45-sekundilistest klippidest ja 70
viitest ei jõudnud API-sse; API võtab vastu 30 s ja 50 viidet. See on
launch-eelse spetsifikatsiooni ja saadetud toote vahe, sama muster nagu
paki 136 vale spetsifikatsiooni näide.

**Fakt:** üks 30-sekundiline võte maksab ametliku hinnaga arvutusena
7,58 USD (720p), 18,66 USD (1080p) ja 30,33 USD (4K). Runway API kaudu
9,60 / 21,60 / 35,10 USD ehk arvutusena 26,6 protsenti juurdehindlust
720p juures ja 15,7 protsenti 1080p/4K juures. Video sisend arveldatakse
eraldi 0,16–0,61 USD sekund; pildi- ja heliviited on Runwayl tasuta,
minimaalne genereerimine 128 krediiti (1,28 USD).

**Fakt:** 480p draft-aste kadus võrreldes versiooniga 2.5 (Runwayl
0,20 USD/s, 30 s draft 6,00 USD). Odavaim 30 s läbimine on nüüd
9,60 USD 720p juures. Hind tõusis 2.5 vastu arvutusena umbes 9–11
protsenti igal resolutsioonil, aga drafti kadumine tõstab katsetamise
põranda 60 protsenti (6,00 pealt 9,60 peale, arvutusena).

**Fakt:** Flash on ametliku hinnaga arvutusena 40,3 protsenti lipulaeva
720p hinnast ja 32,8 protsenti 1080p hinnast. Flash ei ole veel ühelgi
API hinnakirjal, seega tootmise eelarvet selle peale ehitada ei saa.

**Fakt:** edasimüüjate hinnad lahknevad ametlikust tugevalt. Revana
0,20/0,56/0,85 USD/s (10–21 protsenti alla ametliku), TikiAPI
0,15/0,20/0,30 USD/s koos 720p klipi ülempiiriga 2,50 USD kuni
31.12.2026, Luma krediiditabel arvutusena umbes 0,98 USD/s 4K juures.
TikiAPI 4K hind on arvutusena 70,3 protsenti alla ametliku hinna.

**Teooria:** ametlikust hinnast 70 protsenti odavam edasimüük ei saa olla
sama toode sama kuluga; tõenäolised seletused on subsideeritud
sissejuhatushind, jagatud konto/kvoodi vahendamine või erinev
serveerimisroute. Registrisse kuulub videomudeli kaardile müüja väli:
sama mudeli sekundihind erineb müüja kaupa arvutusena kuni 3,9x
(0,30 vs 1,17 USD/s 4K juures). Hind ilma müüjata ei ole hind.

**Fakt:** Artificial Analysis ei loetle Seedance 2.6 19.12 seisuga;
sõltumatut kvaliteedimõõtmist ei ole. Võrdlus HappyWani ja Kling 4.5-ga
(45 s klipp ühe läbimisega, järjekorra teemad 184/185) jääb
spetsifikatsiooni tasemele: Seedance 30 s ja 4K on madalam lagi kui
HappyWani 45 s, aga API on tegelikult lahti ja hind avalik.

**Eesti nurk:** keelte nimekiri puudub; kas mudel räägib eesti keelt
helis või võtab eesti käsu vastu, on mõõtmata. Katse protokoll
järjekorda.

## 2. OpenAI Skydive: Windows ja EEA piir

**Fakt:** Skydive (hääle/tekstiga arvuti juhtimine, GPT-6.1 Terra peal)
tuli macOS-ile 14.12.2026 Pro ja Business Premium plaanidele ning
Windowsi ChatGPT äppi 18.12.2026. Plus (20 USD/kuu) ja Business
Standard saavad pühade proovi: 60 minutit nädalas Default kiirusel
kuni 02.01.2027 kell 10:00 PT. Plus proov ei kehti EEA-s, Ühendkuningriigis
ega Šveitsis; Pro ligipääs välistab samuti EEA/UK/Šveitsi. Eesti kasutaja
ei saa Skydive'i kummagi tee kaudu.

**Fakt:** mehhanism ei ole enam ekraanipildi silmus. Skydive voogedastab
elavat töölaua videot ja heli tokeneid, kasutaja saab sekkuda töö keskel.
OpenAI mõõtmisel vastuseaeg 17x kiirem Default ja 26x Fastest astmel
võrreldes sama GPT-6.1 Terra vana computer-use'iga Fast astmel;
OSWorld 2.1 täpsus sarnane, aeg ülesande kohta umbes 2 minutit 11 minuti
vastu ehk arvutusena 5,5x, inimese mediaan väidetavalt 1,6 tundi.
Sõltumatut kordust ei ole; võrdlus on ainult oma eelkäija vastu.

**Fakt:** nädalane ajapiir plaaniti: Pro 100 viis tundi, Pro 200 kümme
tundi, Pro 500 kakskümmend viis tundi Default või 2,7 tundi Fastest
režiimis, Business Premium viis tundi. Arvutusena maksab Fastest tund
umbes 9,3x Default tunni kvooti (25/2,7). Kiirus on omaette valuuta
kvoodi sees, mitte ainult hinna sees.

**Fakt:** salvestisi OpenAI enda sõnul ei säilitata, aga ohutuslipu
korral võib säilitada sessiooni transkripti, ekraanisisu kokkuvõtte ja
tegevuste kirje. Piir on tingimuslik, mitte absoluutne.

**Teooria:** 17x vastuseaeg ja 5,5x ülesandeaeg erinevad, sest pudelikael
liikus mudelilt juhitavale tarkvarale: äpid ja veebilehed vastavad oma
kiirusega. Sama muster nagu paki 192 hajusserveerimisel, kus latentsus
võttis arvutuse koha. Registri väli arvutiagendi kaardile: vastuseaeg ja
ülesandeaeg eraldi, koos juhitava tarkvara oote osakaaluga.

**Teooria:** EEA välistus kõigil astmetel (ka tasulisel Prol) on
region-locki tugev vorm: mitte ainult tasuta proov, vaid toode ise on
Eestis kättesaamatu. Põhjus avaldamata; kasutusjuhtumite register
(pakk 21) vajab välja, kas piir on plaani, riigi või mõlema tasemel.
Skydive on mõlema tasemel korraga: riik välistab, plaan piirab aega.

## 3. Register ja järjekord

Uued väljad: videomudeli müüja ja sekundihind müüja kaupa; draft-astme
olemasolu; launch-eelse spetsifikatsiooni ja saadetud API vahe;
arvutiagendi vastuseaeg versus ülesandeaeg; kiiruse kvoodihind
tundides; region-locki tase (plaan/riik/mõlemad).

Järjekorda 686–688. Teema 280 tehtud, teema 145 Skydive osa tehtud
(Gemini agent ja Gemini 4 Live keeleloend jäävad).

## Allikad

- https://modelbrief.app/seedance-2-6/
- https://framesfield.com/wire/2026-12-19-bytedance-seedance-2-6-native-4k-api
- https://dev.to/paullovelace/seedance-26-api-is-live-30-second-4k-takes-runway-vs-byteplus-pricing-and-the-real-cost-per-clip-iam
- https://tikiapi.com/blog/seedance-2-6-api
- https://revana.si/blog/seedance-2-6-api
- https://www.ultragamerz.com/seedance-2-6-api-live-runway-byteplus-pricing-compared/
- https://superpowerdaily.com/posts/openai-brings-skydive-computer-control-to-windows-with-a-limited-plus-trial
- https://www.online-tech-tips.com/chatgpt-skydive-windows-plus-holiday-trial/
- https://ailookout.news/blog/chatgpt-skydive-windows-dec-2026
- https://news.nakoda.ai/article/openai-skydive-voice-computer-control-windows-plus-trial
