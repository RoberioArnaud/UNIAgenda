# Roteiro de apresentacao - UniAgenda

Duracao alvo: 7 a 8 minutos.
Prioridade: mostrar o site/app funcionando. O codigo entra apenas para explicar as estruturas principais.

## Preparacao antes de apresentar

- Deixar o app aberto no navegador ou desktop.
- Deixar o VS Code aberto nos arquivos:
  - `lib/main.dart`
  - `lib/services/storage_service.dart`
  - `lib/models/tarefa.dart`
  - `lib/screens/tarefas_screen.dart`
  - `lib/utils/date_text.dart`
- Se possivel, deixar alguns dados ja cadastrados para a tela inicial nao ficar vazia:
  - Disciplinas: Programacao Mobile, Banco de Dados, Engenharia de Software
  - Tarefas: Prova de Flutter, Trabalho de SQL, Revisao do prototipo

## Divisao sugerida da equipe

- Pessoa 1: abertura, problema e objetivo do sistema.
- Pessoa 2: demonstracao das telas principais.
- Pessoa 3: demonstracao de tarefas e calendario.
- Pessoa 4: explicacao rapida do codigo e encerramento.

Se a equipe tiver menos pessoas, juntar as partes 2 e 3 em uma unica demonstracao.

## Roteiro com tempo

### 0:00 - 0:40 | Abertura

Fala sugerida:

"O nosso projeto se chama UniAgenda. A ideia e resolver um problema comum na rotina academica: organizar disciplinas, tarefas, prazos e atividades em um unico lugar. Em vez de depender de anotacoes soltas, o aluno consegue cadastrar suas disciplinas, registrar tarefas, acompanhar pendencias e visualizar tudo em uma agenda."

Mostrar rapidamente a tela inicial do app.

### 0:40 - 1:20 | Visao geral da solucao

Fala sugerida:

"O sistema foi desenvolvido em Flutter, usando Dart. Ele funciona como uma aplicacao web, com interface baseada em Material Design. Os dados ficam salvos localmente no navegador/dispositivo usando `shared_preferences`, entao as informacoes continuam disponiveis mesmo depois de fechar o app."

Mostrar a barra inferior com as quatro areas:

- Inicio
- Disciplinas
- Tarefas
- Calendario

### 1:20 - 2:20 | Tela Inicio

O que mostrar:

- Cards de resumo.
- Quantidade de disciplinas cadastradas.
- Tarefas pendentes.
- Tarefas concluidas.
- Lista de atividades pendentes.

Fala sugerida:

"Na tela inicial, o aluno tem uma visao rapida da situacao academica dele. O app mostra quantas disciplinas existem, quantas tarefas ainda estao pendentes e quantas ja foram concluidas. Abaixo, aparecem as atividades pendentes ordenadas pela data, para destacar o que precisa de atencao primeiro."

### 2:20 - 3:20 | Tela Disciplinas

O que demonstrar:

1. Entrar em Disciplinas.
2. Mostrar a lista de disciplinas.
3. Adicionar uma nova disciplina.
4. Mostrar que a disciplina passa a aparecer na lista.
5. Explicar rapidamente que apagar uma disciplina tambem remove tarefas vinculadas a ela.

Fala sugerida:

"Aqui ficam as disciplinas do aluno. Essa parte e importante porque cada tarefa precisa estar ligada a uma disciplina. Isso ajuda a manter as atividades organizadas por materia. O sistema tambem mostra quantas tarefas existem em cada disciplina."

### 3:20 - 5:10 | Tela Tarefas

O que demonstrar:

1. Entrar em Tarefas.
2. Criar uma nova tarefa.
3. Escolher uma disciplina.
4. Digitar uma data no formato `dd/mm/aaaa`.
5. Mostrar o filtro por disciplina.
6. Marcar uma tarefa como concluida.
7. Mostrar que a tarefa concluida fica riscada e vai para depois das pendentes.

Fala sugerida:

"A tela de tarefas e o centro do sistema. O usuario cadastra uma atividade, informa a disciplina relacionada e a data de entrega. O app valida o formato da data, permite filtrar por disciplina e tambem permite marcar tarefas como concluidas. As tarefas pendentes aparecem primeiro, o que ajuda o aluno a priorizar o que ainda precisa ser feito."

Evitar gastar muito tempo apagando tarefas. Se for mostrar exclusao, fazer isso em uma tarefa de teste.

### 5:10 - 5:50 | Tela Calendario

O que mostrar:

- Todas as tarefas em ordem de data.
- Nome da disciplina.
- Status: Pendente ou Concluida.
- Total de itens.

Fala sugerida:

"No calendario, o aluno ve todas as atividades organizadas pela data. Cada item mostra o titulo da tarefa, a disciplina, a data e o status. Assim, alem de uma lista de tarefas, o sistema tambem funciona como uma agenda academica."

### 5:50 - 7:20 | Codigo principal

Mostrar apenas os pontos abaixo. Nao explicar cada linha.

#### 1. Estrutura geral e navegacao - `lib/main.dart`

Mostrar:

- `main()`
- `StorageService.instance.init()`
- `MaterialApp`
- `MainScreen`
- `BottomNavigationBar`

Fala sugerida:

"No codigo, o ponto de entrada esta no `main.dart`. Antes de abrir a interface, o app inicializa o armazenamento local. Depois, o `MaterialApp` define o tema, a tela principal e as rotas. A tela principal usa um `BottomNavigationBar` para alternar entre Inicio, Disciplinas, Tarefas e Calendario."

#### 2. Modelos de dados - `lib/models/tarefa.dart`

Mostrar:

- Campos `id`, `titulo`, `disciplinaId`, `data` e `concluida`.
- Metodos `fromJson` e `toJson`.

Fala sugerida:

"A tarefa e representada por um modelo simples. Ela tem identificador, titulo, disciplina vinculada, data e status de conclusao. Os metodos `toJson` e `fromJson` permitem transformar o objeto em dados salvos e depois reconstruir esse objeto quando o app abre novamente."

#### 3. Persistencia local - `lib/services/storage_service.dart`

Mostrar:

- `StorageService.instance`
- Listas `disciplinas` e `tarefas`
- `init()`
- `saveDisciplinas()`
- `saveTarefas()`

Fala sugerida:

"O `StorageService` centraliza o carregamento e o salvamento dos dados. Ele usa uma instancia unica para que todas as telas acessem as mesmas listas de disciplinas e tarefas. Quando o usuario cria, conclui ou exclui algo, o app atualiza a lista em memoria e salva no armazenamento local."

#### 4. Regras de tarefa e data - `lib/screens/tarefas_screen.dart` e `lib/utils/date_text.dart`

Mostrar:

- Filtro por disciplina em `_filteredTarefas`.
- Validacao com `DateText.isCompleteDate`.
- Ordenacao por data com `DateText.compare`.

Fala sugerida:

"Na tela de tarefas, tambem existem algumas regras importantes: o app filtra tarefas por disciplina, coloca pendentes antes das concluidas e ordena por data. A classe `DateText` ajuda a validar datas no formato correto e a comparar datas para exibir tudo em ordem."

### 7:20 - 8:00 | Encerramento

Fala sugerida:

"Como resultado, o UniAgenda entrega uma solucao simples e pratica para organizacao academica. Ele permite cadastrar disciplinas, controlar tarefas, acompanhar pendencias e visualizar prazos em uma agenda. Como melhorias futuras, poderiamos adicionar notificacoes, edicao de tarefas, login de usuario e sincronizacao em nuvem."

Finalizar mostrando novamente a tela inicial ou o calendario, porque visualmente resume melhor o sistema.

## Sequencia ideal de demonstracao

1. Comecar na tela Inicio com alguns dados cadastrados.
2. Ir para Disciplinas e cadastrar uma disciplina nova.
3. Ir para Tarefas e cadastrar uma tarefa vinculada a essa disciplina.
4. Filtrar tarefas pela disciplina.
5. Marcar uma tarefa como concluida.
6. Ir para Calendario e mostrar a ordenacao e os status.
7. Abrir rapidamente o codigo nos arquivos principais.
8. Voltar para o app e encerrar.

## Dicas para nao passar de 8 minutos

- Nao explicar todo o codigo.
- Nao abrir muitos arquivos.
- Nao cadastrar muitos exemplos ao vivo.
- Deixar dados prontos antes da apresentacao.
- Usar o codigo apenas para justificar como o app foi estruturado.
- Se algo travar, seguir para a proxima tela e explicar verbalmente.

## Frase curta para apresentar o projeto

"O UniAgenda e uma agenda academica feita em Flutter para ajudar estudantes a organizar disciplinas, tarefas, prazos e status de conclusao em uma interface simples e direta."

