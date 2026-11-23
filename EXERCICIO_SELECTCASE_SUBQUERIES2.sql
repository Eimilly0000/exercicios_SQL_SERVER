USE sistema_cinema

SELECT * FROM filme
SELECT * FROM DVD
SELECT * FROM estrela 
SELECT * FROM filme_estrela
SELECT * FROM clientee
SELECT * FROM estrela

--Fazer uma consulta que retorne ID, Ano, nome do Filme (Caso o nome do filme tenha
--mais de 10 caracteres, para caber no campo da tela, mostrar os 10 primeiros
--caracteres, seguidos de reticências ...) dos filmes cujos DVDs foram fabricados depois
--de 01/01/2020
SELECT
    filme.ID,
    filme.ano,
    CASE
        WHEN LEN(filme.titulo) > 10
        THEN LEFT(filme.titulo, 10) + '...'
        ELSE filme.titulo
    END AS filme
FROM filme
INNER JOIN DVD
ON filme.ID = DVD.ID_filme
WHERE DVD.data_fab > '2020-01-01';

--Fazer uma consulta que retorne num, data_fabricacao, qtd_meses_desde_fabricacao
--(Quantos meses desde que o dvd foi fabricado até hoje) do filme Interestelar
SELECT
    DVD.num,
    DVD.data_fab,
    DATEDIFF(MONTH, DVD.data_fab, GETDATE()) AS qtd_meses_desde_fabricacao
FROM DVD
INNER JOIN filme
ON DVD.ID_filme = filme.ID
WHERE filme.titulo = 'Interestelar';

--Fazer uma consulta que retorne num_dvd, data_locacao, data_devolucao,
--dias_alugado(Total de dias que o dvd ficou alugado) e valor das locações da cliente que
--tem, no nome, o termo Rosa
SELECT
    locacao.DVD_NUM,
    locacao.data_locacao,
    locacao.data_devo,
    DATEDIFF(DAY, locacao.data_locacao, locacao.data_devo) AS dias_alugado,
    locacao.valor
FROM locacao
INNER JOIN clientee
ON locacao.cliente_NUM_CAD = clientee.NUM_CAD
WHERE clientee.nome LIKE 'Rosa';

--Nome, endereço_completo (logradouro e número concatenados), cep (formato
--XXXXX-XXX) dos clientes que alugaram DVD de num 10002.
SELECT
    clientee.nome,
    CONCAT(clientee.logra, ', ', clientee.num) AS endereco_completo,
    STUFF(clientee.cep, 6, 0, '-') AS cep
FROM clientee
INNER JOIN locacao
ON clientee.NUM_CAD = locacao.cliente_NUM_CAD
WHERE locacao.DVD_NUM = 10002;