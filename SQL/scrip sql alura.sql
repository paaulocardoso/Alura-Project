-- top 5 categorias mais vendidas -- 
SELECT categoria, SUM(faturamento) as faturamento_total
FROM vendas
group by categoria
order by faturamento_total desc
LIMIT 5;
-- top 5 clientes que mais compraram -- 
SELECT c.nome_cliente, SUM(v.faturamento) as faturamento_total
FROM vendas v
JOIN clientes c 
ON c.id_cliente = v.id_cliente
group by c.nome_cliente
order by faturamento_total desc
limit 5;
-- faturamento de assinantes premium --
SELECT c.plano_assinatura, AVG(v.faturamento)
FROM vendas v
JOIN clientes c
ON c.id_cliente = v.id_cliente
GROUP BY c.plano_assinatura;