"""Gera a base simulada do projeto Dashboard Comercial - Operadora de Plano de Saúde (VidaPlena Saúde).
Saída: CSVs em ../dados (modelo estrela). Semente fixa = resultado reprodutível."""
import csv, os, random, datetime as dt, collections
random.seed(7)
OUT = os.path.join(os.path.dirname(__file__), "..", "dados"); os.makedirs(OUT, exist_ok=True)
def dump(name, rows):
    with open(os.path.join(OUT, name), "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)

# ---------------- dimensões ----------------
regionais = {"Capital": [("João Pessoa", "PB", 30)], "Litoral": [("Cabedelo", "PB", 6), ("Bayeux", "PB", 5), ("Santa Rita", "PB", 5)],
             "Agreste": [("Campina Grande", "PB", 18), ("Guarabira", "PB", 4)], "Sertão": [("Patos", "PB", 6), ("Sousa", "PB", 4), ("Cajazeiras", "PB", 4)],
             "Expansão RN/PE": [("Natal", "RN", 10), ("Recife", "PE", 8)]}
dCidade = []; i = 1
for reg, cs in regionais.items():
    for c, uf, w in cs: dCidade.append(dict(id_cidade=i, cidade=c, uf=uf, regional=reg, peso=w)); i += 1

produtos = [("Essencial", "Enfermaria", 1.00, 30), ("Essencial", "Apartamento", 1.28, 12), ("Clássico", "Enfermaria", 1.35, 18),
            ("Clássico", "Apartamento", 1.70, 18), ("Premium", "Apartamento", 2.45, 9), ("Executivo", "Apartamento", 3.30, 4)]
dProduto = []; i = 1
for linha, acom, fator, w in produtos:
    for cop in ("Com coparticipação", "Sem coparticipação"):
        dProduto.append(dict(id_produto=i, produto=f"{linha} {acom[:3].upper()} {'COP' if cop.startswith('Com') else 'S/COP'}", linha=linha,
                             acomodacao=acom, coparticipacao=cop, abrangencia="Nacional" if linha in ("Premium", "Executivo") else "Regional",
                             fator_preco=round(fator * (0.82 if cop.startswith("Com") else 1.0), 3), peso=w * (1.4 if cop.startswith("Com") else 1))); i += 1

modalidades = [("Individual/Familiar", 30, 2.6, 1.00), ("PME (2 a 29 vidas)", 34, 7.5, 0.86), ("Empresarial (30+ vidas)", 14, 58, 0.74), ("Coletivo por Adesão", 22, 2.2, 0.93)]
dModalidade = [dict(id_modalidade=i + 1, modalidade=m, peso=w, vidas_media=v, fator=f) for i, (m, w, v, f) in enumerate(modalidades)]
canais = [("Corretoras parceiras", 46), ("Equipe própria", 28), ("Digital (site/app)", 14), ("Administradora de benefícios", 12)]
dCanal = [dict(id_canal=i + 1, canal=c, peso=w) for i, (c, w) in enumerate(canais)]

nomes = "Ana Beatriz,Bruno,Camila,Diego,Eduarda,Felipe,Gabriela,Henrique,Isabela,João Pedro,Karina,Lucas,Mariana,Nicolas,Olívia,Pedro,Rafaela,Samuel,Tainá,Vinícius,Larissa,Thiago,Juliana,Mateus,Priscila,Rodrigo,Letícia,Gustavo,Fernanda,Caio".split(",")
sobren = "Almeida,Barros,Cavalcanti,Duarte,Freitas,Gomes,Holanda,Lacerda,Medeiros,Nóbrega,Pereira,Queiroga,Rocha,Silveira,Tavares,Vasconcelos,Wanderley,Xavier,Araújo,Brito".split(",")
equipes = ["Equipe Atlântico", "Equipe Borborema", "Equipe Sertão", "Equipe Potiguar", "Equipe Digital"]
dVendedor = []; random.shuffle(nomes)
for i in range(30):
    eq = equipes[i % 5] if i < 25 else "Equipe Digital"
    dVendedor.append(dict(id_vendedor=i + 1, vendedor=f"{nomes[i]} {random.choice(sobren)}", equipe=eq,
                          senioridade=random.choices(["Júnior", "Pleno", "Sênior"], [35, 40, 25])[0], talento=round(random.lognormvariate(0, 0.38), 3)))
faixas = ["00-18", "19-23", "24-28", "29-33", "34-38", "39-43", "44-48", "49-53", "54-58", "59+"]  # faixas ANS
fator_faixa = [1.00, 1.22, 1.41, 1.58, 1.70, 1.85, 2.30, 2.90, 3.60, 6.00]
dFaixa = [dict(id_faixa=i + 1, faixa_etaria=f, ordem=i + 1, fator_ans=fator_faixa[i]) for i, f in enumerate(faixas)]

ini, fim = dt.date(2025, 1, 1), dt.date(2026, 11, 30)
meses = ["Jan", "Fev", "Mar", "Abr", "Mai", "Jun", "Jul", "Ago", "Set", "Out", "Nov", "Dez"]
dCal = []; d = ini
while d <= dt.date(2026, 12, 31):
    dCal.append(dict(data=d.isoformat(), ano=d.year, mes=d.month, nome_mes=meses[d.month - 1], ano_mes=f"{d.year}-{d.month:02d}",
                     trimestre=f"T{(d.month-1)//3+1}", dia_util="Sim" if d.weekday() < 5 else "Não")); d += dt.timedelta(days=1)

# ---------------- fatos ----------------
saz = {1: 1.18, 2: 1.05, 3: 1.10, 4: 0.95, 5: 0.96, 6: 0.88, 7: 0.92, 8: 0.98, 9: 1.00, 10: 1.04, 11: 1.07, 12: 0.90}
cresc = {2025: 1.0, 2026: 1.16}
canal_trend = {"Digital (site/app)": {2025: 1.0, 2026: 1.7}}
preco_base = {2025: 289.0, 2026: 289.0 * 1.0915}   # reajuste médio
vend_canal = {"Equipe Digital": "Digital (site/app)"}
contratos, vidas = [], []
cid = 1; vid = 1
d = ini
while d <= fim:
    if d.weekday() < 6:
        y = d.year
        n = int(22 * saz[d.month] * cresc[y] * (0.55 if d.weekday() == 5 else 1) * random.uniform(0.75, 1.25))
        for _ in range(n):
            ve = random.choices(dVendedor, [v["talento"] for v in dVendedor])[0]
            if ve["equipe"] == "Equipe Digital": ch = dCanal[2]
            else: ch = random.choices([c for c in dCanal if c["id_canal"] != 3], [46, 28, 12])[0]
            if ch["canal"] == "Digital (site/app)" and random.random() > canal_trend[ch["canal"]][y] / 1.7: continue
            eq_reg = {"Equipe Atlântico": ["Capital", "Litoral"], "Equipe Borborema": ["Agreste"], "Equipe Sertão": ["Sertão"],
                      "Equipe Potiguar": ["Expansão RN/PE"], "Equipe Digital": list(regionais)}[ve["equipe"]]
            cands = [c for c in dCidade if c["regional"] in eq_reg]
            ci = random.choices(cands, [c["peso"] for c in cands])[0]
            mo = random.choices(dModalidade, [m["peso"] for m in dModalidade])[0]
            if ch["canal"] == "Digital (site/app)" and mo["modalidade"].startswith("Empresarial"): mo = dModalidade[0]
            pr = random.choices(dProduto, [p["peso"] * (1.6 if mo["modalidade"].startswith("Empresarial") and p["linha"] in ("Premium", "Executivo") else 1) for p in dProduto])[0]
            nv = max(1, int(round(random.gammavariate(1.6, mo["vidas_media"] / 1.6))))
            if mo["modalidade"].startswith("PME"): nv = min(29, max(2, nv))
            if mo["modalidade"].startswith("Empresarial"): nv = max(30, nv)
            mens_total = 0.0
            for _ in range(nv):
                fx = random.choices(dFaixa, [9, 6, 10, 12, 12, 11, 9, 7, 5, 4] if not mo["modalidade"].startswith("Indiv") else [12, 4, 6, 8, 9, 9, 9, 9, 9, 13])[0]
                val = round(preco_base[y] * pr["fator_preco"] * mo["fator"] * fx["fator_ans"] * random.uniform(0.96, 1.04), 2)
                vidas.append(dict(id_vida=vid, id_contrato=cid, id_faixa=fx["id_faixa"], sexo=random.choice(["F", "M"]), mensalidade=val)); vid += 1
                mens_total += val
            desc = 0.0 if mo["modalidade"].startswith("Indiv") else round(random.choice([0, 3, 5, 8, 10]), 1)
            cancel = "Sim" if random.random() < (0.07 if mo["modalidade"].startswith("Indiv") else 0.035) * (0.8 if y == 2026 else 1) else "Não"
            contratos.append(dict(id_contrato=cid, data_venda=d.isoformat(), id_vendedor=ve["id_vendedor"], id_canal=ch["id_canal"],
                                  id_cidade=ci["id_cidade"], id_modalidade=mo["id_modalidade"], id_produto=pr["id_produto"], qtd_vidas=nv,
                                  mensalidade_bruta=round(mens_total, 2), desconto_pct=desc, mensalidade_liquida=round(mens_total * (1 - desc / 100), 2),
                                  comissao=round(mens_total * (1 - desc / 100) * (1.8 if ch["id_canal"] in (1, 4) else 0.6), 2),
                                  cancelado_90d=cancel)); cid += 1
    d += dt.timedelta(days=1)

# funil comercial (mensal x canal)
funil = []
agg = collections.Counter((c["data_venda"][:7], c["id_canal"]) for c in contratos)
conv = {1: (0.30, 0.55, 0.62), 2: (0.34, 0.60, 0.66), 3: (0.12, 0.45, 0.58), 4: (0.36, 0.62, 0.70)}
for (am, ch), n in sorted(agg.items()):
    a, b, c_ = conv[ch]; up = 1.06 if am.startswith("2026") else 1
    prop = int(n / (c_ * up) * random.uniform(.96, 1.04)); cot = int(prop / b * random.uniform(.96, 1.04)); lead = int(cot / a * random.uniform(.95, 1.05))
    funil.append(dict(ano_mes=am, id_canal=ch, leads=lead, cotacoes=cot, propostas=prop, contratos=n))

# metas mensais por vendedor (vidas e mensalidade): realizado médio do vendedor em 2025 * crescimento alvo
real25 = collections.defaultdict(lambda: [0, 0.0])
for c in contratos:
    if c["data_venda"].startswith("2025"): r = real25[c["id_vendedor"]]; r[0] += c["qtd_vidas"]; r[1] += c["mensalidade_liquida"]
metas = []
for am in [f"{y}-{m:02d}" for y in (2025, 2026) for m in range(1, 13)]:
    mth = int(am[5:]); fy = 1.0 if am.startswith("2025") else 1.22
    for v in dVendedor:
        bv, bm = real25[v["id_vendedor"]]
        metas.append(dict(ano_mes=am, id_vendedor=v["id_vendedor"], meta_vidas=round(bv / 12 * saz[mth] * fy * random.uniform(.97, 1.08)),
                          meta_mensalidade=round(bm / 12 * saz[mth] * fy * 1.03 * random.uniform(.97, 1.08), 2)))

for r in dCidade: r.pop("peso")
for r in dProduto: r.pop("peso")
for r in dModalidade: [r.pop(k) for k in ("peso", "vidas_media", "fator")]
for r in dCanal: r.pop("peso")
for r in dVendedor: r.pop("talento")
dump("dCidade.csv", dCidade); dump("dProduto.csv", dProduto); dump("dModalidade.csv", dModalidade); dump("dCanal.csv", dCanal)
dump("dVendedor.csv", dVendedor); dump("dFaixaEtaria.csv", dFaixa); dump("dCalendario.csv", dCal)
dump("fContratos.csv", contratos); dump("fVidas.csv", vidas); dump("fFunil.csv", funil); dump("fMetas.csv", metas)
print("contratos", len(contratos), "vidas", len(vidas))
