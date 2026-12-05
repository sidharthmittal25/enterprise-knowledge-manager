// Smoke: every node table must be non-empty after publish
MATCH (c:Customer) WITH count(c) AS customers
MATCH (a:Account) WITH customers, count(a) AS accounts
MATCH (p:Product) RETURN customers, accounts, count(p) AS products;
