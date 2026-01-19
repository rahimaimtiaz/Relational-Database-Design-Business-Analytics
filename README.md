**FlowerDB: Relational Database Design & Business Analytics**

**Project Overview**

This project involves modeling, querying, and interpreting a relational database for FlowerDB, a flower distribution company. The goal was to migrate legacy data to a cloud-ready relational schema and provide actionable insights to management regarding customer loyalty, inventory levels, and product preferences.


**Database Architecture**
The database consists of six interrelated tables: Flowers, Families, Shops, Customers, Orders, and Inventory.

**Entity-Relationship Diagram (ERD)**
I performed reverse engineering to generate the EER diagram, ensuring referential integrity and proper mapping of primary and foreign keys.


**Key Business Insights & SQL Queries**
The project focuses on solving real-world business problems using SQL:


**Inventory Risk Monitoring:** Identified shops where every inventory item is above 100 units to ensure low-risk stock levels.


**Customer Loyalty:** Analyzed the orders table to identify high-value customers who shop at two or more different locations.


**Stock Optimization:** Calculated the average stock per shop for different flower families to prioritize replenishment.


**Product Analytics:** Identified "Unstocked Products"—flowers that are in the system but never held in shop inventory—to assist in catalog cleanup.

