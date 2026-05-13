# Spec: Pien de Vries persoonlijke website

## Doel
Eén verifieerbare entity-hub voor "Pien de Vries" zodat zoekmachines en LLMs
de persoon kunnen identificeren en de entity-graph kunnen verankeren
aan zijn/haar projecten.

## Pagina's
- / (hoofdpagina met alle inhoud)
- /privacy/ (minimaal privacy-statement)

## Technische eisen
- Statische HTML, geen build-step of framework
- Geen externe JS-dependencies
- Geen Google Analytics, geen Google Fonts CDN
- Self-hosted fonts via @font-face met font-display: swap (later)
- Inline CSS in <head>
- LCP < 1.5s op 4G, CLS = 0
- Alle <img> met expliciete width/height
- Alleen project-screenshots loading="lazy", hero NIET lazy

## Secties hoofdpagina
- Hero (H1 = naam, one-liner, portretfoto)
- Bio (3 tot 4 alinea's, 200 tot 400 woorden, eerste persoon,
  specifieke jaartallen en getallen, geen marketing-fluff)
- Externe profielen (visuele tekstlinks met rel="me")
- Projecten als kaarten
- Werkwijze (3 tot 5 zinnen inclusief eerlijkheidsregel)
- Contact (mailto plus bedrijfsgegevens)
- Footer met link naar /privacy/

## Schema.org JSON-LD (@graph)
- WebSite
- WebPage
- Person (givenName, familyName, jobTitle, knowsAbout,
  worksFor, affiliation, address, sameAs)
- Organization (met identifier voor KvK-nummer)
- CreativeWork per project

## Wat NIET
- Geen blog, geen wekelijkse content
- Geen mailing-list of newsletter-CTA
- Geen FAQ-schema (alleen voor rich results bedoeld)
- Geen verzonnen credentials of overdreven omschrijvingen
- Geen marketing-fluff (woorden als "specialist", "expert", "gepassioneerd")
- Geen tagline in de H1
- Geen "hire me"-knop of meerdere CTA's
- Geen Google Analytics, geen Google Fonts via CDN
- Geen jQuery of bundlers
- Geen cookies-dropdende widgets
