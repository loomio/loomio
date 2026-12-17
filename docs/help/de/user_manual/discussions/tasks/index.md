---
title: Checklisten
source_revision: 40c4188d88caa57bdf3a78d639031a03fcee385d
source_file: docs/help/en/user_manual/discussions/tasks/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-17'
sections:
  introduction: 1ebb4ca7303b08b6
  add-a-checklist: d14d992eb2736e47
  checklists-views: 19f776bd13c84877
  working-with-items: ab69c75e639a4118
  intended-limits: e493e96ae1ac227d
generated:
  introduction: 6ae9b7a1c446ca06
  add-a-checklist: d71ac8d9fb20434b
  checklists-views: 6558b28db3d42d0d
  working-with-items: 2682f3ba49cd3494
  intended-limits: 03edca0f272d828d
title_source: 4d03ed9d62c879a9
title_generated: 5ae52bdb07336695
---

<!-- translation-section: introduction -->

# Checklisten

Mit Checklisten kannst du interaktive Kontrollkästchen in Diskussionen, Kommentaren, Abstimmungen und Fazits einfügen und anschließend offene Einträge in einer Gruppe oder die dir zugewiesenen Einträge ansehen.

Checklisten befinden sich direkt in deinen Beiträgen statt in einem separaten Aufgabenmanager. Ihre Stärke liegt darin, vereinbarte nächste Schritte direkt neben dem Kontext festzuhalten, in dem sie beschlossen wurden – etwa in Sitzungsprotokollen, als nächste Schritte im Fazit einer Abstimmung, in Checklisten zur Veranstaltungsvorbereitung oder um festzuhalten, wer eine Aufgabe übernommen hat.

<!-- translation-section: add-a-checklist -->

## Eine Checkliste hinzufügen

Klappe beim Schreiben einer Diskussion, einer Abstimmung, eines Fazits oder eines Kommentars die Formatierungsleiste auf, wähle **Checkliste** und tippe jeden Eintrag neben seinem Kontrollkästchen ein.

![](tasklist1.png)

Wenn du in Markdown schreibst, kannst du Checklisten direkt mit der üblichen Kontrollkästchen-Syntax erstellen:

```markdown
- [ ] Open item
- [x] Completed item
- [-] Dismissed item
```

Erwähne ein Gruppenmitglied mit **@** in einem Checklisteneintrag, um ihm den Eintrag zuzuweisen. Durch die Erwähnung erhält die Person wie gewohnt eine Benachrichtigung und der Eintrag erscheint in ihrer persönlichen Ansicht **Checklisten**.

![](tasklist2.png)

<!-- translation-section: checklists-views -->

## Checklisten-Ansichten

Loomio sammelt Checklisteneinträge aus nicht gesperrten Threads in zwei Ansichten, gruppiert nach dem Thread, der Abstimmung oder dem Kommentar, zu dem sie gehören:

- **Alle Gruppen → Checklisten** zeigt Checklisteneinträge aus all deinen Gruppen an, in denen du mit **@erwähnt** wurdest.
- **Gruppenseite → Checklisten** zeigt Checklisteneinträge aus der gesamten Gruppe (und optional aus Untergruppen) an, mit Filtern für Status (**Zu erledigen**, **Erledigt**, **Verworfen** oder **Alle**), Person, Untergruppe, Kategorie-Schlagwort und Suche.

Jeder Eintrag verlinkt direkt zurück zum ursprünglichen Beitrag, damit du den umgebenden Kontext lesen kannst. Wenn ein Thread gesperrt wird, verschwinden seine Checklisteneinträge automatisch aus den aktiven Checklisten-Ansichten, bleiben im Thread aber erhalten.

Gruppen-Admins können den Tab „Checklisten“ unter **Einstellungen → Funktionen** ein- oder ausschalten.

![](task_list.png)

<!-- translation-section: working-with-items -->

## Einträge erledigen, verwerfen und bearbeiten

![](taskdone.png)

Checklisteneinträge haben drei Zustände, die alle direkt im Inhalt des Beitrags gespeichert werden:

- **Offen (`[ ]`):** erscheint unter **Zu erledigen** und zählt für den Zähler offener Einträge.
- **Erledigt (`[x]`):** wähle das Kontrollkästchen neben einem Eintrag beim Bearbeiten, beim Lesen des Beitrags oder in der Ansicht **Checklisten**. Wähle es erneut, um den Eintrag wieder zu öffnen.
- **Verworfen (`[-]`):** wähle in der Ansicht **Checklisten** bei einem offenen Eintrag **Verwerfen**, wenn er nicht mehr benötigt wird. Der Eintrag bleibt im Beitrag durchgestrichen sichtbar, statt Sitzungsnotizen zu löschen, und zählt nicht mehr als offen. Wähle in der Ansicht **Checklisten** **Wiederherstellen** (oder wähle im Beitrag das verworfene Kästchen), um ihn wieder zu öffnen.

### Berechtigungen und Verlauf

- **Abhaken oder verwerfen:** Alle, die den Beitrag bearbeiten dürfen – oder in diesem Checklisteneintrag **@erwähnt** sind –, können ihn als erledigt markieren, wieder öffnen oder verwerfen. So kann eine Person, der ein Eintrag im Kommentar eines anderen Mitglieds zugewiesen wurde, diesen erledigen oder verwerfen, ohne die Berechtigung zum Bearbeiten dieses Kommentars zu benötigen.
- **Bearbeiten oder löschen:** Wähle in der Ansicht **Checklisten** auf einer Karte **Bearbeiten**, um Checklisteneinträge in der ursprünglichen Diskussion, der Abstimmung oder dem Kommentar zu ändern oder zu löschen. Die Schaltfläche **Bearbeiten** erscheint nur, wenn du die Berechtigung hast, diesen Beitrag zu bearbeiten.
- **Änderungsverlauf:** Da die Zustände von Checklisten im Inhalt des Beitrags gespeichert sind, werden das Abhaken, Verwerfen, Bearbeiten oder Löschen eines Eintrags im Änderungsverlauf des Beitrags protokolliert.

Checklisten werden auch in E-Mail-Benachrichtigungen (`☐`, `☑`, `⊘`), Chat-Integrationen und Markdown-Exporte übernommen.

<!-- translation-section: intended-limits -->

## Bewusste Grenzen

Checklisten sind bewusst schlank gehalten, damit Loomio auf Diskussionen und Entscheidungsfindung fokussiert bleibt und kein Projektmanagementsystem wird.

- Es gibt keine Fälligkeitsdaten, automatischen Erinnerungs-E-Mails, Prioritäten, Abhängigkeiten, Kanban-Boards oder wiederkehrenden Aufgaben-Workflows.
- Checklisten eignen sich am besten für kurze Listen konkreter nächster Schritte, die zu einem Thread oder einer Entscheidung gehören.
- Wenn dein Team Projekt- oder Sprint-Tracking braucht, halte die Entscheidung und das übergeordnete Fazit in Loomio fest und verlinke auf dein dediziertes Projektmanagement-Tool. Unter [Integrationen](/en/user_manual/integrations) erfährst du, wie Loomio mit anderen Tools zusammenspielt.
