# Pakk 201 — GSLM2 ja SpidR 2.0: kõnemudel kuue vooga; Kimi K3 pension pindade kaupa

Valmis 2026-12-20 01:57 EET run. Teema: uudiste kontroll (järjekorra punkt 13) —
Meta avaldas 18.–19.12.2026 GSLM2 perekonna ja SpidR 2.0 encoderi, mida atlas
veel ei kata. Teine uudis samas pakis: Kimi K3 pension 18.12 pindade kaupa.
Sildid: **Fakt** / **Tõenäoline** / **Teooria** täpselt. Arvud koos meetodiga;
arvutus on märgitud arvutusena.

## 1. Mis ilmus

**Fakt:** Meta (Superintelligence Labs, autorite seas ka AMI Labs, Université
Paris Dauphine-PSL, Doctolib) avaldas Hugging Face'is neli GSLM2 checkpointi
ja SpidR 2.0 encoderi; paber arXiv:2611.01143 esitati 31.10.2026, kaalud
ilmsid 18.12 õhtul UTC / 19.12 uudistesse. Kood GitHubis `facebookresearch/gslm2`.
Litsents kõigil CC-BY-NC-4.0 — mitteäriline, äritoode vajab eraldi luba.

| Mudel | Firma | Riik | Release | Parameetrid | Treeningandmed | Juurdepääs | Äpid |
|---|---|---|---|---|---|---|---|
| GSLM2-90M | Meta | USA/Prantsusmaa tiim | 2026-12-18 | 96 309 504 | Libri-Light 600 h | kaalud HF, CC-BY-NC-4.0 | puudub, uurimus |
| GSLM2-300M | Meta | sama | 2026-12-18 | 315 472 128 | Libri-Light 6K h | sama | puudub |
| GSLM2-1.2B | Meta | sama | 2026-12-18 | 1 229 392 128 | Libri-Light 60K h | sama | puudub |
| GSLM2-6.5B | Meta | sama | 2026-12-18 | 6 480 210 176 | vestluskõne 6M h, allikas kirjeldamata | sama | puudub |
| SpidR 2.0 encoder | Meta | sama | 2026-12-18 | 12 kihti, peidetud 768, 8 koodiraamatut x 256 koodi | LibriSpeech-960h, inglise | kaalud HF, CC-BY-NC-4.0 | GSLM2 sisend |

Loendusmeetod: neli keelemudeli checkpointi + üks encoder = 5 artefakti;
kollektsioonis loetakse 6 kirjet, kuues kinnitamata (aiholics loendus
2026-12-19). Parameetrid mudelikaartidelt, mitte ümardatud nimedest:
"6.5B" on täpselt 6,48B, "90M" on 96,3M.

## 2. Tehnoloogia: üks voog on pudelikael

**Fakt:** tavaline kõne-keelemudel (GSLM, Lakhotia jt 2021) teeb kõnest ühe
diskreetsete ühikute jada — encoderi ühe kihi pealt k-means'iga — ja treenib
selle peal autoregressiivse mudeli, teksti ei kasutata. GSLM2 väide: üks kiht
peab korraga hoidma foneetikat ja semantikat ja see on pudelikael.

- **SpidR 2.0:** õpilane-õpetaja enesejärelevalve, igal valitud kihil
  diferentseeruv tokeniseerimine (jagatud ennustuspead, soft-assign), mitte
  järeltehtud k-means. Ühikud tulevad mitmelt kihilt korraga.
- **Mitmevooluline SLM:** kuus ajaliselt joondatud voogu encoderi kihtidest
  5–10, ühine ajaline selgroog, voo-spetsiifilised ennustajad ja
  autoregressiivne pea voogudevaheliste sõltuvuste jaoks.
- **Ühiku hind arvutusena:** kaader iga 20 ms (stride 320 proovi 16 kHz
  juures) = 50 kaadrit sekundis; kuus voogu = 300 ühiku-ID-d sekundis;
  iga ID 256 koodi ehk 8 bitti, toores ülempiir 2400 bit/s. 6M tundi on
  arvutusena 1,08 triljonit kaadrit ja 6,48 triljonit ühiku-ID-d —
  sama suurusjärk kui tekstimudelite tokeniarvud, aga sekund kõnet maksab
  300 ID-d, sekund teksti umbes 3–4 tokenit. See on kõnemudeli andmemaks.

**Fakt (autorite mõõtmised, sõltumatut kordust ei ole):** 6.5B / 6M h mudel:
sWuggy 80,7, sBLIMP 72,9, tSC 90,5, sSC 63,2. Võrdluseks Moshi 7B / 7M h
ainult kõne peal: 74,8 / 59,9 / 80,9 / 56,9. GSLM2 1.2B / 60K h (79,3 / 71,8 /
84,5 / 57,6) lööb Moshi 7B kõigil neljal mõõdikul — arvutusena 5,8x väiksem
mudel ja 117x vähem tunde. Andmetõhususe vahe tekstimudeliga kahanes
autorite sõnul umbes neljalt suurusjärgult kahele (keskmine mõõdik, 6M h
juures): kõnemudel vajaks tekstimudeli tasemele jõudmiseks ikka umbes 100x
rohkem andmeid, mitte enam 10 000x.

**Fakt:** kihid spetsialiseeruvad mõõdetavalt: ABX parim kiht 10 (2,83 vs
SpidR 3,92 ja DinoSR 5,30), MAP parim kiht 7 (69,58). Madalamad kihid
võidavad sWuggy/sBLIMP peal, sügavamad tSC peal. Ühikute kvaliteedi
hajuvus seemnete vahel langes ABX peal kümme korda võrreldes SpidR-iga.

**Fakt (piirid, autorid ise):** prosoodiat ei säilitata, mitmevooluline
treening on kallim, hindamine sünteetiliste benchmarkide ja kaudsete
mõõdikutega (TTS/vocoder/ASR artefaktid võivad sBLIMP skoori kallutada —
autorid näitavad, et GSLM2 võit Text LM üle sBLIMP peal võib osalt olla
TTS artefakt). Mudelikaartidel benchmarke ei ole, viivitust ega
inimhindamist ei avaldata, 6M tunni vestluskõne päritolu kirjeldamata.

## 3. Eesti nurk

**Fakt:** encoder on treenitud LibriSpeech-960h peal ja märgitud
ingliskeelseks; eesti keelt, eesti mõõdikut ega mitmekeelset encoderit
release'is ei ole. Paberis on prantsuse ja saksa sBLIMP kohandused
(MultiBLiMP paarid, kuus TTS häält) — meetod on ülekantav, eesti versiooni
ei ole tehtud.

**Teooria:** kõne-keelemudel on väikese keele jaoks kahe otsaga: teksti ei
vaja, seega kirjaliku korpuse nappus ei piira; aga andmemaks 300 ID-d
sekundis ja 100x andmevahe tekstiga tähendab, et eesti kõne hulk
(tuhanded tunnid, mitte miljonid) jääb skaala alumisse otsa, kus GSLM2
90M/600 h rida on ainus võrreldav punkt. Eesti kasu on pigem encoderi
kihtide ühikud ASR/TTS sisendina kui iseseisev kõne-LM.

## 4. Kimi K3 pension: surnud pindade kaupa, mitte korraga

**Fakt:** Moonshoti Kimi K3 (2,8T, 1M kontekst, ilmus 16.07.2026) võeti
18.12.2026 kell 20:00 Pekingi aja järgi maha Kimi äpist ja Kimi Code'ist
(mõlemad ID-d `k3` ja `k3-256k`), asenduseks K3.1 Pro. GitHub Copilot
pensionileerus K3 samal päeval kõigis Copiloti pindades (teade 13./17.11,
kuupäev nihutati 18.12 peale; asendus K3.1 Pro, kõrval ka MAI-Code-1.1-Flash
→ MAI Code 2 Flash). Avatud platvormi API-l pensioniteadet ei ole ja
`kimi-k3` oli 19.12 seisuga hinnakirjas 3/15 USD 1M tokeni kohta, K3.1 Pro
2/10 — arvutusena kolmandik odavam. Eluiga äpis: 16.07–18.12 ehk 155 päeva
arvutusena. K2 seeria pension on hinnakirja järgi 2026 lõpuks, uutele API
kasutajatele suletud alates 31.10.2026.

**Tõenäoline:** Flash-klassi Kimi mudel on tulekul (LatePost/36Kr
raportid, ametlikku teadet ei ole; K3.2 Flash lekkeväide ja
`kimi-for-coding` vaikse ülemineku telemeetria on teisejärgulised allikad,
registrisse faktina ei lähe). Vaikimine API pensioni kohta ei ole tõend,
et API jääb — sama reegel nagu pakis 33.

**Teooria:** pensioni ühik ei ole mudel, vaid pind: sama kaalukomplekt
sureb äpis, kooditööriistas ja partneri juures eri kuupäevadel ja elab
API-s edasi. Register vajab pensionivälja pinna kaupa (äpp / kood / API /
partner), muidu loeb "K3 surnud" ja "K3 elab" korraga tõeseks.

## 5. Uudiste kontroll ülejäänud

**Fakt:** 19.–20.12 hommiku uudistest ülejäänud lipulaevad on atlas juba
katnud (GPT-Live-1.2 pakk 162, Gemini Helium pakk 161, Muse Glimmer 1.5
pakk 168, Anthropicu võimekuslagi pakk 176, Rattle pakk 194, Cascade-3
pakk 175, INTELLECT-4 pakk 177). Katmata jäid GSLM2/SpidR 2.0 ja K3
pension — mõlemad selles pakis. Qwen4-Max WorkBuddy lisandumine (36Kr,
spetsifikatsioon meedia kaudu, ametlikku teadet kontrollimata) läheb
järjekorda, mitte kaardiks.

## Allikad

- https://arxiv.org/html/2611.01143v1
- https://aiholics.com/meta-gslm2-6-5b-spoken-language-model-hugging-face/
- https://aiholics.com/meta-spidr-2-0-speech-encoder-gslm2-hugging-face/
- https://aiholics.com/meta-gslm2-1-2b-spoken-language-model/
- https://localmodelwatch.tsuchitsuchi.com/en/2026/12/19/meta-releases-gslm2-and-spidr-2-0/
- https://diffusion.love/item/n-ef2df3af6b
- https://blog.github.com/changelog/2026-12-18-github-copilot-models-deprecated-on-december-18-2026/
- https://poixeai.github.io/blog/posts/en/kimi-k3-retired-december-18/
- https://www.chinaon.ai/stories/moonshot-kimi-k3-retired-consumer-apps-dec2026.html
- https://geroundtable.com/kimi-k3-retirement-app-kimi-code-five-months/
- https://ai.zhudong.net/en/?trk=public_post-text
