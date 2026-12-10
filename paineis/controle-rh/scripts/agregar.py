"""Calcula os indicadores das telas a partir dos CSVs (rodar na pasta do projeto)."""
import pandas as pd, json, sys, numpy as np
D = "dados/"
f = pd.read_csv(D+"dFuncionario.csv", parse_dates=["data_admissao", "data_desligamento", "data_nascimento"])
ar = pd.read_csv(D+"dArea.csv"); nv = pd.read_csv(D+"dNivel.csv"); un = pd.read_csv(D+"dUnidade.csv")
f = f.merge(ar, on="id_area").merge(nv, on="id_nivel").merge(un, on="id_unidade")
ab = pd.read_csv(D+"fAbsenteismo.csv").merge(f[["id_funcionario", "area"]], on="id_funcionario")
he = pd.read_csv(D+"fHorasExtras.csv").merge(f[["id_funcionario", "area"]], on="id_funcionario")
fo = pd.read_csv(D+"fFolha.csv").merge(f[["id_funcionario", "area", "nivel", "sexo", "ordem"]], on="id_funcionario")
tr = pd.read_csv(D+"fTreinamento.csv").merge(f[["id_funcionario", "area"]], on="id_funcionario")
meses = pd.period_range("2025-01", "2026-11", freq="M")
def ativos(d): return f[(f.data_admissao <= d) & (f.data_desligamento.isna() | (f.data_desligamento > d))]
hc = []; adm = []; des = []; vol = []; inv = []
for p in meses:
    ini, fim = p.start_time, p.end_time.normalize()
    hc.append(len(ativos(fim))); adm.append(int(((f.data_admissao >= ini) & (f.data_admissao <= fim)).sum()))
    dm = f[(f.data_desligamento >= ini) & (f.data_desligamento <= fim)]; des.append(len(dm)); vol.append(int((dm.tipo_desligamento == "Voluntário").sum())); inv.append(int((dm.tipo_desligamento == "Involuntário").sum()))
hc0 = [len(ativos(p.start_time - pd.Timedelta(days=1))) for p in meses]
to = [d / ((a + b) / 2) for d, a, b in zip(des, hc0, hc)]
O = dict(meses=[str(p) for p in meses], hc=hc, adm=adm, des=des, vol=vol, inv=inv, turnover=[round(x, 4) for x in to])
i26 = [i for i, p in enumerate(meses) if p.year == 2026]; i25 = [i for i, p in enumerate(meses) if p.year == 2025 and p.month <= 11]
fim26, fim25 = pd.Timestamp("2026-11-30"), pd.Timestamp("2025-11-30")
at = ativos(fim26); at25 = ativos(fim25)
d26 = f[(f.data_desligamento >= "2026-01-01") & (f.data_desligamento <= fim26)]; d25 = f[(f.data_desligamento >= "2025-01-01") & (f.data_desligamento <= fim25)]
def precoce(d): return ((d.data_desligamento - d.data_admissao).dt.days <= 90).mean()
a26 = ab[ab.ano_mes.str.startswith("2026")]; a25 = ab[(ab.ano_mes >= "2025-01") & (ab.ano_mes <= "2025-11")]
h26 = he[he.ano_mes.str.startswith("2026")]; h25 = he[(he.ano_mes >= "2025-01") & (he.ano_mes <= "2025-11")]
adm26 = f[(f.data_admissao >= "2026-01-01") & (f.data_admissao <= fim26)]
lid = at[at.lideranca == "Sim"]
K = dict(hc=len(at), hc25=len(at25), adm=int(sum(adm[i] for i in i26)), adm25=int(sum(adm[i] for i in i25)), des=len(d26), des25=len(d25),
         to_mes=float(np.mean([to[i] for i in i26])), to_mes25=float(np.mean([to[i] for i in i25])),
         to_ano=float(sum(to[i] for i in i26) * 12 / 11), to_ano25=float(sum(to[i] for i in i25) * 12 / 11),
         vol=float((d26.tipo_desligamento == "Voluntário").mean()), precoce=float(precoce(d26)), precoce25=float(precoce(d25)),
         abs=float(a26.horas_ausentes.sum() / a26.horas_previstas.sum()), abs25=float(a25.horas_ausentes.sum() / a25.horas_previstas.sum()),
         he_h=float(h26.horas_extras.sum()), he_v=float(h26.valor_horas_extras.sum()), he_v25=float(h25.valor_horas_extras.sum()),
         casa=float(((fim26 - at.data_admissao).dt.days / 365.25).mean()), idade=float(((fim26 - at.data_nascimento).dt.days / 365.25).mean()),
         mulheres=float((at.sexo == "F").mean()), mulheres_lid=float((lid.sexo == "F").mean()),
         dias_contratar=float(adm26.dias_para_contratar.mean()), trein=float(tr[tr.ano == 2026].horas_treinamento.mean()), trein25=float(tr[tr.ano == 2025].horas_treinamento.mean()))
fon = fo[fo.ano_mes == "2026-11"]; K["folha_mes"] = float((fon.salario + fon.encargos + fon.beneficios + fon.horas_extras).sum()); K["sal_medio"] = float(fon.salario.mean())
fo25 = fo[fo.ano_mes == "2025-11"]; K["folha_mes25"] = float((fo25.salario + fo25.encargos + fo25.beneficios + fo25.horas_extras).sum())
K["folha_ano"] = float(fo[fo.ano_mes.str.startswith("2026")][["salario", "encargos", "beneficios", "horas_extras"]].sum().sum())
O["k"] = K
O["area_hc"] = at.groupby("area").size().sort_values(ascending=False).to_dict()
O["nivel_hc"] = at.groupby(["ordem", "nivel"]).size().reset_index().values.tolist()
O["unidade_hc"] = at.groupby("unidade").size().sort_values(ascending=False).to_dict()
O["genero"] = at.sexo.value_counts().to_dict()
idade = ((fim26 - at.data_nascimento).dt.days / 365.25)
O["faixa_idade"] = pd.cut(idade, [0, 24, 29, 34, 39, 44, 49, 54, 100], labels=["Até 24", "25-29", "30-34", "35-39", "40-44", "45-49", "50-54", "55+"]).value_counts().sort_index().to_dict()
casa = ((fim26 - at.data_admissao).dt.days / 365.25)
O["tempo_casa"] = pd.cut(casa, [-1, 1, 2, 5, 10, 100], labels=["Até 1 ano", "1 a 2 anos", "2 a 5 anos", "5 a 10 anos", "Mais de 10"]).value_counts().sort_index().to_dict()
# turnover por área 2026 (deslig ÷ headcount médio) anualizado
hm = {a: np.mean([len(ativos(p.end_time.normalize())[lambda x: x.area == a]) for p in meses[i26[0]:]]) for a in ar.area}
O["to_area"] = sorted([[a, float(len(d26[d26.area == a]) / hm[a] * 12 / 11), int(len(d26[d26.area == a]))] for a in ar.area], key=lambda x: -x[1])
O["motivos"] = d26.groupby(["tipo_desligamento", "motivo_desligamento"]).size().sort_values(ascending=False).reset_index().values.tolist()
tc = (d26.data_desligamento - d26.data_admissao).dt.days
O["deslig_casa"] = pd.cut(tc, [-1, 90, 365, 730, 1825, 99999], labels=["Até 90 dias", "3 a 12 meses", "1 a 2 anos", "2 a 5 anos", "Mais de 5 anos"]).value_counts().sort_index().to_dict()
O["fonte"] = adm26.groupby("fonte_recrutamento").agg(n=("id_funcionario", "count"), dias=("dias_para_contratar", "mean")).sort_values("n", ascending=False).round(1).reset_index().values.tolist()
abm = ab.groupby("ano_mes").agg(a=("horas_ausentes", "sum"), p=("horas_previstas", "sum")); O["abs_mes"] = (abm.a / abm.p).round(4).tolist()
aa = a26.groupby("area").agg(a=("horas_ausentes", "sum"), p=("horas_previstas", "sum")); O["abs_area"] = (aa.a / aa.p).sort_values(ascending=False).round(4).to_dict()
O["abs_motivo"] = (a26[a26.motivo_principal.notna()].groupby("motivo_principal").horas_ausentes.sum() / a26.horas_ausentes.sum()).sort_values(ascending=False).round(4).to_dict()
hm_ = he.groupby("ano_mes").agg(h=("horas_extras", "sum"), v=("valor_horas_extras", "sum")); O["he_mes"] = dict(h=hm_.h.tolist(), v=hm_.v.round(0).tolist())
O["he_area"] = h26.groupby("area").agg(h=("horas_extras", "sum"), v=("valor_horas_extras", "sum")).sort_values("v", ascending=False).round(0).reset_index().values.tolist()
fm = fo.groupby("ano_mes")[["salario", "encargos", "beneficios", "horas_extras"]].sum(); O["folha_mes"] = (fm / 1e6).round(3).reset_index().values.tolist()
fn = fon.groupby(["ordem", "nivel"]).salario.agg(["mean", "min", "max"]).round(0).reset_index().values.tolist(); O["sal_nivel"] = fn
gp = fon.pivot_table(index=["ordem", "nivel"], columns="sexo", values="salario", aggfunc="mean").reset_index(); gp["gap"] = gp.F / gp.M - 1
O["gap"] = gp.round(4).values.tolist()
mn = at.groupby(["ordem", "nivel"]).sexo.apply(lambda s: (s == "F").mean()).round(4).reset_index().values.tolist(); O["mulher_nivel"] = mn
O["trein_area"] = tr[tr.ano == 2026].groupby("area").horas_treinamento.mean().sort_values(ascending=False).round(1).to_dict()
O["escolaridade"] = at.escolaridade.value_counts().to_dict()
json.dump(O, open("resumo_indicadores.json", "w"), ensure_ascii=False, default=float, indent=1)
if len(sys.argv) > 1: open(sys.argv[1], "w").write("const A=" + json.dumps(O, ensure_ascii=False, default=float) + ";")
print(json.dumps(K, ensure_ascii=False, default=float, indent=0)); print(O["to_area"], O["abs_area"], O["deslig_casa"], O["fonte"], O["gap"], O["mulher_nivel"], O["trein_area"], O["motivos"][:5], sep="\n")
