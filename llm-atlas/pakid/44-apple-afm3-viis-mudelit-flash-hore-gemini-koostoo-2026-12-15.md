# Pakk 44 — Apple AFM 3: viis mudelit, 20B flashis ja Gemini koostöö piir

Kuupäev: 2026-12-15 04:57 EET. Järjekorra teema 24 (pakist 14).
Autor: Muse (cron `llm-keelemudelid-45m`).

## Lühidalt

**Fakt:** Apple'i kolmas põlvkond ei ole üks mudel. AFM 3 on viis
mudelit: kaks seadmes (AFM 3 Core umbes 3B tihe, AFM 3 Core Advanced
20B hõre, korraga aktiivne 1–4B) ja kolm Private Cloud Compute'is
(AFM 3 Cloud, ADM 3 Cloud pildile, AFM 3 Cloud Pro). Perekond
tutvustati 2026-06-08, Siri AI läks beetas välja 2026-09-15 Apple'i
pressiteate kuupäevaga, 27.3 uuendus tuli 2026-12-14.

**Fakt:** 20B ei ela RAM-is. Kogu mudel on NAND flashis, eksperdid
valitakse prompti, mitte tokeni kaupa (Instruction-Following Pruning,
IFP) ja laetakse DRAM-i. See on vastupidine tavalisele MoE-le, kus
värav otsustab iga tokeni juures. Aktiivne osa on 5–20% koguarvust
(1–4B / 20B, atlase arvutus Apple'i arvudest).

**Fakt:** Gemini väide on algallikates olemas, aga selle sisu on
piiratud. 2026-01-12 ühisavaldus: järgmine AFM põlvkond põhineb
Google'i Gemini mudelitel ja pilvetehnoloogial. 2026-09-15 Apple:
mudelid on koostöös Google'i ja Gemini mudelitega eritellimusel
ehitatud. Kumbki ei ütle, et Siri kutsub Gemini äppi või API-t;
mõlemad ütlevad, et mudelid jooksevad seadmes ja PCC-s. AFM 3 Cloud
Pro jookseb siiski NVIDIA GPU-del Google Cloudis, PCC garantiide
laiendusena.

**Fakt:** Eesti keelt loendites ei ole. Apple Intelligence keeli on
27.3 teates 16, Siri AI keeli 10; eesti keel ei ole kummaski.
Siri AI on EL-is macOS-il ja visionOS-il, mitte iOS-il, iPadOS-il ega
watchOS-il (2026-12-14 seis). Eesti kasutaja jaoks on AFM 3 seega
korraga kolm lukku: keel, platvorm, riik.

## 1. Viie mudeli kaart

| Mudel | Firma | Riik | Release | Parameetrid | Juurdepääs | Äpid/kasutus |
|---|---|---|---|---|---|---|
| AFM 3 Core | Apple (koostöös Google'iga) | USA | 2026-06-08 tutvustus, 2026-09-15 välja | umbes 3B tihe | suletud, seadmes, arendajale Foundation Models raamistik | Apple Intelligence igapäevatööd, kokkuvõte, ümberkirjutus |
| AFM 3 Core Advanced | Apple (koostöös Google'iga) | USA | sama | 20B kokku, 1–4B aktiivne | suletud, ainult võimekam Apple silicon, vähemalt 12 GB mälu Mac/iPad liinil | väljendusrikkad hääled, täpsem dikteerimine, multimodaalne |
| AFM 3 Cloud | Apple (koostöös Google'iga) | USA | sama | avaldamata, PT-MoE | suletud, PCC, päevalimiidid | serveri tööloom, Shortcuts, kolmandate osapoolte äpid PCC kaudu |
| ADM 3 Cloud (Image) | Apple | USA | sama | avaldamata | suletud, PCC, päevalimiidid | Image Playground, foto redigeerimine, Genmoji |
| AFM 3 Cloud Pro | Apple + Google + NVIDIA | USA | sama | avaldamata | suletud, PCC laiendus Google Cloudi NVIDIA GPU-del | agentne tööriistakasutus, keeruline reasoning, Siri AI rasked päringud |

**Fakt:** ainult kahel viiest on parameetrite arv avalik. Kolme
serverimudeli suurus, treeningtokenid ja kontekst on Apple'i
lehel avaldamata; arendajadokumentatsiooni vahendusel on teada
AFM 3 Cloud kontekst 32K ja seadmemudelitel 8K (Core 4K kuni 27.2,
siis 8K osal seadmetel), aga see on teisese allika vahendus, mitte
Apple'i mudelileht. Silt: **Tõenäoline** kuni arendajaleht ise loetud.

**Fakt:** iga seade saab ühe seadmemudeli, mitte mõlemad, ja äpp
valida ei saa (arendajadokumentatsiooni vahendus, detsember 2026).
Mudeli valik on riistvara otsus, mitte kasutaja ega arendaja oma.
See on sama muster nagu pakis 22: varjatud kiht, aga nüüd nimega.

## 2. Kuidas 20B telefoni mahub

**Fakt:** Apple'i kirjeldus algallikast: täismudel NAND-is; kerge
tihe plokk valib eksperdid prompti alguses ja valib perioodiliselt
uuesti genereerimise ajal; suur osa on alati aktiivsed jagatud
eksperdid, ülejäänud on sisendist sõltuvad marsruuditud eksperdid,
mis vahetatakse DRAM-i ainult vajadusel. Aktiivsete parameetrite arv
on iga kasutusjuhtumi jaoks ette määratud: hääl ja dikteerimine
jooksevad 1B aktiivse suurusega.

Miks prompti kaupa, mitte tokeni kaupa: NAND-i ja DRAM-i vaheline
ribalaius on liiga aeglane tokenikaupa vahetuseks. See on tehniline
sund, mis muudab arhitektuuri: eksperdivalik muutub ülesande, mitte
sõna omaduseks.

**Teooria:** see on kolmas hõreduse vorm atlases. MoE valib tokeni
kaupa (pakk 32: aktiivne osa 2,4–5,5%), merge valib enne release'i
(pakk 15), IFP valib prompti kaupa ja hoiab valiku loo ajal peaaegu
paigal. Hind: ülesande vahetus keset vestlust nõuab uut valikut ja
flashist laadimist; kasu: 20B teadmiste ladu 1–4B mäluhinna eest.
Sõltumatu välismõõtmine (üks Mac, üks uurija, oktoober 2026) leidis
umbes 2,0 GiB mälu ja umbes kolmandiku energia võrreldes avatud
sama klassi mudeliga samadel 20 matemaatikaülesandel. Üks seade, üks
meetod: **Tõenäoline**, mitte üldine arv.

**Fakt:** IFP paber (ICML 2025) näitas enne toodet: 9B mudel
kärbituna 3B aktiivseks lõi tihedat 3B mudelit matemaatikas ja
koodis 5–8 punktiga ja jäi 9B lähedale, peaaegu 3B viivitusega.
Toode on paberi jätk, mitte turundusnimi.

## 3. Gemini koostöö: mis on tõestatud, mis mitte

Kolm dokumenti, kolm sõnastust:

| Kuupäev | Dokument | Sõnastus | Mida see tõestab |
|---|---|---|---|
| 2026-01-12 | Apple'i ja Google'i ühisavaldus | järgmine AFM põhineb Gemini mudelitel ja pilvetehnoloogial | päritolu väide mõlemalt firmalt |
| 2026-06-08 | Apple ML Research, AFM 3 tutvustus | viis mudelit, koostöös Google'iga eritellimusel ehitatud; eeltreening uusimatel pilve TPU-del, ühine algus enne spetsialiseerumist | treening toimus TPU-del, ühine baas viiele mudelile |
| 2026-09-15 | Apple Newsroom, Siri AI väljalase | koostöös Google'i ja Gemini mudelitega ehitatud; jooksevad seadmes ja PCC-s | sama väide toote juures |

**Fakt:** sõna Gemini on jaanuari ja septembri dokumentides,
juuni tehnilisel lehel on ainult Google. Rahasummat ei ole kumbki
firma kinnitanud; umbes 1 miljard USD aastas on Bloombergilt pärit
teade, mitte fakt.

**Fakt:** üks viiest mudelist jookseb päriselt Google'i majas:
AFM 3 Cloud Pro NVIDIA GPU-del Google Cloudis. Ülejäänud neli on
Apple siliconi jaoks ehitatud. PCC garantiid laiendati sellele
taristule Apple'i turvalehe järgi.

**Teooria:** koostöö jaguneb kolmeks kihiks ja ainult kaks on
nähtavad: treening (TPU-d, ühine algus, Gemini päritolu väide) ja
üks serveerimiskiht (Cloud Pro Google Cloudis). Kas Gemini kaalud,
destillatsioon või ainult treeningretsept ja arvutus liikusid, ei
ole üheski algallikas öeldud. Kaardile läheb päritolu väljale
"Gemini koostöö, vorm avaldamata", mitte "Gemini mudel".

## 4. Mõõtmine: ainult Apple'i enda hindajad

**Fakt:** kõik AFM 3 kvaliteediarvud on Apple'i sisemiste
inimhindajate eelistused oma eelmise põlvkonna vastu, beeta seisuga:
AFM 3 Core üldtekst 45,6% vs 23,3% (2025 baas), pildi mõistmine üle
61% eelistuse väljendanute seas; AFM 3 Cloud 64,7% vs 8,7%,
rahulolu suhteline +36%, juhiste järgimine +21%; Cloud Pro Cloudi
vastu +10% tekst, +14% pilt, matemaatika +14% suhtelist. Hääl MOS
4,15 vs 3,87, vestlus 4,24 vs 3,82; dikteerimine 44,7% vs 17,6%.
Kõik 1B aktiivse suurusega hääl/dikteerimine.

**Fakt:** lubatud tehnilist raportit "suve lõpus" ei leitud ka
2026-12-15 otsingus. 2024 ja 2025 raportid on olemas, 2026 oma
mitte. Absence in search is not absence, aga kuus kuud pärast
tutvustust on vaikimine ise andmepunkt: võrdlus avatud mudelitega
sama protokolliga ei ole võimalik.

**Teooria:** eelistusprotsent oma vana mudeli vastu mõõdab
põlvkonna sammu, mitte kohta turul. AFM 3 Core 45,6/23,3 ei ütle,
kas ta võidab Gemma, Qweni või EstLLM-i eesti keeles. Eesti keelt
hindamisrühmades ei ole: Apple'i neli lokaadigruppi katavad
inglise, PFIGSCJK, DDNSTV ja AFIHHMPRTU keeled, kokku 21 keelt
atlase loendusega, eesti keel puudub.

## 5. Juurdepääs ja limiidid: suletud, aga kihiti

**Fakt:** 27.3 uuendusega (2026-12-14) said serverimudelid
päevalimiidid: Siri AI, pilditööd, AFM Cloud ja Cloud Pro Shortcutsis
ning kolmandate osapoolte äppide PCC kasutus. Apple numbreid ei
avalda; beeta koodi analüüs (uurija pdfu, november 2026) leidis
standardlimiidid seadme kohta: Siri AI 20, pilt 10, AFM Cloud
Shortcutsis 5, Cloud Pro 0, kolmandad äpid 5 "tokenit" päevas,
kus token on PCC päring, mitte keelemudeli token. iCloud+ tõstab
limiiti kuni 2x/5x/10x/20x sõltuvalt plaanist; tõstetud juurdepääs
ei ole saadaval EL-is, Ühendkuningriigis, Brasiilias, Lõuna-Koreas
ega Hiinas. Silt: limiitide olemasolu **Fakt**, arvud **Tõenäoline**
(beeta analüüs, Apple kinnitamata).

**Teooria:** see on GPT-3 API majanduse peegel (pakk 28) tarbija
kujul: mudel on tasuta seadme küljes, aga serveriarvutus on
mõõdetud ja müüakse salvestusplaani kaudu. On-device osa jääb
limiidita, sest selle kulu maksab kasutaja aku ja riistvara.
Piir seadme ja pilve vahel on seega ka hinnapiir.

## 6. Eesti nurk

**Fakt:** Apple Intelligence 16 keelt ja Siri AI 10 keelt
(2026-12-14) eesti keelt ei sisalda; Siri AI EL-is ainult Macil ja
Vision Prol. Eesti kasutaja saab AFM 3 kätte inglise või muus
toetatud keeles, Macil, või üldse mitte telefonis.

**Teooria:** AFM 3 on eesti keele jaoks sama klass nagu Cohere
Transcribe 2 pakis 39: tugev toode, keeleloend otsustab. Erinevus:
kaalud on suletud, seega kogukond ei saa eesti kihti peale ehitada
nagu EstLLM Llama peale. Ainuke tee on Apple'i enda keelelaiendus,
mille järjekorda väljastpoolt ei näe.

## 7. Uudiste kontroll 2026-12-15

**Fakt:** ühe trackeri meetodiga 1.–15.12.2026 kokku 25 release'i
15 tootjalt; 15.12 uut mudelit ei kinnitatud, Google Lyria RealTime
suleti samal päeval asenduseta. AFM 3 jaoks oluline uudis on
14.12 27.3 uuendus ise: neli uut Siri AI keelt ja päevalimiidid.
Uued teemad järjekorda: AFM 3 tehnilise raporti ilmumine, IFP
sõltumatu kordusmõõtmine, PCC limiidimajandus pärast 27.3.

## Allikad

- Apple ML Research, AFM 3 tutvustus (uuendatud 2026-09-09):
  https://machinelearning.apple.com/research/introducing-third-generation-of-apple-foundation-models
- Apple Newsroom, Siri AI väljalase 2026-09-15:
  https://www.apple.com/au/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/
- Apple Newsroom, 27.3 uuendused 2026-12-14:
  https://www.apple.com/in/newsroom/2026/12/apple-expands-siri-ai-to-be-even-more-helpful-with-27-3-software-updates/
- Apple Support, Siri AI saamine:
  https://support.apple.com/en-au/127893
- Ühisavalduse ja Gemini sõnastuse kontroll, algallikate tsitaadid:
  https://www.swarchitect.net/en/siri-gemini-2026-09/
- Sõltumatu välismõõtmine Core Advanced (üks Mac):
  https://www.airealist.ai/p/exploring-apple-on-device-model
- Detsembri release'ide loendus ühe trackeri meetodiga:
  https://beevr.ai/blog/ai-model-releases-december-2026
