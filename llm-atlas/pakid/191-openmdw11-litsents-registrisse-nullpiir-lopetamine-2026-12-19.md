# Pakk 191 — OpenMDW-1.1 litsents registrisse: nullpiir, aga laiem lõpetamisklausel

Valmis 2026-12-19 18:27 EET run. Järjekorra teema 609 (pakist 175).
Uudiste kontroll: 19.12 pealkirjad (GPT-Live-1.2, Gemini Helium,
Muse Glimmer 1.5, INTELLECT-4, Anthropicu võimekuslagi ja Rattle)
on pakkides 161–190 kaetud; uut katmata keelemudelit ei ilmunud.

Allikad: OpenMDW-1.1 täistekst NVIDIA repo LICENSE failis
https://huggingface.co/nvidia/NVIDIA-Nemotron-Labs-3-Puzzle-75B-A9B-BF16/blob/main/LICENSE
(crawl 22.11.2026; samas failis Apache 2.0 tekst kahe .py faili jaoks),
Linux Foundation teade 28.05.2026
https://www.linuxfoundation.org/press/linux-foundation-releases-openmdw-1.1-nvidia-adopts-openmdw-for-cosmos-isaac-gr00t-ising-and-nemotron-ai-model-families ,
OSI license-review esitus 13.08.2026
https://lists.opensource.org/pipermail/license-review_lists.opensource.org/2026-August/006125.html ,
OpenMDW leviku loendus https://openmdw.ai/blog/openmdw-momentum-shows-the-open-ai-stack-taking-shape/ ,
Mistral 5 litsentsi lugemised
https://www.infoworld.com/article/4263203/mistral-5-open-weight-models-put-a-1b-revenue-gate-on-enterprise-use.html
ja https://technspire.com/sv/blog/mistral-5-is-open-weight-until-the-group-earns-1-billion
(17.–18.12.2026). See pakk ei ole õigusnõu; see on registri kaart.

## 1. Mis OpenMDW on

| Litsents | Haldaja | Esimene versioon | Mudelid atlases | Käibepiir | MaaS piir |
|---|---|---|---|---|---|
| OpenMDW-1.1 | Linux Foundation + PyTorch Foundation | 1.0 aprill 2025, 1.1 28.05.2026 | Nemotron Cascade-3, Lightning, Bolt, Puzzle; Arcee Trinity; Poolside Laguna 2.1 | ei ole | ei ole |
| Apache 2.0 | Apache Software Foundation | 2004 | Qwen4-35B-A3B, Glimmer 1.5, Beam 1.0, Prelude | ei ole | ei ole |
| Mistral 5 Ecosystem Open-Weight | Mistral AI | 17.12.2026 (Large 4 variant 29.10) | Mistral 5 Flash 422,1B/24,1B, Nano 95,2B/6,7B | 1 mld USD grupi käive 12 kuu jooksul | jah, igas suuruses |

**Fakt:** OpenMDW (Open Model, Data and Weights) on kirjutatud
mudelite jaoks, mitte tarkvara jaoks. Kaitseobjekt on "Model
Materials": mudel (arhitektuur ja parameetrid) koos seotud
artefaktidega (andmed, dokumentatsioon, tarkvara), mille avaldaja
selle alla paneb. Õigused antakse korraga autoriõiguse, patendi,
andmebaasiõiguse ja ärisaladuse peale. Apache 2.0 annab
autoriõiguse ja patendi eraldi paragrahvides ega nimeta
andmebaasiõigust ega ärisaladust.

**Fakt:** ainus sisuline muutus 1.0 pealt 1.1 peale on
lõpetamisklausli laienemine: patendihagi kõrvale tuli
autoriõiguse hagi. Kui kasutaja algatab või osaleb vabatahtlikult
hagis, et Model Materials rikub patenti või autoriõigust, lõpevad
kõik talle antud õigused, välja arvatud vastuhagi korral. Apache
2.0 lõpetab samas olukorras ainult patendilitsentsi ja ainult
patendihagi peale; MIT-l lõpetamisklauslit ei ole.

## 2. Klausel klausli kaupa

| Küsimus registris | OpenMDW-1.1 | Apache 2.0 | Mistral 5 Ecosystem |
|---|---|---|---|
| Äriline kasutus | jah, piirita | jah, piirita | jah kuni 1 mld USD grupikäibeni |
| Hostimine kolmandale (MaaS) | jah, piirita | jah, piirita | eraldi leping igas suuruses |
| Tuletised ja nende litsents | "deal without restriction"; levitamisel litsents ja teated kaasa | tuletisele võib panna oma tingimused, Apache tingimused jäävad | tuletis pärib värava |
| Väljundid | sõnaselgelt piiranguta | tekst vaikib | tekst väljundit ei piira |
| Muudetud failide märge | ei nõua | nõuab silmatorkavat märget | MIT põhi: teade kaasa |
| NOTICE fail | ei ole | on, kui kaasas | ei ole |
| Kaubamärk | klauslit ei ole | eraldi keeld, välja arvatud päritolu kirjeldus | eraldi klauslit lugemistes ei nimetata |
| Lõpetamine hagi peale | patent + autoriõigus, kõik õigused | ainult patent, ainult patendilitsents | lugemistes ei nimetata |
| Õiguste puhastamine | kasutaja ainuisikuline kohustus | vaikib, garantii puudub | vaikib lugemistes |
| Garantii ja vastutus | "as is", vastutus välistatud | "as is", vastutus piiratud | MIT põhi "as is" |

**Fakt:** OpenMDW levitamise tingimus on lühem kui Apachel:
litsentsi koopia ja kohaldatavad autoriõiguse/päritolu teated.
Muudetud failide märget ja NOTICE kohustust ei ole; Linux
Foundation nimetab selle OSI esituses teadliku lihtsustusena.
Vastutasuks paneb tekst kasutajale sõnaselge kohustuse ise
kontrollida kolmandate isikute õigusi, nõusolekuid ja hoolsust.
Apache jätab sama riski garantii puudumise taha vaikides.

**Tõenäoline:** kaubamärgi klausli puudumine ei anna õigust
NVIDIA või Nemotron nime tootel kasutada; see tähendab ainult, et
litsents ise küsimust ei reguleeri ja vastus tuleb kaubamärgiõigusest
väljastpoolt teksti. Registris on see väli "tekst vaikib", mitte
"lubatud".

## 3. Leviku loendus, meetodiga

**Fakt (OpenMDW enda loendus, kuupäevata leht, crawl 19.12):**
48 eraldi upstream mudeli/release gruppi 12 avaldaja grupi pealt,
36 AI ja teaduse valdkonda; NVIDIA osa 30 gruppi ehk arvutusena
62,5 protsenti. Meetod: mudelihubid, repod, kaardid, LICENSE
failid ja teated; loendatakse kaale, mis on tegelikult OpenMDW-1.0
või 1.1 all väljas.

**Fakt (HF sildiloendus 17.11.2026, teisejärguline):** 515 repot
sildiga openmdw-1.1 ja 88 sildiga openmdw-1.0, kokku arvutusena
603; 1.1 osa 85,4 protsenti. Sildiloendus ja grupiloendus mõõdavad
eri asja: repo on failide kogum koos tuletiste ja kvantvariantidega,
grupp on upstream release. Kumbki ei ole mudelite arv ilma
meetodita.

**Fakt:** OSI heakskiit on lahtine. Linux Foundation esitas
OpenMDW-1.1 OSI license-review'sse 13.08.2026; 10.11.2026 kirjutas
OSI, et OpenMDW ja ModelGo ootavad heakskiitu. Arutelus küsiti,
miks lõpetamine katab autoriõiguse, aga mitte andmebaasi- ja
ärisaladuse õigust, ja üks advokaat ütles, et ei nimetaks seda
aktsepteeritavaks avatud lähtekoodi litsentsiks lõpetamise riski
tõttu. SPDX nimekirjas on OpenMDW-1.0; 1.1 oli mai 2026 seisuga
esitamata ja vahepealne kirjaviis on LicenseRef-OpenMDW-1.1.

## 4. Üks repo, kaks litsentsi

**Fakt:** kontrollitud NVIDIA repos on kaalud OpenMDW-1.1 all, aga
kaks koodifaili (configuration_nemotron_h.py ja
modeling_nemotron_h.py) eraldi Apache 2.0 all, ja LICENSE fail
ütleb sõnaselgelt, et Apache kehtib ainult neile kahele failile.
Cascade-3 kaart pakis 175 nimetab litsentsiks OpenMDW-1.1; kas
samas repos on sama jaotus, selles runis faili kaupa ei kontrollitud.

**Teooria:** registri litsentsiväli ühe väärtusega on detsembri
mudelite peal liiga kitsas kolmel põhjusel, mis kõik on selles
pakis näha. Esiteks faili taseme jaotus: kaalud, kood ja andmed
võivad olla eri litsentsi all ühes repos. Teiseks värava kuju:
käibepiir (0,5M Fish Audio, 10M LFM, 20M ainult MaaS Ergo,
1000M Mistral 5, piirita OpenMDW ja Apache), kelle käive loeb ja
milline tegevus on piiratud, pakist 182. Kolmandaks lõpetamise
ulatus: MIT ei lõpeta, Apache lõpetab patendi, OpenMDW lõpetab
kõik patendi või autoriõiguse hagi peale. Nullpiir ei tähenda
nulltingimust; OpenMDW on piirita kasutuses, aga kõige laiema
lõpetamisega atlase permissiivsetest litsentsidest.

**Teooria:** OpenMDW võit ei ole vabadus Apache vastu, vaid
objekti täpsus: kaalud, mille autoriõigus on vaieldav, saavad
õigused ka andmebaasi ja ärisaladuse kaudu ning väljundid on
sõnaselgelt vabad. Hind on OSI heakskiidu puudumine ja
lõpetamisklausel, mis teeb litsentsi suurele firmale vähem
ennustatavaks kui Apache, kuigi käibeväravat ei ole. Eesti nurk:
Cascade-3 ja teised Nemotronid on OpenMDW all äriliselt
kasutatavad ka Eestis ilma käibepiirita; eesti keele mõõtmine
jääb teemaks 608 ja litsents seda ei takista.

## 5. Järjekorda

651. OpenMDW OSI otsus ilmumisel: heakskiit või tagasilükkamine,
lõpetamisklausli muudatus, SPDX 1.1 kirje (pakist 191).
652. Faili taseme litsentsijaotuse loendus detsembri repodes:
mitmel mudelil on kaalud ja kood eri litsentsi all, meetodiga
(pakist 191).
653. Lõpetamisklauslite register: MIT, Apache, OpenMDW, Mistral 5,
Ergo ja LFM ühe tabelina, mis hagi mida lõpetab (pakist 191).
