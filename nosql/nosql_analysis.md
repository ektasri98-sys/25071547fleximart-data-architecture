Section A: Limitations of RDBMS 

Relational databases like MySQL use a fixed schema, which makes them difficult to manage when data structures vary. In the FlexiMart product catalog, different products have different attributes. For example, laptops require fields like RAM, processor, and storage, while shoes need size, color, and material. In an RDBMS, all these attributes must be predefined as columns, leading to many NULL values or frequent schema changes.

Whenever a new product type is added, altering the table structure is required, which is time-consuming and risky for existing data. Additionally, storing customer reviews in a relational database requires multiple tables and complex joins, increasing query complexity. Nested data such as reviews and ratings cannot be stored naturally. These limitations make relational databases less flexible and inefficient for handling dynamic and hierarchical product data.

Section B: NoSQL Benefits using MongoDB 

MongoDB solves these problems by using a flexible, document-based schema. Each product is stored as a JSON-like document, allowing different products to have different attributes without modifying the database structure. This makes it easy to add new product types without schema changes.

MongoDB also supports embedded documents, which allows customer reviews to be stored directly inside the product document. This reduces the need for joins and improves read performance. Additionally, MongoDB is designed for horizontal scalability, meaning it can handle large volumes of data by distributing it across multiple servers. This makes MongoDB highly suitable for growing product catalogs with diverse attributes and nested data structures.

Section C: Trade-offs of Using MongoDB 

One disadvantage of MongoDB is the lack of strong relational constraints such as foreign keys, which can lead to data inconsistency if not handled carefully. Another drawback is that complex transactions across multiple collections are harder to manage compared to relational databases. MongoDB also requires careful design to avoid data duplication, which can increase storage usage.