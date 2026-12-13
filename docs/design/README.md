# docs/design

## Phase II: **Database Design and Normalization**

1. Introduction

This phase examines the downloaded Auto Parts Dataset and identifies the entities, attributes and relationships required to develop a relational database for the Automotive Spare Parts Inventory, Purchasing, Sales and Vehicle Compatibility Management System.

The dataset contains eight CSV files with 131,385 records in total. It provides information about automotive marketplace listings, sellers, product categories, vehicle models, vehicle types, listing statuses and vehicle compatibility.

The original dataset is already separated into related CSV files. Therefore, the normalization analysis will examine its existing structure and demonstrate how repeating groups, partial dependencies and transitive dependencies are represented or resolved. It will not incorrectly assume that the downloaded dataset was originally one unstructured table.

## Identified Entities

The following entities were identified from the source dataset:

Entity| Source file| Purpose
APPLICATIONS| applications.csv| Stores marketplace listing information, including headline, prices, dates, condition and references to other entities.
APPLICATION_STATUS| application_status.csv| Stores the available listing statuses.
PRODUCT_CATEGORY| product_category.csv| Stores product categories and their hierarchical parent-category relationships.
SELLER| seller.csv| Stores information about marketplace sellers.
VEHICLE_TYPE| vehicle_type.csv| Stores vehicle classifications.
VEHICLES| vehicles.csv| Stores vehicle models, manufacturers and their vehicle types.
COMPATIBILITY| compatibility.csv| Connects marketplace applications with compatible vehicles and year ranges.

**Supporting metadata**

The file "Column Description.csv" contains descriptions of dataset columns. It will be retained as supporting documentation rather than treated as a transactional database entity.

## Relationships Between Entities

The source dataset contains the following relationships:

1. APPLICATION_STATUS to APPLICATIONS: One status can be associated with many applications. Each application references one status.
2. SELLER to APPLICATIONS: One seller can be associated with many applications. Each application references one seller.
3. PRODUCT_CATEGORY to APPLICATIONS: One product category can contain many applications. Each application references one category.
4. PRODUCT_CATEGORY to itself: A category may have a parent category, allowing a category hierarchy.
5. VEHICLE_TYPE to VEHICLES: One vehicle type can classify many vehicle models. Each vehicle references one vehicle type.
6. VEHICLE_TYPE to APPLICATIONS: One vehicle type can be referenced by many applications. Each application references one vehicle type.
7. APPLICATIONS to VEHICLES: These entities have a many-to-many relationship resolved through COMPATIBILITY. Each compatibility record connects an application to a vehicle and includes a compatible year range.

## Phase II Design Deliverables

The following documents and diagrams will be developed:

- "normalization.md" — UNF, 1NF, 2NF and 3NF analysis using actual dataset records.
- "erd.png" — Logical entity relationship diagram showing primary keys, foreign keys, relationships, cardinality and optionality.
- "data_dictionary.md" — Definitions of entities, attributes, keys, required fields and uniqueness requirements.

The logical design will guide the implementation of the Oracle Database 21c tables in Phase IV.

# Phase VII – Final Documentation and Innovation
**Project:** Auto Parts Management System  
**Student:** Rich Mutabazi
**Student ID:** 28409  
**Group:** D  

## 1. Project summary
The Auto Parts Management System is designed to organise spare-parts information, vehicle compatibility, suppliers, purchases, sales and stock movements in Oracle Database 21c. The project uses a marketplace dataset as its source for product/listing information. Demonstration purchase and sales transactions are synthetic and must not be presented as real source-dataset transactions.

## 2. Database implementation
The Phase IV implementation package defines these operational tables:
- PART_CATEGORIES
- PARTS
- VEHICLES
- PART_COMPATIBILITY
- SUPPLIERS
- PURCHASES
- PURCHASE_DETAILS
- SALES
- SALE_DETAILS
- INVENTORY_MOVEMENTS

It also defines three reporting views: VW_PART_STOCK, VW_SALES_SUMMARY and VW_PURCHASE_SUMMARY. Confirm that these scripts have been successfully executed in the project PDB before claiming implementation is complete.

## 3. PL/SQL implementation
Phases V and VI provide the planned procedures, functions, package, cursor, analytics, validation rules, holiday handling and audit triggers. Record the actual execution results and screenshots in the repository. Do not claim a routine or trigger works until it has been run successfully in Oracle 21c.

## 4. Innovation
The innovation is an Auto Parts Inventory and Sales Intelligence Dashboard prototype built in Oracle APEX. The current hosted APEX workspace contains demonstration SQL-query data and provides:
- Parts Inventory report
- Low Stock Alerts report

**Integration status:** The hosted APEX workspace is separate from the local Oracle 21c database. The current reports use demonstration rows, not the project's live Oracle tables. Therefore, describe this as a working dashboard prototype, not a completed live database integration. A database connection or supported data-sync method is still required for live integration.

## 5. Testing and evidence
Add genuine screenshots showing:
1. Oracle connection and project PDB name.
2. Successful table creation and row counts.
3. The three reporting views.
4. Successful PL/SQL procedure/function/package tests.
5. Trigger and audit-log tests, including allowed and rejected cases where applicable.
6. APEX Parts Inventory report.
7. APEX Low Stock Alerts report.
8. APEX application navigation showing both pages.

Use `docs/phase7/evidence_log.md` to record filenames, dates and what each screenshot proves.

## 6. Limitations
- The APEX prototype currently uses sample data.
- Purchase and sales demonstration rows are synthetic.
- Live APEX-to-local-Oracle connectivity is not yet established.
- Final schema consistency must be checked against the approved Phase II ERD and data dictionary.

## 7. Conclusion
The project demonstrates a relational auto-parts management design, Oracle SQL/PLSQL implementation work and an APEX dashboard prototype. The final defence should clearly distinguish completed and verified database features from prepared scripts and prototype-only features.
