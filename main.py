from simulacao import rodar_copa, times
from banco import criar_tabelas, salvar_times, salvar_resultados, salvar_campeao

def main():
    print("BEM-VINDO À COPA DO MUNDO 2026")
    print("=" * 50)

    # cria as tabelas no banco de dados
    criar_tabelas()

    # salva os times no banco
    salvar_times(times)

    # roda a simulação completa
    todos_resultados, campeao = rodar_copa()

    # salva os resultados e o campeão no banco
    salvar_resultados(todos_resultados)
    salvar_campeao(campeao)

    print("\n" + "=" * 50)
    print("Simulação concluída! Dados salvos no banco copa2026.db")

if __name__ == "__main__":
    main()