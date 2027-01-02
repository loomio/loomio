---
title: Iniciar conversas por e-mail
source_revision: d0dcdcc1f030f43de8892459818dea2526e7b19d
source_file: docs/help/en/user_manual/groups/email/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2027-01-03'
sections:
  introduction: 948c5e493211955f
  preventing-unauthorized-emails: 147ba98aecb5d9d5
generated:
  introduction: b9b56b14c4c9c136
  preventing-unauthorized-emails: 4f1baddc1462b95d
title_source: 237fd6ba6dc97991
title_generated: 43135a2544c9cd0a
---

<!-- translation-section: introduction -->

# Iniciar conversas por e-mail

Cada grupo no Loomio tem um endereço de e-mail para o qual você pode enviar ou encaminhar e-mails para iniciar uma nova conversa.

Abra **Configurações** na página do grupo e selecione **Iniciar conversas por e-mail** (ou acesse `/<your-group-handle>/settings/email`) para visualizar e copiar o endereço.

![Localização de Iniciar conversas por e-mail em Configurações na página do grupo](email_email_button.png)

Quando você envia ou encaminha um e-mail para esse endereço, o Loomio cria uma nova conversa de discussão no grupo. O assunto do e-mail se torna o título da conversa, o corpo se torna a descrição da conversa e os arquivos anexados são incluídos. Enviar um e-mail para esse endereço sempre inicia uma conversa de discussão, e não uma enquete.

O Loomio associa o endereço do campo "De" do e-mail a um membro do grupo e define esse membro como autor da conversa.

Para alterar ou encurtar o endereço, um admin do grupo pode editar o identificador do grupo em [Perfil do grupo](/en/user_manual/groups/settings/profile#handle).

<!-- translation-section: preventing-unauthorized-emails -->

## Como impedir e-mails não autorizados

Para impedir que pessoas que não são membros iniciem conversas, o Loomio exige que o endereço do campo "De" de um e-mail recebido corresponda ao endereço de e-mail de um membro do grupo ou a um alias aprovado para esse grupo.

Se alguém enviar um e-mail de um endereço não reconhecido, o Loomio retém o e-mail e notifica os admins do grupo. Na página **Configurações** → **Iniciar conversas por e-mail** do grupo, os admins do grupo veem **E-mails não lançados** e **Aliases e endereços ignorados**. Selecione um e-mail retido e escolha **Aprovar** para liberá-lo e adicionar o endereço do remetente como um alias para um membro do grupo, ou selecione um ou mais e-mails e escolha **Bloquear endereço** para rejeitar futuros e-mails desses endereços.

Depois que um alias é aprovado para um grupo, futuros e-mails desse endereço iniciam conversas imediatamente. Os admins do grupo podem remover um alias ou desbloquear um endereço a qualquer momento em **Aliases e endereços ignorados** na mesma página.

![Botões Aprovar e Bloquear endereço na barra de ações de um e-mail não reconhecido selecionado](email_unreleased_emails.png)
