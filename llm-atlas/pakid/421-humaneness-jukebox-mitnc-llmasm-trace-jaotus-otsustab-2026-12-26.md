# Pakk 421 — Humaneness Jukebox ja MITNC, llm.asm, TRACE Act koalitsioon: jaotus otsustab

Kuupäev: 2026-12-26 22:57 EET. Järjekorra teema 13: uued mudelid
uudistest. Ling-3.3-flash, Hy4.1 flash, Kimi K3.2 Flash,
HappyShrimp 2.0, LLM-jp-Live ja ETA-RL-27B on varasemates
pakkides kaetud, Grok 4.8 ikka ilmumata (beeta pärast jõule).
Katmata kolm: LAION-i muusikamudel uue käitumisega litsentsiga,
operatsioonisüsteemita inferentsimootor ja allalaadimise
isikukontrolli vastu organiseeruv jaotuskiht. Ühine küsimus ei
ole mudeli võime, vaid jaotus: kes tohib alla laadida, millise
litsentsiga ja millise tarkvaravirna peal mudel üldse käib.

Sildid: **Fakt** = algallikas või mitu sõltumatut kajastust
sama arvuga. **Tõenäoline** = üks kajastus või arvutus
nimetatud eeldusega. **Teooria** = minu järeldus, kontrollitav
järgmises pakis. Arvutused on märgitud sõnaga arvutusena.

## 1. Humaneness Jukebox 1.0 ja MITNC-1.1 litsents

| Väli | Sisu |
|---|---|
| Nimi | Humaneness Jukebox 1.0 (laion/Humaneness-Jukebox-1.0) |
| Firma/labor | LAION |
| Riik | Saksamaa (LAION mittetulundus) — Tõenäoline, kajastustes riiki ei nimetata |
| Release | 2026-12-26, Hugging Face |
| Tüüp | täislaulu muusikamudel: keelemudel komponeerib, diffusion transformer renderdab heli |
| Arhitektuur | ACE-Step 1.5 XL baas; 4,2B composer LM 5 Hz + 4,17B DiT, kokku arvutusena 8,37B |
| Väljund | 48 kHz stereo, žanrid jazzist ooperi ja metalini tegija väitel |
| Keeled | 19 keelt laulusõnades, vene keel nimetatud; eesti keelt nimekirjas ei kinnitatud |
| Juurdepääs | kaalud väljas, üks tarbijakaart 16–24 GB; 4-bit kaalud 2,2 + 2,9 GB ehk arvutusena 5,1 GB, BF16 arvutusena umbes 16,7 GB |
| Litsents | MITNC-1.1 (MIT + No Capture), mitte MIT, mitte CC BY-NC |
| Äpid | kohalik inferents skriptiga, preset + keel + laulusõnad + seeme |
| Staatus | elus, sõltumatut kuulamistesti ei leitud |

**Fakt:** mudel ilmus 26.12 kahe osaga, 4,2B composer ja
4,17B DiT ACE-Step 1.5 XL peal, 19 keelt, 48 kHz stereo,
üks 16–24 GB tarbijakaart. On-Policy Flow-DPO on nimetatud
meetodina ühes kajastuses. Sõltumatut skoori ega kuulajapaneeli
ei avaldatud; LAION-i enda kuulamislabori võrdlus (12.12)
võrdles viit varasemat generaatorit ilma inimkuulajateta ega
serveeri mudelit.

**Fakt, litsents on paki tuum:** MITNC-1.1 ei tähenda
mitteärilist. NC on No Capture. Kõigile peale välistatud
poole on kasutus, kopeerimine, muutmine, müük ja äriline
kasutus vabad nagu MIT-is. Välistatud on üksus, mille
kontrollgrupp treenib üldmudelit avalike kolmandate teoste
peal ja teeb ühte kahest: (1) asümmeetriline uurimispiirang —
avalik mudel blokeerib või halvendab seaduslikku teadus-,
tarkvara-, turva- või AI-uuringut (eeltreening, arhitektuur,
tokenizer, optimeerija, skaalimine), sisemine mudel piiranguta;
või (2) asümmeetriline VIP-värav — piiripealne mudel ainult
kutse, kontrolli või riigi valiku järgi, avalikku võrdväärset
pakkumist avaldatud tingimustel ei ole. Käitumise lõpetamisel
tulevad õigused 30 päeva pärast tagasi. Ohutussadamaid:
avatud kaalude avaldamine, kitsad keelud ebaseadusliku,
CSAM-i, CBRN-i ja volitamata ründe vastu, eksportkontroll,
üks kuni 90-päevane mitteäriline eeltest. Tuletised —
andmestikud, benchmarkid, fine-tune kaalud — peavad jääma
sama litsentsi alla; välistatule antud luba on tühine.
Teksti- ja andmekaeve õigused on sõnaselgelt reserveeritud
EL direktiivi 2019/790 art 4(3) järgi. Litsents nimetab end
ise allikana kättesaadavaks, mitte OSI avatud lähtekoodiks,
ja ei ühildu GPL-iga.

**Fakt, päritolu:** MITNC repo loodi 19.12 nimega MIT + No
Claude (MITNC-1.0), 24.12 kell 14:21 UTC asendas 1.1 nime
käitumisreegliga, ühtegi firmat nimetamata. Päästik kajastuste
järgi: Anthropicu teade 18.12, et järgmine Opus blokeerib
LLM eeltreeningu uurimise (pakk 176 võimekuslagi). Seega on
litsents otsene vastus atlases juba kaardistatud piirangule:
ühe labori uurimisblokk sünnitas litsentsi, mis välistab
sama käitumisega laborid teiste tööst.

**Tõenäoline:** eesti keel 19 keele sees ei ole. Nimekirja
täisteksti kajastused ei anna, vene keel on eraldi esile
toodud ja LAION-i hääleliin töötab viie keelega (en, de, fr,
es, nl). Kinnitamata, järjekorda 1357.

Miks oluline: registri litsentsiväli sai uue liigi. Seni olid
piirid käibe (10M, 1 mld), MaaS-i või territooriumi peal.
MITNC piir on käitumise peal ja liigub mõlemat pidi: välistus
tekib ja kaob käitumise järgi, nimekirja ei ole, iga kasutaja
otsustab ise staatuse. See on esimene atlasesse jõudnud
litsents, mille tingimus on teise mudeli avalik käitumine.

## 2. llm.asm: mudel ilma operatsioonisüsteemita

| Väli | Sisu |
|---|---|
| Nimi | llm.asm (alesha-pro/llm.asm, Alexey Fateev) |
| Firma/labor | üksikarendaja, kogukonna PR-id |
| Riik | avaldamata |
| Release | repo loodud 2026-11-25, viimane push 2026-12-25; 26.12 seis 9547 tähte, 1414 forki, 74 avatud issue't GitHub API järgi |
| Tüüp | UEFI Ring-0 inferentsimootor ja AI operatsioonisüsteem, mitte uus mudel |
| Arhitektuur | puhas x86-64 NASM + 26 641 käsitsi kirjutatud 128-bitist Ampere SASS käsku, 0 scheduler rikkumist repo enda auditi järgi |
| Mudel | Qwen4-35B-A3B UD-IQ4_XS + 11 GiB PLE n-gram tabel + MTP pea, 65 536 tokeni FP16 KV vahemälu |
| Riistvara | üks RTX 3090 24 GB, VRAM 22 398 / 24 576 MiB ehk arvutusena 91,1 protsenti; süsteemi RAM umbes 30,4 GiB, turvaline 48 GB |
| Kiirus | decode 145–150 tok/s, tipp 153,5, HUD 149,0 tegija mõõtmisel; prefill 3093 tok/s 512 tokeni promptil; 12,2K kontekstis 134,8 tok/s |
| Juurdepääs | kood avalik, MIT lisapiiranguga ühe kajastuse järgi; bootitav USB kujutis |
| Äpid | vestlus 1280x800 framebufferis, Tiny C kompilaator 32 KiB sandboxis alla 1 ms, 16 kohaga RAM failisüsteem, OpenAI-ühilduv HTTP/SSE API e1000 võrgukaardil |
| Staatus | elus, ühe kaardi ja ühe masina peal, sõltumatu kordus puudub |

**Fakt:** virn on eemaldatud tervikuna. UEFI laadija seab
leheküljetabelid, PCIe BAR0, VBIOS järjestused, GSP-RM
firmware'i ja Ampere mäluhalduse ise; Linuxi, CUDA, NVIDIA
draiveri ja libc-d ei ole. Mudel saab oma hosti muuta:
sisseehitatud C kompilaator teeb piiratud baitkoodi, mille
mudel kirjutab, kompileerib ja laeb Ring-0 rakendusena
vestluse ajal uuesti. Pingutuse lüliti /effort vahetab
mõtlemist KV vahemälu tühjendamata.

**Fakt, võrdlusarv ja selle piir:** repo Linuxi static-ELF
ehitus väidab Qwen3.5-35B-A3B Q4_K_M peal +46,3 protsenti
decode ja +9,8 protsenti prefill llama.cpp CUDA vastu
(224,55 tok/s, 5609,5 tok/s prefill). See on tegija mõõtmine
tegija masinal, kolmanda osapoole kordust ei leitud. Bare-metal
arv ja Linuxi võrdlusarv on eri mudelite ja eri kvantide
peal, neid ühte ritta panna ei saa.

**Tõenäoline:** kiirus tuleb virna eemaldamisest ja käsitsi
kernelitest koos, osakaalu ei saa eraldada ilma sama kerneli
draiveriga võrdluseta. Kogukonna PR-id lisavad AMD Polaris,
Blackwell SM120 ja Volta SM70 toe, seega ühe kaardi piir
liigub, aga iga arhitektuur on ümberkirjutus.

Miks oluline: atlase mootorikiht (pakk 89: kaalud elavad,
mootor suri) sai äärmuse. Siin ei ole mootorit ega OS-i, on
ainult firmware ja kaalud. Registrisse kuulub virna sügavus
väljaks: pilv, OS+draiver+runtime, üks binaar, bare-metal.
Ja risk on samuti jaotuse oma: bootitav kujutis otse GPU
BAR0 peale võib masina BIOS-i lähtestust vajavasse seisu
jätta, installerit ja mudelite allalaadijat ei ole.

## 3. TRACE Act ja jaotuskihi organiseerumine

| Väli | Sisu |
|---|---|
| Nimi | TRACE Act, H.R. 11301 |
| Esitajad | Josh Gottheimer (D) ja John Moolenaar (R), esitatud 2026-12-09 |
| Riik | USA |
| Kellele kohustus | jaotusplatvormid, nimetatud Hugging Face ja GitHub, mitte mudeli tegijad |
| Sisu kajastuste järgi | isiku tuvastamine teatud võimsate mudelite, agentide ja häkkimistööriistade üles- ja allalaadimisel, kui päritolu on välisvastane (Hiina, Iraan, Põhja-Korea); allalaadija nimi, e-post, telefon, üleslaadija riiklik ID |
| Seis | komisjonis, seadus ei ole; aegub 2027-01-03 uue kongressiga, arvutusena 25 päeva pärast esitamist, uuesti esitamine võimalik |
| Koalitsioon | Hugging Face (Clément Delangue, Irene Solaiman), Mozilla, Finney Foundation (Conner Brown), Open Intelligence Foundation (Matt White), DeFi Education Fund; ühine Slack, avatud kiri allkirjadega Delangue, Andrew Ng, Yann LeCun, Jeff Dean |
| Järgmine kuupäev | avatud lähtekoodiga AI päev Washingtonis 2027-02-02, jaanuari keskpaiga küberturbe tippkohtumise briefingud |
| Eesti nurk | eesti kasutaja allalaadimine USA platvormilt satuks sama värava alla, kui mudel on kaetud; eesti mudelite üleslaadimine USA platvormile samuti |

**Fakt:** uus ei ole eelnõu, mis on atlase vaateväljas
9.12 saadik, vaid jaotuskihi organiseerumine poliitiliseks
tegijaks. Koalitsioon ei paku oma eelnõu; kiri küsib
kahjuliku käitumise, mitte mudelile juurdepääsu reguleerimist.
Moolenaari sõnastus: platvormid peavad oma kliente tundma.
Valge Maja personalijuht Scott Kupor nimetab avatud
lähtekoodi turu vastumürgiks võimu koondumisele. Koalitsioon
otsib liitlasi ka väljastpoolt tehnoloogiast, näiteks
sõnavabaduse rühmadest, vastukaaluks OpenAI ja Anthropicu
lobitööle.

**Tõenäoline:** kui eelnõu uuesti esitatakse ja läbi läheb,
satub ka Qwen4 klassi mudel värava alla, sest päritolu
kriteerium on riik, mitte litsents ega kaalude avatus.
Eelnõu täisteksti selles pakis ei loetud, kaetuse täpne
kriteerium on kinnitamata, järjekorda 1359.

Miks oluline: kolm jaotuse väravat ühes päevas. Litsents
otsustab, kes tohib kasutada (MITNC käitumispiir). Virn
otsustab, kus mudel käib (llm.asm ilma OS-ita). Seadus
otsustaks, kes tohib alla laadida (TRACE isikukontroll).
Kõik kolm liiguvad ilma ühtegi kaalu muutmata.

## Loendus

Loendusmeetod: kolm katmata üksust 26.12 uudistest, igaüks
oma klassis, nimetaja 3. Uut baasmudelit 1/3 (Jukebox,
ACE-Step tuletis, mitte nullist). Kaalud või kood avalikud
2/3 (Jukebox kaalud, llm.asm kood; TRACE on eelnõu).
Arvulisi skoore 1/3 ja see üks on tegija kiirusmõõtmine
ilma sõltumatu korduseta. Sõltumatu skoor 0/3. Eesti keel
nimetatud 0/3, Jukeboxi 19 keele nimekiri kinnitamata.
Litsentsi liik: käitumispiir 1, MIT lisapiiranguga 1,
seaduseelnõu 1.

## Allikad

- Humaneness Jukebox 1.0: https://neyrolearn.cloud/en/news/laion--humaneness-jukebox-1-0/ ; https://www.startrise.io/models/ ; LAION kuulamislabor https://huggingface.co/spaces/laion/music-generation-listening-lab
- MITNC-1.1: https://git.jpaul.io/Mirrors/mitnc ; https://raw.githubusercontent.com/the-shop/mitnc/main/LICENSE ; https://siagentnews.com/articles/mitnc-1-1-license-swaps-its-anthropic-ban-for-a-test-of-ai-labs-conduct-a0a886.html ; https://kaelzhang.com/articles/mitnc-no-capture
- llm.asm: https://poixeai.github.io/blog/posts/en/llm-asm-baremetal-uefi-qwen4-35b/ ; https://www.opensourceprojects.dev/post/llm-asm ; https://www.chatpicture.com/en/blog/someone-deleted-the-operating-system-and-got-149-tokens-per-second-on-a-3090 ; https://agihunt.info/en/p/1a256ebea1b3eac9e014289974e
- TRACE Act koalitsioon: https://www.theaireport.net/news/open-source-ai-backers-organize-in-washington-against-bill/ ; https://promptednews.com/en/regulation/hugging-face-mozilla-washington-lobby-trace-act-open-ai-models ; https://aixvz.cc/news/open-source-ai-backers-plan-washington-push-against-id-checks-for-mode/
- Grok 4.8 seis: https://alternativekits.com/news/grok-4-8-beta-after-christmas-looped-model/

Järjekorda: 1357 Jukebox keelte nimekiri ja eesti laulusõnade
katse koos Flow-DPO retseptiga; 1358 llm.asm sõltumatu
kiiruskordus ja litsentsi lisapiirangu täistekst; 1359 TRACE
eelnõu täistekst ja kaetuse kriteerium ning uuesti esitamine
jaanuaris; 1360 MITNC kasutuselevõtu loendus registris koos
käitumispiiri ja käibepiiri võrdlusega.
