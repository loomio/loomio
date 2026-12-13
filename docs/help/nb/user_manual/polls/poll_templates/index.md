---
sections:
  introduction: 6faf3959a24d633a
  create-a-poll-template: 0fafc6275b6c9153
  save-a-poll-as-a-template: 36dc7b5d410d0eea
  start-a-new-template: 4f14910d88b22de8
  edit-a-default-template: 6f1e7050d20ed373
  configure-the-template: 5fdb36299dd771b8
  template-title-subtitle-and-help: 5a3f6c78e32fb066
  voting-method: 3ad5838dfcb67da0
  example-title-details-and-tags: 0f0d84a8b9b6ecb2
  response-options: e6ef2fb08eb66840
  duration-and-settings: 9b3c78d3c0d4986a
  manage-the-template-list: a58617ec50baf468
  who-can-manage-templates: 2f0ab3bdaf9d093a
generated:
  introduction: 7cc72273a2f8e88e
  create-a-poll-template: d7cab9f29c216896
  save-a-poll-as-a-template: 955cd921f1ceca68
  start-a-new-template: 85fa276586937531
  edit-a-default-template: 58cf574540a0a5d3
  configure-the-template: 9c8e31689654bfb3
  template-title-subtitle-and-help: 0b02bd05399d645a
  voting-method: 7dd763ea1aabdd2b
  example-title-details-and-tags: cc87fc30c062ea0a
  response-options: 2cf739311e8cd2ac
  duration-and-settings: b58bab1e3e71e721
  manage-the-template-list: 8e801a7c3719212a
  who-can-manage-templates: ca01eb99e9e8fdd7
title: Avstemningsmaler
title_source: 114cca246e357304
title_generated: 9301c7ee5d6e0de8
translated:
  provider: codex/gpt-6.1-sol
  'on': '2026-12-10'
source_revision: c3468cd2cca41e549a30703466c65aedc94e697e
source_file: docs/help/en/user_manual/polls/poll_templates/index.md
---

<!-- translation-section: introduction -->

# Avstemningsmaler

Avstemningsmaler er gjenbrukbare utgangspunkter som vises når noen velger **Start en avstemning** eller **Ny avstemning**. En mal kombinerer en avstemningsmetode med forhåndsdefinert veiledning, svaralternativer og innstillinger.

Bruk denne siden til å angi hvilke maler som er tilgjengelige for en gruppe, eller til å lage en mal for din egen prosess. Se [Forslag](../proposals/) eller [Avstemninger](../proposal_types/) for å velge en mal for en bestemt avstemning. Se [Ta beslutninger](/guides/making-decisions/) for å lede en fullstendig beslutningsprosess.

Når du starter en avstemning, velger du fanen **Forslag** eller **Avstemning** og en mal som er tilgjengelig for gruppen.

Malen fyller inn en innledning, eksempelinnhold, alternativer og innstillinger. Gå gjennom og rediger disse for beslutningen du skal ta, før du starter avstemningen. Malen endres ikke når du redigerer en ny avstemning.

<!-- translation-section: create-a-poll-template -->

## Opprett en avstemningsmal

<!-- translation-section: save-a-poll-as-a-template -->

### Lagre som mal

Åpne handlingsmenyen til et eksisterende forslag eller en eksisterende avstemning og velg **Lagre som mal** for å bruke innholdet på nytt.

![Et forslag med handlingsmenyen åpen og Lagre som mal uthevet](save_as_template.png)

Avstemningsdatoer, velgere, stemmer, resultat og avstemningens konklusjon lagres ikke i malen.

<!-- translation-section: start-a-new-template -->

### Start en ny mal

Åpne mallisten og velg **Ny mal**. Start med et eksempel eller en tom mal, og velg deretter gruppen som skal bruke den.

![](proposal_template_setting.png)

<!-- translation-section: edit-a-default-template -->

### Rediger en standardmal

Åpne handlingsmenyen til en standardmal, for eksempel **Samtykke**, og velg **Rediger mal** for å tilpasse den. Dette alternativet er tilgjengelig for gruppeadminer. Når du lagrer, opprettes en egendefinert mal for gruppen din, og standardversjonen skjules fra gruppens malliste.

![Standardmalen Samtykke med handlingen Rediger mal synlig](edit_default_template.png)

<!-- translation-section: configure-the-template -->

## Malinnstillinger

Gi malen et navn og en undertittel som beskriver når den skal brukes. Juster eventuelle andre felt slik at malen er klar til gjenbruk, og velg deretter **Lagre mal**. Malen vises da når noen starter et nytt forslag eller en ny avstemning.

[![Det fullstendige malskjemaet for samtykkeprosessen Endring av retningslinjer](poll_template_new.png)](poll_template_new.png)

For frittstående avstemninger begrenser **Bare adminer kan legge til vedlegg** muligheten til å legge til nye filer og bilder i teksten (også i svar og tilsvar) til trådadminer og gruppeadminer. Avstemninger i en eksisterende tråd følger trådens innstilling for vedlegg. Endringer i en mal påvirker bare fremtidige avstemninger.

<!-- translation-section: template-title-subtitle-and-help -->

### Malens tittel, undertittel og hjelp

Bruk tittelen og undertittelen til å forklare når malen skal velges. Legg veiledning om prosessen, beslutningsregler og lenker til ressurser i **Malhjelp**.

<!-- translation-section: voting-method -->

### Avstemningsmetode

Velg hva deltakerne skal uttrykke, og hvordan resultatet skal beregnes:

- **Forslag**: ta stilling til en påstand med forhåndsdefinerte standpunkter;
- **Valg**: velg ett eller flere alternativer;
- **Poeng**: vurder hvert alternativ på en skala;
- **Fordeling**: fordel et begrenset antall poeng;
- **Rangering**: ranger alternativene etter preferanse;
- **Tidsavstemning**: angi når du er tilgjengelig; og
- **STV**: ranger kandidater i et forholdstallsvalg med flere vinnere.

Når du endrer avstemningsmetoden, endres feltene og resultatberegningen som er tilgjengelige i malen.

<!-- translation-section: example-title-details-and-tags -->

### Eksempeltittel, detaljer og tagger

Bruk veiledende tekst i eksempeltittelen og detaljene når hver avstemning trenger forskjellig innhold. Legg bare til standardtagger for kategorier når de gjelder hver gang malen brukes.

<!-- translation-section: response-options -->

### Svaralternativer

Metoder som Forslag og Valg lar deg konfigurere svaralternativer. Velg blyantikonet ved siden av et alternativ for å redigere:

- **Alternativnavn**: den korte svarbetegnelsen;
- **Ikon**: alternativets visuelle markør;
- **Betydning**: hva det uttrykker å velge alternativet; og
- **Spørsmål om begrunnelse**: spørsmålet som vises når noen begrunner stemmen sin.

![](poll_type_edit_option.png)

Definer alternativene slik at deltakerne kan skille dem fra hverandre uten å gjette. Betydningene bør samsvare med beslutningsreglene gruppen din faktisk bruker.

<!-- translation-section: duration-and-settings -->

### Varighet og innstillinger

Angi en standardvarighet som passer for de fleste bruksområdene til malen. Forfatteren kan endre avslutningstidspunktet for den enkelte avstemningen.

Andre standardinnstillinger styrer synligheten til resultatet, anonym avstemning, [vektet avstemning](../weighted_voting/), krav om begrunnelse for stemmen, påminnelser, kvorum og hvordan den enkelte metoden fungerer. Se [Innstillinger for forslag og avstemninger](../settings/) for detaljer.

<!-- translation-section: manage-the-template-list -->

## Administrer maler

Bruk handlingsmenyen ved siden av en mal til å:

- **Rediger** malens gjenbrukbare innhold og standardinnstillinger;
- **Flytt** malen til en annen plass i listen;
- **Skjul** malen for dem som starter avstemninger; eller
- **Slett** en egendefinert mal som ikke lenger trengs.

![Gruppens malliste med handlingsmenyen for samtykkeprosessen Endring av retningslinjer åpen](template_manage.png)

Velg **Vis skjulte maler** for å gå gjennom eller gjenopprette skjulte maler. Du kan skjule eller tilpasse standardmaler for gruppen din, men du kan ikke slette dem.

Endringer i en mal endrer ikke forslag eller avstemninger som allerede er startet fra den.

<!-- translation-section: who-can-manage-templates -->

### Hvem kan administrere maler

Gruppeadministratorer kan opprette og administrere alle avstemningsmalene i gruppen sin. De kan aktivere **Medlemmer kan opprette maler** under **Gruppeinnstillinger** → **Tillatelser**. Når dette er aktivert, kan medlemmer opprette maler og administrere maler de selv har laget.
