-- Declare the keys of the AdventureWorksGold tables (8 primary keys, 9 foreign keys).
-- Kenseme reads them to bind the ontology: without them, relationships can't be bound.
-- Where: Fabric > your workspace > AdventureWorksGold > switch to the SQL analytics endpoint (top right) >
--        New SQL query > paste this whole file > Run.
-- Safe to run more than once: each statement runs only if that key is not already declared.
-- The keys are informational (NOT ENFORCED): they don't change or check the data.
-- FactSalesOrderLineDetail uses SalesOrderLineKey as its primary key because a text column such as
-- SalesOrderNumber can't be part of a key on the SQL analytics endpoint.
-- Check the result (expect 17 rows):
--   SELECT OBJECT_NAME(parent_object_id) AS table_name, name FROM sys.key_constraints
--   UNION ALL SELECT OBJECT_NAME(parent_object_id), name FROM sys.foreign_keys;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_DimCustomer')
    ALTER TABLE dbo.DimCustomer ADD CONSTRAINT PK_DimCustomer PRIMARY KEY NONCLUSTERED (CustomerKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_DimProduct')
    ALTER TABLE dbo.DimProduct ADD CONSTRAINT PK_DimProduct PRIMARY KEY NONCLUSTERED (ProductKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_DimProductCategory')
    ALTER TABLE dbo.DimProductCategory ADD CONSTRAINT PK_DimProductCategory PRIMARY KEY NONCLUSTERED (ProductCategoryKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_DimSalesChannel')
    ALTER TABLE dbo.DimSalesChannel ADD CONSTRAINT PK_DimSalesChannel PRIMARY KEY NONCLUSTERED (SalesChannelKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_DimDate')
    ALTER TABLE dbo.DimDate ADD CONSTRAINT PK_DimDate PRIMARY KEY NONCLUSTERED (DateKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_FactSalesOrder')
    ALTER TABLE dbo.FactSalesOrder ADD CONSTRAINT PK_FactSalesOrder PRIMARY KEY NONCLUSTERED (SalesOrderKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_FactSalesOrderLine')
    ALTER TABLE dbo.FactSalesOrderLine ADD CONSTRAINT PK_FactSalesOrderLine PRIMARY KEY NONCLUSTERED (SalesOrderLineKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name = 'PK_FactSalesOrderLineDetail')
    ALTER TABLE dbo.FactSalesOrderLineDetail ADD CONSTRAINT PK_FactSalesOrderLineDetail PRIMARY KEY NONCLUSTERED (SalesOrderLineKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_DimProduct_DimProductCategory')
    ALTER TABLE dbo.DimProduct ADD CONSTRAINT FK_DimProduct_DimProductCategory FOREIGN KEY (ProductCategoryKey) REFERENCES dbo.DimProductCategory (ProductCategoryKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrder_DimCustomer')
    ALTER TABLE dbo.FactSalesOrder ADD CONSTRAINT FK_FactSalesOrder_DimCustomer FOREIGN KEY (CustomerKey) REFERENCES dbo.DimCustomer (CustomerKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrder_DimSalesChannel')
    ALTER TABLE dbo.FactSalesOrder ADD CONSTRAINT FK_FactSalesOrder_DimSalesChannel FOREIGN KEY (SalesChannelKey) REFERENCES dbo.DimSalesChannel (SalesChannelKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrder_DimDate')
    ALTER TABLE dbo.FactSalesOrder ADD CONSTRAINT FK_FactSalesOrder_DimDate FOREIGN KEY (OrderDateKey) REFERENCES dbo.DimDate (DateKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrderLine_FactSalesOrder')
    ALTER TABLE dbo.FactSalesOrderLine ADD CONSTRAINT FK_FactSalesOrderLine_FactSalesOrder FOREIGN KEY (SalesOrderKey) REFERENCES dbo.FactSalesOrder (SalesOrderKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrderLine_DimProduct')
    ALTER TABLE dbo.FactSalesOrderLine ADD CONSTRAINT FK_FactSalesOrderLine_DimProduct FOREIGN KEY (ProductKey) REFERENCES dbo.DimProduct (ProductKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrderLineDetail_FactSalesOrder')
    ALTER TABLE dbo.FactSalesOrderLineDetail ADD CONSTRAINT FK_FactSalesOrderLineDetail_FactSalesOrder FOREIGN KEY (SalesOrderKey) REFERENCES dbo.FactSalesOrder (SalesOrderKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrderLineDetail_DimProduct')
    ALTER TABLE dbo.FactSalesOrderLineDetail ADD CONSTRAINT FK_FactSalesOrderLineDetail_DimProduct FOREIGN KEY (ProductKey) REFERENCES dbo.DimProduct (ProductKey) NOT ENFORCED;

IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_FactSalesOrderLineDetail_DimCustomer')
    ALTER TABLE dbo.FactSalesOrderLineDetail ADD CONSTRAINT FK_FactSalesOrderLineDetail_DimCustomer FOREIGN KEY (CustomerKey) REFERENCES dbo.DimCustomer (CustomerKey) NOT ENFORCED;
