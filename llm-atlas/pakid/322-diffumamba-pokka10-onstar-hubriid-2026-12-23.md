# Pakk 322 — DiffuMamba-H-8B, Pokka 1.0 ja GM OnStar: kolm hübriidi

Kuupäev: 2026-12-23 20:42 EET run. Järjekorra ülemine teema 13 (uued
huvitava omadusega mudelid uudistest). Uudiste kontroll: GLM-5.4
kaalud (pakk 317), Kimi K3.2 Flash, Claude 5.6 (pakk 319), Mistral
Max (pakk 320) ja Laser Blue (pakk 321) on juba sees. Grok 4.8 ei
ole 23.12 seisuga ikka ilmunud; nädal 21.–27.12 käib ja 3,6T
treening on lubatud 24.12. Kolm katmata rida 22.–23.12 uudistest:
diffusion-mudel SSM selgrooga, seadmes jooksev mitmekeelne TTS ja
autoassistent, kus väike mudel autos otsustab, kas pilvemudelit üldse
kutsuda.

## 1. DiffuMamba-H-8B: diffusion, mille vahemälu ei kasva

**Fakt:** DiffuMamba-H-8B (arXiv 2612.36106, esitatud 22.12.2026;
Singh, Noël, Scholak, Belilovsky, Ostapenko) on nullist treenitud
8B plokk-diffusion keelemudel, mille selgroog segab olekuruumi (SSM)
ja tähelepanu kihte. Maskitud diffusion tekitab palju tokeneid
paralleelselt, aga tavaline vorm denoise'ib iga sammuga terve
järjestuse, mistõttu täpne KV-vahemälu ei ole võimalik. Plokk-
diffusion lubab täpset vahemälu, kuid täistählepanuga kasvab mälu
järjestuse pikkusega lineaarselt. DiffuMamba vastus: enamik kihte
hoiab fikseeritud suurusega rekurrentset olekut, treeningu eesmärk
jälgib kõiki plokke ühe läbimisega.

| Väli | Väärtus |
|---|---|
| Nimi | DiffuMamba-H-8B |
| Firma / riik | autorid paperis, firma/riik kokkuvõttes nimetamata |
| Release | paper 22.12.2026, kaalud ja litsents kokkuvõttes nimetamata |
| Tüüp | plokk-diffusion keelemudel, base + SFT instruct |
| Arhitektuur | hübriid: SSM kihid + tähelepanu kihid |
| Parameetrid | 8B klass |
| Juurdepääs | paper avalik; kaalude seis selles jooksus kinnitamata |
| Eesti keel | nimetamata |

**Fakt:** autorite ühise protokolli mõõtmisel võidab base LLaDA-8B-Base'i
enamikul benchmarkidel vähem kui poole treeningtokenitega; pärast
SFT-d võidab instruct LLaDA-8B-Instructi kõigil juhise-, matemaatika-
ja koodibenchmarkidel. Usalduspõhise paralleeldekoodimisega sama läve
juures vastab GSM8K-le 4,8 korda kiiremini kui LLaDA-8B ja 2,5 korda
kiiremini kui LLaDA Fast-dLLM vahemäluga, olles mõlemast täpsem.
Arvutusena on vahemälu enda panus kiiruses 4,8 / 2,5 = 1,92 korda:
peaaegu pool eelisest tuleb sellest, et võrdlusmudelile antakse tema
parim vahemälu, ülejäänu on selgroo oma. Pikema genereerimise juures
hoiab DiffuMamba läbilaset, täistählepanuga diffusion aeglustub
tugevalt või jookseb mälust tühjaks, autorite mõõtmisel.

**Teooria:** diffusioni pudelikael ei olnud paralleelsus, vaid mälu
kuju. Autoregressiivne mudel maksab ühe tokeni kaupa, diffusion
maksab terve järjestuse ümberarvutamisega; plokk + fikseeritud olek
teeb diffusioni kulukuju autoregressiivse sarnaseks, säilitades
paralleelse täitmise ploki sees. Register vajab diffusioni reale
kolme välja: ploki suurus, vahemälu täpsus (täpne/ligikaudne/puudub)
ja dekoodimislävi iga kiiruse kõrvale, sest 4,8x kehtib sama läve
juures. Sõltumatut kordust ja kaalude seisu ei ole. Järjekorda 1054.

## 2. Pokka 1.0: 25 keelt 497 MB sees, eesti keelt ei ole

**Fakt:** Pokka 1.0 (bgub, repo loodud 11.12, 1.0 esitlus 22.12.2026,
sponsor General Translation) on seadmes jooksev mitmekeelne
tekstist-kõneks perekond: 421M parameetrit, 25 keelt, 40 sisseehitatud
stuudiohäält, zero-shot häälekloonimine umbes 5 sekundi helist, Q8
fail 497 MB. Pokka Mini on 91M selgroog (120M koos vokooderiga),
15 keelt, 30 häält, 162 MB Q8 ja 143 MB veebiversioon. Arvutusena on
täisversioon Mini vastu 497 / 162 = 3,07 korda suurem failis ja
421 / 120 = 3,51 korda suurem parameetrites; keeli saab juurde
25 / 15 = 1,67 korda. Üks Rust runtime jookseb Metal, WebGPU, CPU
SIMD ja brauseri WASM peal ilma PyTorch/MLX sõltuvuseta; kood ja
kaalud Apache 2.0, sees Kyutai Mimi komponent CC-BY-4.0 ja
kolmandate häälepresettide oma litsentsid.

| Väli | Pokka | Pokka Mini |
|---|---|---|
| Parameetrid | 421M | 91M selgroog, 120M vokooderiga |
| Keeled | 25 | 15 |
| Hääled | 40 | 30 |
| Fail Q8 | 497 MB | 162 MB, veeb 143 MB |
| Kiirus M4 Pro Metal | 24,6x reaalajas, 35,5 ms esimese helini | 75,4x reaalajas, 15,1 ms |
| Kiirus CPU | 9,7x reaalajas | 39,7x reaalajas |
| Eesti keel | ei ole | ei ole |

**Fakt:** keelte loendus vajab nimetajat: 25 sees on inglise kolm
varianti (US/GB/AU), portugali kaks ja araabia viis, seega eraldi
keeli on vähem kui 25. Mini 15 keelt on inglise, hispaania, prantsuse,
saksa, itaalia, portugali, vene, araabia, hiina, jaapani, korea,
hindi, tšehhi, ukraina ja pärsia; täisversioon lisab türgi, indoneesia,
poola, hollandi, vietnami, kantoni, rootsi, urdu, tai ja bengali.
Eesti keelt ei ole kummaski. Kõik kiirused on autori mõõtmine ühel
M4 Pro masinal; sõltumatu katse 23.12 leidis Mini jaapani lugemisel
26,2 s heli umbes 0,17 s-ga CUDA peal, aga täisversiooni 16 pikas
jaapani lugemises oli 12-s tekstis mitte olnud hääli — kiirus ja
õigsus on eri read. Piirangud kaardil ausalt: lavajuhiseid (sosistamine,
nuturääkimine), laulmist ja heliefekte ei ole; see on TTS, mitte
kõnest-kõneks dialoogimudel; madala ressursiga keelte loomulikkus on
suurte keelte omast taga.

**Teooria:** Pokka näitab seadme-TTS-i uut vaikimisi kuju: kvantiseeritud
fail, üks runtime kõigile platvormidele, häälekloonimine sees ja
litsentsiahel komponentide kaupa. Eesti keele puudumine 25 keele seas,
kus tšehhi ja ukraina on sees, on sama muster mis pakkides 63 ja 75:
eesti keel jääb välja ka siis, kui keel mahtuks. Register vajab
keelte arvu kõrvale variantide arvu ja eesti keele rea eraldi.
Järjekorda 1055.

## 3. GM OnStar AI Assistant: väike mudel autos väravana

**Fakt:** General Motors ja Google Cloud teatasid 22.12.2026 OnStar
AI Assistanti levikust: esimene auto 2027 Cadillac Lyriq, OTA
uuendus faasidena, opt-in Get Started nupuga, eelmine assistent jääb
rakendusena alles ja vaikimisi valikut saab tagasi vahetada. Hind on
OnStar Basics sees ilma lisatellimuseta, aga aktiivne OnStar plaan on
nõutud. 2027. aastal järgnevad Chevrolet Silverado ja GMC Sierra
ning uus OnStar mobiilirakendus. Aprillis 2026 viis GM umbes 4 miljonit
2022+ USA autot Google Assistantilt Geminile; OnStar on selle peale
ehitatud sügavam, autotootja enda kiht.

**Fakt:** arhitektuur on kahekihiline ja see ongi uudis. Autos
infotainment arvutil jooksev kompaktne keelemõistmismudel
klassifitseerib tavalised päringud alla 300 ms ilma pilveringita;
kui käsk on toetatud ja kindlus kõrge (temperatuur, navigatsioon,
jaam), täidab auto selle ilma juhi sõnu kuhugi saatmata. Avatud,
vestluslikud või mitmetähenduslikud päringud lähevad GM pilve kaudu
Google Gemini frontier mudelitele, kus Google sõelub kahjulikku sisu
ja juhiste ülevõtmise katseid. Ilma ühenduseta üldteadmiste vastuseid
ei ole ja assistent ütleb ise, kui päring signaali puudumisel ebaõnnestub.
Keelemudelil ei ole otsest ligipääsu autole: iga tegevusotsus läbib
GM enda orkestreerimistarkvara. Mudeli aste ja parameetrid on
avaldamata mõlemal kihil; keelte nimekirja ja eesti keelt teadetes
ei ole.

| Väli | Väärtus |
|---|---|
| Nimi | OnStar AI Assistant (GM + Google Cloud) |
| Firma / riik | General Motors, Google / USA |
| Release | teade 22.12.2026, OTA 2027 Lyriq faasidena |
| Tüüp | autoassistent: kohalik klassifikaator + pilve Gemini |
| Arhitektuur | hübriid: autos alla 300 ms klassifitseerimine, pilves frontier Gemini |
| Juurdepääs | OnStar Basics sees, aktiivne plaan nõutud, opt-in |
| Äpid | Lyriq 2027, Silverado/Sierra 2027, mobiilirakendus 2027 |
| Eesti keel | nimetamata |

**Fakt:** piirangud on toote osa: meditsiini-, õigus- ja finantsnõu
keeldutakse, ohutuskriitilistele sõiduküsimustele ei vastata, seadet
oma algatusel ei muudeta, hädaabiteenus see ei ole ja konkurentide
autosid kiita ei tohi. Kasutustingimused alates 18.12 annavad GM-ile
õiguse kasutada juhi öeldut ja vastuseid mudelite treenimiseks ning
märgivad, et assistent võib kuulda ka reisijaid. Sõltumatut katset
surnud tsoonis ei ole: offline väide on tootja arhitektuurikirjeldus,
mitte mõõtmine.

**Teooria:** varjatud mudelite klass (pakid 22, 70, 75) saab uue
kuju: väike kohalik mudel ei vasta, vaid otsustab, kas suur mudel
üldse kutsuda ja kas sõnad autost välja lähevad. See on otsustusmudel
(pakk 36) tootearhitektuurina, kus privaatsus ja offline töö on sama
värava kaks külge. Register vajab varjatud kihi reale värava välja:
mis otsustatakse kohapeal, mis läheb pilve ja mis juhtub ühenduseta.
Järjekorda 1056.

## Loendus ja ühine joon

**Teooria:** kolm hübriidi, kolm eri jaotust: DiffuMamba jaotab
kihid (SSM + tähelepanu), Pokka jaotab platvormid (üks runtime,
neli backend'i) ja OnStar jaotab otsuse (auto värav, pilve mõistus).
Iga peamine arv vajab kõrvale tingimust: 4,8x sama läve juures, 25
keelt variantidega loendades, offline ainult klassifikaatori
toetatud käskudel. Loendus: katmata 3 rida, kaalud 1/3 (Pokka),
paper 1/3, toode autos 1/3, litsents algallikast kinnitatud 1/3,
sõltumatu mõõtmine osaliselt 1/3 (Pokka jaapani katse), eesti keel
0/3, järjekorda 1054-1056. Uudised: Grok 4.8 ikka ilmumata, 3,6T
treening lubatud 24.12.

## Allikad

- https://arxiv.org/abs/2612.36106v1
- https://huggingface.co/bgub/pokka
- https://huggingface.co/spaces/bgub/pokka-tts
- https://tau-home.com/en/post/pokka-1-0-on-device-tts-25-languages-40-voices/
- https://vram16.ullu-egg.com/en/models/pokka/
- https://tech.kijimag.com/en/news/gms-onstar-ai-assistant-reaches-the-2027-cadillac-lyriq-with-gemini-in-the-cloud
- https://crawpress.com/articles/daily-x-ai-brief-december-23-2026
