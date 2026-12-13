# docs/presentation
Slide 1: **INTRODUCTION**
            AUTOMOTIVE SPARE PARTS MANAGEMENT SYSTEM
Inventory, Purchasing, Sales and Vehicle Compatibility Managment

PL/SQL DATABASE DEVELOPMENT CAPSTONE PROJECT
                Presented by: Mutabazi Rich
                Student ID: 28409
                Group: D
Course: Database Development With PL/SQL 
            Institution: AUCA
            Instructor: Maniraguha Eric

Slide 2: **BACKGROUND AND PROBLEM STATEMENT**
**Background**
Automotive spare-parts businesses deal with many products, suppliers, vehicle models and compatibility requirements. Managing this information efficiently is important for maintaining accurate stock records and serving customers.

**The problem**
Small and medium-sized spare-parts businesses may rely on disconnected records or manual processes to manage:
- Spare-parts information and categories.
- Vehicle-to-part compatibility.
- Supplier purchases and sales.
- Available stock and inventory movements.

**Consequences**
- Incorrect stock information.
- Difficulty identifying compatible parts.
- Delays when processing customer orders.
- Poor visibility into sales and purchasing activity.
- Difficulty identifying when stock needs replenishment.

**Proposed responce**
Develop a centralized Oracle database with PL/SQL business rules to  manage these operations.

Slide 3: **PROJECT MOTIVATION**
**Why this project?**

- Automotive spare parts are available in many categories and must often match specific vehicle makes and models.
- Incorrect compatibility information can lead to customers purchasing unsuitable parts.
- Poor inventory tracking can result in stock shortages or unnecessary purchases.
- Combining inventory, purchasing and sales information can improve business decision-making.

**Why is it important?**

The project aims to demonstrate how database technology and PL/SQL can help an automotive spare-parts business organize information, control stock and make better operational decisions.

**Personal motivation**

To apply practical database development skills to a real-world business problem in the automotive industry.

Slide 4: **PROJECT OBJECTIVES**

**Main objective**

To design and implement a centralized Oracle database system that manages automotive spare-parts inventory, purchasing, sales and vehicle compatibility using SQL and PL/SQL.

**Specific objectives**

- To organize spare-parts information, categories, vehicles and compatibility relationships in a normalized relational database.
- To manage supplier purchases, customer sales and inventory movements accurately.
- To implement PL/SQL procedures, functions, packages, cursors and triggers to enforce business rules and automate database operations.
- To develop an interactive dashboard for monitoring stock levels, sales performance and replenishment requirements.
- To improve data accuracy, reporting and decision-making through database constraints, auditing and analytical queries.

Slide 5: RESEARCH AND EXISTING SOLUTIONS

**Previous research**
1. Rego and Mesquita (2015)
Studied demand forecasting and inventory control for automotive spare parts.
Demonstrated the importance of inventory planning and forecasting.
2. Mehdizadeh (2020)
Examined ABC inventory analysis and stock control in automotive spare-parts distribution.
3. Highlighted the importance of prioritizing inventory based on its significance.

**Existing solution**

**TecDoc Catalogue — TecAlliance**

- Provides automotive spare-parts catalogue information.
- Supports identifying parts compatible with particular vehicles.
- Demonstrates the importance of structured vehicle-to-part compatibility data.
**Identified gap and project relevance**

Existing research and commercial solutions address important aspects of spare-parts management. Our proposed system aims to bring several operational functions together in one database:
- Spare-parts inventory management.
- Vehicle compatibility lookup.
- Supplier purchasing.
- Customer sales.
- Stock movement tracking and reporting.
Slide 6: **— Dataset, Source and Licence**

**Dataset: Auto Parts Dataset**
- **Source**: Kaggle
- **Creator**: qubdidata
- **Dataset link**: https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset
- **Licence**: CC BY-NC 4.0
- **Purpose**: Non-commercial academic project.
Slide 7: — **Proposed Solution and Innovation**

**Proposed solution**
Develop an Automotive Spare Parts Management System using Oracle Database 21c and PL/SQL.

The system will provide a centralized platform for managing:
1. Parts management: Store and organize spare-parts information and categories.
2. Vehicle compatibility: Identify which spare parts are suitable for particular vehicle makes and models.
3. Purchasing management: Record suppliers, purchases and quantities received.
4. Sales management: Record customer sales and quantities sold.
5. Inventory management: Track stock increases, decreases and available quantities.
**Planned innovation**
**Interactive Spare Parts Inventory and Sales Intelligence Dashboard**

Using Oracle APEX, the dashboard is intended to provide:
- Real-time stock level monitoring.
- Low-stock alerts and replenishment information.
- Best-selling and slow-moving parts.
- Sales and purchasing summaries.
- Vehicle-based spare-parts searches.
- Inventory movement reports.

**What makes the project useful?**

It combines vehicle compatibility management with purchasing, sales and inventory monitoring in one integrated database system.

Slide 8 — **Planned Database Structure**

This slide introduces the 10 tables and explains how they relate to one another.
Planned database tables
| Table | Purpose |
PART_CATEGORIES Organizes spare parts into categories
PARTS Stores spare-parts information
VEHICLES Stores vehicle makes and models
PART_COMPATIBILITY Connects parts to compatible vehicles
SUPPLIERS Stores shop supplier information
PURCHASES Records purchases from suppliers
PURCHASE_DETAILS Records individual items in purchases
SALES Records customer sales
SALE_DETAILS Records individual items sold
INVENTORY_MOVEMENTS Tracks stock increases and decreases

**Main relationships**

One category can contain many parts.
Parts and vehicles have a many-to-many relationship through PART_COMPATIBILITY.
One supplier can have many purchases.
One purchase can contain multiple purchase details.
One sale can contain multiple sale details.
Each inventory movement is associated with a part.

Slide 9: **Planned PL/SQL Features**

**PL/SQL implementation**

The project will use Oracle PL/SQL to automate database operations, enforce business rules and improve data integrity.

| Feature | Planned use |
Procedures Register purchases, process sales and manage stock
Functions Calculate available stock and determine replenishment needs
Packages Organize related inventory and transaction operations
Explicit cursors Process and report inventory records
Triggers Enforce business restrictions and record audit activity
Exception handling Handle invalid operations and database errors
Analytical SQL Identify sales trends, best-selling parts and stock performance

**Security and business rules**

- Prevent unauthorized or restricted data modifications.
- Validate quantities and transaction details.
- Maintain an audit trail of database operations.
- Apply database constraints to protect data integrity.

**Expected outcome**

A database that does more than store information: it will enforce rules, automate operations and generate useful business reports

Slide 10: **Expected Results**


**Expected results**

The project is expected to deliver:

1. A centralized and normalized Oracle database for automotive spare-parts management.
2. Accurate records of spare parts, categories, vehicles and compatibility.
3. Better tracking of purchases, sales and available inventory.
4. Automated business operations through PL/SQL procedures, functions, packages and triggers.
5. Improved monitoring of stock levels and replenishment requirements.
6. An interactive dashboard for inventory and sales analysis.

**Overall expected impact**

The system should demonstrate how relational database design and PL/SQL programming can improve information management, operational control and decision-making in an automotive spare-parts business.

Slide 11: **Limitations and Future Improvements**

**Project limitations**

- The Kaggle dataset contains marketplace listings rather than actual shop inventory and completed transactions.
- Some spare-parts listings do not have vehicle compatibility information.
- Purchase, sales and inventory movement records will be synthetic demonstration data.
- The initial implementation will focus on one hypothetical automotive spare-parts shop.
- The Oracle APEX dashboard is planned and still needs implementation and testing.

**Future improvements**

- Integrate barcode or QR-code scanning for spare-parts identification.
- Introduce demand forecasting to predict future stock requirements.
- Support multiple shop branches and warehouse locations.
- Integrate supplier ordering and customer order management.
- Expand vehicle compatibility information using additional verified datasets.
**Key message**: The project establishes a foundation that could be expanded into a more comprehensive automotive inventory management platform.

Slide 12: **References**

**References (APA 7th edition)**

1. Rego, J. R. do, & Mesquita, M. A. de. (2015). Demand forecasting and inventory control: A simulation study on automotive spare parts. International Journal of Production Economics, 161, 1–16. https://doi.org/10.1016/j.ijpe.2014.11.009
2. Mehdizadeh, M. (2020). Integrating ABC analysis and rough set theory to control the inventories of distributor in the supply chain of auto spare parts. Computers & Industrial Engineering, 139, 105673. https://doi.org/10.1016/j.cie.2019.01.047
3. Rwanda Revenue Authority. (2025). Tax statistics in Rwanda: Fiscal year 2024/25 (8th edition). https://www.rra.gov.rw/fileadmin/Folder_for_2025/RRA_Tax_Statistics_2024-2025__8th_Edition_-Final.pdf
4. TecAlliance. (n.d.). TecDoc Catalogue. https://www.tecalliance.net/products/cards/tecdoc-catalogue
5. qubdidata. (n.d.). Auto Parts Dataset [Data set]. Kaggle. https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset
6. Oracle. (n.d.). Oracle Database 21c SQL Language Reference. https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/
7. Oracle. (n.d.). Oracle Database 21c PL/SQL Language Reference. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/
