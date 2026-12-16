# Robô de entrada de notas fiscais (RPA)

Automação feita com **Rocketbot, Python e PostgreSQL** que dá entrada em notas fiscais (XML) no estoque e envia um resumo por e-mail.

## O que o robô faz

1. Lê todos os arquivos XML de uma pasta.
2. Grava fornecedor, nota, produtos, itens e estoque no banco de dados.
3. Recusa notas repetidas ou com informações faltando.
4. Move cada arquivo para `processadas` ou `com_erro`.
5. Envia um resumo por e-mail.

## Demonstração do projeto

### 1. Banco de dados PostgreSQL

![Banco de dados PostgreSQL](assets/01-postgresql.png)

### 2. Robô no Rocketbot Studio

![Fluxo do robô no Rocketbot](assets/02-rocketbot.png)

### 3. E-mail automático com o resumo

![E-mail com resumo](assets/03-email-resumo.png)

## Tecnologias utilizadas

- Rocketbot Studio
- Python 3
- PostgreSQL
- XML
- Excel
- E-mail automático

## Requisitos

- Windows
- Rocketbot Studio
- PostgreSQL
- Python 3 com a biblioteca pg8000:

```bash
py -m pip install pg8000
```

- Uma conta Gmail com senha de app.

## Como configurar

1. Crie o banco `estoque_notas` e execute o arquivo `criar_banco.sql`.
2. Salve o arquivo `gravar_nota.py` em `C:\Users\Public` e configure a senha do PostgreSQL.
3. Importe o arquivo JSON do robô no Rocketbot.
4. Configure o caminho da pasta onde estão as notas XML.
5. Configure o e-mail e a senha de app.
6. Informe o e-mail que receberá o resumo.
7. Execute o robô.

## Teste

As 10 notas deste repositório são fictícias:

- 8 notas corretas.
- 1 nota repetida.
- 1 nota sem o valor total.

Resultado esperado, com o banco vazio:

`Processadas: 8 | Com erro: 2`

## Autor

Victor Hugo  
Estudante de Análise e Desenvolvimento de Sistemas.
