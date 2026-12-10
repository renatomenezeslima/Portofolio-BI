"""Calcula os indicadores das telas a partir dos CSVs (rodar na pasta do projeto)."""
import pandas as pd, json, sys
D = "dados/"
c = pd.read_csv(D+"fContratos.csv", parse_dates=["data_venda"]); vi = pd.read_csv(D+"fVidas.csv")
ve = pd.read_csv(D+"dVendedor.csv"); ca = pd.read_csv(D+"dCanal.csv"); ci = pd.read_csv(D+"dCidade.csv"); mo = pd.read_csv(D+"dModalidade.csv")
pr = pd.read_csv(D+"dProduto.csv"); fx = pd.read_csv(D+"dFaixaEtaria.csv"); fu = pd.read_csv(D+"fFunil.csv"); me = pd.read_csv(D+"fMetas.csv")
c = c.merge(ve, on="id_vendedor").merge(ca, on="id_canal").merge(ci, on="id_cidade").merge(mo, on="id_modalidade").merge(pr, on="id_produto")
c["ano"] = c.data_venda.dt.year; c["mes"] = c.data_venda.dt.month; c["am"] = c.data_venda.dt.strftime("%Y-%m")
cur = c[c.ano == 2026]; prev = c[(c.ano == 2025) & (c.mes <= 11)]
mcur = me[(me.ano_mes >= "2026-01") & (me.ano_mes <= "2026-11")].merge(ve, on="id_vendedor")
fcur = fu[fu.ano_mes.str.startswith("2026")]; fprev = fu[(fu.ano_mes >= "2025-01") & (fu.ano_mes <= "2025-11")]
def k(d, f):
    return dict(mens=d.mensalidade_liquida.sum(), vidas=int(d.qtd_vidas.sum()), contratos=len(d), ticket=d.mensalidade_liquida.sum()/d.qtd_vidas.sum(),
                conv=f.contratos.sum()/f.leads.sum(), cancel=(d.cancelado_90d == "Sim").mean(), comissao=d.comissao.sum(), leads=int(f.leads.sum()))
K = k(cur, fcur); KP = k(prev, fprev)
O = dict(k=K, kp=KP, meta_mens=mcur.meta_mensalidade.sum(), meta_vidas=int(mcur.meta_vidas.sum()))
m26 = me[me.ano_mes.str.startswith("2026")].groupby("ano_mes").meta_mensalidade.sum()
O["mensal"] = dict(r26=(cur.groupby("mes").mensalidade_liquida.sum()/1e3).round(1).tolist(), r25=(c[c.ano == 2025].groupby("mes").mensalidade_liquida.sum()/1e3).round(1).tolist(),
                   meta=(m26/1e3).round(1).tolist(), v26=cur.groupby("mes").qtd_vidas.sum().tolist())
mm = cur.groupby("modalidade").agg(mens=("mensalidade_liquida", "sum"), vidas=("qtd_vidas", "sum"), ct=("id_contrato", "count")).sort_values("mens", ascending=False)
O["modalidade"] = mm.round(0).reset_index().values.tolist()
O["funil"] = [int(fcur.leads.sum()), int(fcur.cotacoes.sum()), int(fcur.propostas.sum()), int(fcur.contratos.sum())]
rv = cur.groupby(["vendedor", "equipe"]).agg(mens=("mensalidade_liquida", "sum"), vidas=("qtd_vidas", "sum"), ct=("id_contrato", "count")).reset_index()
mv = mcur.groupby("vendedor").agg(meta=("meta_mensalidade", "sum"), metav=("meta_vidas", "sum"))
rv = rv.merge(mv, left_on="vendedor", right_index=True); rv["ating"] = rv.mens/rv.meta; rv = rv.sort_values("mens", ascending=False)
O["vendedores"] = rv.round(4).values.tolist()
re_ = cur.groupby("equipe").agg(mens=("mensalidade_liquida", "sum"), vidas=("qtd_vidas", "sum")); rm = mcur.groupby("equipe").agg(meta=("meta_mensalidade", "sum"), metav=("meta_vidas", "sum"))
re_ = re_.join(rm); re_["ating"] = re_.mens/re_.meta; re_["atv"] = re_.vidas/re_.metav
O["equipes"] = re_.sort_values("ating", ascending=False).round(4).reset_index().values.tolist()
acc = cur.groupby("mes").mensalidade_liquida.sum().cumsum()/m26.cumsum().values[:11]
O["ating_acum"] = acc.round(4).tolist()
O["sen"] = rv.merge(ve[["vendedor","senioridade"]], on="vendedor").groupby("senioridade").ating.mean().round(4).to_dict()
lp = cur.groupby(["linha", "acomodacao"]).mensalidade_liquida.sum().round(0).reset_index().values.tolist(); O["linha"] = lp
O["cop"] = cur.groupby("coparticipacao").qtd_vidas.sum().to_dict()
O["linha_vidas"] = cur.groupby("linha").agg(v=("qtd_vidas","sum"), m=("mensalidade_liquida","sum")).assign(t=lambda d: d.m/d.v).round(2).reset_index().values.tolist()
vv = vi.merge(c[["id_contrato", "ano"]], on="id_contrato"); vv = vv[vv.ano == 2026].merge(fx, on="id_faixa")
pyr = vv.pivot_table(index="faixa_etaria", columns="sexo", values="id_vida", aggfunc="count").reset_index()
O["piramide"] = pyr.values.tolist()
O["ticket_faixa"] = vv.groupby("faixa_etaria").mensalidade.mean().round(2).to_dict()
O["cancel_mod"] = cur.groupby("modalidade").cancelado_90d.apply(lambda s: (s == "Sim").mean()).round(4).to_dict()
cc = cur.groupby("canal").agg(mens=("mensalidade_liquida", "sum"), vidas=("qtd_vidas", "sum"), ct=("id_contrato", "count"), com=("comissao", "sum"))
cp = prev.groupby("canal").mensalidade_liquida.sum(); fc = fcur.merge(ca, on="id_canal").groupby("canal").agg(l=("leads", "sum"), k=("contratos", "sum"))
cc["yoy"] = cc.mens/cp-1; cc["conv"] = fc.k/fc.l; cc["com_pct"] = cc.com/cc.mens
O["canais"] = cc.sort_values("mens", ascending=False).round(4).reset_index().values.tolist()
O["funil_canal"] = fcur.merge(ca, on="id_canal").groupby("canal")[["leads", "cotacoes", "propostas", "contratos"]].sum().reset_index().values.tolist()
cid_ = cur.groupby(["cidade", "uf"]).agg(mens=("mensalidade_liquida", "sum"), vidas=("qtd_vidas", "sum")).sort_values("mens", ascending=False)
cpv = prev.groupby("cidade").mensalidade_liquida.sum(); cid_["yoy"] = cid_.mens/cpv.reindex(cid_.index.get_level_values(0)).values-1
O["cidades"] = cid_.round(4).reset_index().values.tolist()
h = cur.pivot_table(index="regional", columns="mes", values="qtd_vidas", aggfunc="sum"); O["heat"] = h.reset_index().values.tolist()
rg = cur.groupby("regional").agg(mens=("mensalidade_liquida","sum")); rgp = prev.groupby("regional").mensalidade_liquida.sum(); rg["yoy"] = rg.mens/rgp-1
O["regionais"] = rg.sort_values("mens", ascending=False).round(4).reset_index().values.tolist()
json.dump(O, open("resumo_indicadores.json", "w"), ensure_ascii=False, default=float, indent=1)
if len(sys.argv) > 1: open(sys.argv[1], "w").write("const A=" + json.dumps(O, ensure_ascii=False, default=float) + ";")
print(json.dumps({x: O[x] for x in ["k", "kp", "meta_mens", "meta_vidas", "funil", "equipes", "canais", "sen", "cancel_mod", "regionais"]}, ensure_ascii=False, default=float))
