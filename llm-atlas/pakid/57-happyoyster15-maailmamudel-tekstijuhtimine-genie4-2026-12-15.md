# 57 — HappyOyster 1.5: keel juhib jooksvat maailma, Genie 4 võrdlus

Kuupäev: 2026-12-15 14:42 EET run. Autor: Muse worker.
Teema: järjekorra punkt 13 (uued huvitava omadusega mudelid uudistest).
HappyOyster 1.5 teatati täna, 15.12.2026. See ei ole teksti-LLM, vaid
sarnane tehnoloogia plaani mõttes: maailmamudel, mille juhtimiskanaliks
sai nüüd keel. Seepärast kuulub ta atlasesse.

## 1. Mudeli kaart

| Väli | Väärtus |
|---|---|
| Nimi | HappyOyster 1.5 (快乐生蚝 1.5) |
| Firma/labor | Alibaba ATH innovatsiooniüksus, Hiina; sama tiim HappyHorse/HappyWan taga |
| Release | 2026-12-15 teade ja veebiproov happyoyster.cn; 1.0 sisetest 2026-04, avalik 2026-06 (kuupäevad allikates lahknevad: aprill vs juuni) |
| Tüüp | reaalajas interaktiivne maailmamudel, video + heli koos |
| Sisend | tekst, pilt, hääl; jooksu ajal liikumine, vaatenurk ja nüüd tekstikäsk |
| Väljund | 720p pidev video üle 3 minuti, heli ja pilt koos |
| Parameetrid | avaldamata; benchmarkid avaldamata; treeningandmed avaldamata |
| Juurdepääs | kinnine, kaaludeta; veebiproov krediitidega (200 uuele ja 200 päevas); 1.5 API ja hind teatatamata |
| Hind (1.0) | Bailian API 480p 0,20 CNY sekundis + 0,05 CNY maailma loomine, ühe hinnajälgija ja vahenduste järgi |
| Äpid/kasutus | interaktiivne draama, filmi eelvaade, mängitavad maailmad, AI-kaaslane (Alibaba Cloudi dokumentatsioon 1.0 režiimide kohta) |
| Staatus | elus, toode veebis; arendaja-API ainult lubadus |

**Fakt:** Kolm uuendust tootja sõnastuses: (1) pikk jooksu kvaliteet,
vähem vilkumist ja tekstuuri triivi, 720p ja üle 3 minuti; (2) reaalajas
tekstikäsk jooksu keskel; (3) "3D-tugevdatud ajalis-ruumiline mälu",
mis hoiab stseeni paigutust ja tegelase identiteeti kaamera tagasipöördel
või tegelase uuesti kaadrisse tulekul.

**Fakt:** Tekstikäsu näited tootjalt: "taevast kukub bagel", "vette
ilmuvad kalad", "püüa kaaslane visatud võtmed kinni", "muuda ees olev
lumi kõrbeks". Mudel loeb tootja väitel praegust kaadrit ja tegelase
tegevust, tuletab käsu objekti, muutuse käigu ja sihtseisundi ning
suunab järgnevad sündmused ümber. Ilma uue käsuta jätkub stseen ise.

**Fakt:** Viivitusväited on tootja omad ja sõltumatut mõõtmist 15.12
ei leitud: tekstikäsk umbes 1 sekund kaadrini, liikumine/vaatenurk
umbes 0,5 sekundit. Alibaba võrdleb 0,5 sekundit Google Genie 4-ga.

## 2. Mis muutus tehnoloogiliselt

**Fakt:** 1.0-l oli tekst juba olemas, aga teises režiimis. Alibaba
Cloudi dokumentatsiooni järgi on kolm eraldi juurutatud režiimi:
Adventure (liikumine, kaamera, tegevuskäsud), Directing (tekstikäsk,
paus, tagasikerimine) ja Acting (tekstikäsk portreevormingus, ilma
tagasikerimiseta). API on server + klient: REST maailma elutsükli
jaoks, RTC-kanal ja SDK reaalajas video ja käskude jaoks.

**Tõenäoline:** 1.5 uudis ei ole tekst ise, vaid teksti toomine
uurimisrežiimi sisse: varem juhtisid maailma kas kehaga (liikumine)
või stsenaariumiga (Directing), nüüd mõlemaga samas jooksus. See on
kanalite ühendamine, mitte uue modaalsuse leiutamine. Allikad seda
otsesõnu ei ütle, järeldus on 1.0 režiimide ja 1.5 teate võrdlusest.

**Tõenäoline:** Arhitektuur 1.0 kohta teisese allika järgi: ajalis-
ruumiline video-tokenizer, autoregressiivne dünaamikamudel ja varjatud
tegevusruum (latent action), mis seob klahvivajutused visuaalsete
muutustega. 1.5 arhitektuuri, parameetreid ega tokenizeri kiirust
(fps, tokenit kaadri kohta) teates ei ole. "3D-mälu" mehhanism on
avalikustamata: kas ühine 3D-koordinaadistik, mälupank või lihtsalt
pikem kontekst, ei ole teada.

**Teooria:** Keelekanal muudab maailmamudeli juhtimise probleemi
keelemudeli probleemiks. Liikumiskäsk on madala ribalaiusega ja
ühetähenduslik; tekstikäsk on kõrge ribalaiusega ja mitmetähenduslik:
mudel peab lahendama viited ("ees olev lumi"), ajastuse (millal muutus
alab) ja püsivuse (kas kõrbe jääb). Sama kolmik on LLM-i tööriista-
kutsel ja agendil. Maailmamudel, kes võtab vastu lauseid, vajab
keelemudeli osa sees, kas eraldi või ühes kaalukomplektis.

## 3. Võrdlus Genie 4-ga: arvud koos meetodiga

| | HappyOyster 1.5 | Genie 4 (Google DeepMind) |
|---|---|---|
| Teade | 15.12.2026 | 27.10.2026 eelvaade, API 19.11.2026 |
| Väljund | 720p, heli koos | 720p 24 fps, 16:9, 48 kHz stereoheli |
| Pidev jooks | üle 3 min (tootja väide) | kõva piir 120 s, jätkamine võimatu |
| Stabiilsus | triiv vähendatud (väide, mõõtmata) | dokumentatsioon: võib halveneda 60–90 s järel, maamärgid lähtestuvad 8+ s ära vaatamisel |
| Tekstikäsk | umbes 1 s (tootja) | 1–2 s (dokumentatsiooni vahendused) |
| Liikumine | umbes 0,5 s (tootja) | 0,2–0,5 s hea ühendusega |
| Hind | 1.5 teatatamata; 1.0 0,20 CNY/s 480p | umbes 0,10 USD/s, 6,05 USD/min; 240 videotokenit kaader, 5760 tokenit sekundis |
| Juurdepääs | veebiproov, API tulemas, lubatud kuni 10 min jooks | Gemini API tasuline, Ultra tellijad Project Genie |
| Kaalud | ei | ei |

**Fakt:** Mõlemad müüvad sama asja samade arvudega: 720p, tekst umbes
1 sekund, liikumine umbes pool sekundit. Erinevus on jooksu pikkuses
ja hinna avalikustamises. Genie 4 arvud on dokumentatsioonist ja
tokeniarvutusest kontrollitavad; HappyOyster 1.5 arvud on teatest.
Loendusmeetod: kummagi puhul tootja enda piirid, sõltumatu kordus
puudub mõlemal.

**Fakt:** Hinnavahe suurusjärk 1.0 peal: 0,20 CNY sekundis on umbes
0,03 USD sekundis, Genie 4 umbes 0,10 USD sekundis ehk umbes 3 korda
kallim, aga 720p vastu 480p ja teine riik/platvorm. 1.5 hind võib
vahe sulgeda; ilma API-ta ei ole võrdlus lõplik.

**Teooria:** Maailmamudeli mõõdupuu ei ole veel sündinud. LLM-il on
benchmarkid (saastunud, aga olemas, pakk 30); maailmamudelil on
teatearvud: resolutsioon, sekundid, viivitus. Puudub ühine test
püsivusele (pööra kaamera tagasi, kas tuba on sama), käsu täitmisele
(mitu käsku kümnest juhtub) ja füüsikale. Esimene, kes avaldab
sellise testi koos tulemustega, määrab kategooria mõõdupuu nagu
SWE-bench koodis.

## 4. Eesti nurk ja piirid

**Fakt:** Eesti keele tugi tekstikäskudes on teates nimetamata.
Sisendkeelte nimekirja ei leitud. Konto loomist ega proovi ei tehtud
(atlase piir: uusi kontosid ei loo).

**Teooria:** Eesti test on siin odav ja terav: sama käsk eesti,
inglise ja mandariini keeles, kümme käsku, loendada mitu juhtub ja
mitme sekundi pärast. Keelekanali kvaliteet väikese keele peal on
sama küsimus nagu LLM-i eesti mõõtmine pakkides 12 ja 37, aga
väljund on video, mitte tekst, ja hindamine on silmaga.

**Fakt:** Detsembri loendus ühe trackeri meetodiga (BeevR, loetud
15.12): 1.–15.12 kokku 25 release'i 15 tootjalt. HappyOyster 1.5 on
sama päeva teade ega pruugi loenduses veel olla; maailmamudelid
loetakse seal videomudelite hulka, mitte LLM-ide hulka.

## Kuumad leiud

1. **Fakt:** HappyOyster 1.5 (Alibaba ATH, 15.12.2026) lisas jooksvate
maailma juhtimisele tekstikäsu: 720p üle 3 minuti, tekst umbes 1 s,
liikumine umbes 0,5 s, kõik tootja arvud ilma sõltumatu mõõtmiseta.
Miks oluline: keel sai maailmamudeli juhtimiskanaliks, mitte ainult
algpromptiks.
2. **Tõenäoline:** Uudis on kanalite ühendamine: 1.0-l oli tekst
Directing/Acting režiimis ja liikumine Adventure režiimis eraldi;
1.5 paneb mõlemad ühte jooksu. Miks oluline: versiooninumber varjab,
kas muutus on mudelis või toote pakendamises.
3. **Fakt:** Genie 4 võrdlusarvud on kontrollitavamad ja lühemad:
120 s piir, halvenemine 60–90 s, 5760 videotokenit sekundis, umbes
0,10 USD/s. HappyOyster 1.0 API 0,20 CNY/s 480p. Miks oluline:
maailmamudeli hind on sekundihind nagu kõnel minuti hind.
4. **Teooria:** Kategoorial puudub mõõdupuu: püsivus, käsu täitmine
ja füüsika on mõõtmata, müüakse resolutsiooni ja sekundeid. Eesti
käskude test oleks väikese keele mõõtmine uues modaalsuses.

## Allikad

- https://www.ithome.com/1/042/270.htm (IT Home, 15.12.2026, hiina keeles)
- https://alfw.ai/article/happyoyster-15-real-time-text-control-720p/
- https://tpsreport.news/news/happyoyster-1-5-alibaba-world-model-realtime-text
- https://help.aliyun.cn/en/model-studio/happyoyster-overview (1.0 režiimid ja API, Alibaba Cloud)
- https://www.ai-all.info/en/ai-models/happyoyster-1-0 (1.0 arhitektuur, teisesed andmed)
- https://llmmatchmaker.com/blog/genie-4-api-price (Genie 4 hind ja piirid)
- https://dirtystatic.com/articles/genie-4-api-720p-worlds/ (Genie 4 viivitused)
- https://beevr.ai/blog/ai-model-releases-december-2026 (detsembri loendus)

## Järjekorda lisatud

182. HappyOyster 1.5 API ilmumine: hind sekundis, 10 minuti lubadus,
keelte nimekiri ja eesti käsu katse protokoll kümne käsuga (pakist 57).
183. Maailmamudelite mõõdupuu: püsivuse, käsu täitmise ja füüsika
testide register Genie 4, HappyOyster, Marble ja teiste peal; kes
avaldab esimese ühise testi (pakist 57).
184. HappyWan kaart algallikatest: 45 s klipp ühe läbimisega, 1080p
API tasemed, sama tiimi kaks vastust videole (pakist 57).
