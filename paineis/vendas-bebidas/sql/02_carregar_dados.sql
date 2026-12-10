-- =====================================================================
-- 02 - Carga dos CSVs da pasta dados/
-- Rodar no psql a partir da pasta do projeto:
--     psql -d seu_banco -f sql/02_carregar_dados.sql
-- No DBeaver: botão direito na tabela > Importar dados > CSV
-- (separador vírgula, com cabeçalho, codificação UTF-8)
-- =====================================================================
SET search_path TO rubra;

\copy d_calendario FROM 'dados/dCalendario.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_regiao     FROM 'dados/dRegiao.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_canal      FROM 'dados/dCanal.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_cliente    FROM 'dados/dCliente.csv'    WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_produto    FROM 'dados/dProduto.csv'    WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_vendas     FROM 'dados/fVendas.csv'     WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_metas      FROM 'dados/fMetas.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

-- Conferência da carga
SELECT 'f_vendas' AS tabela, COUNT(*) AS linhas FROM f_vendas
UNION ALL SELECT 'f_metas',   COUNT(*) FROM f_metas
UNION ALL SELECT 'd_produto', COUNT(*) FROM d_produto
UNION ALL SELECT 'd_cliente', COUNT(*) FROM d_cliente;
