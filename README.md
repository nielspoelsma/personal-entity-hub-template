# Personal Entity Hub Template

Een minimale template voor een persoonlijke website die fungeert als entity-hub voor zoekmachines en LLMs. Statische HTML, geen build-step, geen tracking, deploybaar op Cloudflare Pages.

**Live referentie**: [nielspoelsma.nl](https://nielspoelsma.nl)

## Wat is een entity-hub?

Een entity-hub is een persoonlijke website die als doel heeft Google's knowledge graph, Bing's entity-engine en LLMs (zoals ChatGPT) eenduidig te informeren over wie je bent, waar je aan werkt en hoe je bereikbaar bent. Het is geen marketing-site, geen blog en geen lead-funnel.

De template is geschreven met E-E-A-T (Experience, Expertise, Authoritativeness, Trustworthiness) als uitgangspunt.

## Wat zit erin

- Statische HTML met inline CSS (geen build, geen framework)
- Schema.org JSON-LD `@graph` met Person, Organization, WebSite en WebPage
- Een privacy-pagina (noindex, geen analytics)
- Robots.txt en sitemap.xml
- Manifest voor mobiele home-screen
- Bash-helper script voor interactief invullen

## Wat zit er NIET in

- Geen JavaScript-frameworks
- Geen Google Analytics, geen Google Fonts CDN, geen externe tracking
- Geen cookie-banner (omdat geen cookies)
- Geen contactformulier (alleen mailto-links)
- Geen blog of CMS
- Geen marketing-fluff in de copy

Bewust minimalistisch. Voor wie meer wil, is dit het verkeerde startpunt.

## Mapstructuur

```
.
├── README.md
├── LICENSE
├── setup.sh                    # interactief invul-script
│
├── template/                   # PURE placeholders met TODO-tags
│   ├── index.html
│   ├── privacy/index.html
│   ├── robots.txt
│   ├── sitemap.xml
│   ├── site.webmanifest
│   ├── spec.md
│   └── img/portret-placeholder.svg
│
└── example/                    # WERKEND voorbeeld (fictieve Pien de Vries)
    ├── index.html              # open in browser voor live preview
    ├── privacy/index.html
    └── ... (idem als template/)
```

## Hoe te gebruiken

### Optie 1: Use this template (aanbevolen)

Op GitHub: klik **Use this template** rechtsboven. Geef je nieuwe repo een naam en je hebt een schone kopie zonder commit-history.

Daarna kies je een van twee paden:

**Pad A: setup.sh draaien (Mac/Linux/Git Bash)**

```bash
git clone https://github.com/JOUW_USERNAME/JOUW_REPO.git
cd JOUW_REPO
./setup.sh
```

Het script vraagt naar naam, domeinnaam, e-mail, bedrijfsgegevens en genereert een nieuwe map met alle placeholders vervangen. De TODO-tags in de bio en projecten blijven staan, die vul je daarna zelf in.

**Pad B: handmatig invullen**

Kopieer de `template/` map naar een eigen projectmap, dan in VS Code Ctrl+H gebruiken om alle `[NAAM]`, `[DOMEIN]`, etc. te vervangen.

### Optie 2: Direct clonen

```bash
git clone https://github.com/nielspoelsma/personal-entity-hub-template.git
cd personal-entity-hub-template
./setup.sh
```

## Credit-link in de footer

Standaard plaatst `setup.sh` een subtiele link in de footer: "Built with this template" naar de template-repo. Tijdens setup wordt expliciet gevraagd of je deze wilt behouden. Het is volledig optioneel.

Waarom default ingeschakeld: zo blijft de template vindbaar voor anderen die hetzelfde willen. Een eerlijke ruil voor gratis gebruik, maar geen verplichting.

Wil je de link later alsnog verwijderen of toevoegen? Hij staat in de `<footer>` van `index.html` en `privacy/index.html`.

## Placeholders

| Placeholder | Wat | Voorbeeld |
|------------|------|-----------|
| `[NAAM]` | Volledige naam | Niels Poelsma |
| `[VOORNAAM]` | Voornaam | Niels |
| `[ACHTERNAAM]` | Achternaam | Poelsma |
| `[TAGLINE]` | One-liner onder de naam | Mede-oprichter Hellotest. |
| `[BESCHRIJVING]` | Meta-description (1 zin) | Mede-oprichter Hellotest. Werkt sinds 2003 aan SEO. |
| `[DOMEIN]` | Domein zonder protocol | nielspoelsma.nl |
| `[FOTO_BESTAND]` | Bestandsnaam portret in img/ | niels-poelsma.jpg |
| `[JOBTITLE]` | Jobtitel | Mede-oprichter Hellotest |
| `[EMAIL_PRIMARY]` | E-mailadres | niels@nipoma.nl |
| `[STAD]` | Woonplaats | Haarlem |
| `[LAND_CODE]` | Landcode | NL |
| `[LINKEDIN_URL]` | LinkedIn profiel | https://www.linkedin.com/in/nielspoelsma/ |
| `[GITHUB_URL]` | GitHub profiel | https://github.com/nielspoelsma |
| `[BEDRIJF_NAAM]` | Bedrijfsnaam kort | Nipoma |
| `[BEDRIJF_LEGAL]` | Bedrijfsnaam formeel | Nipoma B.V. |
| `[KVK_NUMMER]` | KvK-nummer | 82110956 |
| `[DATE_PUBLISHED]` | ISO publicatiedatum | 2026-05-12 |
| `[DATE_MODIFIED]` | ISO datum laatste wijziging | 2026-05-13 |
| `[JAAR]` | Jaar voor copyright | 2026 |

## Wat je daarna moet doen

Het script (en de placeholders) regelt de basis. Daarna vul je zelf in:

1. **Bio**: 3 tot 4 alinea's onder "Over mij". De template heeft daar TODO-tags staan, die moet je vervangen door echte tekst. Schrijf in eerste persoon, met specifieke jaartallen en getallen. Geen marketing-fluff (geen woorden als "specialist", "expert", "gepassioneerd").
2. **Projecten**: dupliceer het `<li class="project">` blok in `index.html` per project. Vul naam, URL, periode, status, beschrijving en KPI's in.
3. **Werkwijze**: 3 tot 5 zinnen over hoe je werkt, inclusief een eerlijkheidsregel ("wat ik niet doe").
4. **Portretfoto**: 800x800px JPG, plaats in `img/` met de bestandsnaam die je tijdens setup koos.
5. **Favicon**: genereer via [realfavicongenerator.net](https://realfavicongenerator.net) of [favicon.io](https://favicon.io), plaats bestanden in root.

**Belangrijk**: de bio en werkwijze in `template/index.html` bevatten gele TODO-tags. Die zijn opzettelijk lelijk zodat je ze niet per ongeluk publiceert. Vervang alle TODO-tags door echte content vóór je deployt.

## Deploy op Cloudflare Pages

Aangenomen dat je site lokaal werkt:

1. Push je site naar een GitHub-repo
2. Cloudflare Dashboard, Workers & Pages, Pages-tab, Create, Connect to Git
3. Selecteer je repo, kies build-settings: framework `None`, build command leeg, output `/`
4. Deploy. Je krijgt een `.pages.dev` URL
5. Custom domain koppelen: Pages-project, Custom domains, vul je domein in. Cloudflare leidt je door DNS-overzet.

Eindresultaat: gratis hosting, gratis SSL, automatische deploy bij elke `git push`.

## Tips

- Test lokaal met de Live Server extensie in VS Code, niet via dubbelklik op `index.html`
- Valideer je JSON-LD via [validator.schema.org](https://validator.schema.org)
- Valideer rich results via [search.google.com/test/rich-results](https://search.google.com/test/rich-results)
- Voeg je site toe aan Google Search Console en Bing Webmaster Tools na deploy
- Stuur sitemap.xml in bij beide

## Bijdragen

Issues, suggesties en PRs welkom. Hou het minimaal: deze template is opzettelijk klein.

## License

MIT. Zie LICENSE-bestand. Vrij te gebruiken voor persoonlijke en commerciële sites.
