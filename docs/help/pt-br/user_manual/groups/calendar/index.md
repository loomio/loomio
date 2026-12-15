---
sections:
  introduction: c62d8e3cee8cc5b6
  subscribe: 99fdec315afe95c0
  privacy-and-updates: 50c85f8702c6be2e
  views: 77d7b2f225208407
  dashboard-calendar: 5e0beeda3e15a79f
  external-calendars: 1979845bfc76490a
generated:
  introduction: fdd39eb43b51341d
  subscribe: 1d945a4d58b6823a
  privacy-and-updates: 02302e714d41220a
  views: d378ec7218328348
  dashboard-calendar: 583d7e17a6dbfe0c
  external-calendars: 775f2a9bd4291eab
title: Calendário
title_source: d5d0a30b517e3bea
title_generated: b667fcdd17dac311
source_revision: '0877617ebb64acf8d0c2de766cd4cc22f0e57e00'
source_file: docs/help/en/user_manual/groups/calendar/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-15'
---

<!-- translation-section: introduction -->

# Calendário do grupo

A aba **Calendário** reúne os próximos Eventos do seu grupo, prazos de votação, datas de revisão de conclusões e quaisquer calendários externos conectados pelos admins do grupo. Abra qualquer entrada do Loomio para ir direto para essa enquete ou conclusão.

![Calendário do grupo na visualização Mês](group_calendar.png)

O Calendário fica desativado por padrão para que grupos que não precisam dele mantenham uma interface mais simples. Admins do grupo podem ativá-lo a qualquer momento em **Configurações → Recursos** (consulte [Configurações do grupo](/en/user_manual/groups/settings#group-features)).

<!-- translation-section: views -->

## Visualizações do calendário e criação de eventos

Alterne entre as visualizações **Mês**, **Semana**, **Dia**, **Ano** e **Próximos** na barra de ferramentas.

- **Mês, Semana e Dia** mostram entradas com horário marcado e de dia inteiro no seu fuso horário pessoal.
- **Ano** mostra todos os 12 meses de uma vez com pontos coloridos nos dias que têm entradas; selecione qualquer mês ou dia para ampliar.
- **Próximos** lista as próximas entradas em ordem cronológica.

![Calendário do grupo na visualização Ano](group_calendar_year.png)

Membros que podem iniciar enquetes podem escolher **Criar evento** diretamente na barra de ferramentas do calendário para agendar um novo [Evento](/en/user_manual/polls/events).

<!-- translation-section: dashboard-calendar -->

## Calendário do painel

Se você pertence a pelo menos um grupo com o Calendário ativado, uma aba **Calendário** também aparece no seu **Painel**. Ela combina Eventos, prazos de votação, datas de revisão de conclusões e calendários externos conectados de todos os seus grupos com o recurso ativado em uma única visualização, identificados pelo nome do grupo.

![Calendário do painel entre grupos](dashboard_calendar.png)

<!-- translation-section: subscribe -->

## Assinar no seu aplicativo de calendário

Escolha **Assinar** no calendário do grupo e copie o link do seu calendário pessoal para adicioná-lo como uma assinatura ativa no seu aplicativo de calendário:

![Assinar o calendário do grupo](group_calendar_subscribe.png)

- **Google Agenda:** No site, escolha **Outros calendários → Do URL** e cole o link.
- **Outlook:** Escolha **Adicionar calendário → Assinar na web** e cole o link.
- **Calendário da Apple:** Escolha **Arquivo → Nova Assinatura de Calendário** e cole o link.

Assine usando o link para que alterações futuras sejam sincronizadas automaticamente. Importar um arquivo `.ics` baixado cria uma cópia estática única que não receberá atualizações.

O feed de assinatura é somente leitura. As entradas direcionam de volta ao Loomio, onde você pode participar de discussões e decisões. Para confirmar presença em um Evento, responda ao convite do calendário ou [vote na enquete do Evento](/en/user_manual/polls/events#confirm-attendance-and-calendar-rsvp).

<!-- translation-section: external-calendars -->

## Calendários externos

Admins do grupo podem exibir eventos de calendários externos (como um Google Agenda compartilhado, reservas de salão comunitário ou feeds de feriados públicos) junto com o trabalho do Loomio nos calendários do grupo e do painel.

Escolha **Calendários externos** na barra de ferramentas do calendário, dê um nome e uma cor ao feed e cole um link `.ics` `https://` ou `webcal://`.

![Gerenciar calendários externos](group_calendar_external.png)

- Calendários externos são atualizados automaticamente em segundo plano a cada 30 minutos, e admins podem iniciar uma atualização manual a qualquer momento.
- URLs de feed costumam conter tokens privados, por isso são visíveis apenas para admins do grupo. Membros comuns veem o nome do calendário e seus eventos.
- Eventos de calendários externos são somente leitura na interface de calendário do Loomio e nunca são reexportados no feed de assinatura `.ics` de saída do seu grupo.

<!-- translation-section: privacy-and-updates -->

## Privacidade e atualizações

Mantenha o link de assinatura do seu calendário pessoal privado: qualquer pessoa com o link pode ler os detalhes do calendário exportados por ele, incluindo o seu provedor de calendário. O feed contém apenas o trabalho ao qual você tem acesso atualmente nesse grupo e omite endereços de e-mail dos participantes, votos e o conteúdo das discussões.

Você pode redefinir o seu link a qualquer momento na caixa de diálogo **Assinar**. O link antigo deixa de funcionar imediatamente e você precisará assinar novamente com o novo. Sair do grupo, perder o acesso ou desativar o Calendário interrompe a obtenção futura do feed; cópias já armazenadas em cache pelo seu aplicativo de calendário podem permanecer lá até serem removidas.

O seu aplicativo de calendário controla com que frequência atualiza feeds assinados, portanto as alterações podem levar algum tempo para aparecer. Continue contando com os convites de Eventos e as notificações do Loomio para atualizações urgentes.
