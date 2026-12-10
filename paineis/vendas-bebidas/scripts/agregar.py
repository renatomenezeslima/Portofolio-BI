"""Calcula os indicadores usados nas telas a partir dos CSVs (rodar na pasta do projeto)."""
import pandas as pd, json, sys
D='dados/'
v=pd.read_csv(D+'fVendas.csv',parse_dates=['data']); p=pd.read_csv(D+'dProduto.csv'); c=pd.read_csv(D+'dCliente.csv')
r=pd.read_csv(D+'dRegiao.csv'); ch=pd.read_csv(D+'dCanal.csv'); m=pd.read_csv(D+'fMetas.csv')
v=v.merge(p,on='id_produto').merge(c,on='id_cliente').merge(r,on='id_regiao').merge(ch,on='id_canal')
v['ano']=v.data.dt.year; v['mes']=v.data.dt.month
cur=v[(v.ano==2026)]; prev=v[(v.ano==2025)&(v.mes<=11)]
def k(df): return dict(rl=df.receita_liquida.sum(), lit=df.litros.sum(), mb=(df.receita_liquida.sum()-df.custo_total.sum())/df.receita_liquida.sum(), ped=len(df), cli=df.id_cliente.nunique(), zero=df[df.zero_acucar=='Sim'].receita_liquida.sum()/df.receita_liquida.sum(), desc=1-df.receita_liquida.sum()/df.receita_bruta.sum())
K=k(cur); KP=k(prev)
zx=lambda d:d[(d.zero_acucar=='Sim')&(d.categoria!='Água')].receita_liquida.sum()/d[d.categoria!='Água'].receita_liquida.sum()
K['zx']=zx(cur); KP['zx']=zx(prev); K['base']=len(c)
meta=m[(m.ano_mes>='2026-01')&(m.ano_mes<='2026-11')].meta_receita_liquida.sum()
out=dict(k=K,kp=KP,meta=meta)
out['mensal']=dict(r26=cur.groupby('mes').receita_liquida.sum().round(0).tolist(), r25=v[v.ano==2025].groupby('mes').receita_liquida.sum().round(0).tolist(),
  meta26=m[m.ano_mes.str.startswith('2026')].groupby('ano_mes').meta_receita_liquida.sum().round(0).tolist())
out['cat']=cur.groupby('categoria').receita_liquida.sum().sort_values(ascending=False).round(0).to_dict()
t=cur.groupby('produto').agg(rl=('receita_liquida','sum'),lit=('litros','sum')).sort_values('rl',ascending=False)
tp=prev.groupby('produto').receita_liquida.sum()
t['yoy']=t.rl/tp.reindex(t.index)-1
out['top']=t.head(10).round(4).reset_index().values.tolist()
g=cur.groupby('regiao').agg(rl=('receita_liquida','sum'),ct=('custo_total','sum'),cli=('id_cliente','nunique')); gp=prev.groupby('regiao').receita_liquida.sum()
mr=m[(m.ano_mes>='2026-01')&(m.ano_mes<='2026-11')].groupby('regiao').meta_receita_liquida.sum()
g['yoy']=g.rl/gp-1; g['ating']=g.rl/mr; g['mb']=(g.rl-g.ct)/g.rl
out['reg']=g.sort_values('rl',ascending=False).round(4).reset_index().values.tolist()
uf=cur.groupby('uf').receita_liquida.sum().sort_values(ascending=False); out['uf']=uf.round(0).head(12).to_dict()
cc=cur.groupby('canal').agg(rl=('receita_liquida','sum'),ct=('custo_total','sum'),rb=('receita_bruta','sum')); cp=prev.groupby('canal').receita_liquida.sum()
cc['yoy']=cc.rl/cp-1; cc['mb']=(cc.rl-cc.ct)/cc.rl; cc['desc']=1-cc.rl/cc.rb
out['canal']=cc.sort_values('rl',ascending=False).round(4).reset_index()[['canal','rl','yoy','mb','desc']].values.tolist()
e=cur.groupby('embalagem').agg(rl=('receita_liquida','sum'),lit=('litros','sum')); e['ppl']=e.rl/e.lit
out['emb']=e.sort_values('rl',ascending=False).round(3).reset_index().values.tolist()
v['tri']=v.ano.astype(str)+' T'+((v.mes-1)//3+1).astype(str)
z=v.groupby('tri').apply(lambda d:d[(d.zero_acucar=='Sim')&(d.categoria!='Água')].receita_liquida.sum()/d[d.categoria!='Água'].receita_liquida.sum(),include_groups=False)
out['zero_tri']=z.round(4).to_dict()
h=v[v.ano.isin([2024,2025])].pivot_table(index='regiao',columns='mes',values='litros',aggfunc='sum'); h=(h.T/h.mean(axis=1)).T
out['heat']=h.round(3).reset_index().values.tolist()
cm=cur.groupby(['categoria']).agg(rl=('receita_liquida','sum'),lit=('litros','sum')); cm['ppl']=cm.rl/cm.lit
out['ppl']=cm.ppl.round(2).to_dict()
out['pedidos_mes']=cur.groupby('mes').size().tolist()
json.dump(out,open('resumo_indicadores.json','w'),ensure_ascii=False,default=float,indent=1)
print('resumo_indicadores.json gerado')
print(json.dumps({k_:out[k_] for k_ in ['k','kp','meta','cat','reg','canal','emb','zero_tri']},ensure_ascii=False,default=float,indent=0)[:3000])
