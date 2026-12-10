-- =====================================================================
-- 02 - Carga dos CSVs da pasta dados/
-- psql:    psql -d seu_banco -f sql/02_carregar_dados.sql  (na pasta do projeto)
-- DBeaver: botão direito na tabela > Importar dados > CSV (vírgula, cabeçalho, UTF-8)
-- Campos vazios no CSV (ex.: data_desligamento de quem está ativo) entram como NULL.
-- =====================================================================
SET search_path TO rh;

\copy d_calendario   FROM 'dados/dCalendario.csv'   WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_area         FROM 'dados/dArea.csv'         WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_nivel        FROM 'dados/dNivel.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_unidade      FROM 'dados/dUnidade.csv'      WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_metas        FROM 'dados/dMetas.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy d_funcionario  FROM 'dados/dFuncionario.csv'  WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_absenteismo  FROM 'dados/fAbsenteismo.csv'  WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_horas_extras FROM 'dados/fHorasExtras.csv'  WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_folha        FROM 'dados/fFolha.csv'        WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
\copy f_treinamento  FROM 'dados/fTreinamento.csv'  WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

SELECT 'd_funcionario' AS tabela, COUNT(*) AS linhas FROM d_funcionario
UNION ALL SELECT 'f_folha', COUNT(*) FROM f_folha
UNION ALL SELECT 'f_absenteismo', COUNT(*) FROM f_absenteismo
UNION ALL SELECT 'f_treinamento', COUNT(*) FROM f_treinamento;
