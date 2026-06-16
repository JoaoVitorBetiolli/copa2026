-- Inserindo os 16 times
INSERT INTO times (nome) VALUES ('Brasil');
INSERT INTO times (nome) VALUES ('Argentina');
INSERT INTO times (nome) VALUES ('França');
INSERT INTO times (nome) VALUES ('Alemanha');
INSERT INTO times (nome) VALUES ('Espanha');
INSERT INTO times (nome) VALUES ('Portugal');
INSERT INTO times (nome) VALUES ('Inglaterra');
INSERT INTO times (nome) VALUES ('Holanda');
INSERT INTO times (nome) VALUES ('Itália');
INSERT INTO times (nome) VALUES ('Croácia');
INSERT INTO times (nome) VALUES ('Marrocos');
INSERT INTO times (nome) VALUES ('Japão');
INSERT INTO times (nome) VALUES ('EUA');
INSERT INTO times (nome) VALUES ('México');
INSERT INTO times (nome) VALUES ('Senegal');
INSERT INTO times (nome) VALUES ('Austrália');

-- Inserindo partidas exemplo das oitavas
INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Brasil', 'Argentina', 0, 1, 'Argentina');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'França', 'Alemanha', 4, 2, 'França');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Espanha', 'Portugal', 2, 1, 'Espanha');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Inglaterra', 'Holanda', 3, 3, 'Holanda');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Itália', 'Croácia', 0, 2, 'Croácia');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Marrocos', 'Japão', 1, 4, 'Japão');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'EUA', 'México', 2, 2, 'México');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Oitavas de Final', 'Senegal', 'Austrália', 2, 2, 'Austrália');

-- Quartas de Final
INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Quartas de Final', 'Argentina', 'França', 2, 0, 'Argentina');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Quartas de Final', 'Espanha', 'Holanda', 1, 1, 'Holanda');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Quartas de Final', 'Croácia', 'Japão', 3, 0, 'Croácia');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Quartas de Final', 'México', 'Austrália', 2, 0, 'México');

-- Semifinais
INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Semifinais', 'Argentina', 'Holanda', 1, 3, 'Holanda');

INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Semifinais', 'Croácia', 'México', 1, 1, 'México');

-- Final
INSERT INTO partidas (fase, time1, time2, gols_time1, gols_time2, vencedor)
VALUES ('Final', 'Holanda', 'México', 1, 2, 'México');

-- Campeão
INSERT INTO campeao (nome) VALUES ('México');