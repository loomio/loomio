---
title: Eleição
source_revision: 1de7c0a3b40114e2b45d8096cc3ef0799fd05ab7
source_file: docs/help/en/user_manual/polls/stv/index.md
translated:
  provider: codex/gemini-4-neon-low
  'on': '2026-12-26'
sections:
  introduction: 85c5630174750c70
  when-to-use-stv: afa3242074d43135
  creating-an-stv-election: 49e6b5f98e0be653
  number-of-seats: 2a5074b9749c32ea
  counting-method: b7ff2dce779d15c1
  quota-type: cc4e99132e1ac8ab
  how-voting-works: fe80f797ed3a81cb
  how-counting-works: 794084f981b2cf3f
  understanding-results: 1bc25e0f669fdaf0
  method-and-quota: 90113296c3d59816
  elected-candidates: 7ac0bae756fa5608
  round-by-round-details: e56f85e9e615c724
  exporting-ballots: e8609ddd8913e9c6
  share-an-outcome: fb4f8a3fd4f4322a
generated:
  introduction: 6a58f6e69c44bd94
  when-to-use-stv: 4cf530bd54049316
  creating-an-stv-election: 7ca06a39f32055e9
  number-of-seats: f5321009f1bcc720
  counting-method: ae3adbfc16a3807a
  quota-type: 4d4b372d655e3a5c
  how-voting-works: 5e98ad9aad7bf44b
  how-counting-works: 0abcb6c8e86928e9
  understanding-results: f05ec284f95f8535
  method-and-quota: 48b258a8f00b7061
  elected-candidates: 2ffd0fb112dbf922
  round-by-round-details: '0001883611dc8837'
  exporting-ballots: 1704f4a241d4aa35
  share-an-outcome: f0ed01c573558187
title_source: 4e5c805d417e4c1e
title_generated: 960968aea010d9d9
---

<!-- translation-section: introduction -->

# Eleição

A enquete **Eleição** do Loomio usa o **Voto Único Transferível (STV)**, um método de votação por classificação para eleger um ou mais vencedores entre os candidatos. Em eleições com vários vencedores, ele proporciona representação proporcional, garantindo que os candidatos eleitos reflitam a diversidade de opiniões dos eleitores. Com um vencedor, funciona como uma votação com segundo turno instantâneo.

<!-- translation-section: when-to-use-stv -->

## Quando usar Eleição

Use uma Eleição quando você precisar:

- Eleger um **comitê, conselho ou conjunto de delegados** entre as pessoas indicadas
- Garantir **representação proporcional**, em que correntes minoritárias possam conquistar vagas proporcionais ao apoio que recebem
- Escolher um **único vencedor** com uma votação com segundo turno instantâneo, em que os votos da opção com menos votos são transferidos para as próximas opções de preferência dos eleitores até que uma opção alcance a maioria

>[!NOTE]
>STV **não** é o mesmo que a [enquete de classificação](/en/user_manual/polls/rank) do Loomio. A enquete de classificação soma os pontos de todas as escolhas para produzir uma ordem geral de preferência. STV usa rodadas de eliminação e transferências de votos e funciona tanto para eleições com um único vencedor quanto para eleições com vários vencedores.

<!-- translation-section: creating-an-stv-election -->

## Criar uma Eleição

Ao iniciar uma enquete, selecione **Eleição** como tipo de enquete e adicione os candidatos como opções da enquete. Você pode personalizar a eleição definindo o **número de vagas**, o **método de contagem** e o **tipo de cota**.

Neste exemplo, o All Hands Sailing Club está elegendo três membros do comitê para mandatos de dois anos. O formulário explica a função, lista cinco candidatos e usa STV escocês com a cota Droop.

![O formulário de Eleição mostrando três vagas, STV escocês, cota Droop e cinco candidatos](form.png)

<!-- translation-section: number-of-seats -->

### Número de vagas

Quantos vencedores devem ser eleitos. Deve ser pelo menos 1 e menor que o número de candidatos. Defina como 1 para uma eleição com um único vencedor e segundo turno instantâneo.

<!-- translation-section: counting-method -->

### Método de contagem

Há dois métodos disponíveis para contar os votos:

STV escocês
  : Recomendado. O Método Gregory Inclusivo Ponderado (WIGM), usado nas eleições locais escocesas desde 2007. Regras bem definidas e simples. Mais adequado para a maioria das organizações.
  
STV Meek
  : Um método mais preciso cuja contagem só pode ser feita por computador. Quando um candidato é eleito, Meek continua transferindo a parte de cada voto de que ele não precisa para as preferências seguintes do eleitor, incluindo os votos que chegam a esse candidato mais tarde na contagem. Quando um candidato é eliminado, os votos são recontados como se ele nunca tivesse concorrido. Menos votos são desperdiçados do que no STV escocês, mas a contagem não pode ser conferida manualmente.

<!-- translation-section: quota-type -->

### Tipo de cota

A cota é o número mínimo de votos que um candidato precisa para conquistar uma vaga. Ela pode ser:

Droop
  : Recomendada. A cota padrão para eleições STV, usada na Irlanda, Austrália e Escócia. É a menor cota que impede que o número de candidatos que a alcançam ultrapasse o número de vagas. Um grupo de eleitores que coloca seus próprios candidatos nas primeiras posições conquista pelo menos tantas vagas quanto o número de cotas que seus votos somam. Ela é calculada assim:
\\[ floor(\frac{votes}{(seats + 1)}) + 1 \\]

Hare
  : Uma cota maior. Grupos com muitos votos usam mais deles em cada vaga conquistada, então grupos menores têm mais chances de conquistar as últimas vagas. Ela é calculada assim:
    \\[ \frac{votes}{seats}\\]

Nas duas fórmulas, *votes* é o número de cédulas que classificam pelo menos um candidato.

O STV Meek calcula a cota sem arredondamento, como votos ÷ (vagas + 1) para Droop. Ele recalcula a cota a cada rodada com base nos votos que ainda estão com os candidatos, e um candidato precisa ultrapassá-la para ser eleito.
  
  >[!TIP]
  > Droop sempre resulta em um número de votos menor que Hare. Com 100 votos e quatro vagas, a cota Droop é 21 e a cota Hare é 25. Com 100 votos e uma vaga, a cota Droop é 51 (uma maioria, mais de 50%) e a cota Hare é 100, então Droop é a escolha adequada para eleições com um único vencedor.

<!-- translation-section: how-voting-works -->

## Como funciona a votação

Neste exemplo, o All Hands Sailing Club está elegendo três membros para seu comitê voluntário. Os eleitores arrastam os candidatos para cima da linha e os classificam em ordem de preferência:

![Uma cédula STV com candidatos arrastados para cima da linha em ordem de preferência](stv-vote-in-progress.png)

- **Posição 1** = candidato preferido
- **Posição 2** = segunda opção
- Continue classificando quantos candidatos você desejar

Os eleitores devem classificar pelo menos um candidato, mas não precisam classificar todos. O número de candidatos que um eleitor pode classificar não é limitado pelo número de vagas: mesmo em uma eleição com um único vencedor, os eleitores podem classificar suas opções seguintes de preferência, incluindo todos os candidatos. Os candidatos não classificados não receberão nenhuma parcela do apoio desse eleitor.

As enquetes STV não têm uma opção integrada de abstenção. Os membros que desejarem se abster podem simplesmente não votar. Evite adicionar "Me abstenho" como uma opção de candidato, a menos que você precise registrar as abstenções na cédula, pois o Loomio conta essa opção como qualquer outro candidato: as cédulas que a classificam entram no cálculo da cota e, se um número suficiente de eleitores a colocar em primeiro lugar, ela pode permanecer na contagem por mais tempo que outras opções ou vencê-las.

<!-- translation-section: how-counting-works -->

## Como funciona a contagem
A contagem é realizada da seguinte forma:

1. Uma **cota** é calculada (mínimo de votos necessário para conquistar uma vaga).
2. As **Primeiras preferências** são contadas para cada candidato.
3. Todo candidato que alcança a cota é **eleito**. Seus votos excedentes (acima da cota) são **transferidos** para as preferências seguintes dos eleitores com um valor fracionário, começando pelo maior excedente. Os votos só são transferidos para candidatos que ainda estão na contagem.
4. Se não houver excedente para transferir, o candidato com **menos votos é eliminado**. Seus votos são transferidos para as preferências seguintes dos eleitores com seu valor integral.
5. Quando o número de candidatos restantes é igual ao número de vagas restantes, todos eles são eleitos, mesmo que não tenham alcançado a cota.
6. Caso contrário, a contagem se repete a partir da etapa 3 até que todas as vagas sejam preenchidas.

O valor fracionário distribui apenas os votos de que um vencedor não precisa. Por exemplo, se a cota é 26 e um candidato tem 40 votos, seu excedente é 14. Cada uma de suas 40 cédulas passa para a preferência seguinte com um valor de 14 ÷ 40 = 0,35 de um voto.

No STV escocês, o valor de cada voto transferido é arredondado para baixo com cinco casas decimais, como nas eleições para os conselhos locais escoceses.

Se dois ou mais candidatos estiverem empatados com o menor número de votos, será eliminado aquele que tinha menos votos na rodada anterior mais recente em que houve diferença entre eles.

>[!TIP]
>Uma cédula só conta enquanto inclui na classificação um candidato que ainda está na contagem. Quando não resta nenhum, a cédula fica "esgotada" e deixa de contar.

<!-- translation-section: understanding-results -->

## Entender os resultados

Após o encerramento da enquete, os resultados são exibidos em várias seções. Nesta eleição, Mei-Ling Zhou, Priya Nair e Mateo Silva preenchem as três vagas do comitê:

![Resumo dos resultados STV mostrando STV escocês, a cota Droop e os três candidatos eleitos](stv-results-summary.png)

<!-- translation-section: method-and-quota -->

### Método e cota

No topo, você verá o método de contagem (STV escocês ou STV Meek) e o tipo de cota (Droop ou Hare), junto com a cota — o número de votos que um candidato precisava para conquistar uma vaga.

<!-- translation-section: elected-candidates -->

### Candidatos eleitos

Uma tabela de resumo dos vencedores com cinco colunas:

| Coluna | Significado |
|--------|---------|
| **Candidato** | O nome do candidato eleito |
| **Eleito para a rodada** | A rodada de contagem em que o candidato alcançou a cota e conquistou uma vaga. Rodada 1 significa que ele venceu apenas com as primeiras preferências; rodadas posteriores significam que precisou de votos transferidos de candidatos eliminados ou com excedente. |
| **Primeiras preferências** | Quantos eleitores classificaram esse candidato como sua primeira opção. Isso mostra o apoio direto ao candidato antes de qualquer transferência de votos. |
| **Contagem final** | A contagem de votos do candidato no momento em que foi eleito. Devido às transferências de votos, ela costuma ser maior que o número de primeiras preferências. |
| **Excedente** | Quanto a contagem final do candidato ultrapassou a cota (contagem final menos a cota). Um excedente maior significa mais apoio além do necessário para vencer. No STV escocês, esse excedente é redistribuído para as preferências seguintes dos eleitores. |

Às vezes, as rodadas anteriores não permitem desempatar. Se o empate não altera quem é eleito, a contagem continua. Se altera, a contagem para nessa rodada. Os candidatos que vencem independentemente de como o empate é resolvido são exibidos como eleitos. Os candidatos que podem vencer ou perder dependendo do desempate são exibidos em uma tabela separada. O Loomio os mostra como empatados em vez de escolher um deles aleatoriamente.

<!-- translation-section: round-by-round-details -->

### Detalhes rodada a rodada

Expanda **Detalhes rodada a rodada** para ver as transferências de votos e as eliminações. Cada linha representa um candidato e cada coluna representa uma rodada de contagem. Cada número indica os votos que o candidato tinha no início daquela rodada:

![Tabela expandida de detalhes rodada a rodada da eleição STV mostrando transferências de excedentes e rodadas de eliminação](stv-results.png)

O destaque verde mostra quando um candidato foi eleito, o vermelho mostra quando foi eliminado e o laranja mostra quando ficou empatado.

<!-- translation-section: share-an-outcome -->

## Compartilhe uma conclusão

Quando a eleição for encerrada, compartilhe uma conclusão. Informe os nomes das pessoas eleitas e quando elas assumirão suas funções. Veja [Compartilhe uma conclusão](/en/user_manual/polls/intro_to_decisions#5-share-an-outcome) para saber como as conclusões funcionam.

<!-- translation-section: exporting-ballots -->

## Exportação de cédulas

Após o encerramento da eleição, as pessoas que podem visualizar os resultados podem exportar as cédulas no formato BLT para uma recontagem ou auditoria independente. A exportação contém as classificações dos candidatos por preferência e reúne classificações idênticas em uma única linha com a contagem de cédulas. Em eleições anônimas, ela não contém identidades dos eleitores, identificadores das cédulas, horários de envio nem ordem de envio. Veja [Auditoria dos resultados da enquete](/en/user_manual/polls/auditing_results#auditing-election-stv-polls) para saber como combinar a lista de eleitores e a exportação BLT em uma auditoria.
