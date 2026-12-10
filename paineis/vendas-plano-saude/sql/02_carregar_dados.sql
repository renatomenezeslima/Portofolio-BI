-- =====================================================================
-- 02 - Carga dos CSVs da pasta dados/
-- psql:   psql -d seu_banco -f sql/02_carregar_dados.sql  (na pasta do projeto)
-- DBeaver: botão direito na tabela > Importar dados > CSV (vírgula, cabeçalho, UTF-8)
-- =====================================================================
SET search_path TO vidaplena;

\copy d_calendario   FROM 'dados/dCalendario.csv'   WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_canal        FROM 'dados/dCanal.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_cidade       FROM 'dados/dCidade.csv'       WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_faixa_etaria FROM 'dados/dFaixaEtaria.csv'  WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_modalidade   FROM 'dados/dModalidade.csv'   WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_produto      FROM 'dados/dProduto.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_vendedor     FROM 'dados/dVendedor.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_contratos    FROM 'dados/fContratos.csv'    WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_vidas        FROM 'dados/fVidas.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_metas        FROM 'dados/fMetas.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_funil        FROM 'dados/fFunil.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

SELECT 'f_contratos' AS tabela, COUNT(*) AS linhas FROM f_contratos
UNION ALL SELECT 'f_vidas', COUNT(*) FROM f_vidas
UNION ALL SELECT 'f_metas', COUNT(*) FROM f_metas
UNION ALL SELECT 'f_funil', COUNT(*) FROM f_funil;
