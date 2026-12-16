import sys
import xml.etree.ElementTree as ET
from datetime import datetime
from decimal import Decimal
import pg8000.dbapi

SENHA = ""  # coloque aqui a senha do seu PostgreSQL
NS = {"n": "http://www.portalfiscal.inf.br/nfe"}


def texto(no, caminho):
    """Busca uma tag dentro do XML e devolve o texto dela."""
    elemento = no.find(caminho, NS)
    if elemento is None or elemento.text is None:
        raise ValueError("Tag nao encontrada no XML: " + caminho)
    return elemento.text.strip()


def ler_xml(caminho_xml):
    """Le o XML e devolve os dados da nota e a lista de itens."""
    raiz = ET.parse(caminho_xml).getroot()
    inf = raiz.find(".//n:infNFe", NS)

    nota = {
        "numero": texto(inf, "n:ide/n:nNF"),
        "data_emissao": datetime.fromisoformat(texto(inf, "n:ide/n:dhEmi")).date(),
        "cnpj": texto(inf, "n:emit/n:CNPJ"),
        "fornecedor": texto(inf, "n:emit/n:xNome"),
        "total": Decimal(texto(inf, "n:total/n:ICMSTot/n:vNF")),
    }

    itens = []
    for det in inf.findall("n:det", NS):
        descricao = texto(det, "n:prod/n:xProd")
        itens.append({
            "codigo": texto(det, "n:prod/n:cProd"),
            "descricao": descricao,
            "marca": descricao.split()[-1],  # simplificacao: ultima palavra da descricao
            "quantidade": int(Decimal(texto(det, "n:prod/n:qCom"))),
            "valor_unitario": Decimal(texto(det, "n:prod/n:vUnCom")),
        })
    return nota, itens


def gravar(nota, itens):
    conexao = pg8000.dbapi.connect(
        host="localhost", port=5432, database="estoque_notas",
        user="postgres", password=SENHA
    )
    cursor = conexao.cursor()
    try:
        # 1) Fornecedor: procura pelo CNPJ, cadastra se nao existir
        cursor.execute("SELECT id FROM fornecedores WHERE cnpj = %s", (nota["cnpj"],))
        linha = cursor.fetchone()
        if linha:
            id_fornecedor = linha[0]
        else:
            cursor.execute(
                "INSERT INTO fornecedores (nome, cnpj) VALUES (%s, %s) RETURNING id",
                (nota["fornecedor"], nota["cnpj"]),
            )
            id_fornecedor = cursor.fetchone()[0]

        # 2) Nota: nao deixa entrar a mesma nota duas vezes
        cursor.execute(
            "SELECT id FROM notas WHERE numero = %s AND id_fornecedor = %s",
            (nota["numero"], id_fornecedor),
        )
        if cursor.fetchone():
            raise ValueError("A nota " + nota["numero"] + " ja foi lancada para este fornecedor.")

        cursor.execute(
            "INSERT INTO notas (numero, data_emissao, id_fornecedor, valor_total, data_entrada) "
            "VALUES (%s, %s, %s, %s, %s) RETURNING id",
            (nota["numero"], nota["data_emissao"], id_fornecedor,