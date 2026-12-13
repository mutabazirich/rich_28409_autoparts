## Phase II: Data Dictionary

This dictionary describes the entities in the logical database design. Oracle data types and sizes will be defined in Phase IV.

PK = Primary Key; FK = Foreign Key;

1. Marketplace source data

| Table | Column| Key| Meaning| Required
APPLICATIONS| app_id| PK| Marketplace listing identifier| Yes
| headline| | Listing title| No
| price_gel| | Listed price in GEL| Yes
| price_usd| | Listed price in USD| Yes
| app_register_date| | Listing registration date| Yes
| item_condition| | Condition of listed item| Yes
| insert_date| | Record insertion date and time| Yes
| status_id| FK| Listing status| Yes
| category_id| FK| Product category| Yes
| vehicle_type_id| FK| Vehicle classification| Yes
| seller_id| FK| Marketplace seller| Yes
APPLICATION_STATUS| id| PK| Status identifier| Yes
| status_name| | Status description| Yes
PRODUCT_CATEGORY| id| PK| Category identifier| Yes
| category_name| | Category name| No
| parent_category_id| FK| Parent category identifier| No
SELLER| id| PK| Seller identifier| Yes
| seller_name| | Seller name| Yes
| address| | Seller address| Yes
| mobile_number| | Seller contact number| Yes
VEHICLE_TYPE| id| PK| Vehicle type identifier| Yes
| type_name| | Vehicle type description| Yes
VEHICLES| id| PK| Vehicle identifier| Yes
| model_name| | Vehicle model| No
| manufacturer_name| | Vehicle manufacturer| Yes
| vehicle_type_id| FK| Vehicle classification| Yes
COMPATIBILITY| app_id| FK| Related marketplace listing| Yes
| vehicles_id| FK| Compatible vehicle| Yes
| bottom_year| | First compatible year | Yes
| top_year| | Last compatible year| Yes
