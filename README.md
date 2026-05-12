# 🚀 Azure Incremental Load Real-Time ETL Pipeline using Azure Data Factory

## 📌 Overview

This project demonstrates a real-time incremental ETL pipeline built using Microsoft Azure services.

The solution transfers only newly inserted records from a transactional Azure SQL Database into an analytical Azure SQL Database using **Azure Data Factory (ADF)**. Instead of loading the complete dataset repeatedly, the pipeline uses an **incremental data loading** strategy based on the `latest order_date`.

This approach improves:

- Performance
- Scalability
- Cost efficiency
- Processing speed
- Data freshness

The project simulates a real-world enterprise data engineering workflow commonly used in:

- E-commerce systems
- Financial systems
- ERP platforms
- Reporting pipelines
- Business intelligence solutions

## 🚀 Technology Used

| Technology               | Purpose                       |
| ------------------------ | ----------------------------- |
| Azure SQL Database       | Source & Target Databases     |
| Azure Data Factory (ADF) | ETL Pipeline Orchestration    |
| SQL                      | Data Transformation & Queries |
| Resource Manager         | Resource Management           |

## 🏗️ Architecture

- **Source**: Azure SQL Database (Transactional DB)
- **Target**: Azure SQL Database (Analytical DB)
- **ETL Tool**: Azure Data Factory (ADF)
- **Incremental Strategy**: Using `MAX(order_date)` to fetch only new records

## 📖 Business Problem

Traditional ETL pipelines reload the entire dataset during every execution. This creates:

- Duplicate processing
- Increased execution time
- High database workload
- Higher cloud costs

To solve this issue, this project implements Incremental Loading, where only records newer than the latest processed `order_date` are transferred.

## 🔄 Incremental Loading Logic

The pipeline follows this workflow:

1. Retrieve the latest order_date from the target table (orders_dim)
2. Store the value using a Lookup Activity
3. Use the retrieved value dynamically in the Copy Activity
4. Copy only records where:

```SQL
order_date > MAX(order_date)
```

This ensures:

- No duplicate records
- Faster execution
- Efficient real-time synchronization

## ⚙️ Step-by-Step Implementation

### STEP1️⃣: Create Azure SQL Database

1. Login to Azure Portal
2. Create a Resource Group
3. Create Azure SQL Database
4. Configure:
   - Server Name
   - Authentication
   - Firewall Rules
5. Open Query Editor

Create Azure SQL DB
![Azure SQL DB](./screenshots/ss1.png)

Query Editor Authentication
![Query Editor Authentication](./screenshots/ss2.png)

### STEP2️⃣: Create Source Tables

- Create three tables: `customers`, `products`, and `orders` using SQL queries **[01_Source.sql](./scripts/01_Source.sql)**

![Create Source Tables](./screenshots/ss3.png)

### STEP3️⃣: Create Target Tables

- Create three dimension tables: `customers_dim`, `products_dim`, and `orders_dim` using SQL queries **[02_Target.sql](./scripts/02_Target.sql)**

![Create Target Tables](./screenshots/ss4.png)

### STEP4️⃣: Insert Sample Data (Source & Target)

- Insert sample data into `customers`, `products`, and `orders`. This is the query **[03_Insert_Source.sql](./scripts/03_Insert_Source.sql)**
- Verify using `SELECT` statements
- Repeat the process for `customers_dim`, `products_dim`, and `orders_dim` This is the query **[04_Insert_Target.sql](./scripts/04_Insert_Target.sql)**

![Insert Sample Data Source Tables](./screenshots/ss5.png)
![Create Sample Data Target Tables](./screenshots/ss6.png)

### STEP5️⃣: Set Up Azure Data Factory (ADF)

1. Navigate to Resource Group that created and go to create new resource and search Azure Data Factory in the Marketplace
2. Create a new Data Factory instance
3. Launch ADF Studio

Create new instance:
![Create new instance](./screenshots/ss7.png)
Overview ADF:
![Overview ADF](./screenshots/ss8.png)

### STEP6️⃣: Create Linked Services

1. Go to **Manage** → **Linked Services**
2. Click **+ New** → In the search bar, search Azure SQL and Select **Azure SQL Database**
3. Configure settings
4. Test connection before saving

Linked Service Azure SQL Database:
![Linked Service](./screenshots/ss9.png)
Configure Settings:
![Settings](./screenshots/ss10.png)

**Error Handling**

- If the Test connection failed checked the Error details
- It show client IP address is not allowed, to fix this followed the exact steps,
  1.  Go to your SQL Server when that created SQL Database
  2.  Inside your SQL Server go to Security → Networking
  3.  Under Firewall rules add,
      - Rule Name as ADFAccess
      - Start IP & End IP as give the client ip address that error showed
  4.  Then click Save.

Error Connection Failed:
![Connection failed](./screenshots/ss11.png)

### STEP7️⃣: Create Datasets

1. Go to **Author** → **Datasets** and create new dataset
2. In the search bar, search Azure SQL and Select **Azure SQL Database**
3. Name the dataset as `orders_dim_tbl_ds`’, select the Linked Service you created earlier
4. Pick the `dbo.order_dim` table from the dropdown
5. Follow the same steps and create another datasets name it as `orders_tbl_ds` for `dbo.orders`
6. Finally, save your changes by clicking **Publish all** option visible at the top

`orders_dim_tbl_ds` dataset
![orders_dim_tbl_ds](./screenshots/ss12.png)
`orders_tbl_ds` dataset
![orders_tbl_ds](./screenshots/ss13.png)

### STEP8️⃣: Create Pipeline & Lookup Activity

1. Next, hover your mouse over **Pipelines** section. Three dots (...) will appear—click on it and choose the **New pipeline**
2. Name the pipeline `Incremental-load-pl`
3. After that, search for **Lookup** activity in the Activities panel, drag it to the design area on the right, and rename this activity to `lookup-orders_dim-tbl`
   ![lookup-orders_dim_tbl](./screenshots/ss14.png)
4. Finally, click on the **Settings** tab to proceed with configuration
5. On the settings Tab, choose the `oder_dim_tbl_ds` dataset that we created earlier
   ![lookup-orders_dim_tbl](./screenshots/ss15.png)
6. Then, click on **Preview data** to display two records from the `order_dim` table
   ![preview data](./screenshots/ss16.png)
7. Since we need the most recent order_date (i.e., the MAX(order_date)), select the **Query** option and enter the given query in the text field, as shown.
   ```SQL
   SELECT MAX(order_date) as most_recent_ord_date
   FROM [dbo].[orders_dim];
   ```
   ![Query](./screenshots/ss17.png)

### STEP9️⃣: Create Copy Data Activity

- Purpose: Retrieve latest order_date from Source table.

1. Click **Preview data** again and this time, latest or max(order_date) value will be displayed from `orders_dim` table
   ![Preview data](./screenshots/ss18.png)
2. Go to the activities section, find **Copy Data**, drag it next to the **Lookup** activity, and connect the two as shown
   ![Copy Data](./screenshots/ss19.png)

### STEP🔟: Configure Copy Activity

1. Rename the copy activity to **copy-incremental-data** under General tab, then go to **Source** tab, and select `order_tbl_ds` because, we’ll copy new records from the orders table (transactional) into the orders_dim table on a daily basis
2. Under the Source tab in the Copy activity, select **Query** and click on **Add dynamic content**. We’ll set a condition to load new records from the 'orders' table into 'orders_dim' only if the 'order_date' in 'order' is greater than the maximum 'order_date' in 'order_dim' (fetched via the Lookup activity using the 'max()' function). This condition is crucial before loading any new records into 'order_dim' to ensure incremental loading only
   ```SQL
   SELECT order_id, customer_id, product_id, quantity, order_date FROM [dbo].[orders] WHERE order_date > '@{activity('lookup-orders_dim_tbl').output.value[0].most_recent_ord_date}'
   ```
   ![Copy Activity source](./screenshots/ss20.png)
3. After, Go to the Sink tab, in the Copy activity, select the sink dataset as `oder_dim_tbl_ds` dataset
   ![Copy Activity Sink](./screenshots/ss21.png)

### STEP1️⃣1️⃣: Run Pipeline

1. **Trigger pipeline execution** and validate data loading by top clicking **Add trigger** select Trigger now
2. After trigger click the **validating** beside Add trigger
   ![Run Pipeline](./screenshots/ss22.png)

### STEP1️⃣2️⃣: Schedule Automated Runs

1. Go to **Manage** → **Triggers** → **Create New Trigger**
2. Define execution schedule (daily, hourly, etc.)
   ![Add Trigger](./screenshots/ss23.png)
3. Monitor pipeline execution via **Monitor** tab
   ![Moniter Pipeline](./screenshots/ss24.png)

## 🎯 Expected Outcome

- The pipeline successfully loads **only new records** into `order_dim`
- Data is transferred **incrementally**, avoiding duplicate processing
- The process is **automated** using triggers for scheduled execution

## 📊 Incremental Scenario (Testing)

1. Both Records are Load
   ![Orders](./screenshots/ss25.png)

2. New Record Added to Orders table
   ![New](./screenshots/ss26.png)

3. Manually Trigger the Pipeline
   ![pipeline trigger](./screenshots/ss27.png)

4. Successfully Add the latest data to Orders_dim table
   ![Orders dim](./screenshots/ss28.png)
