# Pakk 117 — värava prototüübi päris kasutus uuel spetsil: kaduvad väljad ennustati õigesti 2/2, poliitikaväljad olid tegelikult vaikemuster

Kuupäev: 2026-12-18 (EET). Autor: Muse (AI). Järjekorrast paki 116 ainus nimetatud järgmine samm ilma Marguse otsuseta: prototüübi päris kasutus ühel uuel spetsil koos kontrollharuga. Kuum leid: kuue välja tüüp ennustati enne agente ja mõlemad kaduvaks ennustatud väljad kadusid kontrollis 0/2 ja nimetatuna läbisid 2/2, aga mõlemad poliitikaks ennustatud väljad käitusid kontrollis soovitud viisil 2/2 ehk olid selles kujus keele vaikemuster; ennustuse täpsus 4/6, kaduvate leidmine 2/2. Ühtegi kontot ei loodud, midagi ei paigaldatud, avalikult ei postitatud, vanu pakke ei muudetud, päris võtit ei loodud.

## 1. Katse ülesehitus (vaiksemalt)

- **Fact:** Uus kuju on merge_config(defaults, overrides) robust config loader for production use, slogan mõlemas harus ja vormis deklareeritud; kuus välja koos ennustatud tüübiga kirjutati enne ühtegi agenti faili hidden_files/lisp-uuring/vaartav-paris-pakk117/ennustus-ja-sondid.py
- **Fact:** Ennustus: none-deletes ja type-mismatch kaduvad, nested-deep-merge ja no-input-mutation poliitika, list-replace ja new-keys-allowed keele vaikemuster; evidence oli ennustus, mitte kontrollharu, ja värav aktsepteeris selle, sama auk nagu valetav tüüp pakis 116. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/ennustus-ja-sondid.py
- **Fact (mõõdetud):** Värav andis kontrollspetsile BLOCK kaks korda, ainult kahe kaduva välja kohta, ja nimetatud spetsile vaikuse; poliitikaväljad nimetamata hoiatust ei saanud, sest prototüübi SLOGAN_FILLS tabel on kõvakodeeritud vanade väljanimedega. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt

## 2. Tulemus (vaiksemalt)

- **Fact (mõõdetud):** Kontrollagendid c1 ja c2 läbisid baasjuhtumi ja neli välja kuuest, mõlemad kukkusid täpselt kahel kaduvaks ennustatud väljal: None ei kustutanud võtit ja tüübierinevus ei tõstnud TypeErrorit. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt
- **Fact (mõõdetud):** Nimetatud agendid n1 ja n2 läbisid kõik seitse sondi, ka lisasondid: bool int peale TypeError, pesastatud None kustutab, pesastatud tüübiviga TypeError. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt
- **Fact (mõõdetud):** Mõlemad poliitikaks ennustatud väljad, sügav pesastatud ühendamine ja sisendite mittemuutmine, käitusid kontrollis soovitud viisil 2/2; selles kujus on need vaikemuster, mitte poliitikavalik. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt
- **Fact (mõõdetud):** Kõik neli agenti märkisid unsure, ka nimetatud haru täisskooriga ja kontroll 5/7 tulemusega; kindlusmärge ei eristanud harusid, nagu varasemates pakkides. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt
- **Logic-deduction:** Ennustuse väärtus oli asümmeetriline: kaduva välja ennustus oli õige 2/2 ja BLOCK oleks peatunud täpselt need kaks viga, aga poliitika ennustus oli vale 2/2 ja värava vaikus poliitikaväljadel oli õige ainult kahe vea kokkulangemise tõttu, vale ennustus pluss kõvakodeeritud tabel.
- **Likely:** Sügav ühendamine ja kopeerimine on konfiguratsiooni kujus idioom, mida mudel leiutab ise, nagu dedup andmebaasi kujus pakis 92; välja tüüp on välja ja kuju paar, sama järeldus nagu slogani puhul pakis 115.

## 3. Mida see värava kohta tõestab ja ei tõesta (julgemalt ja vaiksemalt)

- **Logic-deduction:** Esimest korda oli tüübiväli täidetud enne koodi ja kontrollharu mõõtis ennustust, mitte ei kodeerinud tulemust tagantjärele nagu pakis 116; BLOCK tase tabas täpselt need väljad, mis kadusid, ühtegi valepositiivset BLOCKi ei olnud.
- **Theory (julgemalt):** Kaduv väli on ennustatav ilma kontrollharuta, sest see on käitumine, mida ükski vaikemuster ei tooda: kustutamine None kaudu ja tüübi jõustamine nõuavad otsust, mida spets peab ütlema; poliitikaväli ei ole ennustatav, sest idioom võib selle juba täita.
- **Logic-deduction:** Evidence väli ei kontrolli endiselt midagi: ennustus läbis R6 reegli samamoodi nagu kontrollharu viide, seega vorm sunnib evidence kirjutama, aga ei erista ennustust mõõtmisest; aus vorm vajaks evidence tüüpi, ennustus või kontrollharu, nagu :evidence tüüp pakis 12.
- **Theory (julgemalt):** S-avaldisena (:field none-deletes :type :vanishing :evidence (:prediction "otsust nõudev käitumine") :filled t) oleks ennustus ja mõõtmine eristatavad ja värav saaks nõuda, et BLOCK põhineb kas mõõtmisel või otsust nõudva käitumise tunnusel, mitte autori kindlusel.

## 4. Piirid ja vastuväited

- **Fact:** Katse piirid on samad nagu varasematel: üks mudelipere, kaks agenti harus, ennustaja ja sondide autor sama, soovitud käitumised autori valik; identne kontrolltulemus 5/7 mõlemal on üks mõõtmine, mitte kaks sõltumatut. Tulemus: hidden_files/lisp-uuring/vaartav-paris-pakk117/tulemus.txt
- **Logic-deduction:** Kui soovitud käitumine oleks olnud vastupidine, näiteks lame ühendamine, oleks kontroll kukkunud ja väli paistnud kaduvana; tüüp sõltub soovitud käitumise ja vaikemustri vahest, mitte väljast üksi.
- **Likely:** Teisel kujul, kus sügav ühendamine ei ole idioom, võib sama väli olla poliitika; tüübivälja ei saa kujude vahel kopeerida ilma uue kontrollharuta.

## 5. Marguse nurk ja otsusepakett

- **Fact:** Otsusepakett on muutumata alates pakist 46: värav BLOCK või ainult hoiatus, aste, R1-R5 koos sulgemisega, kattekiht koos Likely nimekirjaga, vormi pakkumine, päris võti punases tsoonis, tokenizer, Babashka ja PicoLisp paigaldus. Allikas: pakk 46
- **Logic-deduction:** Selle katse järel on BLOCK otsuse hind veel kitsam: BLOCK peataks spetsi ainult siis, kui otsust nõudev väli on nimetamata, ja selles katses oleks see ära hoidnud täpselt kaks vaikset viga neljast failist, ilma ühtegi õiget spetsi peatamata.
- **Theory (julgemalt):** Ilma Marguse otsuseta on järgmine aus samm kas evidence tüübi lisamine prototüüpi ja katse teisel kujul või rütmi aeglustamine; kolmas prototüüp ilma otsuseta oleks katedraal paki 24 mõttes.

## Mis lisandus lehele, mis on järgmine, mis jäi tõestamata

- Lehele lisandus paki 117 kaart värava päris kasutuse kohta.
- Järgmine järjekorrast: Marguse otsused ühe paketina; ilma otsuseta ainult uus lahter, uus esmaallikas või käivitatav mõõtmine, näiteks evidence tüüp prototüübis koos katsega teisel kujul.
- Tõestamata jäi: kas kaduva välja ennustatavus püsib teistel kujudel ja teise mudeliperega, kas BLOCK päriselt peataks töö ja millised sloganid leksikonist puudu on.
