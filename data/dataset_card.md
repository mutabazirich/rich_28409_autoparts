# Dataset Card — QubdiData Auto Parts Dataset

## Source
- Publisher/uploader: QubdiData
- Dataset title: Auto Parts Dataset
- Platform: Kaggle
- URL: https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset
- licence: Creative Commons Attribution-NonComercial 4.0 International (CC BY-NC 4.0)


## Files supplied in the downloaded archive

The uploaded archive was inspected and contains the following CSV files:

| File | Approximate row count observed |
|---|---:|
| applications.csv | 95,588 |
| compatibility.csv | 30,927 |
| vehicles.csv | 1,614 |
| product_category.csv | 665 |
| seller.csv | 2,554 |
| application_status.csv | 4 |
| vehicle_type.csv | 3 |
| Column Description.csv | 30 |


## What one record represents

This dataset contains related marketplace/catalogue records. In particular:
- `applications.csv`: spare-parts marketplace listings/applications.
- `compatibility.csv`: associations between listings and vehicle records, with compatibility year fields.
- `vehicles.csv`: vehicle make/model/type records.
- Other files provide categories, sellers, statuses, vehicle types and column descriptions.


## Duplicate records
- compatibility.csv: 68 exact duplicate rows identified.
- applications.csv, vehicles.csv, product_category.csv, seller.csv, application_status.csv, vehicle_type.csv, and Column Description.csv: no exact duplicate rows identified.
The repeated app_id values in compatibility.csv are not automatically duplicates because one application can have multiple vehicle compatibility records.


## Attribution

QubdiData. (n.d.). *Auto Parts Dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/qubdidata/auto-parts-dataset

