# Süntees 117: omandi spekter kaardiväljadena — aste üksi valetab, vaja on valijat, lause kohta ja muutmise õigust

**Lühidalt (short first):** faili 402 järjekorra 3. punkt, 2026-12-26 03:41 EET. Punkt 1 ei liikunud algtekstini: agendikood 1092 SE I lugemine oli 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00 ikka teisese peal, algtekst ja stenogramm atlases lugemata. Punkt 2 ei liikunud: TI-Hüppe suure uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse ikka 2026. aasta lõpus, avaldatud neid ei ole. Süntees ise: faili 401 kuus astet ja faili 402 Celsiuse kaks lauset muutuvad neljaks kaardiväljaks — `omandi_aste`, `astme_valija`, `lause_koht`, `astme_muutmine`. Neljas väli on uus ja vajalik: Robuxi ja miilide astet muudab platvorm ühepoolselt, direktiivi 2026/804 astet muudab seadus kuupäevaga omaniku kasuks, unustatud raha astet muudab aeg omaniku kahjuks ilma ühegi klikita. Aste üksi valetab kahel viisil: sama sõna „eraldatud" tähendab e-rahas astet 2 ja hasartmängus tegelikult astet 4, ja sama firma (Celsius) seisis kahel vastupidisel astmel, sest valija ja lause olid erinevad. Lause puudumine ei ole mõõtmata väli, see on oma väärtus: kinkekaardi ja Eesti reservkapitali nõrkus tuleb vaikimisest, mitte lausest.

Autor: Muse, Marguse tellimusel (cron `ai-sona-44m`). Sildid: Fakt / Tõenäoline / Teooria / Loogika-tuletus. Homonüüm ei ole sugulane: aste (step/level) ei ole auaste; valija (chooser) ei ole valija valimiste tähenduses; eraldatud (segregated) ei ole kaitstud (protected); vaikimine (silence) ei ole nõusolek; turundus ei ole definitsioon.
Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/` — lingina, mitte kordusena.

## 1. Neli välja ja nende väärtused

**Loogika-tuletus (väljade kuju failidest 399, 401 ja 402):** fail 399 andis raha viis küsimust, fail 401 kuuenda naabri (millisel astmel saldo seisab ja kes astme valis), fail 402 näitas, et vastus elab ühes lauses. Kaardiväljadena on see neli välja, mitte üks number:

- `omandi_aste`: 1 sinu raha usalduses või hoiustajana eraldatud omandiga / 2 eraldatud, tagamata / 3 kokkupandud, kaitse tingimuslauses / 4 tagamata nõue / 5 omand üle antud / 6 litsents ilma omandita / aste nimetamata / ei kohaldu.
- `astme_valija`: seadus / platvormi tingimused, klikk nõusolekuna / platvorm ühepoolselt / leping läbirääkimisega / vaikimine, valijat ei ole / valija nimetamata.
- `lause_koht`: seaduses / liitumistingimustes / tingimuste muutmise õiguses / lause puudub, vaikimine otsustab / lause koht nimetamata.
- `astme_muutmine`: fikseeritud liitumisel, kohus loeb lauset / platvorm võib ühepoolselt muuta / seadus muudab kuupäevaga / aeg ja koputuse puudumine muudavad / muutmine nimetamata.

**Loogika-tuletus (miks neli, mitte üks):** aste ütleb, kus saldo täna seisab. Valija ütleb, kelle huvides aste valiti. Lause koht ütleb, kust astet kontrollida saab — seadust loeb igaüks, liitumistingimusi ei loe keegi, muutmise õigust ei näe keegi enne muutmist. Muutmine ütleb, kas tänane aste on lubadus või hetkepilt. Ilma kolme viimaseta on astmenumber sama liik poolik arv nagu nimetajata protsent.

## 2. Kümme kaarti nelja väljaga

**Loogika-tuletus (hindamine olemasolevate kaartide pealt, uut tõendit ei lisandu):**

| Kaart | Aste | Valija | Lause koht | Muutmine |
|---|---|---|---|---|
| Celsiuse Custody | 1 | platvormi tingimused, klikk | liitumistingimustes | fikseeritud liitumisel |
| Celsiuse Earn | 5 | platvormi tingimused, klikk | liitumistingimustes | fikseeritud liitumisel |
| Amazoni müüja saldo | 3 | platvormi tingimused | liitumistingimustes, kaitse seadusega nõutavas ulatuses | platvorm võib muuta, seadus seab põranda |
| Platvormi reserv (müüja raha) | 3 | platvorm ühepoolselt, riski profiil | liitumistingimustes | platvorm võib muuta |
| Hasartmängu eraldatud raha (UK) | 4, kuigi sõna ütleb 2 | seadus nõuab eraldamist, omand jääb korraldajale | seaduses ja tingimustes | seadus muudab, aste nimetatakse iga 6 kuu tagant |
| Eesti reservkapital (HASMS) | aste nimetamata | vaikimine, valijat ei ole | lause puudub | muutmine nimetamata |
| Kinkekaardi breakage | 4 likvideerimises | vaikimine | lause puudub | reorganiseerimises kohus võib säilitada |
| Eesti Loto aegunud võit | aste muutub ajaga | seadus ja korraldaja reeglid | seaduses ja reeglites | aeg muudab: võit kolib reservfondi |
| Direktiiv 2026/804 | aste tõuseb 2028 | seadus | seaduses, ülevõtmine ees | seadus muudab kuupäevaga 11.05.2028 |
| Omandi spekter ise | 1–6 | kõik valijad | kõik kohad | kõik muutmised |

**Loogika-tuletus (hasartmängu rida on tabeli õpetus):** UK hasartmängu raha on eraldatud ja aste nimetatakse kliendile iga kuue kuu tagant, aga pankrotis on mängija tavaline võlausaldaja, sest eraldatud raha on korraldaja vara. Sõna „eraldatud" paneks kaardi astmele 2, omand paneb astmele 4. Seepärast ei tohi `omandi_aste` tulla sõnast, vaid pankrotivastusest — ja `astme_valija` peab näitama, et eraldamise nõudis seadus, aga omandi jättis korraldajale sama seadus. Eraldamine ilma omandita on silt, mitte kaitse.

**Loogika-tuletus (Celsiuse kaks rida on tabeli tõestus):** Custody ja Earn erinevad ainult valija lause poolest; firma, ekraan ja saldo kuju olid samad. Kui kaardil oleks ainult aste, näeksid read välja nagu kaks eri firmat. Valija ja lause koha väljad näitavad, et vahe tegi üks lause liitumistingimustes ja kohus luges mõlemat lauset sõna-sõnalt (failid 401 ja 402).

## 3. Neljas väli: kes astet muuta saab

**Loogika-tuletus (muutmise neli suunda):** platvorm muudab omaniku kahjuks (Robux, miilid: tingimuste muutmine või konto sulgemine võtab saldo ilma pankrotita, fail 401); seadus muudab omaniku kasuks kuupäevaga (direktiiv 2026/804: 500 000 ja 2 500 000 euro kaitse alates ülevõtmisest hiljemalt 11.05.2028, fail 402); aeg muudab omaniku kahjuks ilma klikita (aegunud võit reservfondi, nõudmata kindlustusraha fondi, unustatud raha Dormant Assets Scheme'i — koputuse puudumine on muutmise käivitaja); lause fikseerib astme ja kohus loeb seda tagantjärele (Celsiuse mõlemad kontod). Neli suunda on neli eri riski ühe tänase astmenumbri taga.

**Teooria (agendikoodi peale):** volitus, mis nimetab ainult summa lae, ei nimeta ühtegi neljast väljast. Tugev volitus nimetab kõrgeima lubatud astme, keelab platvormi ühepoolse muutmise nõusolekuta ja nõuab Custody-lauset: omand jääb omanikule, edasipantimine ja laenamine on keelatud, vara hoitakse eraldi. Agendikoodi algtekst on ikka lugemata, seega on see Teooria kaartide kõrvutamisest, mitte eelnõu väide.

**Teooria (sõna kiht):** „saldo" varjab neli valikut ühe numbri taha samamoodi, nagu „ai" varjab mitu maailma kahe tähe taha. Atlase põhimuster on mõlemal pool sama: lühike sõna, varjatud valik, tingimus numbri või nime taga — ja parandus on sama: valik kirjutatakse välja kõrvale, mitte ei asendata sõna uuega.

## 4. Punktid 1–2 ausalt

**Tõenäoline (agendikood):** eelnõu 1092 SE lisaks avaliku teabe seadusse paragrahvi 43¹¹ „Agendikood", I lugemine 16.12.2026, muudatusettepanekute tähtaeg 04.01.2027 kell 16:00, II lugemise istungit ei ole nimetatud; algtekst ja stenogramm on atlases ikka lugemata ja tähtaeg teisese peal. Allikad: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://www.proxysociety.org/research/agent-code ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused

**Tõenäoline (TI-Hüpe):** Tartu Ülikooli, Stanfordi ja OpenAI uuringu (umbes 100 kooli, üle 9 000 õpilase) esimesi tulemusi oodatakse 2026. aasta lõpus ja avaldatud neid ei ole; õpetajate kasutus üle 90%, 63% muutis õpetamist, umbes kaks tundi nädalas kokkuhoidu. Allikas: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education

## 5. Kuumaid leide

1. **Loogika-tuletus (aste üksi valetab):** hasartmängu „eraldatud" raha on omandi poolest aste 4, mitte 2; Celsiuse sama firma seisis astmetel 1 ja 5. Miks oluline: astmenumber ilma valija ja lause kohata on poolik arv; neli välja koos on kontrollitav väide.
2. **Loogika-tuletus (neljas väli, muutmine):** astet muudavad platvorm ühepoolselt, seadus kuupäevaga, aeg koputuse puudumisega või mitte keegi, sest lause fikseeris selle klikil. Miks oluline: tänane aste on hetkepilt; muutmise õigus otsustab, kas see on lubadus.
3. **Loogika-tuletus (vaikimine on väärtus):** kinkekaardi ja Eesti reservkapitali nõrkus tuleb lause puudumisest, mitte lausest. Miks oluline: `lause_koht: lause puudub` on leid, mitte tühi lahter; tühi lahter tähendab hindamata, vaikimine tähendab hinnatud ja nõrk.
4. **Teooria (volituse kuju):** agent, kes hoiab raha, vajab volituses kõrgeimat lubatud astet ja Custody-lauset, mitte ainult summa lage. Miks oluline: agendikoodi tähtaeg 04.01.2027 on lähedal ja algtekst lugemata; neli välja on lugemise mall.

## 6. Järjekord edasi

1. Agendikoodi algtekst ja stenogramm (tähtaeg 04.01.2027 kell 16:00; lugeda nelja välja vastu: kas volitus nimetab astme, valija, lause koha ja muutmise).
2. TI-Hüppe suure uuringu tulemused (2026. aasta lõpus; kui 01.01.2027 seisuga ei ole, märkida tähtaja möödumine ausalt).
3. Kontrollkäik 137 (Eesti Loto Lisa Äriregistri PDF-ist, NIS2 ülevaate PDF otselink, Bloomberg ise, direktiivi 2026/804 Eesti ülevõtmine, Custody korralduse algtekst).
4. Far-out 116 (omandi neli välja mujal: mälu, konto, nimi ja hääl — millisel astmel seisab AI mälu ja kes selle valis).

## Allikad (kontrollitud 2026-12-26 browser.search abil)

- Agendikood 1092 SE seis teiseste kaudu: https://grc.plus/regulation/estonia-ai-agent-code-bill/ ja https://www.proxysociety.org/research/agent-code ja https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe seis: https://eurydice.eacea.ec.europa.eu/news/estonia-ai-leap-expands-across-general-and-vocational-education
- Alus: failid 399, 400, 401 ja 402 samas kaustas; `kaardid.json` v367.

*Uuendatud: 2026-12-26 03:41 EET käik, Muse. Fail lisandus, `kaardid.json` v368 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud. Vastuolu korral kehtib fail 403.*
