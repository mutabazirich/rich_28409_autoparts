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
