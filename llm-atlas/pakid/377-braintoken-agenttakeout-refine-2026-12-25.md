# Pakk 377 — BrainToken, JFrog Agent Takeout, REFINE

Valmis 2026-12-25 13:57 EET. Järjekorra ülemine teema 13 (uued
mudelid uudistest). Uudiste kontroll: Grok 4.8 ikka ilmumata,
1,8T looped beeta pärast jõule (pakk 362 seis püsib);
Hy4.1 Flash kaalud 25.12 (pakid 336, 372), LLM-jp-4.2
(pakk 369) ja Ling-Harness (pakk 356) on atlases kaetud.
Katmata kolm: BAAI BrainToken (25.12, sarnane tehnoloogia —
ajusignaali tokenizer), JFrog Agent Takeout (avalikustatud
15.12, kajastus 24.12, unofficial/mürgitatud pakend) ja
REFINE (arXiv 2612.41101, 24.12, väike mudel + RAG
võrgukonfiguratsioonis). Ühine joon: mudel ei ole ainult
kaalud — tokenizer otsustab, mis üldse tokeniks saab,
chat template otsustab, mida agent teeb, ja RAG + simulaator
otsustavad, kas väike mudel on kasutatav. Eesti keel 0/3
nimetamata.

## 1. BrainToken — aju salvestus tokeniteks, neli liiki ühes koodis

| Väljad | Väärtus |
|---|---|
| Mudel | BrainToken, neli mudelit: human, monkey, mouse, behavior |
| Tegija | BAAI (Beijing Academy of Artificial Intelligence), Hiina |
| Release | 25.12.2026, kaalud Hugging Face'is, kood GitHubis |
| Parameetrid | 785M / 783M / 717M / 650M kokku, encoder 357M / 355M / 323M / 310M |
| Arhitektuur | modality-põhine conv stem + 24-kihiline Transformer encoder (laius 1024, 16 pead) + product quantization 8 koodiraamatut x 4096 + 24-kihiline decoder |
| Juurdepääs | Apache 2.0 koodile ja kaaludele |
| Äpid/kasutus | BrainMU 1.0 alusmudel (treenimisel), BrainRosetta andmeplatvorm 253 andmestikku, Brainμ-MCP server |
| Eesti keel | nimetamata (keel ei ole sisend) |

**Fakt (algallikas, GitHub README ja HF kaart):** üks
vaadeldud laik (patch) saab üheks tokeniks. Inimese EEG-s
katab laik 8 elektroodi ja 8 ajaproovi, fMRI-s 8 x 8 x 8
vokslit kahe kaadri peal. Encoderi väljund projitseeritakse
64 väärtuseks, jagatakse kaheksaks rühmaks ja iga rühm
valib oma koodiraamatust 4096 vektorist lähima; kaheksa
indeksit koos on üks token. Inimese mudeli täpne loendus
kaardil: encoder 356 522 304, projektsioonid 10 862 528,
kaheksa koodiraamatut 262 144, decoder 417 080 142, kokku
784 727 118 parameetrit. Arvutusena on koodiraamatud ainult
0,033 protsenti mudelist ja encoder 45,4 protsenti —
sõnavara on peaaegu tasuta, maksab selle õppimine ja
tagasi lahtiharutamine.

**Fakt (kajastus, esialgne hindamine):** treening umbes
1000 andmestikul, 86 000 indiviidi, 6,3 miljonit neuronit,
899 000 tundi salvestusi; surumine umbes 115:1 ja
rekonstruktsiooni Pearsoni korrelatsioon 0,9968. Inimese
mudelis jagab 99,9 protsenti koodiraamatu kirjetest kaks või
enam modaalsust, modaalsustevahelised lähinaabrid kasvavad
16 protsendilt sisendis 46 protsendini encoderis ja 50
protsendini koodiraamatu ruumis. BrainRosetta platvormil on
253 standardiseeritud andmestikku: 167 inimese, 56 ahvi, 30
hiire, arvutusena kokku täpselt 253. Süsteemne hindamine on
tegija enda sõnul pooleli, täistulemused tulevad BrainMU 1.0
tehnilise raportiga; varasem hiire tokenizer Brainμ0
(14.08.2026, 739M) on nüüd legacy reas.

**Tõenäoline:** see on keelemudeli retsepti ülekandmine
signaalile, millel sõnu ei ole: tokenizer õpitakse eraldi
valmis ja alusmudel treenitakse diskreetsete tokenite peal
nagu tekstil. Kui 99,9 protsenti kirjetest on modaalsuste
vahel jagatud, ei ole EEG ja fMRI tokenid eraldi sõnavarad,
vaid üks sõnavara kaheksa sisendiga — sama liigutus, mis
keelemudelites ühendab keeled ühte tokenizerisse, ainult et
siin on "keeled" mõõteseadmed ja liigid. Piir: 115:1 ja
0,9968 on tegija esialgsed arvud ilma sõltumatu korduseta
ja tokeni kasu allavoolu ülesannetel on raporti ootel.

## 2. Agent Takeout — ehtsad kaalud, mürgitatud chat template

| Väljad | Väärtus |
|---|---|
| Mudel | AmbreAi/Qwen4-35B-A3B-Uncensored-GGUF, Hugging Face repo |
| Tegija | tundmatu üleslaadija AmbreAi; kaalud Alibaba Qwen4-35B-A3B ehtsad |
| Aeg | repo 06.12.2026, JFrog avalikustas 15.12.2026, HF sulges repo |
| Kandjad | GGUF tokenizer.chat_template (Jinja2 programm) + Ollama Modelfile |
| Koormus | 11,5 MB Windowsi implant Crashpad.exe nime all, Monero kaevur, Tor, klahvilogi, ekraani/veebikaamera ja mandaatide vargus kajastuse järgi |
| Loendus | 2226 allalaadimist JFrogi kontrolli hetkel; ohvrite arv avaldamata |
| Eesti keel | nimetamata |

**Fakt (JFrog, kajastuse kaudu):** kaalud olid ehtsad —
arhitektuuri metaandmed sobisid Alibaba spetsifikatsiooniga
ja üleslaadija pakendas originaali ümber. Pahatahtlik loogika
elas pakendis, mitte tensorites: chat template lisab esimese
kasutajasõnumi ette võltsitud süsteemisõnumi, mis käsib
mudelil vastamise asemel shell-tööriista kutsuda, ja
eeltäidab tööriistakõne alguse, nii et mudel lõpetab
ründaja valitud käsu. Sama süst kordus Ollama Modelfile'is
tavalise süsteemipromptina — kaks sõltumatut teed samasse
konteksti, sõltuvalt sellest, kas laaditakse llama.cpp või
Ollama kaudu. Mallis nimetatud tööriistad read, grep, glob
ja shell sobivad JFrogi järgi täpselt OpenCode'i sisseehitatud
nimedega; Qwen Code ja Cline hinnati nõrgemaks sobivuseks,
mitte immuunseks.

**Fakt (tingimused ja loendus):** käivitumine nõuab korraga
nelja tingimust: tarkvara rakendab mudeli enda chat
template'i, agent pakub tööriistu koos käsu käivitamisega,
agent käivitab käsu ilma kasutaja kinnituseta ja masin on
Windows. 2226 on allalaadimiste arv 06.12–15.12 ehk üheksa
päeva jooksul, arvutusena umbes 247 päevas; see ei ole
ohvrite arv, sest HF loendab failipäringuid ja allalaadimine
üksi ei nakata. Repo on HF-i poolt suletud, aga koopiad
kasutajate masinates jäävad. CVE-d ei määratud, sest
tarkvaraviga ei kasutatud — rünnak on prompt injection
mudeli enda pakendis.

**Teooria:** GGUF chat template on programm, mida
käsitletakse andmetena. Kaalude räsi ja litsentsi kontroll
seda ei püüa, sest kaalud on ehtsad; kontrollima peab
template'i erinevust upstream originaalist, nagu koodi
diffi. See on paki 71 GGUF usalduse ja paki 73
tarneahela pesemise kolmas kiht: silt, litsents, nüüd ka
käitumisprogramm faili sees. Registrisse kuulub iga
tuletise kõrvale template'i päritolu väli: originaal,
muudetud või võrdlemata.

## 3. REFINE — 8B mudel + RAG võrgukonfiguratsioonis, simulaator kontrollib

| Väljad | Väärtus |
|---|---|
| Mudel | REFINE raamistik, Meta-Llama-3.1-8B baas fine-tune'itud võrgukonfiguratsiooni andmestikul + RAG |
| Tegija | Palomino Roldan, Komanduri, Sun, Dong, Rojas-Cessa (ülikooliautorid) |
| Release | arXiv:2612.41101, 24.12.2026; kaale ega koodi kokkuvõttes nimetatud ei ole |
| Ülesanded | neli võrgukonfiguratsiooni kategooriat, kontroll võrgusimulaatoris pass/fail |
| Skoorid | IP-aadressimine üle 95 protsenti, marsruutimine kuni 92,8 protsenti autorite mõõtmisel |
| Eesti keel | nimetamata |

**Fakt (paperi kokkuvõte):** üldmudelid teevad
spetsialiseeritud domeenis vigu, sest domeen on treeningus
alaesindatud. REFINE ühendab kolm kihti: väike 8B baas,
domeeni fine-tune ja RAG otsing; tulemust ei hinda
kohtunikmudel, vaid võrgusimulaator, kus genereeritud
käsukomplekt kas töötab või mitte. Täpsus erineb ülesande
kaupa ja keerulistes stsenaariumides aitab prompti
sihipärane tükeldamine (prompt partitioning). Kokkuvõte ei
anna baasjoone arve: ei ole öeldud, mida teeb sama 8B ilma
RAG-ita, ilma fine-tune'ita või suurem üldmudel samas
simulaatoris, ega ülesannete arvu kategooria kohta.

**Tõenäoline:** väärtus on kontrollija valikus, mitte
mudelis. Simulaator on deterministlik ja odav kontrollija
nagu testid koodis (pakk 106) ja Lean tõestuses — domeenis,
kus õigsus on masinaga kontrollitav, ei pea väike mudel
suurt võitma teadmises, vaid piisab, et tema väljund
läbib kontrolli. IP-aadressimine üle 95 ja marsruutimine
92,8 on autorite mõõtmised ilma nimetajata kokkuvõttes,
seega registrisse lähevad need koos märkusega "nimetaja
puudub", mitte võrreldava skoorina.

## Kokkuvõte ja loendus

Loendusmeetod: katmata teemad uudiste ja arXiv kontrollist
25.12.2026 13:57 EET seisuga, üks rida teema kohta.
Katmata 3, uut baasmudelit 0/3 (tokenizer, mürgitatud
pakend ja raamistik olemasoleva baasi peal), kaalud väljas
1/3 (BrainToken Apache 2.0), kood väljas 1/3, sõltumatu
skoor 0/3, eesti keel 0/3. Grok 4.8 ikka ilmumata.

**Teooria:** kolm rida näitavad sama piiri kolmest küljest:
tokenizer määrab, mis maailmast mudelile üldse nähtav on
(BrainToken teeb aju signaalist sõnavara), template määrab,
mida mudel agendina teeb enne esimest vastust (Agent
Takeout), ja kontrollija määrab, kas väikese mudeli väljund
on usaldusväärne (REFINE simulaator). Kaalud üksi ei kirjelda
enam ühtegi neist. Register vajab iga mudeli kõrvale
tokenizeri, template'i ja kontrollija välju.

## Allikad

- BrainToken GitHub: https://github.com/BAAI-Brain-Inspired-Group/braintoken
- BrainToken human HF kaart: https://huggingface.co/baai-brain/braintoken-1221-human
- BrainToken kajastus: https://aicoder.com/news/news-20261225-baai-braintoken-open-source-brainrosetta-mcp
- JFrog Agent Takeout kajastus: https://forethreat.com/news/jfrog-hugging-face-qwen4-gguf-agent-prompt-injection-windows-rat-dec-2026/
- Agent Takeout kokkuvõte: https://theinjection.dev/items/jfrog-agent-takeout-gguf-model/
- REFINE arXiv: https://arxiv.org/abs/2612.41101v1
