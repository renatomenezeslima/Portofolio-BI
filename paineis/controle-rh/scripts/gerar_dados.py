"""Gera a base simulada do projeto Painel de Controle de RH - Grupo Horizonte (empresa fictícia).
Saída: CSVs em ../dados. Semente fixa = resultado reprodutível."""
import csv, os, random, datetime as dt, collections
random.seed(21)
OUT = os.path.join(os.path.dirname(__file__), "..", "dados"); os.makedirs(OUT, exist_ok=True)
def dump(n, rows):
    with open(os.path.join(OUT, n), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
D0, D1 = dt.date(2025, 1, 1), dt.date(2026, 11, 30)
def addm(d, m): y, mo = divmod(d.month - 1 + m, 12); return dt.date(d.year + y, mo + 1, 1)
meses = [addm(D0, i) for i in range(23)]

areas = {  # área: (peso, salário base, absenteísmo base, turnover mensal base, HE base)
    "Operações": (40, 2900, 0.042, 0.022, 9), "Logística": (16, 3100, 0.038, 0.020, 11), "Comercial": (14, 4300, 0.026, 0.024, 3),
    "Atendimento": (12, 2600, 0.045, 0.030, 4), "Administrativo": (6, 4200, 0.022, 0.010, 2), "Financeiro": (4, 5600, 0.018, 0.009, 3),
    "Tecnologia": (5, 7800, 0.015, 0.016, 2), "Recursos Humanos": (3, 5100, 0.020, 0.008, 1)}
dArea = [dict(id_area=i + 1, area=a, diretoria={"Operações": "Operações", "Logística": "Operações", "Comercial": "Comercial", "Atendimento": "Comercial"}.get(a, "Corporativo"))
         for i, a in enumerate(areas)]
aid = {a["area"]: a["id_area"] for a in dArea}
niveis = [("Operacional", 1.0, 58), ("Técnico", 1.45, 22), ("Analista", 1.9, 12), ("Coordenação", 3.1, 5), ("Gerência", 5.2, 2.4), ("Diretoria", 9.5, .6)]
dNivel = [dict(id_nivel=i + 1, nivel=n, ordem=i + 1, lideranca="Sim" if i >= 3 else "Não") for i, (n, f, w) in enumerate(niveis)]
unidades = [("Matriz · João Pessoa", "PB", 46), ("Filial · Campina Grande", "PB", 22), ("Filial · Recife", "PE", 18), ("Filial · Natal", "RN", 14)]
dUnidade = [dict(id_unidade=i + 1, unidade=u, uf=uf) for i, (u, uf, w) in enumerate(unidades)]
fontes = ["Indicação interna", "LinkedIn", "Site de vagas", "Banco de talentos", "Agência / headhunter"]
motivos_vol = ["Nova oportunidade", "Remuneração", "Mudança de cidade", "Insatisfação com liderança", "Motivos pessoais"]
motivos_inv = ["Desempenho", "Reestruturação", "Fim de contrato de experiência", "Justa causa"]
nomesF = "Ana,Beatriz,Camila,Daniela,Elaine,Fernanda,Gabriela,Helena,Isabela,Juliana,Larissa,Mariana,Natália,Patrícia,Renata,Sabrina,Tatiane,Vanessa".split(",")
nomesM = "André,Bruno,Carlos,Daniel,Eduardo,Felipe,Gustavo,Henrique,Igor,João,Leonardo,Marcelo,Paulo,Rafael,Ricardo,Sérgio,Thiago,Vitor".split(",")
sobren = "Almeida,Barbosa,Cardoso,Costa,Dias,Ferreira,Gomes,Lima,Martins,Melo,Nunes,Oliveira,Pereira,Ribeiro,Santos,Silva,Souza,Teixeira".split(",")

func = []; fid = 1
def novo(adm, area=None):
    global fid
    area = area or random.choices(list(areas), [v[0] for v in areas.values()])[0]
    nv = random.choices(niveis, [w * (0.4 if area in ("Operações", "Logística", "Atendimento") and n in ("Analista",) else 1) for n, f, w in niveis])[0]
    if area in ("Tecnologia", "Financeiro") and nv[0] == "Operacional": nv = niveis[2]
    sexo = random.choices(["F", "M"], [0.62 if area in ("Atendimento", "Recursos Humanos", "Administrativo", "Financeiro") else 0.34, 1])[0]
    if nv[0] in ("Gerência", "Diretoria") and random.random() < .35: sexo = "M"
    idade = max(18, int(random.gauss({"Operacional": 31, "Técnico": 34, "Analista": 32, "Coordenação": 39, "Gerência": 44, "Diretoria": 50}[nv[0]], 7)))
    sal = round(areas[area][1] * nv[1] * random.uniform(.86, 1.18) * (0.93 if sexo == "F" and nv[0] != "Operacional" else 1), 2)
    f = dict(id_funcionario=fid, nome=f"{random.choice(nomesF if sexo=='F' else nomesM)} {random.choice(sobren)}", sexo=sexo,
             data_nascimento=(adm - dt.timedelta(days=int(idade * 365.25 + random.randint(0, 364)))).isoformat(), data_admissao=adm.isoformat(),
             data_desligamento="", tipo_desligamento="", motivo_desligamento="", id_area=aid[area], id_nivel=[n for n, *_ in niveis].index(nv[0]) + 1,
             id_unidade=random.choices(dUnidade, [w for *_, w in unidades])[0]["id_unidade"], salario_base=sal,
             escolaridade=random.choices(["Ensino médio", "Técnico", "Superior", "Pós-graduação"], [50, 18, 24, 8] if nv[0] in ("Operacional", "Técnico") else [3, 5, 55, 37])[0],
             fonte_recrutamento=random.choices(fontes, [24, 22, 30, 14, 10])[0], dias_para_contratar=max(7, int(random.gauss(24 if nv[0] in ("Operacional", "Técnico") else 41, 8))))
    func.append(f); fid += 1; return f
# quadro inicial (~1.180 pessoas)
for _ in range(1180):
    novo(D0 - dt.timedelta(days=int(random.expovariate(1 / 1500)) + 30))
ativos = lambda d: [f for f in func if f["data_admissao"] <= d.isoformat() and (not f["data_desligamento"] or f["data_desligamento"] > d.isoformat())]
saz_t = {1: 1.25, 2: 1.1, 3: 1.0, 4: .95, 5: .9, 6: .95, 7: 1.0, 8: .95, 9: .9, 10: .95, 11: 1.0, 12: 1.1}
for m in meses:
    fim_m = addm(m, 1) - dt.timedelta(days=1)
    melhora = 0.86 if m.year == 2026 else 1.0
    for f in ativos(m):
        ar = [k for k, v in aid.items() if v == f["id_area"]][0]
        tempo = (m - dt.date.fromisoformat(f["data_admissao"])).days
        p = areas[ar][3] * saz_t[m.month] * melhora * (2.4 if tempo < 90 else 1.5 if tempo < 365 else 1) * (0.5 if f["id_nivel"] >= 4 else 1)
        if random.random() < p:
            d = m + dt.timedelta(days=random.randint(0, (fim_m - m).days))
            vol = random.random() < (0.62 if tempo > 90 else 0.35)
            f["data_desligamento"] = d.isoformat(); f["tipo_desligamento"] = "Voluntário" if vol else "Involuntário"
            f["motivo_desligamento"] = random.choices(motivos_vol, [34, 26, 10, 18, 12])[0] if vol else ("Fim de contrato de experiência" if tempo < 90 and random.random() < .7 else random.choices(motivos_inv, [45, 25, 20, 10])[0])
    # contratações: reposição + crescimento de ~5% ao ano
    deslig = sum(1 for f in func if f["data_desligamento"][:7] == m.strftime("%Y-%m"))
    for _ in range(int(deslig * random.uniform(.95, 1.15) + 4.5)):
        novo(m + dt.timedelta(days=random.randint(0, (fim_m - m).days)))

# fatos mensais: absenteísmo, horas extras e folha
abs_motivos = [("Atestado médico", 58), ("Falta injustificada", 14), ("Licença (casamento, luto, paternidade)", 9), ("Acompanhamento de familiar", 11), ("Atraso / saída antecipada", 8)]
fAbs, fHE, fFolha = [], [], []
saz_a = {1: 1.0, 2: 1.05, 3: 1.18, 4: 1.15, 5: 1.12, 6: 1.08, 7: 0.98, 8: 0.95, 9: 0.92, 10: 0.94, 11: 0.98, 12: 0.85}
for m in meses:
    fim_m = addm(m, 1) - dt.timedelta(days=1); dias_uteis = sum(1 for i in range((fim_m - m).days + 1) if (m + dt.timedelta(days=i)).weekday() < 5)
    melhora = 0.9 if m.year == 2026 else 1.0
    for f in ativos(fim_m):
        ar = [k for k, v in aid.items() if v == f["id_area"]][0]
        prev = dias_uteis * 8
        h_aus = 0.0
        if random.random() < 0.55:
            h_aus = round(max(0, random.expovariate(1 / (areas[ar][2] * prev * saz_a[m.month] * melhora / 0.55))), 1); h_aus = min(h_aus, prev)
        mot = random.choices([a for a, w in abs_motivos], [w for a, w in abs_motivos])[0] if h_aus > 0 else ""
        fAbs.append(dict(ano_mes=m.strftime("%Y-%m"), id_funcionario=f["id_funcionario"], horas_previstas=prev, horas_ausentes=h_aus, motivo_principal=mot))
        he = round(max(0, random.gauss(areas[ar][4] * (1.2 if m.month in (11, 12, 1) else 1) * melhora, 4))) if f["id_nivel"] <= 3 else 0
        reaj = 1.0 if m.year == 2025 else 1.056
        sal = round(f["salario_base"] * reaj, 2); vh = sal / 220
        fHE.append(dict(ano_mes=m.strftime("%Y-%m"), id_funcionario=f["id_funcionario"], horas_extras=he, valor_horas_extras=round(he * vh * 1.5, 2)))
        fFolha.append(dict(ano_mes=m.strftime("%Y-%m"), id_funcionario=f["id_funcionario"], salario=sal, encargos=round(sal * 0.368, 2),
                           beneficios=round(1050 + sal * 0.05, 2), horas_extras=round(he * vh * 1.5, 2)))
# treinamentos (horas por funcionário e ano)
fTrein = []
for f in func:
    for y in (2025, 2026):
        if f["data_admissao"] <= f"{y}-11-30" and (not f["data_desligamento"] or f["data_desligamento"] >= f"{y}-01-01"):
            h = max(0, round(random.gauss(14 if y == 2025 else 19, 7) * (1.3 if f["id_nivel"] >= 3 else 1)))
            fTrein.append(dict(ano=y, id_funcionario=f["id_funcionario"], horas_treinamento=h))
metas = [dict(indicador=i, meta=m, regra=r) for i, m, r in [("Turnover mensal", 0.018, "menor é melhor"), ("Turnover anualizado", 0.20, "menor é melhor"),
         ("Absenteísmo", 0.030, "menor é melhor"), ("Turnover precoce (até 90 dias)", 0.25, "menor é melhor"), ("Horas de treinamento per capita (ano)", 20, "maior é melhor"),
         ("Dias para contratar", 30, "menor é melhor"), ("Mulheres na liderança", 0.40, "maior é melhor")]]
cal = []; d = D0
while d <= dt.date(2026, 12, 31):
    cal.append(dict(data=d.isoformat(), ano=d.year, mes=d.month, ano_mes=d.strftime("%Y-%m"), nome_mes=["Jan","Fev","Mar","Abr","Mai","Jun","Jul","Ago","Set","Out","Nov","Dez"][d.month-1], trimestre=f"T{(d.month-1)//3+1}")); d += dt.timedelta(days=1)
dump("dFuncionario.csv", func); dump("dArea.csv", dArea); dump("dNivel.csv", dNivel); dump("dUnidade.csv", dUnidade); dump("dCalendario.csv", cal)
dump("fAbsenteismo.csv", fAbs); dump("fHorasExtras.csv", fHE); dump("fFolha.csv", fFolha); dump("fTreinamento.csv", fTrein); dump("dMetas.csv", metas)
print("funcionarios", len(func), "ativos 30/11/2026:", len(ativos(D1)), "folha", len(fFolha))
