"""Gera a base FICTÍCIA do projeto Dashboard de Vendas - Rubra Bebidas (empresa fictícia).
Saída: CSVs em ../dados (modelo estrela). Semente fixa para ser reprodutível."""
import csv, math, random, datetime as dt, os
random.seed(42)
OUT = os.path.join(os.path.dirname(__file__), '..', 'dados')
os.makedirs(OUT, exist_ok=True)

# ---------- dimensões ----------
produtos_base = [  # marca, categoria, zero, preço base por litro, peso no mix
    ("Rubra Cola", "Cola", "Não", 6.10, 30), ("Rubra Cola Zero", "Cola", "Sim", 6.30, 17),
    ("Guaraná Tropical", "Guaraná", "Não", 5.40, 14), ("Laranja Sol", "Laranja", "Não", 5.30, 8),
    ("Limão Fresh", "Limão", "Não", 5.30, 6), ("Água Pura", "Água", "Sim", 2.90, 10),
    ("Chá Gelado Rubra", "Chá", "Não", 7.80, 6), ("Volt Energy", "Energético", "Não", 21.0, 5),
    ("Isotônico Fôlego", "Isotônico", "Não", 9.60, 4)]
embalagens = [("Lata 350ml", 0.35, 1.25, 30), ("PET 600ml", 0.60, 1.05, 22), ("PET 2L", 2.0, 0.78, 33),
              ("Vidro Retornável 1L", 1.0, 0.70, 9), ("Lata 220ml", 0.22, 1.40, 6)]
dProduto = []
pid = 1
for m, cat, zero, ppl, w in produtos_base:
    for emb, lit, fator, we in embalagens:
        if m == "Volt Energy" and emb not in ("Lata 350ml", "Lata 220ml"):
            continue
        if m in ("Chá Gelado Rubra", "Isotônico Fôlego") and emb not in ("PET 600ml", "Lata 350ml"):
            continue
        if m == "Água Pura" and emb in ("Lata 350ml", "Lata 220ml", "Vidro Retornável 1L"):
            continue
        preco = round(ppl * lit * fator, 2)
        custo = round(preco * random.uniform(0.48, 0.58), 2)
        dProduto.append(dict(id_produto=pid, sku=f"SKU-{pid:03d}", produto=f"{m} {emb}", marca=m, categoria=cat,
                             zero_acucar=zero, embalagem=emb, litros_unidade=lit, preco_lista=preco,
                             custo_unitario=custo, peso=w * we))
        pid += 1

regioes = {"Sudeste": [("SP", 34), ("RJ", 12), ("MG", 11), ("ES", 2)], "Nordeste": [("BA", 6), ("PE", 5), ("CE", 4), ("PB", 2), ("RN", 1.5), ("AL", 1.2), ("SE", 1), ("PI", 1), ("MA", 1.5)],
           "Sul": [("PR", 6), ("RS", 6), ("SC", 4)], "Centro-Oeste": [("GO", 3.5), ("DF", 2.5), ("MT", 2), ("MS", 1.5)],
           "Norte": [("PA", 2.5), ("AM", 2), ("RO", 0.8), ("TO", 0.6), ("AC", 0.3), ("AP", 0.3), ("RR", 0.2)]}
dRegiao = []; rid = 1
for reg, ufs in regioes.items():
    for uf, w in ufs:
        dRegiao.append(dict(id_regiao=rid, uf=uf, regiao=reg, peso=w)); rid += 1

canais = [("Supermercado", "Indireto", 34, 1.00), ("Atacarejo", "Indireto", 22, 0.88), ("Bar e Restaurante", "Direto", 18, 1.18),
          ("Conveniência", "Direto", 12, 1.22), ("Delivery e E-commerce", "Digital", 8, 1.10), ("Food Service", "Direto", 6, 1.05)]
dCanal = [dict(id_canal=i + 1, canal=c, tipo_canal=t, peso=w, fator_preco=f) for i, (c, t, w, f) in enumerate(canais)]

# clientes (pontos de venda)
dCliente = []
cid = 1
for r in dRegiao:
    n = max(25, int(r["peso"] * 30))
    for _ in range(n):
        ch = random.choices(dCanal, weights=[c["peso"] for c in dCanal])[0]
        dCliente.append(dict(id_cliente=cid, cliente=f"PDV {cid:05d}", id_regiao=r["id_regiao"], id_canal=ch["id_canal"],
                             porte=random.choices(["Pequeno", "Médio", "Grande"], [55, 30, 15])[0])); cid += 1

# calendário 2024-01-01 a 2026-11-30
ini, fim = dt.date(2024, 1, 1), dt.date(2026, 11, 30)
meses = ["Jan", "Fev", "Mar", "Abr", "Mai", "Jun", "Jul", "Ago", "Set", "Out", "Nov", "Dez"]
dCal = []
d = ini
while d <= fim:
    dCal.append(dict(data=d.isoformat(), ano=d.year, mes=d.month, nome_mes=meses[d.month - 1], ano_mes=f"{d.year}-{d.month:02d}",
                     trimestre=f"T{(d.month - 1) // 3 + 1}", dia_semana=["Seg", "Ter", "Qua", "Qui", "Sex", "Sáb", "Dom"][d.weekday()],
                     estacao="Verão" if d.month in (12, 1, 2) else "Outono" if d.month in (3, 4, 5) else "Inverno" if d.month in (6, 7, 8) else "Primavera"))
    d += dt.timedelta(days=1)

# ---------- fato vendas (agregado por dia x cliente amostrado x produto) ----------
saz = {1: 1.22, 2: 1.12, 3: 1.00, 4: 0.90, 5: 0.84, 6: 0.80, 7: 0.82, 8: 0.86, 9: 0.94, 10: 1.02, 11: 1.10, 12: 1.38}
cresc = {2024: 1.00, 2025: 1.07, 2026: 1.13}
zero_trend = {2024: 1.00, 2025: 1.16, 2026: 1.33}
canal_trend = {"Delivery e E-commerce": {2024: 1.0, 2025: 1.25, 2026: 1.55}}
reg_trend = {"Nordeste": {2024: 1.0, 2025: 1.10, 2026: 1.21}}
reg_by_id = {r["id_regiao"]: r for r in dRegiao}; can_by_id = {c["id_canal"]: c for c in dCanal}
pw = [p["peso"] for p in dProduto]
fv = open(os.path.join(OUT, "fVendas.csv"), "w", newline="", encoding="utf-8")
wv = csv.writer(fv); wv.writerow(["id_venda", "data", "id_cliente", "id_produto", "quantidade", "preco_unitario", "desconto_pct", "receita_bruta", "receita_liquida", "custo_total", "litros"])
vid = 1
for c in dCal:
    dd = dt.date.fromisoformat(c["data"]); y = dd.year
    fim_sem = 1.15 if dd.weekday() >= 4 else 1.0
    n_ped = int(144 * saz[dd.month] * cresc[y] * fim_sem * random.uniform(0.85, 1.15))
    for _ in range(n_ped):
        cl = random.choice(dCliente); reg = reg_by_id[cl["id_regiao"]]; ch = can_by_id[cl["id_canal"]]
        if random.random() > (reg["peso"] / 34) ** 0.35 * reg_trend.get(reg["regiao"], {}).get(y, 1) * canal_trend.get(ch["canal"], {}).get(y, 1) / 1.6:
            continue
        p = random.choices(dProduto, weights=pw)[0]
        if p["zero_acucar"] == "Sim" and p["categoria"] != "Água" and random.random() > zero_trend[y] / 1.33:
            continue
        porte = {"Pequeno": 1, "Médio": 2.4, "Grande": 6}[cl["porte"]]
        q = max(50, int(random.gammavariate(2.0, 24) * 8.4 * porte * (1.4 if ch["canal"] == "Atacarejo" else 1)))
        reaj = {2024: 1.0, 2025: 1.055, 2026: 1.10}[y]
        preco = round(p["preco_lista"] * ch["fator_preco"] * reaj, 2)
        desc = round(random.choice([0, 0, 0, 2, 3, 5, 5, 8, 10]) + (3 if ch["canal"] == "Atacarejo" else 0), 1)
        rb = round(q * preco, 2); rl = round(rb * (1 - desc / 100), 2)
        ct = round(q * p["custo_unitario"] * reaj, 2)
        wv.writerow([vid, c["data"], cl["id_cliente"], p["id_produto"], q, preco, desc, rb, rl, ct, round(q * p["litros_unidade"], 2)]); vid += 1
fv.close()

def dump(name, rows, drop=()):
    with open(os.path.join(OUT, name), "w", newline="", encoding="utf-8") as f:
        keys = [k for k in rows[0] if k not in drop]
        w = csv.DictWriter(f, fieldnames=keys, extrasaction="ignore"); w.writeheader(); w.writerows(rows)
dump("dProduto.csv", dProduto, drop=("peso",)); dump("dRegiao.csv", dRegiao, drop=("peso",))
dump("dCanal.csv", dCanal, drop=("peso", "fator_preco")); dump("dCliente.csv", dCliente); dump("dCalendario.csv", dCal)
# ---------- fato metas (mensal x região): realizado do mesmo mês do ano anterior + 8% ----------
import collections
agg = collections.defaultdict(float)
cli_reg = {c["id_cliente"]: reg_by_id[c["id_regiao"]]["regiao"] for c in dCliente}
with open(os.path.join(OUT, "fVendas.csv"), encoding="utf-8") as f:
    for r in csv.DictReader(f):
        agg[(r["data"][:7], cli_reg[int(r["id_cliente"])])] += float(r["receita_liquida"])
with open(os.path.join(OUT, "fMetas.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["ano_mes", "regiao", "meta_receita_liquida"])
    for (am, reg), v in sorted(agg.items()):
        y, m = am.split("-")
        if y == "2024": continue
        base = agg.get((f"{int(y)-1}-{m}", reg), v)
        w.writerow([am, reg, round(base * 1.08 * random.uniform(0.97, 1.03), 2)])
    for reg in regioes:  # dezembro/2026 (mês ainda não realizado)
        w.writerow(["2026-12", reg, round(agg[("2025-12", reg)] * 1.08, 2)])
print("vendas:", vid - 1, "produtos:", len(dProduto), "clientes:", len(dCliente))
