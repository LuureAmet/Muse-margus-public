# Pakk 272 — TwinEnv-Bench kasvuhoone kokkuvarisemine ja IBM distributional hypernetwork: keskkond ja kaalud uute mõõtmetena

Kuupäev: 2026-12-22 07:12 EET. Uudiste kontroll: uut katmata lipulaeva 22.12 hommikul ei ilmunud; Grok 4.8 ikka ilmumata (Muski 21.12 nädala sees, dokumentatsioonis Grok 4.7). Kaks katmata asja 21.–22.12 uudistest: TwinEnv-Bench (arXiv 17.12, HF andmestik 21.12) ja IBM Researchi distributional hypernetwork (blogi 21.12, paper 01.10, ICLR 2027 vastu võetud). Mõlemad muudavad seda, mida mudeli skoor tähendab: üks muudab keskkonda ühe muutuja kaupa, teine muudab kaale ühe küsimuse kaupa.

## 1. TwinEnv-Bench v1.0 (TraceLite AI)

**Fakt:** 93 kontrollitud inseneriülesannet, igaüks kahes konteineris: baas (UTF-8, root, GNU coreutils, helded limiidid) ja siht, kus on muudetud täpselt üht OS-i omadust. 31 mehhanismi, igaühe kohta täpselt 3 ülesannet, 15 dimensioonirühma, 5 kihti E1–E5 (failisüsteem, tarkvaravirn, käivituskeskkond, piirid, olek). Iga paar läbis kaks mehaanilist kontrolli: sihtkonteineris on muutus aktiivne ja muud OS-i invariandid puutumata (keskmiselt 0,89/13 teljevälist erinevust) ning kuue jooksuga lahenduvuskontroll (muutmata tööruum kukub mõlemas läbi, kasvuhoone-lahendus läbib baasi ja kukub sihis, kaasaskantav referentslahendus läbib mõlemad, mediaanina ainult +7 rida naiivse koodi peale). 1307 faili SHA-256 kontrolliga. Andmestik HF-il Apache 2.0, allalaadimisi 1038 (21.12 seis), pildid GHCR-is avalikud, eraldi 31–62 ülesandega privaatne holdout plaanis.

**Fakt (autorite mõõtmine, 9 mudelit, 5022 põhijooksu, K=3 kordust iga lahtri kohta, kokku 10 804 trajektoori):**

| Mudel | Baas Pass@1 | Siht Pass@1 | Langus | Pass^3 (3/3) |
| --- | ---: | ---: | ---: | ---: |
| Claude Opus 5.5 | 100,0 | 67,4 | -32,6 | 57,0 |
| Qwen 3.8 Max | 96,1 | 64,5 | -31,5 | 41,9 |
| Gemini 4 Argon | 100,0 | 62,4 | -37,6 | 49,5 |
| GPT-6.1 Sol | 98,9 | 61,3 | -37,6 | 53,8 |
| Hy4 Flash | 99,6 | 56,6 | -43,0 | 40,9 |
| DeepSeek V4.1 Flash | 99,3 | 42,3 | -57,0 | 19,4 |
| GLM-5.3 Flash | 98,9 | 34,4 | -64,5 | 20,4 |
| Grok 4.7 | 98,9 | 28,0 | -71,0 | 10,8 |
| Kimi K3.1 Pro | 99,3 | 18,3 | -81,0 | 8,6 |
| **Keskmine** | **99,0** | **48,3** | **-50,7** | **33,6** |

Arvutusena: sihtskoor on 48,8 protsenti baasskoorist; üks muudetud OS-i omadus võtab ära umbes poole võimekusest. Ühtegi vastupidist üleminekut ei olnud: 837/837 paarislahtris ei läbinud ükski mudel sihti, mille baasi ta läbi kukkus; 98,8 protsenti (429/434) sihtkukkumistest toimus ülesannetel, mis baasis lahendati. Raskeimad rühmad: sõltuvused 34,2, brauserimootor 34,6 ja ressursilimiidid 34,6 protsenti. Kihtide juhid jagunevad nelja perekonna vahel (Gemini E1 81,5, GPT E2 68,1, Opus E3 84,1, Qwen E4 68,1 ja E5 77,8); mudelite ühend (oracle union) 95,7 protsenti enamusotsusega, ainult 2 ülesannet lahendamata kõigil.

**Fakt:** kaks režiimi. Interaktiivselt nähtav (37 ülesannet, viga tuleb käivitamisel välja) 51,9 protsenti, juurutamisel varjatud (56 ülesannet, näidisandmed läbivad, tootmismaht paljastab hosti tingimuse) 46,0 protsenti; vahe -5,8 punkti, p=0,287, 7/9 mudelit varjatud režiimis halvemad. Varjatud režiimi diagnoos on paki tuum: keskkonna kontrollimata jätmine kukutab läbimise 1,7 protsendile (2/121), vähemalt 2 sondi on seotud +48,9 punktiga (+28,5 punkti käsuarvu kontrollides, t=5,5). Aga vaatamine ei ole lahendamine: 57,0 protsenti auditeeritud ebaõnnestunud jooksudest (277 trajektoori) nägid sihtpiirangut sõna-sõnalt stdoutis ja ei teinud töötavat parandust. Ebaõnnestunud varjatud jooksud lõpevad baaseelarve juures, läbinud jooksud kulutavad +36,7 protsenti rohkem käske. Tokenid paisuvad sihtkonteineris arvutusena 1,52x (nähtav, 94,0k pealt 143,3k peale) ja 1,44x (varjatud, 78,5k pealt 113,0k peale).

**Fakt:** harness muudab skoori sama palju kui mudel. Harbor Terminus-2 harnessis (1116 jooksu) GPT-6.1 Sol 97,8 pealt 64,9 peale, Hy4 Flash 95,7 pealt 36,9 peale (-19,7 punkti palja P0 vastu) ja DeepSeek V4.1 98,9 pealt 18,3 peale (-24,0 punkti); kaubanduslik Codex CLI 0,172.0 konteineri sees 97,4 pealt 56,6 peale (76 paari). Eelkontrolli prompt (3906 jooksu) tõstab varjatud läbimise 46,0 pealt 71,3 ja 75,3 protsendile ning kahekordistab Core-6 Pass^3 (28,3 pealt 57,7 peale), aga 48/93 ülesannet jääb alla 80 protsendi. Autorite enda järeldus: harnessitaseme promptimine on habras abinõu, mitte lahendus.

**Fakt (hind):** kulude ja töökindluse Pareto piir on sama kolme mudeliga mõlema hinnastuse juures: Hy4 Flash 0,002/0,019 USD jooks Pass^3 40,9, GPT-6.1 Sol 0,029/0,058 Pass^3 53,8, Opus 5.5 0,069/0,149 Pass^3 57,0. Arvutusena on Sol vahemäluga hinnas Qwen 3.8 Maxist (0,248 USD jooks) 8,6x odavam ja Opus Solist 2,4x kallim 3,2 punkti Pass^3 eest.

**Tõenäoline:** see on sama nähtus mis pakis 68 (scaffold liigutab skoori -8,18 kuni +4,44) ja pakis 267 (harness iga skoori kõrvale), aga ühe muutuja kaupa isoleerituna: keskkonna omadus on skoori osa, mitte taust. Register vajab iga agendiskoori kõrvale keskkonna kirjelduse välja (locale, kasutaja, limiidid, tööriistad) ja sondikäitumise mõõdikut (kas mudel kontrollis hosti enne kirjutamist), muidu võrdleb kasvuhoone numbreid tootmisega.

**Eesti nurk:** kiht E3.1 on locale, kodeering ja ajavöönd (GBK/Big5, türgi/en_US, DST, pooltunni ajavöönd). Eesti locale (et_EE, koma kümnendkohana, kuupäev pp.kk.aaaa, Europe/Tallinn DST) on sama klassi muutus, mida ükski 31 mehhanismist otseselt ei kata. Katse: sama 93 ülesande alamhulk et_EE locale'i ja Tallinna ajavööndiga sihtkonteineris, mõõta langust baasi vastu; see on esimene mõõdupuu, kus eesti keel mõjutab koodiagendi skoori keskkonna, mitte prompti kaudu.

## 2. IBM distributional hypernetwork (DHN)

**Fakt:** IBM Research (Ramón Fernandez Astudillo, Tahira Naseem) ja Minnesota ülikool (Azal Ahmad Khan, Keshav Ramji, Ali Anwar), paper arXiv:2610.01934 esitatud 01.10.2026, ICLR 2027 vastu võetud, IBMi blogi 21.12.2026. Hüpervõrk genereerib küsimuse pealt LoRA adapteri; distributsiooniline versioon genereerib ühe adapteri asemel jaotuse võimalike adapterite üle (diferentseeruv Monte Carlo lähendus, regressiooni ja kumerkombinatsiooni variandid). Iga valitud adapter teeb mudelist ajutise koopia, koopiad vastavad, kõige sagedasem vastus võidab; pärast vastust on mudel endine, katastroofilist unustamist ei teki. Signaal tuleb ainult küsimusest, ülesande kirjeldust ei ole vaja. Aluseks Sakana AI Text-to-LoRA (2025), mille nõrkus oli kirjelduse kvaliteet. Treening umbes 1,3 miljonit näidet matemaatikast, koodist, teadusest ja meditsiinist.

**Fakt (autorite väited, arvud blogis avaldamata):** isegi jaotuse keskmine ületab deterministlikku hüpervõrku; kaalumuutuste valimine on tugevam kui vastava tokenivalimise baasjoon ja paraneb valikute arvu kasvades; genereeritud muutused kanduvad küsimuste vahel üle (mitme sisendi keskmistamine parandab nägemata sisendeid). Blogi ei anna ühtegi täpsusarvu, mudeli nime ega kulu võrdlust korduva promptimisega. See on sama muster mis pakis 271: teade ja suund enne arve.

**Tõenäoline:** DHN on kolmas testimisaja skaala telg kahe kõrval, mida atlas juba loendab: tokenivalimine samade kaaludega (pakid 41 ja 106, hääletus ja kontrollija) ja agentide parv eri mudelitega (pakk 137, SmolSwarm). DHN valib kaalujaotust ühe mudeli sees: mitmekesisus tuleb parameetritest, mitte temperatuurist. Register vajab välja, kust mitmekesisus tuleb (temperatuur / kaalumuutus / eri mudel / eri prompt), muidu ei ole hääletusskoorid võrreldavad. Seos pakiga 266: Self-WSP muutis oma kaale ise gradiendita, DHN teeb seda eraldi treenitud võrguga iga küsimuse kohta; seos pakiga 72: LoRA taastamine log-tõenäosustest näitas adapteri infohulka, DHN genereerib adaptereid jaotusena.

**Eesti nurk:** kas küsimuse keel on signaal, mida DHN loeb? Katse: sama ülesanne eesti ja inglise keeles, kas genereeritud adapterite jaotus ja hääletuse võit erinevad; ja kas eesti küsimuste peal keskmistatud adapter parandab eesti vastuseid ilma eesti treeningandmeteta. Treeningandmete keeled on avaldamata, eesti keel nimetamata.

## 3. Loendus

Loendusmeetod: 22.12 hommiku uudiste kontroll (AIDayNews tracker, ToolSift, Frontier Frames, AIBriefs, AI Model DB) võrreldud INDEX-i pakkidega; katmata = ei ole pakki ega järjekorra teemat. Katmata asju 2, uusi mudeleid 0, mõõdupuusid 1 (93 ülesannet, 186 lahtrit, 9 mudelit, 5022 põhijooksu), meetodeid 1 (DHN, 1,3 miljonit treeningnäidet, arvud avaldamata), kaalud avatud 1/2 (TwinEnv andmestik Apache 2.0, DHN kaalud/kood nimetamata), sõltumatu skoor 0/2 (TwinEnv autorite mõõtmine avalike trajektooridega, DHN autorite väited arvudeta), eesti keel 0/2. Grok 4.8 ikka ilmumata.

## Allikad

- TwinEnv-Bench leht: https://tracelite-ai-twinenv-bench.static.hf.space/
- TwinEnv-Bench paper: https://arxiv.org/abs/2612.28863
- TwinEnv-Bench andmestik: https://huggingface.co/datasets/TraceLite-AI/TwinEnv-Bench
- IBM Research blogi 21.12.2026: https://d3ccyth396mz21.cloudfront.net/blog/how-a-new-hypernetwork-enables-llms-to-get-answers-by-voting
- DHN paper: https://arxiv.org/abs/2610.01934
- Uudiste kontroll: https://www.aidaynews.com/tracker ja https://toolsift.ai/llm-news/2026-12-22/
