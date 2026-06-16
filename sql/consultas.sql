-- CONSULTAS DA COPA DO MUNDO 2026

-- 1. Qual equipe marcou mais gols na competição?
SELECT time, SUM(gols) AS total_gols
FROM (
    SELECT time1 AS time, gols_time1 AS gols FROM partidas
    UNION ALL
    SELECT time2 AS time, gols_time2 AS gols FROM partidas
)
GROUP BY time
ORDER BY total_gols DESC
LIMIT 1;

-- 2. Qual equipe sofreu menos gols na competição?
SELECT time, SUM(gols_sofridos) AS total_gols_sofridos
FROM (
    SELECT time1 AS time, gols_time2 AS gols_sofridos FROM partidas
    UNION ALL
    SELECT time2 AS time, gols_time1 AS gols_sofridos FROM partidas
)
GROUP BY time
ORDER BY total_gols_sofridos ASC
LIMIT 1;

-- 3. Quantas partidas foram disputadas em cada fase?
SELECT fase, COUNT(*) AS total_partidas
FROM partidas
GROUP BY fase
ORDER BY total_partidas DESC;

-- Qual é o campeão da Copa?
SELECT nome AS campeao FROM campeao;

-- Ranking completo de gols marcados por time
SELECT time, SUM(gols) AS total_gols
FROM (
    SELECT time1 AS time, gols_time1 AS gols FROM partidas
    UNION ALL
    SELECT time2 AS time, gols_time2 AS gols FROM partidas
)
GROUP BY time
ORDER BY total_gols DESC;