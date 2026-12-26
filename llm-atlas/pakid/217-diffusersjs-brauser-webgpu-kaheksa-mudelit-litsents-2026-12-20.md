# Pakk 217 — Diffusers.js: diffusion brauseris, kaheksa mudelit, litsents poolitatud

Kuupäev: 2026-12-20 13:57 EET run. Teema: järjekorra ülemine punkt 13,
viimaste päevade uudiste kontroll. 19.–20.12 lipulaevad on pakkides
140–216 juba kaetud; katmata jäi Hugging Face Diffusers.js (15.12.2026),
mis on sarnaste tehnoloogiate ja juurdepääsu kiht: mudel ei muutu,
muutub koht, kus ta jookseb — serveri asemel külastaja GPU.

## Kaart

| Väli | Sisu |
|---|---|
| Nimi | Diffusers.js (`@huggingface/diffusers`, preview 0.0.1-preview.1) |
| Firma / riik | Hugging Face, USA |
| Release | 2026-12-15 |
| Tüüp | brauseri inferentsiteek diffusion-mudelitele, mitte mudel ise |
| Arhitektuur | WebGPU kernelid (`@huggingface/kernels`, 257 kernelit release'i päeval), iga mudel JavaScriptis otse implementeeritud |
| Parameetrid | teegil ei ole; toetatud mudelid 1,3B (Wan 2.1) kuni Ideogram 4.6 (suurim, arv avaldamata) |
| Kontekst | ei kohaldu; üks prompt, üks väljund kutse kohta |
| Treeningandmed | ei kohaldu; kaalud laetakse Hubist autori formaadis |
| Juurdepääs / litsents | teek Apache 2.0; mudelite litsentsid eraldi, vt tabel |
| Äpid / kasutused | veebilehe demo ja rakendused ilma serveri ja API võtmeta; prompt ja väljund ei lahku seadmest |
| Huvitav omadus | konversioonisamm puudub: safetensors, GGUF, MLX ja bitsandbytes NF4 loetakse otse |
| Päritolu | Pythoni Diffusersi brauserivaste; eelkäija Transformers.js (veebruar 2023, oktoobris 2026 üle 24,5M npm allalaadimist tootja arvuna) |
| Staatus | elus, preview; API võib versioonide vahel muutuda, tootja soovitab täpse versiooni kinnitamist |
| Silt | Fakt, allikad all |

## Kaheksa mudelit

Loendusmeetod: tootja release-posti tabel, 8 perekonda, igaühel üks
vaikimisi repo. `SUPPORTED_MODELS` nimekiri on pikem (versioonid, LoRA-d,
tiny autoencoder), aga perekondi on 8.

| Mudel | Ülesanne | Formaat | Allalaadimine | Litsents |
|---|---|---|---|---|
| DreamLite | tekst pildiks | safetensors | 3,6 GB | CC BY-NC 4.0 |
| Bonsai Image | tekst pildiks | MLX 2-bit | 3,9 GB | Apache 2.0 |
| Kandinsky ImageSR 2.0 | suurendus 2x/4x | GGUF | 4,4 GB | MIT |
| Wan 2.1 1.3B | tekst videoks, kuni 5 s, 16 fps | safetensors + GGUF | 6,7 GB | Apache 2.0 |
| Qwen-Image 2.1 Turbo | pilt ja redigeerimine, 8 sammu | GGUF | 9,3 GB | Qwen research |
| Ideogram 4.6 | tekst pildiks | bitsandbytes NF4 | 9,7 GB | mitteäriline, gated |
| ACE-Step 1.5 XL Turbo | tekst muusikaks, 48 kHz stereo | safetensors | 10,8 GB | MIT |
| FLUX.3 Klein | tekst pildiks | GGUF | 13,1 GB | FLUX Kommunity License |

**Fakt:** kaheksa allalaadimist kokku on arvutusena 61,5 GB, keskmine
7,7 GB ja mediaan 8,0 GB mudeli kohta. Esimene külastus maksab selle
võrguliikluse ja brauseri vahemälu; järgmised külastused loevad
vahemälust. Serveri arve on null, aga kulu ei kao, see kolib külastaja
võrku, kettale ja GPU-le.

**Fakt:** litsents poolitab nimekirja täpselt pooleks. Selgelt
äriliselt kasutatavad on 4/8: Bonsai Image (Apache 2.0), Kandinsky
ImageSR 2.0 (MIT), Wan 2.1 baas (Apache 2.0) ja ACE-Step 1.5 (MIT).
Teine pool: DreamLite CC BY-NC, Ideogram 4.6 mitteäriline ja gated,
Qwen-Image 2.1 research-litsents, FLUX.3 Klein Kommunity License.
Apache 2.0 teek ei tee kaasa pandud kaale äriliselt vabaks; see on
sama litsentsiahela reegel mis pakis 73, ainult nüüd ühe npm paketi sees.
Lisaks on kiiruse LoRA-d (CausVid, DMD2) eraldi litsentsiga ja
mitteärilised, nii et Wan 2.1 äriline kasutus ilma CausVidita tähendab
rohkem denoising-samme.

## Kiirus: üks samm ei ole üks pilt

**Fakt (tootja mõõtmine):** üks denoising-samm MacBook Pro M4 Max peal,
Diffusers.js Chrome'i Dawn WebGPU-ga ja eksperimendilipp
`enable-unsafe-webgpu` sees, PyTorch 2.14 MPS samal GPU-l. Esimene samm
vahele jäetud, mediaan ülejäänutest; mudeli laadimine, shaderite
kompileerimine, prompti kodeerimine ja dekodeerimine väljas.

| Mudel | Üks samm, brauser | PyTorch | Suhe |
|---|---|---|---|
| DreamLite, 1024x1024 | 276 ms | 280 ms | 1,01x |
| ACE-Step 1.5 XL Turbo, 60 s laul | 593 ms | 599 ms | 1,01x |
| Kandinsky ImageSR 2.0, plaat | 3,77 s | 3,83 s | 1,02x |
| Wan 2.1 + CausVid, 33 kaadrit 480x832 | 6,63 s | 6,63 s | 1,00x |
| Qwen-Image 2.1 Turbo, 1024x1024 | 5,77 s | 6,56 s | 1,14x |
| FLUX.3 Klein, 1024x1024 | 3,56 s | 4,20 s | 1,18x |
| Bonsai Image, 1024x1024 | 2,76 s | puudub | — |
| Ideogram 4.6, 1024x1024 | 9,09 s | puudub | — |

**Fakt:** kahel mudelil PyTorch võrdlust ei ole, sest Pythoni Diffusers
ei lae Bonsai 2-bit MLX kaale ja Ideogrami NF4 jookseb ainult Ideogrami
enda koodis CUDA või ROCm peal. Brauser on siin ainus tee, mitte kiirem tee.

**Arvutusena** täisgenereerimise denoising-aeg vaikimisi sammudega:
DreamLite 4 sammu umbes 1,1 s; ACE-Step 8 sammu umbes 4,7 s 60-sekundilise
laulu kohta; Bonsai 4 sammu umbes 11,0 s; Wan CausVidiga 4 sammu umbes
26,5 s umbes 2-sekundilise klipi kohta; Qwen-Image Turbo 8 sammu umbes
46,2 s; FLUX.3 Klein 16 sammu umbes 57,0 s; Ideogram 4.6 12 sammu umbes
109,1 s. Ilma laadimise ja dekodeerimiseta. Pealkirja 1,18x on ühe sammu
suhe lipulaevriistvaral eksperimendilipuga; tavakasutaja masinal ja ilma
liputa on arvud mõõtmata.

**Tõenäoline:** tootja ise märgib, et väikesed vahed võivad olla
jooksudevahelise kõikumise sees (Wan: brauser 6,61/6,65 s, PyTorch
6,72/6,55 s, kumbki võitis ühe võrdluse). Aus lugemine: brauser on
Pythoniga samas klassis, mitte sellest ees. See ongi uudis — varem oli
brauser mitu korda maas.

## Piirangud, mis on arhitektuuris sees

- **Fakt:** ainult kureeritud nimekiri. `from_pretrained` laeb ainult
  `SUPPORTED_MODELS` reposid, igaüks seemnega Pythoni vastu kontrollitud.
  Sama arhitektuuri teine checkpoint ei lähe läbi. Avatus on siin
  kontrollitud loend, mitte vaba laadimine.
- **Fakt:** brauser ei ütle GPU mälu suurust. `checkAvailability`
  kontrollib enne allalaadimist ja CPU offload hoiab korraga üht
  komponenti GPU-l, aga suurimad mudelid vajavad tootja sõnul
  tippklassi GPU-d.
- **Fakt:** üks väljund kutse kohta, üks kutse korraga pipeline'i kohta.
  Partiid ja paralleelsust API-s ei ole.
- **Fakt:** WebGPU nõutav, soovitus Chrome või Edge. Kiireimad kernelid
  vajavad eksperimendilippu; ilma selleta töötab, aga aeglasemalt,
  aeglustuse suurus avaldamata.
- **Fakt:** seemned vastavad PyTorchi omadele, LoRA-d, schedulerid,
  CPU offload, elav eelvaade tiny autoencoderiga, progress ja
  katkestamine `AbortSignal` kaudu on olemas. API kuju kopeerib Pythonit.

## Eesti nurk

**Fakt:** eesti keelt üheski kaheksas mudelis ega teegi dokumentatsioonis
nimetatud ei ole. Pildi- ja muusikamudelite puhul on küsimus kahekordne:
kas eesti prompti mõistetakse ja kas pildile kirjutatud eesti tekst
(õ, ä, ö, ü, käändevormid) tuleb õige. Kumbki on mõõtmata.

**Teooria:** brauseri tee muudab eesti katse odavaks samal viisil nagu
kohalik GGUF pakis 43: üks lehekülg, seeme fikseeritud, 20 eesti prompti
ja 20 plakatiteksti, hind ainult allalaadimine. Protokoll järjekorda.

## Miks oluline

**Teooria:** see on juurdepääsu kihi kolmas vorm pakkide 166, 179 ja 215
kitsaste mootorite kõrvale. ds4 ja chonk.cpp optimeerivad ühe mudeli
ühele masinale; Diffusers.js optimeerib kaheksa mudelit igale
veebilehele, aga nimekirja ja litsentsi hinnaga. Register vajab mootori
kaardile lisaks toetatud mudelite arvule ka välju: laadimisloend avatud
või kureeritud, allalaadimise suurus GB, äriliselt puhaste osakaal
(4/8), eksperimendilipu nõue ja ühe väljundi piirang. Mudeli kaardile:
brauseris jooksutav või mitte, formaat ja litsents eraldi real, sest
sama mudel võib olla Apache baasiga ja mitteärilise kiiruse-LoRA-ga.

## Allikad

- Hugging Face release-post 2026-12-15: https://hf.yi-lab.net/blog/diffusersjs
- Sõltumatu audit, allalaadimised ja piirangud: https://dev.to/tomtoptomtop/auditing-hugging-face-diffusersjs-36-131-gb-downloads-webgpu-reality-and-4-catch-22s-inside-3df4
- Litsentside ja mudelite ülevaade: https://framesfield.com/wire/2026-12-16-huggingface-diffusers-js-webgpu
- Uudiste kontroll 20.12: https://ai.info/daily/2026-12-20 ja https://nhip.verai.vn/en/2026-12-20
