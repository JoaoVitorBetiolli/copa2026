import sqlite3

def conectar():
    # cria o arquivo do banco de dados
    conexao = sqlite3.connect("copa2026.db")
    return conexao

def criar_tabelas():
    conexao = conectar()
    cursor = conexao.cursor()

    # limpa as tabelas antes de criar para evitar dados duplicados
    cursor.execute("DROP TABLE IF EXISTS campeao")
    cursor.execute("DROP TABLE IF EXISTS partidas")
    cursor.execute("DROP TABLE IF EXISTS times")

    # tabela de times
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS times (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL
        )
    """)

    # tabela de partidas
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS partidas (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            fase TEXT NOT NULL,
            time1 TEXT NOT NULL,
            time2 TEXT NOT NULL,
            gols_time1 INTEGER NOT NULL,
            gols_time2 INTEGER NOT NULL,
            vencedor TEXT NOT NULL
        )
    """)

    conexao.commit()
    conexao.close()
    print("Tabelas criadas com sucesso!")

def salvar_times(times):
    conexao = conectar()
    cursor = conexao.cursor()

    for time in times:
        cursor.execute("""
            INSERT INTO times (nome) VALUES (?)
        """, (time,))

    conexao.commit()
    conexao.close()
    print("Times salvos no banco!")

def salvar_resultados(todos_resultados):
    conexao = conectar()
    cursor = conexao.cursor()

    for resultado in todos_resultados:
        cursor.execute("""
            INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
            VALUES (?, ?, ?, ?, ?, ?)
        """, (
            resultado["fase"],
            resultado["time1"],
            resultado["time2"],
            resultado["gols_time1"],
            resultado["gols_time2"],
            resultado["vencedor"]
        ))

    conexao.commit()
    conexao.close()
    print("Resultados salvos no banco!")

def salvar_campeao(campeao):
    conexao = conectar()
    cursor = conexao.cursor()

    cursor.execute("""
        CREATE TABLE IF NOT EXISTS campeao (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT NOT NULL
        )
    """)

    cursor.execute("""
        INSERT INTO campeao (nome) VALUES (?)
    """, (campeao,))

    conexao.commit()
    conexao.close()
    print(f"Campeão {campeao} salvo no banco!")