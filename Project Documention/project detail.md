# Step 1: Data Loading and Initial Inspection

## 1 Create Raw Table

Created a table to store the dataset in its original form.

**What I did:**

* Defined all columns as text format
* Avoided strict data types at this stage to prevent errors during data import

**Why this matters:**

* The dataset is unclean and may contain inconsistent values
* Using text ensures all data loads successfully without breaking

---

## 2 Load Dataset into Database

Imported the CSV file into the newly created table.

**What I did:**

* Loaded the dataset from a local file into PostgreSQL
* Mapped each column from the file to the table structure

**Why this matters:**

* This step brings raw data into the system for further processing
* No transformations were applied to preserve original data integrity

---

## 3 Verify Data Load

Checked whether the data was successfully loaded.

**What I did:**

* Viewed the dataset after import
* Confirmed that rows and columns appear correctly

**Why this matters:**

* Ensures that the dataset is correctly loaded before starting analysis
* Helps identify any immediate loading issues




---
# DATA CLEANING AND TRANSFORMATION

## 1 Create Clean Table

Created a new table to store cleaned and structured data.

**What I did:**

* Defined appropriate data types for each column:

  * Quantity as integer
  * Prices as decimal
  * Date as date format
* Separated clean data from raw data instead of modifying original table

**Why this matters:**

* Ensures accurate calculations and analysis
* Keeps raw data untouched for reference

---

## 2 Clean and Transform Data

Moved data from raw table to clean table after fixing issues.

**What I did:**

* Replaced invalid values such as 'ERROR', 'UNKNOWN', and empty strings with NULL
* Converted text-based numeric fields into proper numeric formats
* Calculated total spending using quantity and price per unit
* Cleaned categorical fields like payment method and location
* Converted date column into proper date format

**Why this matters:**

* Removes inconsistencies that break analysis
* Standardizes data for reliable querying
* Prevents incorrect calculations

---

## 3 Validate Cleaned Data

Checked the quality of cleaned data.

**What I did:**

* Counted total rows in cleaned dataset
* Measured missing values across important columns like:

  * Quantity
  * Price
  * Total spent
  * Payment method
  * Location
  * Date

**Why this matters:**

* Confirms cleaning worked correctly
* Helps understand remaining data quality issues

---

## 4 Explore Cleaned Data

Performed initial exploration on cleaned dataset.

**What I did:**

* Reviewed the dataset after cleaning
* Analyzed distribution of payment methods
* Identified unique values in payment method column
* Grouped missing values under a single category for better analysis

**Why this matters:**

* Provides early insights into customer behavior
* Prepares data for deeper analysis in next steps






---
## DATA CLEANING & VALIDATION (SQL)

This script focuses on cleaning and preparing the transaction dataset for analysis by handling missing values, correcting inconsistencies, and validating data integrity.

### Steps Performed

**1. Initial Data Inspection**

* Reviewed the dataset to understand structure and identify missing or inconsistent values.

**2. Handling Missing Prices**

* Replaced NULL values in `price_per_unit` using predefined MENU PRICING:

  * Coffee → 2
  * Tea → 1.5
  * Sandwich → 4
  * Salad → 5
  * Cake → 3
  * Cookie → 1
  * Smoothie → 4
  * Juice → 3

**3. Validation of Price Updates**

* Verified that no NULL values remained in `price_per_unit` after updates.

**4. Handling Missing Item Values**

* Attempted to infer missing `item` values based on `price_per_unit`.
* Applied mapping only where price-to-item relationship was reasonably consistent.

**5. Item Distribution Analysis**

* Counted occurrences of each item, including NULL values, to understand data quality issues.

**6. Identifying Problematic Records**

* Isolated rows where `item` values were:

  * NULL
  * 'UNKNOWN'
  * 'ERROR'

**7. Handling Incomplete Records**

* Identified rows where critical fields (`quantity`, `price_per_unit`, `total_spent`) were all NULL.
* Removed records lacking sufficient information for analysis.

**8. Recalculating Total Revenue**

* Computed missing `total_spent` values using:

  * `total_spent = quantity × price_per_unit`

**9. Final Validation**

* Checked for any remaining inconsistencies where:

  * `total_spent` is NULL despite available `quantity` and `price_per_unit`

---

### Key Assumptions

* Menu prices are fixed and consistent across all transactions.
* Rows missing both `quantity` and `price_per_unit` are considered unusable and removed.
* Missing `total_spent` values can be safely derived when both quantity and price are available.

---

### Outcome

* Reduced missing values
* Improved data consistency
* Prepared dataset for reliable exploratory data analysis (EDA)

### 📊 Exploratory Data Analysis (EDA)

After cleaning and validating the dataset, the next step focused on extracting meaningful insights from the data.

---

## 🔍 1. Revenue Contribution by Product

* Calculated total revenue generated by each item.
* Derived percentage contribution of each product to overall revenue.

### Insight:

* Identified top-performing items contributing the majority of revenue.
* Helped highlight **core revenue drivers** and low-performing products.

---

## 📅 2. Sales Performance by Day of Week

* Analyzed transaction volume and revenue across different days.

### Insight:

* Certain days consistently generated higher revenue.
* Indicates **customer behavior patterns** and peak business periods.

---

## 📆 3. Monthly Sales Analysis

* Aggregated total orders and revenue for each month.

### Insight:

* Revealed **seasonal trends** in sales performance.
* Some months showed higher order volume but relatively lower revenue.

---

## 🏆 4. Top Revenue-Generating Products

* Identified the top 3 products based on total revenue.

### Insight:

* A small number of products contribute a large portion of revenue (Pareto effect).
* Useful for **menu optimization and marketing focus**.

---

## 📈 5. Monthly Performance by Product

* Analyzed each product’s monthly performance using:

  * Total quantity sold
  * Total revenue
  * Percentage contribution


