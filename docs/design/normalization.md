## Phase II: Database Normalization

1. Introduction

The purpose of normalization is to organise data into related tables to reduce unnecessary duplication, prevent insertion, update and deletion anomalies, and improve data integrity.

The Auto Parts Dataset downloaded from Kaggle by qubdidata contains eight related CSV files. Unlike a typical single wide CSV file, this dataset is already partially structured into separate files.

The normalization analysis reconstructs a denormalized view of selected real records to demonstrate the progression from Unnormalized Form (UNF) to First Normal Form (1NF), Second Normal Form (2NF) and Third Normal Form (3NF).

No changes are made to the original raw CSV files during this analysis.

**Selected Real-World Example**

The example uses marketplace application ID "10101861".

The original record contains the following information:

Attribute| Actual value
app_id| 10101861
headline| FORD / MERCURY / LINCOLN
price_gel| 15
price_usd| 5
app_register_date| 2024-09-18
status_id| 1
category_id| 531
vehicle_type_id| 1
seller_id| 581148
item_condition| New
insert_date| 2024-10-08 13:14:22

This application has four associated compatibility records:

vehicles_id| bottom_year| top_year
2| 1998| 2022
3| 1996| 2019
4| 1998| 2021
5| 1998| 2020

The corresponding vehicle records include:

Vehicle ID| Model| Manufacturer
2| Expedition| FORD
3| F150| FORD
4| Mountaineer| MERCURY
5| Navigator| LINCOLN

## Unnormalized Form (UNF)

In Unnormalized Form, a record may contain repeating groups or multiple values stored together instead of being represented as separate rows.

For demonstration, the application and its four compatibility records can be represented as one denormalized record:

app_id| headline| price_gel| price_usd| item_condition| Compatible vehicles
10101861| FORD / MERCURY / LINCOLN| 15| 5| New| (2, 1998–2022), (3, 1996–2019), (4, 1998–2021), (5, 1998–2020)

The "Compatible vehicles" attribute contains a repeating group because several vehicle compatibility values are stored within one application record.

**Problems identified in UNF**

- Multiple vehicle compatibility values are grouped together.
- Individual compatibility records cannot be conveniently identified or managed as independent rows.

## First Normal Form (1NF)

A relation is in First Normal Form when each column contains atomic values and there are no repeating groups.

The repeating compatibility group is therefore separated into individual rows.

4.1 Application information

app_id| headline| price_gel| price_usd| item_condition
10101861| FORD / MERCURY / LINCOLN| 15| 5| New

4.2 Compatibility information

app_id| vehicles_id| bottom_year| top_year
10101861| 2| 1998| 2022
10101861| 3| 1996| 2019
10101861| 4| 1998| 2021
10101861| 5| 1998| 2020

Each compatibility record now occupies its own row, and every field contains a single value.

The "app_id" is the primary key of the application relation. The compatibility relation requires a key that identifies each application-to-vehicle compatibility record. A candidate composite key is "(app_id, vehicles_id, bottom_year, top_year)", subject to duplicate handling and validation during Phase IV.

Result: The repeating group has been removed, and the data is represented using atomic values.

## Second Normal Form (2NF)

A relation is in Second Normal Form when it is already in 1NF and every non-key attribute depends on the whole candidate key, not just part of a composite key.

Consider the combined compatibility relation:

"(app_id, vehicles_id, bottom_year, top_year, headline, price_gel, price_usd, item_condition)"

Its candidate key is "(app_id, vehicles_id, bottom_year, top_year)".

However, the application attributes "headline", "price_gel", "price_usd" and "item_condition" depend only on "app_id", not on the entire composite key.

This is a partial dependency.

The data is separated into the following relations:

5.1 APPLICATIONS

app_id| headline| price_gel| price_usd| item_condition
10101861| FORD / MERCURY / LINCOLN| 15| 5| New

5.2 COMPATIBILITY

app_id| vehicles_id| bottom_year| top_year
10101861| 2| 1998| 2022
10101861| 3| 1996| 2019
10101861| 4| 1998| 2021
10101861| 5| 1998| 2020

5.3 VEHICLES

id| model_name| manufacturer_name
2| Expedition| FORD
3| F150| FORD
4| Mountaineer| MERCURY
5| Navigator| LINCOLN

Dependencies removed:

- Application details depend on "app_id", so they are stored in APPLICATIONS rather than repeated in COMPATIBILITY.
- Vehicle model and manufacturer details depend on the vehicle identifier, so they are stored in VEHICLES.
- Compatibility year ranges depend on the application-to-vehicle relationship and remain in COMPATIBILITY.

This removes partial dependencies from the combined relation.

## Third Normal Form (3NF)

6. Third Normal Form (3NF)

A relation is in Third Normal Form when it is already in 2NF and non-key attributes do not depend transitively on a candidate key.

To demonstrate this, consider an expanded application relation in which descriptive information from related entities has been joined into the application record.

For example:

app_id| headline| status_id| status_name| category_id| category_name| seller_id| seller_name
10101861| FORD / MERCURY / LINCOLN| 1| standard| 531| Spark plug pipe| 581148| LERI

In this expanded relation:

- "app_id" determines "status_id", and "status_id" determines "status_name".
- "app_id" determines "category_id", and "category_id" determines "category_name".
- "app_id" determines "seller_id", and "seller_id" determines "seller_name".

These are examples of transitive dependencies because descriptive attributes depend on foreign-key identifiers rather than directly on the application identifier.

6.1 Removing transitive dependencies

The descriptive information is separated into its own relations.

**APPLICATION_STATUS**

id| status_name
1| standard

**PRODUCT_CATEGORY**

id| category_name| parent_category_id
531| Spark plug pipe| 116

**SELLER**

id| seller_name| address| mobile_number
581148| LERI| Tbilisi, Tumanianis1| --***

**APPLICATIONS**

app_id| headline| price_gel| price_usd| status_id| category_id| vehicle_type_id| seller_id| item_condition
10101861| FORD / MERCURY / LINCOLN| 15| 5| 1| 531| 1| 581148| New

The vehicle classification is also represented independently in VEHICLE_TYPE:

id| type_name
1| Car

The application and vehicle model information remain in their respective relations, while COMPATIBILITY stores the relationship and compatible year ranges.

6.2 **Dependencies removed**

- "status_id → status_name": status descriptions are stored in APPLICATION_STATUS.
- "category_id → category_name": category descriptions are stored in PRODUCT_CATEGORY.
- "seller_id → seller_name, address, mobile_number": seller details are stored in SELLER.
- "vehicle_type_id → type_name": vehicle classifications are stored in VEHICLE_TYPE.

The foreign keys remain in APPLICATIONS and VEHICLES to preserve the relationships without repeating descriptive information.

Result: The resulting relations remove the demonstrated transitive dependencies and provide a 3NF source-data structure.

## Conclusion

The normalization analysis demonstrates how a denormalized application and its repeating compatibility values can be reorganised into atomic records and related entities.

## Raw Data Field Mapping

This section maps every column from the original CSV files to its destination in the proposed relational database. It also identifies fields requiring conversion or special handling during Phase IV.

**APPLICATIONS.csv**

Original field| Target table| Target column| Handling
app_id| APPLICATIONS| app_id| Retain as primary key.
headline| APPLICATIONS| headline| Retain; allow missing values until Phase IV cleaning.
price_gel| APPLICATIONS| price_gel| Convert to NUMBER.
price_usd| APPLICATIONS| price_usd| Convert to NUMBER.
app_register_date| APPLICATIONS| app_register_date| Convert text to DATE.
status_id| APPLICATIONS| status_id| Retain as foreign key to APPLICATION_STATUS.
category_id| APPLICATIONS| category_id| Retain as foreign key to PRODUCT_CATEGORY.
vehicle_type_id| APPLICATIONS| vehicle_type_id| Retain as foreign key to VEHICLE_TYPE.
seller_id| APPLICATIONS| seller_id| Retain as foreign key to SELLER.
item_condition| APPLICATIONS| item_condition| Retain as a descriptive attribute.
insert_date| APPLICATIONS| insert_date| Convert text to TIMESTAMP.

10.2 **COMPATIBILITY.csv**

Original field| Target table| Target column| Handling
app_id| COMPATIBILITY| app_id| Retain as foreign key to APPLICATIONS.
bottom_year| COMPATIBILITY| bottom_year| Convert to NUMBER; represents the lower compatible model year.
top_year| COMPATIBILITY| top_year| Convert to NUMBER; represents the upper compatible model year.
vehicles_id| COMPATIBILITY| vehicles_id| Retain as foreign key to VEHICLES.

No cleaning or modification of the original raw CSV files was done
