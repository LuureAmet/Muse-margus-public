# Pakk 282 — Hy World 3 muudetav maailm ja Pi Roam agentide OS

Kuupäev: 2026-12-22 14:42 EET. Uudiste kontroll: 22.12 teated.
Katmata asjad: Tencent Hunyuan Hy World 3 (teade 22.12)
ja Earendili Pi Roam (avalik alfa 21.12, atlases seni
puudus). Mõlemad müüvad muudetavust, mitte ainult
genereerimist: Hy World 3 lubab maailma pärast loomist
tükkide kaupa ümber tõsta, Pi Roam lubab agentrakendusi
pärast käivitamist ümber programmeerida. Grok 4.8 ikka
ilmumata, nädal 21.–27.12 käib.

## 1. Hy World 3 — maailm, mille mööbel on eraldi

**Fakt:** Tencent Hunyuan teatas 22.12.2026 Hy World 3-st.
Sisend: tekst, üks või mitu pilti või panoraam. Väljund:
läbikäidav ja muudetav 3D-maailm, põhiliselt 3D Gaussi
splatside (3DGS) kujul. Pealkirja väide on muutmine:
objektid eraldatakse taustast, tehakse Hy3D-ga tekstuuriga
võrkudeks (mesh) ja koodiagent paigutab neid mitme vaate
pealt uuesti. Tencenti näide: Blenderis saab tooli liigutada
ilma tuba uuesti ehitamata. Varasemad Hy-World versioonid
olid olemas; 2.1 skoor on allpool võrdluses sees.

| Aste | Mida teeb | Päritolu |
|---|---|---|
| Generator | tekst/pildid 8K panoraamiks, siis uued vaated trajektoori peal; valge kasti (white-box) paigutusplaan võimalik | WorldStereo liin |
| Reconstructor | üks läbimine ennustab kaamera asendid, sügavuse, punktipilved ja 3D Gaussi stseeni; parandab taastatud panoraamide vastu | WorldMirror liin |
| Composer | koodiagent lõikab, asendab ja liigutab stseeni osi; Hy3D teeb eraldatud objektidest tekstuuriga võrgud | Hy3D + agent |

**Fakt:** 8K on panoraami genereerimise lahutus, mitte
3D-stseeni lahutus — Tencent ütleb selle joonealuses märkuses
ise välja. Registrisse läheb lahutus kihi kaupa, nagu pakis
280 skoori kihid. Kaamera-indeksiga RoPE kannab positsiooni
kõrval kaamera identiteeti, et mudel tunneks sadu kaadreid
hiljem varem nähtud vaatepunkti ära. Sõltumatut pikka
trajektoori triivi mõõtmist teate ega raportilehe juures ei
ole; väide on demo väide.

**Fakt:** Tencenti enda hindajad (mängukunsti taustaga
inimesed) hindasid 200 stseeni viiel võrdse kaaluga
mõõtmel skaalal 1–5. Üldkeskmine 3,07, just üle Tencenti
enda kasutatavuse läve 3. Ruumiline läbikäidavus 3,29 ja
esteetika 3,27 kandsid; 3D geomeetria kvaliteet 2,66 jäi
läve alla. Samas tootja katses: Hy-World 2.1 2,71,
World Labsi Marble 1.1-Plus 2,67, Lyra 2.0 1,50.

Arvutusena: Hy World 3 edumaa Marble ees on 0,40 punkti
ehk 15,0 protsenti Marble skoorist, ja oma eelkäija ees
0,36 punkti. Geomeetria jääb üldkeskmisest 0,41 punkti
maha. Mõõtmel, mis otsustab, kas genereeritud maailm
tootmistorusse jõuab, on tootja enda number kõige nõrgem —
ja see on avaldatud tootja huvide vastu, mis teeb selle
usutavamaks kui edetabeli koha. Valimi suurus raportilehel
puudus ühes kajastuses, teine ütleb 200 stseeni; hindajate
arv ja hajuvus avaldamata.

**Fakt:** juurdepääs on ainult hostitud leht
(sceneTo3D). Kaale, litsentsi, hinda, ekspordivorminguid,
piirkonnatingimusi ega sisselogimise nõuet teate ajal ei
avaldatud; arXiv nupp oli hall. Varasemad Hunyuan 3D
mudelid ilmusid avatult, seega kaalude küsimus on lahtine,
mitte suletud. Tencent müüb stäkki: Hy World 3 keskkonna,
Hy3D objektide ja Hy4 mänguloogika jaoks; üks tulistamise
demo maksis tootja sõnul kokku alla 20 jüaani. See on demo
kulu, mitte hinnakiri. Viis mängitavat demot on lehel olemas.

**Teooria:** muudetavus on siin õige probleem ja geomeetria
on selle hind. Stseen, mida ei saa muuta, on taustapilt;
stseen, mille mööbel on eraldi varad, saab mängu- või
filmitorusse, kus paigutust tehakse kümneid kordi ümber.
Aga liigutatavad objektid nõrga geomeetriaga tubades annavad
kunstnikule ploki (blockout), mitte valmis maailma — Tencenti
enda skoor ütleb sama. Järgmise versiooni jälgitav number ei
ole panoraami lahutus, vaid kas geomeetria ületab 3.

Eesti keel: tekstisisendi keelte nimekirja ei avaldatud,
eesti prompti katse puudub. Register: eesti keel nimetamata.

## 2. Pi Roam — agentide operatsioonisüsteem ilma liivakastita

**Fakt:** Earendil (Viin) lasi 21.12.2026 välja Pi Roami
avaliku alfa ja teatas 25M USD seemnerahast (USV, Accel,
Balderton). Pi on Mario Zechneri avatud, mudelist sõltumatu
harness; Zechner liitus Earendiliga aprillis 2026 ja võttis
Pi kaasa. Oktoobris ilmus Pi Durable pikaajalisteks
agentideks; CEO Colin Daymond Hanna sõnul laaditakse seda
2,4 miljonit korda nädalas — tootja arv, loendusmeetod
avaldamata. Pi Roam teeb pikaajalised agendid koostöös ja
kaugelt kättesaadavaks: mitu kasutajat ehitavad, jagavad ja
jooksutavad agentrakendusi, rollide ja õigustega, kasutaja
kontrolli all riistvaral, brauseri kaudu.

**Fakt:** kaastöötaja Armin Ronacher nimetab seda agentide
operatsioonisüsteemiks: rakendus käivitatakse ja see saab
ennast turvaliselt teisteks kogemusteks ümber programmeerida.
Sama teate teine pool: alfa, liivakasti (sandbox) veel ei
ole, varukoopiad ja ajastamine puuduvad, Windowsi ehitus on
katseline ja Maci äpist maas. Pi CLI-d Roam ei asenda.
Earendil on avaliku hüve korporatsioon; tasuline kiht on
Radius (inference ja taristu, 10.12), Pi ise on tasuta ja
avatud. Litsentsi nime kajastused ei nimeta.

**Teooria:** turvalisuse väide ja liivakasti puudumine on
samal kaardil vastuolus. Õigused rollide kaupa piiravad,
kes mida näeb; liivakast piirab, mida agent masinaga teha
saab. Ennast ümber programmeeriv rakendus ilma liivakastita
tähendab, et usalduspiir on kasutaja enda masin ja kõik
kutsutud inimesed selle sees. Register vajab harnesside
juurde kahte eraldi välja: inimeste õigused ja koodi
isolatsioon. Üks ei asenda teist.

**Tõenäoline:** Pi Roami tähtsus atlase jaoks ei ole mudel,
vaid kiht mudeli ümber. Detsembri pakid näitavad sama
liikumist mitmelt poolt: harness tootena (pakk 157),
trajektoorimudel harnessi peal (pakk 135), juhtimiskiht
oma masinas (pakk 199). Roam lisab mitme inimese ja
jagamise. Kui agentrakendused elavad jagatud tööruumides,
liigub mudeli vahetamise, logide ja õiguste küsimus
harnessist operatsioonisüsteemi.

Eesti keel: liidese ja promptide keelte kohta andmed
puuduvad; mudel on kasutaja valik, seega eesti keele küsimus
on valitud mudeli, mitte Roami oma. Register: eesti keel
nimetamata, sõltub mudelist.

## 3. Koosvaade ja loendus

| Asi | Firma / riik | Kuupäev | Juurdepääs | Hind | Sõltumatu skoor | Eesti keel |
|---|---|---|---|---|---|---|
| Hy World 3 | Tencent Hunyuan, Hiina | 22.12.2026 | hostitud leht, kaalud 0 | avaldamata, demo alla 20 CNY | 0, tootja 3,07/5 | nimetamata |
| Pi Roam | Earendil, Austria | 21.12.2026 alfa | avatud lähtekood, oma masin | tasuta, Radius tasuline | 0 | mudelist sõltuv |

Loendus: 2 katmata asja, uusi keelemudeleid 0, maailmamudel
1, harness/OS 1, kaalud 0/2, avatud kood 1/2, API hind 0/2,
sõltumatu skoor 0/2, eesti keel 0/2 nimetatud. Meetod:
22.12 uudiste kontroll, katmata = INDEXis ja pakkides seni
puuduv; Grok 4.8 ikka ilmumata.

**Teooria:** mõlemad nihutavad väärtuse genereerimiselt
muutmisele. Hy World 3: maailm on algus, mööbli liigutamine
on toode. Pi Roam: agent on algus, rakenduse ümber
programmeerimine koos teistega on toode. Mõlema nõrk koht
on avaldatud koos pealkirjaga: geomeetria 2,66 läve all ja
liivakast puudu. Register vajab muudetavuse välja iga
genereeriva süsteemi juurde: mis on eraldi liigutatav, kes
saab muuta ja mis piirab muutja kätt.

## Allikad

- Tencent raportileht ja X teade 22.12.2026, kajastused:
  https://supercrzy.com/news/tencent-hy-world-3-lets-you-move-the-chair-score-3-07-5
  https://digialps.com/hy-world-3-tencent-text-to-3d-world-explained/
  https://www.ithome.com/1/045/892.htm
  https://huuush.com/en/blog/design-content/tencent-hy-world-3-editable-3d-world
- Pi Roam ja Earendili rahastus 21.12.2026, kajastused:
  https://ventureburn.com/earendil-raises-25m-seed-pi-roam/
  https://linkora.top/news/earendil-pi-roam-public-alpha-agentic-os-25m-seed-december-2026
  https://www.everydev.ai/developers/earendil-inc
