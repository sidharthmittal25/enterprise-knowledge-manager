// Customers with their accounts and products
MATCH (c:Customer)-[:HAS_ACCOUNT]->(a:Account)-[:OF_PRODUCT]->(p:Product)
RETURN c.customer_id, c.name, a.account_no, a.balance, p.product_code
ORDER BY c.customer_id
LIMIT 100;
