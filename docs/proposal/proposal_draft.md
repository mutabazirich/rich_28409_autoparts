# Phase 0 Project Proposal — Draft

**Title:** Automotive Spare Parts Inventory, Purchasing, Sales and Vehicle Compatibility Management System  
**Student:** Mutabazi Rich  
**Student ID:** 28409  
**Group:** D
**Course:** Database development with PL/SQL
**Instructor:** Maniraguha Eric

## 1. Problem Statement

Automotive spare-parts shops manage a wide variety of products, suppliers, stock quantities, purchases and customer sales. When these activities are recorded using disconnected spreadsheets or manual methods, maintaining accurate stock information and tracking transactions can become difficult.

Vehicle compatibility presents an additional challenge because a spare part may fit several vehicle models, while one vehicle model may require many different spare parts. Without a structured database, maintaining these relationships and retrieving accurate information can become difficult.
The relevance of the automotive sector in Rwanda is supported by Rwanda Revenue Authority statistics. The number of registered private motor vehicles increased from 276,925 in FY 2020/21 to 394,157 in FY 2024/25. However, vehicle registration statistics do not directly measure spare-parts demand.

This project therefore proposes a database system for a hypothetical automotive spare-parts shop to improve the organization and management of its inventory, purchasing, sales and vehicle compatibility information.


## 2. Proposed Solution

The project will develop an Automotive Spare Parts Inventory, Purchasing, Sales and Vehicle Compatibility Management System using Oracle Database 21c and PL/SQL.

The system will maintain structured records of spare parts, product categories, vehicle makes and models, compatibility relationships, suppliers, purchases, sales and inventory movements.

It will use relational database principles and PL/SQL programming to enforce business rules, automate selected operations, maintain data integrity and support reporting.


## 3. Beneficiaries

- Shop owner/manager: improved visibility of inventory, purchases and sales.
- Inventory clerk: more organized stock records and stock movement history.
- Sales attendant: easier lookup of parts associated with a vehicle make/model.
- Purchasing staff: better information for replenishment decisions.
- Customers: reduced risk of selecting an incompatible part, where compatibility data is available and verified.

## 4. Main Objective

To design and implement an Oracle Database 21c-based automotive spare-parts management system integrating inventory, purchasing, sales and vehicle compatibility to support stock control and shop operations.

## 5. Specific Objectives

1. Design a normalized relational database for spare-parts catalogue, categories, vehicles, compatibility, suppliers, purchases and sales.
2. Implement inventory control mechanisms that update stock quantities when purchases and sales are processed.
3. Develop a vehicle compatibility lookup for spare parts associated with particular vehicle makes and models.
4. Develop PL/SQL procedures, functions, packages and triggers to automate transactions, enforce business rules and maintain audit records.
5. Implement analytical queries and reports for sales patterns, popular products and stock replenishment requirements.

## 6. Data Source

QubdiData, *Auto Parts Dataset*, Kaggle:
https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset

The dataset contains eight related CSV files covering spare-parts listings, vehicle compatibility, vehicle information, product categories, sellers and application statuses. The applications file contains 95,588 records, while the compatibility file contains 30,927 records.
The dataset is licensed under Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0). Appropriate attribution will be provided.

## 7. Planned Database Components

Preliminary entities include Product_categories, Spare parts, Vehicles, Vehicle compatibility, suppliers, purchases, purchase_details, sales, sale_details, inventory_movements.

## 8. Planned PL/SQL Features
The project will implement:
- Procedures for recording purchases, processing sales and managing stock adjustments.
- Functions for checking available stock, calculating transaction totals and identifying low-stock products.
- Explicit cursors for processing and reporting selected inventory records.
- A PL/SQL package for organizing related inventory operations.
- Triggers for enforcing selected business rules and recording inventory changes.
- Exception handling to provide meaningful error messages and protect database operations.

## 9. Innovation

The proposed innovation is an Interactive Spare Parts Inventory and Sales Intelligence Dashboard developed using Oracle Application Express (APEX), connected to the Oracle Database 21c project database.

## 10. References

1. Rego, J. R. do, & Mesquita, M. A. de. (2015). Demand forecasting and inventory control: A simulation study on automotive spare parts. International Journal of Production Economics, 161, 1–16. https://doi.org/10.1016/j.ijpe.2014.11.009
2. Mehdizadeh, M. (2020). Integrating ABC analysis and rough set theory to control the inventories of distributor in the supply chain of auto spare parts. Computers & Industrial Engineering, 139, 105673. https://doi.org/10.1016/j.cie.2019.01.047
3. Rwanda Revenue Authority. (2025). Tax statistics in Rwanda: Fiscal year 2024/25 (8th ed.). https://www.rra.gov.rw/fileadmin/Folder_for_2025/RRA_Tax_Statistics_2024-2025__8th_Edition_-Final.pdf
4. TecAlliance GmbH. (n.d.). TecDoc Catalogue. https://www.tecalliance.net/products/cards/tecdoc-catalogue
5. qubdidata. (n.d.). Auto Parts Dataset [Data set]. Kaggle. https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset
6. Oracle. (n.d.). Oracle Database SQL Language Reference, 21c. https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/
