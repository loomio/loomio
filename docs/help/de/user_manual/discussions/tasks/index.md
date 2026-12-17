---
title: Checklisten
source_revision: bcff84cbbb66218abcdfc5cfc1fd59d5f051347c
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-18'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: f115b641c3808867
  checklists-views: 1e818eb79103c275
  working-with-items: d74545d03e449a0c
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 65197815928adf8a
  add-a-checklist: 5693b3b51f92c0b2
  checklists-views: ec40a31754706991
  working-with-items: a42a535c2de76541
  intended-limits: 313aa8db11395c14
title_source: 4d03ed9d62c879a9
title_generated: 5ae52bdb07336695
---

<!-- translation-section: introduction -->

# Checklisten

Mit Checklisten kannst du interaktive Kontrollkästchen in Diskussionen, Kommentaren, Abstimmungen und Fazits hinzufügen und anschließend offene Einträge in einer Gruppe oder dir zugewiesene Einträge anzeigen.

Checklisten befinden sich direkt in deinen Beiträgen statt in einem separaten Aufgabenmanager. Ihre Stärke liegt darin, vereinbarte nächste Schritte direkt neben dem Kontext festzuhalten, in dem sie beschlossen wurden – etwa in Sitzungsprotokollen, nächsten Schritten im Fazit einer Abstimmung, Vorbereitungslisten für Veranstaltungen oder beim Festhalten, wer sich freiwillig für eine Aufgabe gemeldet hat.

<!-- translation-section: add-a-checklist -->

## Eine Checkliste hinzufügen

Klappe beim Schreiben einer Diskussion, einer Abstimmung, eines Fazits oder eines Kommentars die Formatierungsleiste auf, wähle **Checkliste** aus und tippe jeden Eintrag neben sein Kontrollkästchen.

Wenn du in Markdown schreibst, kannst du Checklisten direkt mit der Standard-Syntax für Kontrollkästchen erstellen:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Erwähne ein Gruppenmitglied mit **@** in einem Checklisten-Eintrag, um es diesem zuzuweisen. Durch das Erwähnen erhält die Person wie gewohnt eine Benachrichtigung und der Eintrag erscheint in ihrer persönlichen Ansicht **Checklisten**.

![Formatierungsleiste des Editors mit hervorgehobener Checkliste und einem zugewiesenen Regatta-Checklisten-Eintrag](tasklist2.png)

<!-- translation-section: checklists-views -->

## Checklisten-Ansichten

Loomio sammelt Checklisten-Einträge aus nicht gesperrten Threads in zwei Ansichten, gruppiert nach dem Thread, der Abstimmung oder dem Kommentar, zu dem sie gehören:

- **Alle Gruppen → Checklisten** zeigt Checklisten-Einträge aus allen deinen Gruppen, in denen du **@erwähnt** wurdest.
- **Gruppenseite → Checklisten** zeigt Checklisten-Einträge aus der gesamten Gruppe (und optional aus Untergruppen), mit Filtern für Status (**Zu erledigen**, **Erledigt**, **Verworfen** oder **Alle**), Person, Untergruppe, Kategorie-Schlagwort und Suche.

Jeder Eintrag verlinkt direkt zurück zum ursprünglichen Beitrag, damit du den umgebenden Kontext lesen kannst. Wenn ein Thread gesperrt wird, verschwinden seine Checklisten-Einträge automatisch aus den aktiven Checklisten-Ansichten, bleiben aber im Thread erhalten.

Gruppen-Admins können den Tab „Checklisten“ unter **Einstellungen → Funktionen** ein- oder ausschalten.

![Übersichtsseite Checklisten mit offenen und erledigten Regatta-Einträgen sowie Filtern](task_list.png)

<!-- translation-section: working-with-items -->

## Einträge erledigen, verwerfen und bearbeiten

![Dargestellter Thread-Kontext mit einem abgehakten, erledigten Checklisten-Eintrag](taskdone.png)

Checklisten-Einträge haben drei Zustände, die alle direkt im Inhalt des Beitrags gespeichert werden:

- **Offen (`[ ]`):** erscheint unter **Zu erledigen** und zählt für den Zähler der offenen Einträge.
- **Erledigt (`[x]`):** wähle das Kontrollkästchen neben einem Eintrag beim Bearbeiten, beim Lesen des Beitrags oder in der Ansicht **Checklisten** aus. Wähle es erneut aus, um den Eintrag wieder zu öffnen.
- **Verworfen (`[-]`):** wähle bei einem offenen Eintrag in der Ansicht **Checklisten** die Option **Verwerfen**, wenn der Eintrag nicht mehr benötigt wird. Der Eintrag bleibt im Beitrag durchgestrichen sichtbar, statt Sitzungsnotizen zu löschen, und zählt nicht mehr als offen. Wähle **Wiederherstellen** in der Ansicht **Checklisten** (oder wähle das verworfene Kästchen im Beitrag), um ihn wieder zu öffnen.

### Berechtigungen und Verlauf

- **Abhaken oder verwerfen:** Alle, die den Beitrag bearbeiten dürfen – sowie alle, die in diesem Checklisten-Eintrag **@erwähnt** wurden –, können ihn als erledigt markieren, wieder öffnen oder verwerfen. Das bedeutet, dass eine Person, der ein Eintrag im Kommentar eines anderen Mitglieds zugewiesen wurde, diesen erledigen oder verwerfen kann, ohne Bearbeitungsrechte für diesen Kommentar zu benötigen.
- **Bearbeiten oder löschen:** Wähle in der Ansicht **Checklisten** auf einer Karte **Bearbeiten**, um Checklisten-Einträge in der ursprünglichen Diskussion, Abstimmung oder im Kommentar zu ändern oder zu löschen. Die Schaltfläche **Bearbeiten** erscheint nur, wenn du berechtigt bist, diesen Beitrag zu bearbeiten.
- **Bearbeitungsverlauf:** Da Checklisten-Zustände im Inhalt des Beitrags gespeichert sind, wird jedes Abhaken, Verwerfen, Bearbeiten oder Löschen eines Eintrags im Bearbeitungsverlauf des Beitrags festgehalten.

Checklisten werden auch in E-Mail-Benachrichtigungen (`☐`, `☑`, `⊘`), Chat-Integrationen und Markdown-Exporte übernommen.

<!-- translation-section: intended-limits -->

## Bewusste Grenzen

Checklisten sind bewusst schlank gehalten, damit Loomio auf Diskussionen und Entscheidungen fokussiert bleibt und nicht zu einem Projektmanagementsystem wird.

- Es gibt keine Fälligkeitsdaten, automatischen Erinnerungs-E-Mails, Prioritäten, Abhängigkeiten, Kanban-Boards oder wiederkehrenden Aufgabenabläufe.
- Checklisten eignen sich am besten für kurze Listen konkreter nächster Schritte, die mit einem Thread oder einer Entscheidung verknüpft sind.
- Wenn dein Team Projekt- oder Sprint-Tracking benötigt, halte die Entscheidung und das übergeordnete Fazit in Loomio fest und verlinke auf dein dediziertes Projektmanagement-Tool. Unter [Integrationen](/en/user_manual/integrations) erfährst du, wie Loomio mit anderen Tools zusammenarbeitet.
