-- Apaga as tabelas se já existentes
DROP TABLE IF EXISTS campeao;
DROP TABLE IF EXISTS partidas;
DROP TABLE IF EXISTS times;

-- Tabela de times
CREATE TABLE times (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL
);

-- Tabela de partidas
CREATE TABLE partidas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fase TEXT NOT NULL,
    time1 TEXT NOT NULL,
    time2 TEXT NOT NULL,
    gols_time1 INTEGER NOT NULL,
    gols_time2 INTEGER NOT NULL,
    vencedor TEXT NOT NULL
);

-- Tabela do campeão
CREATE TABLE campeao (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT NOT NULL
);