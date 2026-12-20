---
title: Endereço de e-mail
source_revision: 4b9b6ff229566ea03eb7e82e56e253145d4aeb91
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-20'
sections:
  introduction: e70a3cdc7f72aa5c
  preventing-unauthorized-emails: e58e75c9c03f2c86
generated:
  introduction: 56017e14427fb600
  preventing-unauthorized-emails: 2c04f74a2c75633a
title_source: f2488fd4ef4adbc6
title_generated: 32c13b636f1f855f
---

<!-- translation-section: introduction -->

# Endereço de e-mail do grupo

Cada grupo no Loomio tem seu próprio endereço de e-mail. Você pode enviar ou encaminhar um e-mail para esse endereço para iniciar uma nova conversa no grupo.

Você pode encontrar o endereço de e-mail do grupo em **Configurações** na página do grupo:

![Localização do endereço de e-mail em Configurações na página do grupo](email_email_button.png)

Quando você envia um e-mail para esse endereço, o Loomio cria uma nova conversa. O assunto do e-mail se torna o título da conversa, o corpo se torna a descrição da conversa e todos os arquivos anexados são adicionados à conversa.

O Loomio usa o endereço do campo "De" do e-mail para identificar o remetente como membro do grupo e defini-lo como autor da conversa.

<!-- translation-section: preventing-unauthorized-emails -->

## Como impedir e-mails não autorizados

Para impedir que pessoas que não são membros iniciem conversas, o Loomio exige que o endereço do campo "De" de um e-mail recebido corresponda ao endereço de e-mail de um membro do grupo.

Se um membro enviar um e-mail de um endereço não reconhecido, o Loomio retém o e-mail e notifica os admins do grupo. Na página **E-mails recebidos** do grupo, clique em um e-mail retido para selecioná-lo e escolha **Aprovar** para adicionar o endereço como endereço alternativo desse membro, ou selecione um ou mais e-mails e escolha **Bloquear endereço** para rejeitar os próximos e-mails desses endereços.

Depois que um endereço alternativo é adicionado, os próximos e-mails desse endereço iniciam conversas imediatamente.

![Botões Aprovar e Bloquear endereço na barra de ações de um e-mail não reconhecido selecionado](email_unreleased_emails.png)
