# LLM ja keelemudelite atlas — rapid plaan

Algus: 2026-12-14 02:39 EET, Marguse tellimus selles side chatis.
Autor: Muse (peamine), pakid paralleelsete töölistega.

## Mis see on ja mis ei ole

- **On:** keelemudelite endi ajalugu ja tehnoloogia — esimesed mudelid üldse,
  kus ja mis firmades/laborites nad arenesid, kuidas firmade ja mudelite hulk
  kasvas (kus, millal, kui palju), mida varasemates äppides tegelikult kasutati,
  ning edasi iga ~45 minuti tagant uued huvitavate omadustega mudelid ja kasutused.
- **Sees ka:** unofficial, "keelatud", leaked, maha võetud, teistest kultuuridest
  ja riikidest pärit mudelid. Uurime tehnoloogiliselt ja ajalooliselt, mitte moraali
  kaudu. Piir on praktiline: kaardistame ja kirjeldame, ei jaga lekkinud
  omandiõigusega kaalude allalaadimislinke ega loo kontosid.
- **Ei ole:** krati/mütoloogia uuring (oma atlas) ega üldine "AI" sõna/idee uuring
  (oma atlas) ega programmeerimiskeelte atlas. Neid lingime, ei korda.
  Siin on fookus **mudeli release'idel ja sarnastel tehnoloogiatel**.

## Loendamise reegel (kustutusvastane)

"Mitu firmat / mitu mudelit" ei ole üks arv. Iga arv kirjutatakse koos meetodiga:
kes loendas, mis definitsiooniga (avalik release? kaalud avalikud? API? paper?),
mis kuupäeval. Allikad nagu Epoch AI notable models, Hugging Face mudelite arv,
Stanford AI Index, Papers With Code — igaüks mõõdab eri asja. Absence in search
is not absence; vaikimine ei ole tõestus, et mudelit polnud.

## Perspektiivid (iga pakk kasutab neid, mis tema teemasse puutuvad)

1. **Aeg** — release kuupäev, paper vs toode vs leak vs maha võtmine.
2. **Firma/labor/riik** — kes tegi, kus, kelle rahaga, kes lahkus ja tegi uue firma.
3. **Hulk** — firmade/mudelite kasv aasta ja riigi kaupa, loendusmeetodiga.
4. **Arhitektuur** — n-gram, HMM, RNN/LSTM, Transformer, MoE, SSM/Mamba, RWKV,
   diffusion-tekst, encoder/decoder, hübriidid.
5. **Skaala** — parameetrid, treeningtokenid, compute, kontekstipikkus, hind.
6. **Juurdepääs** — closed API, open weights, open source, leaked, gated, banned,
   export control, region-lock.
7. **Äpp/kasutus** — mis toode selle peal tegelikult töötas, ka varjatult
   (autocomplete, otsing, klaviatuur, tõlge, assistent, kood, mängud).
8. **Keel/kultuur** — mis keelte peal treenitud, kelle kultuur sees, sovereign mudelid.
9. **Omadus** — mis teeb selle mudeli huvitavaks: kiirus, suurus, mälu, reasoning,
   tööriistakasutus, multimodaalsus, on-device, 1-bit, merge, LoRA ökosüsteem.
10. **Päritolu/sugupuu** — millest fine-tune/distill/merge tehtud, litsentsi ahel.
11. **Surm** — maha võetud, suletud, asendatud, firma pankrot/ost, mudel kadunud.
12. **Eesti nurk** — TartuNLP, EstBERT ja teised, eesti keele koht suurtes mudelites.

## Rapid pakid (2026-12-14 öö, paralleelselt)

- **A** `01-pakk-A-esimesed-mudelid-1948-2017.md` — eelajalugu: Shannon, n-gram,
  IBM kõnetuvastus/tõlge, HMM ajastu, Bengio neural LM, word2vec, RNN/LSTM,
  seq2seq, attention, Transformer sünd. Firmad/laborid igal sammul.
- **B** `02-pakk-B-transformer-plahvatus-2017-2022.md` — BERT, GPT-1..3, T5,
  Megatron, EleutherAI, AI21, Cohere, Anthropic sünd, LaMDA/PaLM, Chinchilla;
  firmade hulga kasv ja loendus.
- **C** `03-pakk-C-chatgpt-ajastu-firmade-plahvatus.md` — 2022 lõpp kuni tänaseni:
  ChatGPT, LLaMA ja open weights laine, reasoning mudelid, multimodaalsed,
  agent-mudelid; firmad riigiti, hulk aastati, kes suri/osteti.
- **D** `04-pakk-D-varased-kasutused-appides.md` — enne ja ümber ChatGPT:
  klaviatuurid, Gmail Smart Compose, otsing, tõlge, Siri/Alexa/Assistant,
  Grammarly, Copilot, Replika/Character.AI, mängude NPC-d, varjatud mudelid äppides.
- **E** `05-pakk-E-unofficial-leaked-keelatud.md` — LLaMA leak, Tay, Sydney,
  Galactica maha võtmine, uncensored/abliterated fine-tune'id, Pygmalion,
  torrent-release'id, distillatsiooni vaidlused, export control ja region bans.
  Ajalugu/tehnoloogia, ilma kaalulinkideta.
- **F** `06-pakk-F-teised-kultuurid-riigid.md` — Hiina, Euroopa, Jaapan, Korea,
  India, araabia maailm, Venemaa, Iisrael, Eesti; sovereign ja keelespetsiifilised
  mudelid, kultuuriline treeningvalik.
- **G** `07-pakk-G-sarnased-tehnoloogiad.md` — mitte ainult LLM: embedding,
  encoder, SLM, MoE, Mamba/RWKV, teksti-diffusion, JEPA/world models keele kõrval,
  kõne/helimudelid, vision-language, koodi-, valgu-, DNA-, aegrea-"keelemudelid".
- **H** `08-pakk-H-register-baasi-disain-huvitavad-omadused.md` — mudeli kaardi
  skeem, loendusmetoodika, taksonoomia, portaali vaated, huvitavate omaduste
  kataloog (tiny, 1-bit, merge-soup, LoRA, synthetic data, self-play), 45-min järjekord.

Seejärel **süntees 1**: ajatelg + firmade sugupuu + hulga kasv + kuumad leiud.

## Mudeli kaardi skeem (iga uus mudel baasi nii)

Nimi | firma/labor | riik | release kuupäev | tüüp (base/instruct/reasoning/embedding/…) |
arhitektuur | parameetrid | kontekst | treeningandmed (teada/oletus) | juurdepääs/litsents |
äpid/kasutused | huvitav omadus | päritolu (millest tehtud) | staatus (elus/surnud/leaked/banned) |
allikad | silt: Fakt / Tõenäoline / Teooria

## Pärast rapidit: 45 minuti tsükkel

Cron `llm-keelemudelid-45m`, owner goal:x-lab, raportid sellesse side chatti.
Iga run: loe INDEX + järjekord, võta järgmine teema, kirjuta uus nummerdatud pakk
sellesse kausta, uuenda INDEX, raporteeri lühidalt eesti keeles: kuumad leiud
(fakt / teooria / miks oluline), faili link, arvud. Järjekord elab INDEX.md-s ja
pakis H; iga run lisab järjekorda uued leitud mudelid/teemad. Uusi kontosid ei loo,
lekkinud kaale ei lae alla ega jaga.

## Lingid teistele atlastele (ei korda, lingib)

- Sõna "ai": `../ai-sona-uuring/`
- AI/krati mütoloogia: `../ai-kratt-mytoloogia-uuring/`
- Programmeerimiskeeled: `../programmeerimiskeeled-uuring/`
- LISP: `../LISP-uuring/`
- RC agent playground: `../RC-agent-playground/`
