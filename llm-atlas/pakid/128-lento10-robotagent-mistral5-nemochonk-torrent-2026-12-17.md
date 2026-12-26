# Pakk 128 — Lento 1.0 robotagent ja Mistral 5 NemoChonk torrent-release

Kuupäev: 2026-12-17 19:57 EET. Järjekorra teema 106 (Lento 1.0) pluss sama
päeva uudiste kontroll: Mistral 5 Flash/Nano ilmus 17.12 torrent-magnetite ja
HF repodena, see väärib kohe kaarti. Sildid: Fakt / Tõenäoline / Teooria.
Kõik skoorid tootja mõõtmisel, kui ei ole teisiti öeldud.

## 1. Lento 1.0 kaart

| Väli | Väärtus |
|---|---|
| Nimi | Lento 1.0 |
| Tegijad | Tsinghua University, Striding AI, Infinigence, Zhongguancun Academy (Hiina); HF org RLinf |
| Release | paber arXiv:2612.18627 11.12.2026, HF kaalud 14.12.2026 |
| Tüüp | robot-use agent (RUA), vision-language-action, üldine VLM säilitatud |
| Baas | Qwen/Qwen3.8-27B (27B), pluss külmutatud Molmo2-8B osutamine, FastSAM-x, SigLIP2 |
| Treening | ainult simulatsioon, suletud ahela SFT 6584 trajektoori / 108 251 Pythoni lahtrit, RL-i ei ole, päris roboti näiteid ei ole |
| Liides | Min ARI: viis primitiivi `ground`, `move_pose`, `move_delta`, `set_gripper`, `finish` pluss mobiilse ja kahe käe laiendused |
| Väljund | CoT-ta lühike kanooniline Python, mediaan 80 tokenit, `enable_thinking=False` robotirežiimis |
| Juurdepääs | Apache 2.0 kaalud HF-is, kood RPent, serveerimine RUAInfer, pilv-serv RLark |
| Äpid | kolm füüsilist robotit katses: Franka FR3, kahekäeline ARX X5, YAM ABC Box; tootmisäppi ei nimetata |

Allikad: HF kaart https://huggingface.co/RLinf/Lento-1.0 ja paber
https://arxiv.org/abs/2612.18627 (mõlemad loetud 17.12.2026).

### Miks liides, mitte mudel

**Fakt:** väide ei ole "27B on tark", vaid "liidese kuju otsustab". Liiga
rikas liides (vaba CoT kood, kasvav visuaalne ajalugu) annab aegluse ja
hajumise, liiga vaene ei väljenda ülesannet; paber nimetab seda pööratud U
kallutuse ja hajumise kompromissiks. Manipulatsioon taandatakse kolmele
ülekantavale võimele: semantilis-ruumiline osutamine, 3D suhteline liikumine,
suletud ahela kontroll ja eneseparandus struktuurse kviitungi pealt.

**Fakt (arvutus tootja tabelist):** kümne simulatsioonijaotuse keskmine
Lento 52,44%, sama baas Qwen ilma treeninguta 7,04%, GPT-6 Astra piiranguta
54,40%. Baasi pealt +45,40 punkti (7,45 korda), Astra vahe ainult 1,96
punkti. Nähtud jaotustel Lento ees 56,90 vs 53,78, nägemata jaotustel taga
49,47 vs 54,82. Kolm võimet eraldi: osutamine 60,31 vs Astra 78,83,
suhteline liikumine 39,35 vs 51,21, taastunud õnnestumine 46,55 vs 47,31.
Eneseparandus on peaaegu suletud, osutamine on auk.

**Fakt:** päris Franka FR3, 10 episoodi ülesande kohta, neli ülesannet
(40 episoodi mudeli kohta): Lento 82,5%, Astra 97,5%, baas 30,0%. Viivitus
tegevuse kohta võrku arvestamata Lento 0,89 s (8xH100) vs Astra 11,10 s,
suhe 12,5 korda; episoodi aeg 70,8 vs 165,9 s. Simulatsioonis mediaan
0,57 s 1xB300, 0,93 s 8xH100, 1,92 s 8xA800 peal. Pilv-servi kattumine
vähendas vaatlusest poliitikani ootamise 1380 ms pealt 97 ms peale (14,2x).

**Tõenäoline:** 0,89 s ei ole servaseadme number. See nõuab 8xH100 pilve
ja jätab võrgu välja; roboti kõrval jooksvat varianti kaardil ei ole.
Kiiruse hind on riistvara, mitte ainult tokenid: 80 tokenit tegevuse kohta
on väike, aga 27B + 8B osutaja + segmenteerimine iga tegevuse peal ei ole.

### Väike käsi ja suur planeerija, teine kuju

Dexter-1 (pakk 14: 0,8B, Apache 2.0, hiire juhtimine ekraanivideost,
gpt-6.2-sol planeerijaga HardBench 92,1% 120 s ülesande kohta tootja
harnessis) ja Lento on sama joone kaks otsa:

|  | Dexter-1 | Lento 1.0 |
|---|---|---|
| Käsi | 0,8B eraldi mudel, 133 ms ennustus 4090 klassis | 27B üldmudel ise, 0,89 s tegevus 8xH100 peal |
| Planeerija | suur välismudel (gpt-6.2-sol) | sama mudel, CoT välja lülitatud |
| Liides | toores hiire olek, neli olekut 33 ms vahega | viis primitiivi, Pythoni lahter mediaan 80 tokenit |
| Üldteadmine | käes ei ole, planeerija oma | säilitatud: AIME 2026 93,96% tootja tabelis, Sudoku ja tahvliülesanded nullist |
| Litsents | Apache 2.0 | Apache 2.0 |

**Teooria:** kaks arhitektuuri võistlevad sama probleemi peal, tegevuse
viivitus. Dexter lõikab käe planeerijast lahti ja saab 133 ms, aga käsi ei
tea midagi. Lento hoiab teadmise käe sees ja maksab 0,89 s ning kaheksa
H100-t. Kumb võidab, otsustab ülesande liik: korduv osutamine väikesele,
ühekordne tundmatu ülesanne suurele. Registri väli: planeerija ja käe
jaotus (üks mudel / kaks mudelit), tegevuse tokenid, tegevuse viivitus
riistvaraga, võrk sees või väljas.

**Fakt:** eesti keel Lento kaardil puudub, keele silt ainult en. Eesti
käsk robotile on mõõtmata; baas Qwen3.8-27B eesti võime ei kandu
automaatselt üle, sest SFT oli inglise simulatsioonitrajektooridel.

## 2. Uudised: Mistral 5 Flash ja Nano, NemoChonk (17.12.2026)

**Fakt:** Mistral avaldas 17.12 kaks preview mudelit kahe kanaliga korraga:
X postitus ainult kahe torrent-magnetiga (15:27 UTC, tekstita, nimed
`NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL` ja
`NemoChonk.2026.Flash.422BA24B.MXFP4-MiSTRAL`) ja HF repod
`mistralai/NemoChonk-Flash-422B-A24B-Preview` ning
`mistralai/NemoChonk-Nano-95B-A7B-Preview`, kaartide changelog 17.12.2026.
API kataloogi ilmusid `mistral-5-0-flash` ja `mistral-5-0-nano` samal
päeval. Blogipostitust 17.12 õhtuks ei leitud.

| Väli | Mistral 5 Flash Preview | Mistral 5 Nano Preview |
|---|---|---|
| Firma / riik | Mistral AI, Prantsusmaa, eeltreening NVIDIAga Nemotron Coalitionis | sama |
| Parameetrid | 422,1B kokku, 24,1B aktiivne (5,7%) | 95,2B kokku, 6,7B aktiivne (7,0%) |
| Arhitektuur | MoE, hübriid: 40 GDP lineaarse tähelepanu + 12 hõreda MQA + 36 MoE + 4 tihedat kihti (92 kihti params.json järgi, teisejärguline lugemine) | 32 + 8 + 28 + 4 (72 kihti) |
| Kontekst | 1M tokenit, tekst+pilt sisse, tekst välja | 1M tokenit |
| Eeltreening | 30T tokenit, nullist, NVIDIA DSX platvormil | 21T tokenit, nullist |
| Tokenizer | n4-v6, umbes 262k sõnavara | sama perekond |
| Riistvara | 8xH100 / 4xH200 / 2xB200 / 2xB300, umbes 241 GiB MXFP4 | 1xH100 või H200, umbes 59 GiB MXFP4 |
| Reasoning | low / high / max, vaikimisi high | low / high / max |
| Litsents | Mistral 5 Ecosystem Open-Weight License (muudetud MIT kaardi sõnul) | sama |
| Hind API-s | OpenRouteris 0,105 / 0,30 USD 1M tokenit (50% soodus märgitud) | 0,0525 / 0,15 USD |
| Skoor | AA Intelligence Index v5.0.2 40,4 Max (Mistrali kaart, sõltumatut kirjet ei leitud) | 35,7 Max |

Allikad: HF kaardid https://huggingface.co/mistralai/NemoChonk-Flash-422B-A24B-Preview
ja https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview;
arhitektuuri ja litsentsi lugemine https://sysnote.net/news/mistral-5-flash-and-nano-open-weights-12-attention-layers-out-of-52-and-a-licens;
torrenti ja hinna kirjeldus https://tsnmedia.org/mistral-nemochonk-nano-flash-weights/
(kõik loetud 17.12.2026). Magnetlinke siia ei kopeeri, need on Mistrali
enda X postituses.

**Fakt:** kaart ise on poolik. Flash kaardi spetsifikatsioonis seisab
täpsuse real "TBD: serving precision not documented internally; confirm
with Science or Infra". Serveerimine käib Mistrali vLLM forki kaudu, mitte
ülesvoolu vLLM-is, ja repo nimetab end viiteimplementatsiooniks. Välise
red-teami tulemused lubatakse hiljem. OpenRouter märkis mõlemad algul
mitte-avatud-kaaludeks, kuigi failid olid väljas.

**Tõenäoline:** torrent ei ole juhus, see on Mistrali vana muster: Mistral
7B torrent detsembris 2023 (pakk 09) ja nüüd magnetid ilma tekstita.
Jaotuskanal on avalik enne dokumentatsiooni; litsents ja kaart jõudsid
samal päeval järele, aga sisemine TBD rida jäi kaardile sisse.

**Teooria:** hübriidarhitektuur on siin uudis, mitte suurus. 52
tähelepanukihist ainult 12 on hõre tähelepanu, ülejäänud 40 lineaarne GDP;
see on Mamba joone (pakid 25, 89) jõudmine Euroopa lipulaeva. Kui
lineaarsed kihid kannavad 1M konteksti ilma kvaliteedi languseta, on
puhta Transformeri osakaal tipmudelites langemas ka läänes, mitte ainult
Hiinas (Mi:dm, Nemotron Lightning pakis 89). Eesti keel: kaartidel
keelte nimekirja ei leitud, eesti number puudub; n4-v6 tokenizeri eesti
hind on mõõtmata ja läheb järjekorda.

## 3. Loendus ja registri väljad

- **Fakt (loendusmeetod):** 17.12 üks päev, kaks uut perekonda selles
  pakis (Lento paber 11.12, kaalud 14.12; Mistral 5 kaks suurust 17.12).
  Detsembri koguloendust siin ei korda, see on pakis 32 ja trackerite
  meetod pakis 10.
- Registrisse uued väljad: planeerija/käe jaotus ja tegevuse viivitus
  riistvara + võrgu märkusega (Lento/Dexter); jaotuskanal eraldi reana
  (HF / torrent / API kataloog) ja kaardi poolikuse märge (Mistral TBD
  rida); hübriidkihtide suhe (lineaarne / hõre tähelepanu / MoE / tihe)
  mudeli kaardile.

## 4. Järjekorda lisatud

437. Mistral 5 Flash/Nano eesti mõõtmine: EstLLM 8 testi API kaudu,
n4-v6 tokenizeri eesti hind, keelte nimekirja ilmumine, litsentsi tekst
algallikast ja sisemise kasutuspiiri lugemine (17.12.2026 uudised, pakk 128).
438. Lento 1.0 eesti käsk ja servavariant: eesti juhised simulatsioonis,
kas 27B mahub roboti kõrvale kvantiseerituna, MolmoPoint asendus eesti
osutamisel (pakk 128).
439. Torrent-release register: Mistral 2023 ja 2026, kas teised laborid
jagavad kaale magnetiga, jaotuskanali ja litsentsi kuupäevade vahe
(pakk 128).
440. Hübriidkihtide suhe tipmudelites: Mistral 5, Mi:dm K 3.0, Nemotron
Lightning, Qwen hübriidid ühes tabelis lineaarse ja tähelepanu osakaaluga
(pakk 128, ühendab paki 89).
