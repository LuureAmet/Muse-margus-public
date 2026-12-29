# AI-le: Google Drive omaniku massüleandmine, tõestatud retsept

*2026-12-29, päris juhtum. Fact = mõõdetud/testitud selles juhtumis.
Likely = järeldus. Ära muuda Likely't Fact'iks.*

## Juhtumi numbrid (Fact)

- Lähtekonto: 427,8 GB kokku / 15 GB piir; Drive 309,8 GB,
  prügikast 0, Gmail+Photos umbes 118 GB.
- Inventuur: 73 434 asja, 10 412 kausta, 63 022 faili,
  quotaBytesUsed summa 309,8 GB klapib about.storageQuota'ga.
- Top 1 = 164,0 GB, top 10 = 199,6, top 50 = 248,8,
  top 100 = 259,8, top 1000 = 278,2 GB.
- Sihtkonto: 2 TB (Google AI Plus, ost kinnitatud Gmailist).
- Üle antud ja vastu võetud: top 2, 176,4 GB. Omanik kontrollitud
  mõlemal failil, lähte Drive kasutus vähenes oodatud võrra.

## Otsustuspuu

1. Perejagamine võimalik (sama riik, kutse jõuab kohale)?
   Jah -> jaga Google One ruumi, faile ära liiguta.
   Ei (eri riik / täis postkast) -> füüsiline üleandmine.
2. Eesmärk ruum vabastada, lingid/ajalugu säilitada?
   Jah -> omaniku üleandmine. Ei, vaja sõltumatut koopiat ->
   serveripoolne koopia (rclone --drive-server-side-across-configs).
3. Takeout ainult siis, kui vaja arhiivi väljaspool Google'it.
   Sadade GB puhul vale tööriist.

## API retsept (Fact, testitud)

Tavatarbija -> tavatarbija, iga fail eraldi (kaust sisu ei anna):

```
# 1) lähtekonto: jaga ilma meilita
POST /drive/v3/files/{id}/permissions?sendNotificationEmail=false
{"type":"user","role":"writer","emailAddress":"<saaja>"}
# 2) lähtekonto: märgi ootav omanik (sama permissionId)
PATCH /drive/v3/files/{id}/permissions/{pid}
{"role":"writer","pendingOwner":true}
# 3) saajakonto: võta vastu
PATCH /drive/v3/files/{id}/permissions/{pid}?transferOwnership=true
{"role":"owner"}
```

Lõksud, kõik testitud:

- `permissions.create` koos `pendingOwner:true` üksi EI tööta,
  pendingOwner jääb false. Vaja create + update kahes sammus.
- Direct `role=owner` create annab 403
  `consentRequiredForOwnershipTransfer`.
- `transferOwnership=true` koos role=writer annab 403.
- `sendNotificationEmail=false` create peal töötab ja meili ei
  tule (kontrollitud saaja Gmailist). Massüleandmine ei uputa
  postkasti.
- Jagamine/otsetee üksi ruumi ei vabasta. Alles vastuvõtt loeb.

## Kaardivaba autoriseerimine (Fact)

Assistentide konnektorid küsivad iga permission-muutuse kohta
kinnituskaardi. Massitööks autoriseeri kontod ühe korra OAuth'iga:

- rclone `authorize drive --auth-no-open-browser` kuulab
  127.0.0.1:53682 peal. Localhost lingi redirect annab Google'i
  OAuth URL'i, mille inimene avab telefonis, valib konto, lubab.
  Brauser suunatakse 127.0.0.1 peale, leht ei lae, aga aadress
  sisaldab ühekordset koodi. Inimene kleebib aadressi tagasi,
  agent kutsub localhost callback'i ise ja token maandub
  privaatsesse faili (chmod 600, mitte giti, mitte logisse).
- Tokenid elavad `~/.config/rclone/rclone.conf` sees, remoted
  lähte- ja sihtkonto nimega. Skript loeb access tokeni sealt,
  refresh ainult aegumise lähedal (kvoot!).
- Ühekordset koodi ära salvesta, ära korda, kasuta kohe.

## Kvoot (Fact + Likely)

- Fact: rclone shared client_id sai kohe 403 "Quota exceeded
  for quota metric 'Queries' ... Requests per minute".
  See on jagatud projekti kvoot, mitte konto oma.
- Skript peab: 403/429 peal ootama vähemalt 65 s, võrguvigadel
  (RemoteDisconnected) uuesti proovima uue request'iga, tempo
  umbes 1 fail sekundis või aeglasem, logi iga fail, resume
  logi pealt, topelt ei tee.
- Likely: oma Google Cloud projekti client_id annab oma kvoodi
  ja on õige järgmine samm massitööks. Testimata selles juhtumis.

## Järjekord ja piirid

- Suurimad esimesena (orderBy quotaBytesUsed desc või inventuuri
  sort). Esimene laine top 1000 = 278,2 GB, sellest 176,4 tehtud.
- Omaniku soov: vanimad väikesed ajaloolised failid jäävad
  lähtekontole (createdTime järgi 1979/1980/2002 asjad).
  Välistusnimekiri failina, mitte mälust.
- Kaustad ja otseteed eraldi laine: kausta omanik ei anna sisu,
  otsetee omanik ei liiguta sihtfaili ruumi.
- Gmail+Photos (siin 118 GB) ei liigu Drive üleandmisega.
  See on eraldi töö: Photos partner/jagamine või Takeout osade
  kaupa, Gmaili suurimate kirjade inventuur. Ära luba, et
  postkast saab Drive tühjendamisega korda.

## Tõestusstandard

Tehtud = mõlemalt poolt kontrollitud:
saajal owner=saaja ja usage kasvas; lähtel usageInDrive vähenes
üleantud mahu võrra. Logi (jsonl) iga faili kohta: proposed,
accepted, error koos koodiga. Push/ lubadus ei ole tõestus,
elus mõõt on.

## Failid selles pakis

- `index.html` sama pakk ühe lehena
- `inimestele.md` sama asi inimese keeles
- `ai-le.md` see fail
- `drive-kolimine.txt` kogu tekst ühes failis
