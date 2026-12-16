# Robô de entrada de notas fiscais (RPA)

Automação feita com **Rocketbot, Python e PostgreSQL** que dá entrada em notas fiscais (XML) no estoque e envia um resumo por email.

## O que o robô faz

1. Lê todos os XMLs de uma pasta
2. Grava fornecedor, nota, produtos, itens e estoque no banco
3. Recusa nota repetida ou com informação faltando
4. Move cada arquivo para `processadas` ou `com_erro`
5. Envia um resumo por email

## Requisitos

- Windows
- Rocketbot
- PostgreSQL
- Python 3 com a biblioteca pg8000: `py -m pip install pg8000`
- Uma conta Gmail com senha de app

## Como configurar

1. Crie o banco `estoque_notas` e rode o `criar_banco.sql`.
2. Salve o `gravar_nota.py` em `C:\Users\Public` e preencha `SENHA` com a senha do seu PostgreSQL.
3. Importe o arquivo JSON do robô no Rocketbot.
4. No comando 1, preencha `PASTA` com o caminho da pasta das notas.
5. No comando 2, preencha **Usuário** (seu email) e **Senha** (senha de app).
6. No comando 3, preencha **Para** com o email que vai receber o resumo.
7. Confira se existe a variável `msg_gravacao` e execute.

## Teste

As 10 notas deste repositório são **fictícias**: 8 corretas, 1 repetida e 1 sem o valor total. O resultado esperado, com o banco vazio, é:

`Processadas: 8 | Com erro: 2`

## Autor

Victor Hugo, estudante de Análise e Desenvolvimento de Sistemas.
