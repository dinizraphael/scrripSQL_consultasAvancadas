#Junção das duas tabelas
SELECT nf.cpf, nf.data_venda, inf.quantidade
FROM notas_fiscais AS nf
INNER JOIN itens_notas_fiscais AS inf
ON nf.numero = inf.numero;

#Modiicando a data
SELECT nf.cpf,
DATE_FORMAT(nf.data_venda, '%Y-%m') AS ano_mes, inf.quantidade
FROM notas_fiscais AS nf
INNER JOIN itens_notas_fiscais AS inf
ON nf.numero = inf.numero;

#Somando os valores da coluna quantidade
SELECT nf.cpf,
DATE_FORMAT(nf.data_venda, '%Y-%m') AS ano_mes, 
SUM(inf.quantidade) AS qntd_venda
FROM notas_fiscais AS nf
INNER JOIN itens_notas_fiscais AS inf
ON nf.numero = inf.numero
GROUP BY nf.cpf, ano_mes;

#Obter o Volume total de compra por cliente
SELECT tc.cpf, tc.nome,
tc.volume_de_compra AS qntd_limite
FROM tabela_de_clientes AS tc;

#Juntando as três tabelas
SELECT nf.cpf, tc.nome,
DATE_FORMAT(nf.data_venda, '%Y-%m') AS ano_mes, 
SUM(inf.quantidade) AS qntd_venda
FROM notas_fiscais AS nf
INNER JOIN itens_notas_fiscais AS inf
ON nf.numero = inf.numero
INNER JOIN tabela_de_clientes AS tc
ON tc.cpf = nf.cpf
GROUP BY nf.cpf, tc.nome, ano_mes;

#Usando subquery
SELECT x.cpf, x.nome, x.ano_mes, x.qntd_venda, x.volume_limite,
x.volume_limite - x.qntd_venda
AS diferenca,
CASE
     WHEN (x.volume_limite - x.qntd_venda) < 0
     THEN "Venda Inválida"
     ELSE "Venda Válida"
END AS status_venda     
FROM(
SELECT nf.cpf, tc.nome,
DATE_FORMAT(nf.data_venda, '%Y-%m') AS ano_mes, 
SUM(inf.quantidade) AS qntd_venda,
tc.volume_de_compra AS volume_limite
FROM notas_fiscais AS nf
INNER JOIN itens_notas_fiscais AS inf
ON nf.numero = inf.numero
INNER JOIN tabela_de_clientes AS tc
ON tc.cpf = nf.cpf
GROUP BY nf.cpf, tc.nome, ano_mes) AS x;