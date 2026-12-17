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

![Banco de dados PostgreSQL](01-postgresql.png)

### 2. Robô no Rocketbot Studio

![Robô no Rocketbot Studio](02-rocketbot.png)

### 3. E-mail automático com o resumo

![E-mail com resumo](03-email-resumo.png)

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

`py -m pip install pg8000`

- Conta Gmail com senha de app.

## Como configurar

1. Crie o banco `estoque_notas` e execute `criar_banco.sql`.
2. Configure a senha do PostgreSQL no arquivo `gravar_nota.py`.
3. Importe o arquivo JSON do robô no Rocketbot.
4. Configure a pasta das notas XML.
5. Configure o e-mail e a senha de app.
6. Informe o destinatário do resumo.
7. Execute o robô.

## Teste

As 10 notas deste repositório são fictícias:

- 8 notas corretas.
- 1 nota repetida.
- 1 nota sem o valor total.

**Resultado esperado:**

`Processadas: 8 | Com erro: 2`

## Autor

Victor Hugo  
Estudante de Análise e Desenvolvimento de Sistemas.
