# Quiz de Futebol 

Quiz de perguntas e respostas sobre futebol, desenvolvido em Dart e executado pelo terminal.

## Como executar

1. Tenha o Dart SDK instalado.
2. Abra a pasta do projeto no terminal.
3. Execute o comando:

dart run

4. Digite seu nome e escolha a dificuldade para começar a jogar.

## Bônus implementados

- **Filtro por dificuldade:** permite escolher entre perguntas fáceis, difíceis ou todas as perguntas.
- **Embaralhamento das alternativas:** as alternativas são embaralhadas aleatoriamente a cada partida.

## Recursos assíncronos

- **Future e async/await:** simulam a busca de perguntas e do ranking no servidor.
- **Tentativas automáticas:** realiza até três tentativas quando ocorre uma falha na busca das perguntas.
- **Future.wait:** permite carregar perguntas e ranking simultaneamente.
- **Stopwatch:** mede o tempo de carregamento dos dados.
- **Stream:** simula a entrada de jogadores na sala.
- **Ranking final:** reúne os jogadores, organiza suas pontuações e destaca o jogador da partida atual.

## Como adicionar perguntas

Para adicionar novas perguntas, basta incluir um novo `Map` na lista `dadosPerguntas`, no arquivo `lib/data/dados_perguntas.dart`.

## Link do vídeo 

- Apresentação simples de como funciona o código
https://drive.google.com/file/d/1c4ZP-78cm1wnbnpbm2iTVnZKI2pDcL1U/view?usp=sharing 