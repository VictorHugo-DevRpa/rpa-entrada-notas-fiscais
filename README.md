# 🤖 Robô de Entrada de Notas Fiscais (RPA)

Automação desenvolvida com **Rocketbot Studio, Python e PostgreSQL** para realizar a entrada de notas fiscais (XML) no estoque e enviar automaticamente um resumo por e-mail.

## ⚙️ O que o robô faz

1. Lê todos os arquivos XML de uma pasta.
2. Grava fornecedores, notas, produtos, itens e estoque no PostgreSQL.
3. Identifica e recusa notas duplicadas ou com informações obrigatórias ausentes.
4. Move os arquivos para as pastas `processadas` ou `com_erro`.
5. Envia um resumo da execução por e-mail.

## 📸 Demonstração do projeto

### 1. Banco de dados PostgreSQL

Registro das informações das notas fiscais no banco de dados.

![Banco de dados PostgreSQL](assets/01-postgresql.png)

### 2. Automação no Rocketbot Studio

Fluxo de automação responsável pelo processamento das notas fiscais e envio do relatório.

![Robô no Rocketbot Studio](assets/02-rocketbot.png)

### 3. E-mail automático com o resumo

Relatório enviado automaticamente após a execução do robô.

![E-mail com o resumo](assets/03-email-resumo.png)

## 🛠️ Tecnologias utilizadas

- **Rocketbot Studio:** desenvolvimento e execução da automação RPA.
- **Python 3:** processamento e validação dos arquivos XML.
- **PostgreSQL:** armazenamento das informações.
- **pg8000:** conexão entre Python e PostgreSQL.
- **Gmail SMTP:** envio automático do relatório.

## 📋 Requisitos

- Windows
- Rocketbot Studio
- PostgreSQL
- Python 3
- Biblioteca pg8000
- Conta Gmail com senha de aplicativo.

Instalação da biblioteca:

```bash
py -m pip install pg8000
```

## 🚀 Como configurar

1. Crie o banco de dados `estoque_notas` e execute o arquivo `criar_banco.sql`.
2. Configure a conexão com o PostgreSQL no arquivo `gravar_nota.py`.
3. Importe o arquivo JSON do robô no Rocketbot Studio.
4. No comando 1, informe o caminho da pasta onde estão os XMLs.
5. No comando 2, configure o usuário e a senha de aplicativo do Gmail.
6. No comando 3, informe o e-mail que receberá o resumo.
7. Confira se existe a variável `msg_gravacao` e execute o robô.

**Segurança:** nunca publique senhas reais, credenciais ou dados de clientes no GitHub.

## 🧪 Teste realizado

Foram utilizadas 10 notas fiscais fictícias:

- 8 notas corretas.
- 1 nota duplicada.
- 1 nota sem o valor total.

**Resultado esperado com o banco vazio:**

| Resultado | Quantidade |
|---|---:|
| Processadas com sucesso | 8 |
| Com erro | 2 |
| Total | 10 |

## 👨‍💻 Autor

**Victor Hugo**

Estudante de Análise e Desenvolvimento de Sistemas.

Desenvolvedor RPA em formação.
