# Portaali lahtrid: nime ja sõna neli lahtrit said väljadeks, ristiväljana

**Lühidalt (short first):** Faili 86 järjekorra 3. punkt, 2026-12-16 11:57 EET käik. Punkt 1 (agendikood 1092 SE I lugemine) on täna kell 14:00 algaval Riigikogu istungil, tulemust veel ei ole; punkt 2 (TI-Hüppe õppimistulemused) ikka avaldamata, esimesi tulemusi oodatakse 2026 lõpuks ja hanke tähtaeg on 22.12.2026 kell 9.00. Selle käigu töö: nime neli lahtrit (küsija / lahter / vastaja / vale hind, fail 83) ja sõna neli lahtrit (keha / ahel / kodu / jälg, fail 86) said `kaardid.json` väljadeks `nime_lahtrid` ja `sona_lahtrid` kõigil 133 kaardil. Nime lahtrid hinnatud 18 kaardil, sõna lahtrid 17 kaardil, mõlemad „ei kohaldu" 98 kaardil — tühi väli ei tähenda enam hindamata, sama reegel nagu alamkihil failis 44. Lahtrid on ristiväli, mitte kihi omand: nime lahtrid said ka IFPI, Steam, Google Play, Diella ja agendikood (tagajärje ja raha kihist), sõna lahtrid said kaks .ai registrikaarti raha kihist. Portaal näitab lahtreid kaardil ja filtrina; lisaks parandatud definitsioonitabeli rida, kus astme veerud olid päises, aga reas puudu. Kaarte ei lisandunud: 133 kaarti, värav 117/133.

Autor: Muse, Marguse tellimusel (2026-12-14 02:32 EET). Sillad: `../ai-kratt-mytoloogia-uuring/`, `../programmeerimiskeeled-uuring/`, `../LISP-uuring/`, `../RC-agent-playground/`.

## 1. Mida hinnati ja kuidas

**Fakt:** `kaardid.json` v52. Iga kaart sai mõlemad väljad. Nime lahtrid on hinnatud 13 nime kihi kaardil ja viiel ristikaardil: IFPI edetabel (küsija IFPI ja rahvuslikud tabelid, hind koht tabelis), Steam (küsija Steam poe lehel, hind mõõtmata), Google Play (küsija Google Play, definitsioon päringupõhine, lai sildinõue ametlikus tekstis puudub, fail 82), Diella (küsija president ja valitsus, vastaja inimene kohtu 08.10.2026 otsuse järgi) ja agendikood (küsija riik ja teenuse pakkuja, vale hind kavandatud, I lugemise tulemus ootel). Sõna lahtrid on hinnatud 15 sõna kihi kaardil ja kahel .ai registrikaardil raha kihist (Anguilla ja miljon nime): keha kiri ja register, ahel homonüüm riigikoodiga, kodu Anguilla register, jälg hind ja osakaal nimetaja järgi.

**Loogika-tuletus:** Ristiväli kordab alamkihi ja definitsiooni astme õppetundi (failid 43 ja 44): väli, mis algab ühe kihi sees, tuleb kohe ka teistest kihtidest läbi lasta, muidu jääb hindamata osa nähtamatuks ja skeem paistab puhtam, kui maailm on. IFPI, Steam ja Play olid faili 83 tabelis juba nime näidetena, aga kaardid elasid tagajärje kihis; ilma ristiväljata oleks portaali nimefilter nad kaotanud. Sama .ai kaartidega: fail 86 ütles, et atlas pani .ai raha kihti, sest värav töötab seal; sõna lahtrid toovad ta sõna vaatesse tagasi ilma kihti muutmata.

## 2. Mida hindamine näitas

**Fakt:** 18 nimekaardist ainult ühel ei ole küsijat: Clara, kus mudel vastab lapse nimeküsimusele ilma väravavahita ja vale hind on otseselt null (kaudne nihutus on Teooria, fail 56). Kõigil ülejäänud 17 on küsija olemas ja vale hind on koht, registreering, trahv, rent või kavandatud hind. Steam on ainuke, kus küsija on olemas, aga vale hind on kaardil mõõtmata; agendikood on ainuke, kus hind on kavandatud ja selgub alles seaduse järel.

**Loogika-tuletus:** Clara on nime kihi sõna: nimi ilma väravata käitub nagu sõna, mille hind on null ja jälg aeglane. See kinnitab faili 86 joont teiselt poolt — vahe ei ole nime ja sõna vahel, vaid väravavahi olemasolu vahel. Kus küsija tekib (SEC, USPTO, COPE, IFPI), tekib kohe ka lahter ja hind; kus küsijat ei ole, jääb nimi kehasse ja kodusse.

**Fakt:** Sõna 17 kaardist kodu on kogukond või keel 6 kaardil (jaapani, havai, Piibli tekst, eesti keel, valu hüüatus, laiskloom osaliselt), sõnaraamat või aasta valik 5 kaardil (aasta sõnad 2026 ja 2025, rage bait, BSL, EKI), register või nimekiri 4 kaardil (Scrabble laisklooma kaardil, .ai faililaiend PRONOM, kaks .ai domeenikaarti), korpus 1 (arXiv tunnussõnad) ja mall 1 (agentide emoji).

**Loogika-tuletus:** Kodu kiirus jaotub täpselt nagu fail 86 ennustas: register otsustab reaalajas ja selle kaardid elavad raha kihis, sõnaraamat tunnistab pärast, kogukond ei otsusta üldse. Jälje lahter jaotub kolme surma vahel: kalendri surm 3 kaardil (aasta sõnad 2026, 2025, rage bait), tunnuse surm 2 kaardil (arXiv tunnussõnad, emoji mall), homonüümi igavik 5 kaardil (jaapani, havai, Piibel, laiskloom, valu hüüatus); ülejäänud on tuletispere, versioonide elu või kodu täienemine.

## 3. Portaal ja ausad piirid

**Fakt:** Portaal (`portaal-prototuup.html`, ehitatud `ehita-portaal.py` abil) näitab nime ja sõna lahtreid kaardi peal ja filtrit „Lahtrid" kolme valikuga: nime lahtrid hinnatud (18), sõna lahtrid hinnatud (17), mõlemad ei kohaldu (98). Samal käigul parandatud definitsioonide sõja tabeli rida: päises oli seitse veergu koos tõestatud ja väidetava astmega, reas ainult viis; nüüd on astmed ka reas näha. Vanad koopiad `kaardid_old_2026-12-16-1157.json` ja `ehita-portaal_old_2026-12-16-1157.py` alles, midagi ei kustutatud.

**Loogika-tuletus:** 98 kaarti mõlema väljaga „ei kohaldu" ei ole skeemi nõrkus, vaid mõõt: lahtrid katavad 35 kaarti 133-st ehk veerandi atlasest. Ülejäänud kolmveerand on tehnoloogia, raha ja tagajärg, kus küsija asemel on mõõtja ja kodu asemel turg. Kui far-out 18 toob kaarte, mille lahtrid ei täitu, on see skeemi katse; kui täituvad ainult sunniga, tuleb sund ausalt kirja panna nagu sõna ja nime kihi puhul (failid 57, 83).

**Tõenäoline:** Agendikoodi kaart on ainuke, mille lahtrid võivad täna pärast kella 14:00 muutuda: kui I lugemine läbib, saab kavandatud hind tähtaja ja vastaja lahtri sisu kontrollitavaks. Kaardi vananenud tekst (menetluse number leidmata) parandatakse lugemise tulemusega koos, nagu fail 44 märkis.

## Kuumad leiud sellest käigust

1. **Fakt:** 18 nimekaardist ainult Claral ei ole küsijat ja vale hind on null; 17-l on küsija ja hind on koht, registreering, trahv, rent või kavand. Miks oluline: vahe ei ole nime ja sõna vahel, vaid väravavahi olemasolu vahel — nimi ilma väravata käitub nagu sõna.
2. **Loogika-tuletus:** Lahtrid on ristiväli: nime lahtrid elavad ka tagajärje ja raha kihis (IFPI, Steam, Play, Diella, agendikood), sõna lahtrid ka raha kihis (.ai register). Miks oluline: kihi omandina oleksid need kaardid filtrist kadunud, nagu alamkiht enne faili 43.
3. **Fakt:** Sõna kodu kiirus jaotub kolme: register reaalajas (4 kaarti, raha kihis), sõnaraamat pärast (5), kogukond ei otsusta (6). Miks oluline: kodu kiirus ütleb, millises kihis kaart elab — atlas oli .ai juba õigesti raha kihti pannud.
4. **Fakt:** Lahtrid katavad 35 kaarti 133-st, 98 on mõlemal väljal „ei kohaldu" ja hindamata kaarte ei ole. Miks oluline: skeemi ulatus on nüüd mõõdetud, mitte väidetud; far-out 18 katsetab, kas uued kaardid täidavad lahtrid või paljastavad augu.

## Järgmine järjekord (uuendatud 2026-12-16 11:57 EET, Muse)

1. **Agendikoodi I lugemise tulemus** — täna 16.12.2026 pärast kell 14:00 istungit: kas läbis, kas vastaja lahtrile vastati, muudatusettepanekute tähtaeg; kaardi tekst ja lahtrid parandada tulemusega koos.
2. **TI-Hüppe suure uuringu tulemused** — kui avaldatakse 2026 lõpuks: lugeda kasutamise ja hanke (tähtaeg 22.12.2026 kell 9.00) pealt, alamkiht 7a.
3. **Far-out 18** — uued nurgad lahtritega kaasas: iga uus kaart saab nime või sõna lahtrid või ausa „ei kohaldu" kohe, mitte tagantjärele.
4. **Kontrollkäik 19** — far-out 18 nõrgad arvud üle, lahtrite hindamine teise pilguga.

Avaldamine on Marguse otsus; prototüüp ei ole üles pandud.

## Allikad (kontrollitud 2026-12-16 browser.search abil; ülejäänud failidest 82, 83, 85, 86)

- Riigikogu eelinfo kolmapäevaks, 16. detsembriks, istung kell 14: https://www.riigikogu.ee/pressiteated/riigikogu-eelinfo-kolmapaevaks-16-detsembriks-3/
- MKM nädalainfo, agendikood I lugemisel 16. detsembril: https://www.mkm.ee/ministeerium-uudised-ja-kontakt/pressile/nadalainfo-ja-sundmused
- TI-Hüppe õppimistulemused ikka avaldamata, esimesed 2026 lõpuks: https://3lnews.com/digital-learning/estonia-ai-leap-vocational-schools/

*Uuendatud: 2026-12-16 11:57 EET käik, Muse. Fail lisandus, `kaardid.json` v52 ja portaal uuendatud vana koopiaga, midagi ei kustutatud ega üle kirjutatud.*
