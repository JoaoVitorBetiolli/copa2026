# Simulação da Copa do Mundo 2026

Projeto desenvolvido simula a fase eliminatória da Copa do Mundo 2026, desde as oitavas de final até a definição do campeão.

---

## Tecnologias utilizadas

- Python 3
- SQLite3

---

## Estrutura do projeto

```
testecopa2026/
│
├── main.py              # arquivo principal, roda a simulação
├── simulacao.py         # lógica das partidas e fases
├── banco.py             # conexão e operações no banco de dados
│
├── sql/
│   ├── criar_tabelas.sql    # script para criar as tabelas
│   ├── inserir_dados.sql    # script com dados de exemplo
│   └── consultas.sql        # consultas para análise dos resultados
│
└── README.md
```
---

## Como executar

1. Certifique-se de ter o Python 3 instalado
2. Clone o repositório ou baixe os arquivos
3. Abra o terminal na pasta do projeto
4. Execute o comando:

python main.py

O programa vai simular toda a Copa e salvar os dados no arquivo copa2026.db

---

## Banco de dados

O banco copa2026.db é criado automaticamente ao rodar o projeto.

Os scripts SQL estão na pasta sql/:
- criar_tabelas.sql → estrutura das tabelas
- inserir_dados.sql → exemplo de dados da simulação
- consultas.sql → consultas para análise dos resultados da simulação

---

## Consultas disponíveis

- Qual equipe marcou mais gols na competição?
- Qual equipe sofreu menos gols na competição?
- Quantas partidas foram disputadas em cada fase?
- Qual é o campeão da Copa?

---

## Observações

- Os resultados são aleatórios a cada execução
- Em caso de empate, o vencedor é decidido por pênaltis (sorteio)