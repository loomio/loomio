---
sections:
  introduction: 958c4c9b9649f597
  schedule: bd69f316d2f0152c
  attendance: 9eb0de5f3b42648c
  changes: 12720ea0a416ae43
generated:
  introduction: 7ecf4c6f80e4323a
  schedule: 288ad41887bcfb17
  attendance: e8356d530cec7976
  changes: 662edf6256f298b3
title: Confirmação de presença
title_source: f9d5e50989eec0cc
title_generated: 2ab466fb05889625
source_revision: dbb3f4168778610efb3452d3a1bfa4e2796ca9de
source_file: docs/help/en/user_manual/polls/events/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-22'
---

<!-- translation-section: introduction -->

# Eventos

Use **Confirmação de presença** para agendar um evento e confirmar quem vai comparecer. Os Eventos incluem integração nativa com calendário: os convidados recebem convites de calendário padrão (`.ics`) e podem aceitar, marcar como provisório ou recusar diretamente pelo aplicativo de calendário — ou responder no Loomio com **Vai**, **Talvez** ou **Não vai**.

Escolha **Confirmação de presença** ao iniciar uma enquete, escolha **Criar evento** no [calendário do grupo ou do painel](/en/user_manual/groups/calendar) ou escolha **Criar um evento** na [conclusão de uma enquete de horário](/en/user_manual/polls/meeting_polls#share-an-outcome). Uma enquete de horário encontra o melhor horário; um Evento pede às pessoas que confirmem presença no horário escolhido.

<!-- translation-section: schedule -->

## Agendar um evento

![Agendar um evento](event_form.png)

Dê ao Evento um título, horários de início e término e um local ou link de reunião. Escolha o fuso horário do evento ou selecione **O dia todo** para um evento que dura um ou mais dias inteiros. Defina um prazo de resposta; por padrão, a confirmação de presença é encerrada quando o evento começa.

Os Eventos usam as mesmas permissões que outras enquetes. Pessoas que podem iniciar enquetes podem criar Eventos, e admins da conversa podem editá-los ou cancelá-los. As respostas de presença são nominais e têm o mesmo peso.

<!-- translation-section: attendance -->

## Confirmar presença e resposta pelo calendário

![Confirmar presença em uma enquete de Evento](event_attendance.png)

Convide pessoas usando os controles de eleitores do Evento. Cada convidado recebe um convite de calendário padrão que funciona com Google Agenda, Calendário da Apple (iCloud), Outlook e Microsoft 365, Fastmail, Proton Mail, Yahoo, Zoho e outros aplicativos de calendário compatíveis com respostas por e-mail (iMIP).

Quando alguém responde no aplicativo de calendário, o Loomio registra automaticamente o voto:

- **Aceitar** registra **Vai**.
- **Provisório / Talvez** registra **Talvez**.
- **Recusar** registra **Não vai**.

As pessoas também podem responder ou alterar sua resposta diretamente no Loomio usando as opções **Vai**, **Talvez** e **Não vai**. Se um aplicativo de calendário não enviar respostas por e-mail, use o link no convite para responder no Loomio.

**Sem resposta** significa que o Loomio não tem nenhuma resposta de presença dessa pessoa. Isso não indica se ela recebeu ou leu o convite. As informações de entrega de e-mail são separadas da presença.

A presença aparece em três grupos — **Vai**, **Talvez** e **Não vai** — cada um mostrando uma contagem e os avatares dos participantes, com os nomes exibidos ao passar o mouse ou focar. Escolha **Mostrar mais** para carregar avatares adicionais em grupos maiores. **Sem resposta** aparece separadamente abaixo.

<!-- translation-section: changes -->

## Alterar ou cancelar um evento

Editar o título, o local, os detalhes ou a programação do evento envia convites de calendário atualizados para todos que receberam um anteriormente, atualizando o registro em seus aplicativos de calendário. Uma alteração no horário de início ou término solicita novas confirmações de presença.

Escolha **Cancelar evento** para cancelar o evento e enviar cancelamentos de calendário, de modo que o evento seja marcado como cancelado nos calendários dos convidados. Encerrar a confirmação de presença antecipadamente encerra as respostas mantendo o evento agendado.

Se você alterar seu endereço de e-mail no Loomio, seus endereços pessoais de convite de calendário serão atualizados automaticamente para que as respostas continuem correspondendo ao seu endereço de e-mail atual.

Os Eventos também aparecem nos [calendários do grupo e do painel](/en/user_manual/groups/calendar). Assinar o calendário de um grupo permite que as pessoas acompanhem os próximos trabalhos; elas ainda respondem a cada Evento (no Loomio ou pelo convite de calendário) para confirmar presença.
