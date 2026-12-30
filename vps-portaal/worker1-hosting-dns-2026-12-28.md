# Worker 1: hosting/DNS rikastamine 2026-12-28

Agent: Muse subagent worker 1, VPS/free-services rikastamine. Info saadud: veebiotsing 2026-12-28 (ametlikud dokumendid otsingutulemustes + ülevaated, mis viitavad ametlikele hindadele, kontrollikuupäevad all) ja VM failid free-services/catalogue.md, vps-portaal/entities/baas.json. VM-is veel seotud: free-services/catalogue.md, muse-research/dns-and-similar-services.md, cooperation/odav-hosting-vps-alla-10eur-2026-12-15.md. Midagi ei ostetud, avalikult ei postitatud.

## Railway Websites / Railway
- Ametlik: railway.com (pricing/docs/changelog ametlikud lehed otsingu kaudu)
- Free: $0, kaarti ei vaja, alates 2026-12-04 $5 kasutuskrediiti kuus, 1 projekt, 3 teenust, 1 vCPU / 0.5 GB RAM teenuse kohta, 0.5 GB volume, 10 GB bucket, teenused magavad 5-10 min pärast viimast outbound liiklust.
- Ülevaated: G2 4.4/5, 99 arvustust https://www.g2.com/products/railway/reviews ; Trustpilot nõrk, 1.9, 124 arvustust https://www.trustpilot.com/review/railway.com?page=5
- Seotud: GitHub deploy, Postgres/MySQL/Redis/MongoDB, static Websites, custom domain free staatuses vastuolu allikates, kontrollida kontos.
- Extra: Margusele mirror/doorway, mitte ainus kodu, magamine ja krediidi otsasaamine risk.
- Allikad: https://vibeliftoff.com/guides/railway-free-plan-5-dollars/ , https://freevpslab.com/posts/railway-free-plan-5-dollars/

## GitHub Pages
- Ametlik: docs.github.com Pages limits https://docs.github.com/api/article?pathname=/en/pages/getting-started-with-github-pages/github-pages-limits
- Free: public repo GitHub Free, published site max 1 GB, source repo soovitus 1 GB, soft bandwidth 100 GB/kuu, soft 10 buildi/tund, deploy timeout 10 min, 1 user/org site konto kohta. Äri/e-commerce/SaaS free hostinguna keelatud.
- Ülevaade: https://strictthemes.com/guides/github-pages-overview/
- Seotud: songs atlas luureamet.github.io/Muse-margus-public, public door, Actions workflow.
- Extra: tõendatud elus Margusel, public only.

## Cloudflare Pages
- Ametlik: cloudflare.com / developers.cloudflare.com Pages limits ja Workers pricing (otsingus viidatud)
- Free: static asset requests free ja unlimited, 500 buildi/kuu, 1 concurrent, 20 min timeout, 20,000 faili, 25 MiB fail, 100 custom domaini projekti kohta, Functions 100,000 requesti/päev, 10 ms CPU.
- Ülevaated: G2 Cloudflare 4.5/5, Trustpilot nõrk 1.3-1.5 allikati; https://www.g2.com/categories/hosting , https://alpina-tech.com/cloud/cloudflare-pages/
- Seotud: DNS, CDN, Workers, R2, D1, KV.
- Extra: parim free static mirror bandwidthi mõttes, failiarv ja 25 MiB piir.

## Cloudflare R2
- Ametlik: cloudflare.com R2 pricing (otsingus viidatud)
- Free: 10 GB-month storage, 1M Class A, 10M Class B operatsiooni kuus, egress free. Standard storage ainult. Üle selle $0.015/GB-month 2026, 2027 tõus $0.0185 ühe allika järgi.
- Ülevaade: https://aitamer.news/posts/what-a-static-site-costs-at-10-000-pages-on-a-free-tier/
- Seotud: S3 compatible, Pages suured failid, audio/PDF mirror.
- Extra: kaart/konto võib vaja olla, private data ettevaatlikult.

## deSEC
- Ametlik: desec.io
- Free: kõigile tasuta, mittetulunduslik, DNSSEC alati, REST API, anycast, paid plaani ei ole. Domain limit algab 1-st ühe ülevaate järgi, support best effort, SLA puudub.
- Ülevaated: https://dnsguild.com/blog/free-google-cloud-dns-alternative/ , https://dnspanopticon.com/support/best-dns-hosting/
- Seotud: DNSSEC, Terraform, dedyn.io.
- Extra: Margusele test zone mirror DNS, müügilehter puudub.

## Bunny DNS / CDN
- Ametlik: bunny.net
- Free/cheap: DNS kuni 500 domeeni tasuta, $1/kuu konto miinimum kui ainult DNS, unlimited queries, DNSSEC, health monitoring. CDN $0.01/GB EU/NA, $1 miinimum.
- Ülevaated: G2 Bunny CDN 4.8/5, Trustpilot 4.8-4.9; https://www.rfp.wiki/it-security/secure-access-service-edge/cloudflare/bunny-net , https://toolradar.com/best/cloud-infrastructure
- Seotud: CDN, storage, stream, Shield WAF.
- Extra: 9 domeeni jaoks tugev, aga $1 miinimum tähendab mitte täiesti tasuta.

## Hurricane Electric Free DNS
- Ametlik: dns.he.net / he.net
- Free: tasuta konto, forward/reverse DNS, slave/secondary zones, dynamic DNS, ALIAS/CAA, DNSSEC puudub (exploring).
- Ülevaated: https://dnspanopticon.com/support/best-dns-hosting/ , https://whichdevtool.com/cdn-dns/
- Seotud: IPv6, tunnelbroker, secondary DNS.
- Extra: vana usaldusväärne secondary, liides vana.

## ClouDNS
- Ametlik: cloudns.net
- Free: 1 zone, 50 recordi, 500,000 query/kuu, 4 unicast serverit, DNSSEC/API/anycast free puudub. Premium S $2.95/kuu.
- Ülevaated: https://dnsguild.com/blog/free-google-cloud-dns-alternative/ , https://bestreview.top/best/dns-hosting
- Seotud: GeoDNS, DDoS protected DNS, mail forward, dynamic DNS.
- Extra: üks zone testiks, mitte 9 domeeni free.

## Veebimajutus / Elkdata
- Ametlik: https://www.veebimajutus.ee/en/hosting-packages
- Hinnad VAT-iga allikati: Start 8.95 €/kuu, Standard 14.95 €/kuu või 11.95 € aastaarvel, Pluss 21.95 €/kuu või 17.95 € aastaarvel, Preemium 29.95 / 23.95 €. Pluss 30 päeva tasuta proov.
- Marguse seis VM-ist: arvutiministeerium.ee PLUSS kuni 2027-11-26, 300 GB ketas, 9 domeeni, palju e-postkaste, SSH port 1022.
- Ülevaated: https://domains.hk/providers/veebimajutus , https://www.whtop.com/review/veebimajutus.ee
- Seotud: domeenid, e-post, WordPress, SSH, git hosting peegel, VPS portaal ise seal.
- Extra: Eesti firma Elkdata OÜ, Telliskivi 60/2 Tallinn allika järgi; VPS/dedicated toodet ei ole, shared hosting.

## Küsimused jätkajale
- Railway Websites custom domain free: ametlikud lehed vastuolus, kontos kontrollida.
- Cloudflare konto seis Margusel ja R2 kaartinõue.
- deSEC domain limit täpne arv ametlikust dokumendist.
- Bunny $1 miinimum ja makseviis Margusele sobivus.

---
HTML versioon asub: https://arvutiministeerium.ee/vps-portaal/tasuta-teenused.html
Portaal: https://arvutiministeerium.ee/vps-portaal/
Entiteedibaas: https://arvutiministeerium.ee/vps-portaal/entities/
Märge: txt/md on algtekst, HTML-is on lisaväärtused, kujundus, otsing, teemad ja lingid.
