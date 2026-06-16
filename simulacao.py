import random

# Os 16 times que entram nas oitavas de final
times = [
    "Brasil", "Argentina", "França", "Alemanha",
    "Espanha", "Portugal", "Inglaterra", "Holanda",
    "Itália", "Croácia", "Marrocos", "Japão",
    "EUA", "México", "Senegal", "Austrália"
]

# Os confrontos das oitavas
oitavas = [
    (times[0], times[1]),
    (times[2], times[3]),
    (times[4], times[5]),
    (times[6], times[7]),
    (times[8], times[9]),
    (times[10], times[11]),
    (times[12], times[13]),
    (times[14], times[15])
]

def simular_partida(time1, time2):
    # sorteia um placar entre 0 e 4 gols para cada time
    gols_time1 = random.randint(0, 4)
    gols_time2 = random.randint(0, 4)

    # se empatar, sorteia um vencedor nos pênaltis
    if gols_time1 == gols_time2:
        print(f"  Empate! Indo para pênaltis...")
        vencedor = random.choice([time1, time2])
    elif gols_time1 > gols_time2:
        vencedor = time1
    else:
        vencedor = time2

    print(f"  {time1} {gols_time1} x {gols_time2} {time2} → Avança: {vencedor}")

    return vencedor, gols_time1, gols_time2

def processar_fase(confrontos, nome_fase):
    print(f"\n=== {nome_fase} ===")
    
    vencedores = []
    resultados = []

    for time1, time2 in confrontos:
        print(f"\n{time1} vs {time2}")
        vencedor, gols1, gols2 = simular_partida(time1, time2)
        
        vencedores.append(vencedor)
        resultados.append({
            "fase": nome_fase,
            "time1": time1,
            "time2": time2,
            "gols_time1": gols1,
            "gols_time2": gols2,
            "vencedor": vencedor
        })

    return vencedores, resultados

def rodar_copa():
    todos_resultados = []

    # Oitavas de final
    vencedores, resultados = processar_fase(oitavas, "Oitavas de Final")
    todos_resultados.extend(resultados)

    # Quartas de final (monta os confrontos com os vencedores das oitavas)
    quartas = [(vencedores[i], vencedores[i+1]) for i in range(0, len(vencedores), 2)]
    vencedores, resultados = processar_fase(quartas, "Quartas de Final")
    todos_resultados.extend(resultados)

    # Semifinais
    semis = [(vencedores[i], vencedores[i+1]) for i in range(0, len(vencedores), 2)]
    vencedores, resultados = processar_fase(semis, "Semifinais")
    todos_resultados.extend(resultados)

    # Final
    final = [(vencedores[0], vencedores[1])]
    vencedores, resultados = processar_fase(final, "Final")
    todos_resultados.extend(resultados)

    campeao = vencedores[0]
    print(f"\n CAMPEÃO DA COPA DO MUNDO 2026: {campeao}")

    return todos_resultados, campeao