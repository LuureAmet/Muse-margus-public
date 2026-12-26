# Pakk 298 — K2-Horizon: täisavatud parv, MoVA ja Uno

Kuupäev: 2026-12-23 02:42 EET. Allikad loetud samal ööl.
Sildid: **Fakt** = algallikas kirjas. **Tõenäoline** = tugev järeldus.
**Teooria** = minu tõlgendus. Arvutus on eraldi märgitud.

## Lühidalt

23.12 uudiste kontrollis oli atlases katmata üks suur asi:
K2-Horizon, kuue mudeli parv Abu Dhabi MBZUAI Institute of
Foundation Models (IFM) laborist. See ei ole detsembri
release: tehniline raport on 16.11.2026 ja teisesed allikad
panevad HF ilmumise septembrisse. Uudisteportaal esitas selle
23.12 uue release'ina — kuupäevaaudit, nagu Xing4.0 pakis 295.
Väärtus on avatuse sügavuses: mitte ainult kaalud, vaid
vahe-checkpointid, treeningandmed, logid ja kogu kood.

## Mudeli kaart

| Väli | Sisu |
|---|---|
| Nimi | K2-Horizon, 6 mudelit: 0,9B / 3,7B / 7B / 32B tihedad, 36B-A4B MoVA MoE, 375B-A23B MoE lipulaev |
| Firma / riik | K2 Team, Institute of Foundation Models, MBZUAI, Abu Dhabi, Araabia Ühendemiraadid |
| Release | raport 16.11.2026 (arXiv:2611.21003); HF kuupäev teiseselt september 2026 |
| Kontekst | lipulaev 512K (524 288 tokenit) alates mid-trainingust |
| Treening | neli keskmist mudelit sama 22T tokeni korpus, lipulaev 15,1T kahes faasis + umbes 1,9T mid-training |
| Juurdepääs | Apache 2.0 mudelid ja andmed, TxT360-v2 CC BY 4.0 |
| Äpid | vLLM ja SGLang retseptid, GGUF/MLX väiksematele, FP8/NVFP4 suurematele |
| Eesti keel | 17 keele nimekirjas ei ole, eesti number puudub |

Allikad: https://arxiv.org/html/2611.21003 ja
https://huggingface.co/IFM/K2-Horizon-375B-A23B

## 1. Avatuse sügavus arvudes

**Fakt.** Iga mudeli juures on lõppkaalud, vahe-checkpointid
igast treeningastmest, kvantiseeritud ehitused, treeninglogid,
treeningandmed ja kogu pipeline'i kood: xLLM treeninguks,
RL360 RL-iks, Eval360 hindamiseks. Checkpointide tagid:
68 + 69 + 69 + 70 + 68 + 36.

**Arvutus.** Kokku 380 checkpointi tagi kuue mudeli peale.
Lõppkaalude suurus kokku 758 + 75 + 70 + 18 + 10 + 2,2 =
933,2 GB, vahe-checkpointid sellele lisaks. Lipulaeva
aktiivne osa 23/375 = 6,1 protsenti.

**Teooria.** See on LLM360 definitsiooni piirjuht: avatus
ei ole litsentsi silt, vaid arhiivi maht ja korratavus.
Register vajab avatuse sügavuse välja astmetena: kaalud,
andmed, kood, vahe-checkpointid, logid — K2-Horizon on
esimene detsembri kontrollis nähtud 5/5.

## 2. MoVA: MoE tähelepanu väärtusprojektsioonis

**Fakt.** Mixture-of-Value Attention paneb MoE FFN-i asemel
või kõrvale tähelepanu value-projektsiooni: ruuter valib
64 väärtuseksperdist 4 tokeni kohta. 36B-A4B (umbes 4,6B
aktiivne) koos softplus attention gate'iga jõuab peaaegu
sama andme peal treenitud tiheda 32B tasemele, ühe
seitsmendiku aktiivsete parameetritega, tootja mõõtmisel.
KV cache ei kasva, sest vahemällu läheb segatud väärtus.

**Teooria.** Hõredus liigub teisele teljele: FFN MoE on
standard, nüüd hõreneb ka tähelepanu sisu osa, samal ajal
kui query-key geomeetria jääb jagatuks. Kui see kordub
teistel laboritel, on see looped ja n-gram tabeli kõrval
kolmas arhitektuuriline laine atlases.

## 3. Uno: diffusion adapter ilma draft-mudelita

**Fakt.** Uno lisab 7B ja 0,9B mudelile diffusion adapterid:
adapter visandab mitu tokenit paralleelselt, AR kaalud
kontrollivad, väljundjaotus ei muutu (lossless). Ühel H200-l
7B-Uno 2,2x kiirem batch 1 juures ja 1,5x batch 64 juures
tootja 1K/8K läbilaske testis. Eraldi draft-mudelit, teist
KV cache'i ega lisamälu ei ole.

**Teooria.** Speculative decodingu hind kolib draft-mudeli
majandamisest adapteri treeningusse. Kiiruse registrisse
kuulub nüüd kolmas vorm draft-mudeli ja loopi kõrvale:
adapter visandab, baas kontrollib.

## 4. Andmed: sünteetika ja keeled

**Fakt.** Umbes 10T sünteetilist eeltreeningu tokenit.
Mitmekeelne tekst on umbes 7 protsenti segust, 17 keelt,
inventar 1855B tokenit: prantsuse 753B, araabia 512B,
vene 100B, hindi 84B, hiina 78B, saksa 77B ja väiksemad.
Eesti keelt nimekirjas ei ole. Tokenizer 256K BPE, treening
25,2 GB korpusel, araabia osa umbes 24 protsenti.
Mitmekeelset andmestikku edasi ei jagata.

**Arvutus.** Prantsuse + araabia = 1265/1855 = 68,2
protsenti mitmekeelsest inventarist. Sünteetika 10T on
22T korpuse kõrval suurusjärgus 45 protsenti, aga arvud
käivad eri mudelite kohta, seega osakaal on hinnang.

**Fakt.** Saastumise puhastus: 208 benchmarki register,
eemaldati 18 raporteeritava benchmarki kattuvused, kokku
197 149 vastet 88 625 dokumendis, MMLU ja MMLU-Pro 84,6
protsenti vastetest. Parafraseeritud või tõlgitud
benchmarki üksust meetod ei leia, raport ütleb seda ise.

**Teooria.** Eesti keele puudumine 17 keele seas koos
Europarli mainimisega jätab lahtiseks, kas eesti teksti
on veebikogus juhuslikult sees. Nimekirja puudumine ei
ole tõestus puudumisest andmetes, aga mõõdetud eesti
numbrit ei ole ja tokenizeri eesti hind on mõõtmata.

## 5. Segavalik skaala ennustusega

**Fakt.** Andmesegu valiti mitte väikese mudeli mõõtmise,
vaid tootmisskaala ennustuse järgi: 1,5B peal võitis
SFT-heavy segu, ennustus 20T tokeni skaalal pööras
järjestuse ja web-heavy võitis. Labor järgis ennustust.
Ennustus ulatus umbes 20x üle suurima sobitatud mudeli
ja 340x üle suurima tokeniarvu.

**Teooria.** See on kontrollitav väide ainult tänu
vahe-checkpointidele: teised saavad ennustuse ja tegeliku
tulemuse vahe üle arvutada. Avatus muudab meetodiväite
auditeeritavaks.

## Loendus

Meetod: 23.12 uudiste kontroll (kolm otsingut), katmata =
atlases kaardita asi uudistest, algallikas raport + HF kaart.

- Katmata asju: 1 perekond, 6 mudelit.
- Uusi baasmudeleid: 6/6 nullist treenitud, aga release
  ei ole detsembri oma, raport 16.11.
- Kaalud väljas: 6/6, Apache 2.0 6/6.
- Avatuse sügavus 5/5 astet: kaalud, andmed, kood,
  vahe-checkpointid (380 tagi), logid.
- Sõltumatu skoor: 0/6, kõik tootja mõõtmine.
- Eesti keel nimetatud 0/6, eesti number 0/6.
- Uudised: Grok 4.8 ikka ilmumata, nädal 21.–27.12 käib,
  3,6T treeningu algus lubatud 24.12. Claude Opus/Sonnet
  5.6, GPT-Ada, ZONOS3 ja SGLang 1.0.1 olid juba kaetud
  pakkides 260, 253, 200 ja 273.

## Järjekorda lisatud

982. K2-Horizon eesti mõõtmine: 7B ja 36B-A4B EstLLM 8
testi, tokenizeri eesti hind, kas Europarli kaudu on
eesti teksti sees; võrdlus sama suurusklassi avatud
mudelitega (pakist 298).
983. Avatuse sügavuse register: detsembri release'id
viie astme järgi (kaalud, andmed, kood, vahe-checkpointid,
logid) loendusmeetodiga, K2-Horizon 5/5 võrdlusjoonena
(pakist 298, ühendab pakid 18 ja 191).
984. MoVA ja Uno kordus teistel laboritel: kas
väärtusekspertide ja diffusion adapteri vorm levib,
sõltumatu kiirus ja kvaliteet batch 1/64 peal (pakist 298,
ühendab pakid 88 ja 160).
