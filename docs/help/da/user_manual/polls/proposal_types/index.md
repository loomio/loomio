---
sections:
  introduction: b1e47b79e1cf4c0c
  simple-poll: d437badaa5e1ff1b
  score-poll: d1c99e30207c139e
  dot-vote: 03577c30860a5c31
  ranked-choice: 7e607a1e888492bd
  time-poll: 2d3a0a815016193b
  stv-election: 9441a2e75914e095
  event-rsvp: a5d00460f660076b
generated:
  introduction: 81892f70b48bc851
  simple-poll: 1bc75e8f40ac81ab
  score-poll: b204b34fc5eeeb28
  dot-vote: 5046dc79e2e1411f
  ranked-choice: 6be7dcb0b236bb8c
  time-poll: 190fa8c28111fec7
  stv-election: 439213c9e6f54564
  event-rsvp: ddd8d3ab8937ec88
title: Afstemninger
title_source: 996729458535904a
title_generated: d246fe9fb8b86dfb
source_revision: 71806cdae01715d0b92e9b60aa406876cea145fc
source_file: docs/help/en/user_manual/polls/proposal_types/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-21'
---

<!-- translation-section: introduction -->

# Afstemninger

Afstemninger indsamler valg, tilgængelighed, tilmeldinger, pointfordelinger, vurderinger, rangeringer eller stemmesedler til valg. Vælg en afstemningsmetode ud fra, hvad deltagerne har brug for at udtrykke, og hvordan du planlægger at bruge resultatet. Brug et [forslag](/en/user_manual/polls/proposals/), når folk skal tage stilling til et udsagn eller en fremgangsmåde.

![Afsnittet Afstemninger i skabelonvælgeren med Flervalg, Tidsafstemning, Begivenhedstilmelding, Prikafstemning, Vurderingsafstemning, Rangering og Valg](poll_templates_list.png)

| Hvad du vil gøre | Metode | Sådan fungerer resultatet |
| --- | --- | --- |
| Find populære muligheder, eller lav en kort liste | [Flervalg](/en/user_manual/polls/choose) | Tæller valg for hver mulighed |
| Find et mødetidspunkt | [Tidsafstemning](/en/user_manual/polls/meeting_polls) | Viser tilgængelighed for hvert tidspunkt |
| Bekræft deltagelse på et planlagt tidspunkt | [Begivenhedstilmelding](/en/user_manual/polls/events) | Registrerer svarene Deltager, Måske og Deltager ikke |
| Prioriter med et begrænset antal point | [Prikafstemning](/en/user_manual/polls/allocate) | Lægger de tildelte point for hver mulighed sammen |
| Sammenlign styrken af opbakning til mulighederne | [Vurderingsafstemning](/en/user_manual/polls/score) | Samler scorer på en fælles skala |
| Sæt muligheder i rækkefølge efter præference | [Rangering](/en/user_manual/polls/rank) | Samler rangeringer til en pointbaseret rækkefølge |
| Vælg én eller flere vindere forholdsmæssigt | [Valg](/en/user_manual/polls/stv) | Tæller rangerede stemmesedler med Single Transferable Vote (STV) |

<!-- translation-section: simple-poll -->

<a id="simple-poll"></a>

## Flervalg

[Flervalg](/en/user_manual/polls/choose/) lader deltagerne vælge en eller flere muligheder. Brug den til at finde den mest populære mulighed eller lave en kort liste.

<!-- translation-section: time-poll -->

## Tidsafstemning

[Tidsafstemning](/en/user_manual/polls/meeting_polls/) lader deltagerne vise, hvornår de er til rådighed. Brug metoden til at planlægge et møde eller en begivenhed på tværs af tidszoner.

<!-- translation-section: event-rsvp -->

## Begivenhedstilmelding

[Begivenhedstilmelding](/en/user_manual/polls/events/) planlægger en begivenhed med kalenderinvitationer (`.ics`) og beder folk om at bekræfte, om de svarer Deltager, Måske eller Deltager ikke.

<!-- translation-section: dot-vote -->

<a id="dot-vote"></a>

## Prikafstemning

[Prikafstemning](/en/user_manual/polls/allocate/) giver hver deltager et fast antal point til at fordele mellem mulighederne. Brug den til at prioritere, når valget af én ting betyder mindre opmærksomhed eller færre ressourcer til en anden.

<!-- translation-section: score-poll -->

<a id="score-poll"></a>

## Vurderingsafstemning

[Vurderingsafstemning](/en/user_manual/polls/score/) lader deltagerne vurdere hver mulighed på den samme numeriske skala. Brug den til at sammenligne styrken af opbakning, parathed, egnethed eller vigtighed på tværs af mulighederne.

<!-- translation-section: ranked-choice -->

## Rangering

[Rangering](/en/user_manual/polls/rank/) lader deltagerne sætte muligheder i rækkefølge efter præference. Brug den til at finde den rækkefølge, gruppen samlet set foretrækker, eller udpege én førende mulighed.

<!-- translation-section: stv-election -->

## Valg

[Valg](/en/user_manual/polls/stv/) bruger Single Transferable Vote (STV), så deltagerne rangerer kandidater i rækkefølge efter præference. Brug den til at vælge et udvalg, en bestyrelse eller en gruppe delegerede forholdsmæssigt, eller til at vælge en enkelt vinder med præferencevalg (instant-runoff voting).
