tablolar categories

CREATE TABLE Categories CategoryID INT PRIMARY KEY NOT NULL
	,CategoryName NVARCHAR(15) NOT NULL
	,Description NTEXT NULL
	,Picture IMAGE NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE CustomerCustomerDemo CustomerID INT NOT NULL
	,--(northwindde nchar(5)) PK CustomerCustomerDemo 
	CustomerTypeID INT NOT NULL
	,--(northwindde nchar(10)) FK CustomerCustomerDemo,CustomerCustomerDemo_Customers
	IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE CustomerDemograpichs CustomerTypeID INT PRIMARY KEY NOT NULL
	,CustomerDesc NTEXT NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Customers CustomerID INT PRIMARY KEY NOT NULL
	,
	--CompanyName nvarchar(40) not null,
	ContactName NVARCHAR(30) NULL
	,--(CustomerName ve not null olarak düzenlenebilir.)
	--ContactTitle nvarchar(30) null, --(Unvanýn gerek olmadýðý düþünüyorum)
	Adress NVARCHAR(60) NULL
	,--(not Null olarak deðiþebilir)
	City NVARCHAR(15) NULL
	,--(not Null olarak deðiþebilir.)
	--Region nvarchar(15)  null, (Gerekli olmadýðýný düþünüyorum)
	PostalCode NVARCHAR(10) NULL
	,Country NVARCHAR(15) NULL
	,--(not Null deðiþebilir.)
	Phone NVARCHAR(24) NULL
	,--(not Null olabilir)
	Fax NVARCHAR(24) NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

--Create Table Employees (Gerek olmadýðýný düþünüyorum)		
EmployeeID INT PRIMARY KEY NOT NULL
	,--[FK_Employees_Employees]
	LastName NVARCHAR(20) NOT NULL
	,FirsName NVARCHAR(20) NOT NULL
	,Title NVARCHAR(30) NULL
	,TitleOfCourtesy NVARCHAR(25) NULL
	,BirthDate DATETIME NULL
	,HireDate DATETIME NULL
	,Address NVARCHAR(60) NULL
	,--(not Null deðiþebilir.)
	City NVARCHAR(15) NULL
	,--(not Null deðiþebilir.)
	--Region nvarchar(15)  null, (Gerekli olmadýðýný düþünüyorum)
	PostalCode NVARCHAR(10) NULL
	,Country NVARCHAR(15) NULL
	,--(not Null deðiþebilir.)
	HomePhone NVARCHAR(24) NULL
	,Extension NVARCHAR(4) NULL
	,Photo IMAGE NULL
	,Notes NTEXT NULL
	,ReportsTo INT NULL
	,PhotoPath NVARCHAR(255) NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE EmployeeTerritories EmployeeID INT PRIMARY KEY NOT NULL
	,--[FK_EmployeeTerritories_Employees] 
	TerritoryID NVARCHAR(20) NOT NULL
	,--[FK_EmployeeTerritories_Territories]
	IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

Crate TABLE OrderDetails OrderID INT PRIMARY KEY NOT NULL
	,ProductID INT NOT NULL
	,--[FK_Order_Details_Orders] --[FK_Order_Details_Products]
	UnitPrice MONEY NOT NULL
	,Quantity SMALLINT NOT NULL
	,Discount REAL NOT NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Orders OrderID INT PRIMARY KEY NOT NULL
	,CustomerID INT NULL
	,--[FK_Orders_Customers] Not Null yapabiliriz northwindde nvarchar
	EmployeeID INT NULL
	,--[FK_Orders_Employees] Not Null yapabiliriz
	OrderDate DATETIME NULL
	,RequiredDate DATETIME NULL
	,ShippedDate DATETIME NULL
	,
	/*ShipVia int null,			[FK_Orders_Shippers]
Freight Money null,
ShipName nvarchar(40) null,
ShipAddress nvarchar(60) null,		Buraya ihtiyacýmýz olduðunu düþünmüyorum nakliye 
ShipCity nvarchar(15) null,		için ShipVia olabilir 
ShipRegion nvarchar(15) null,
ShipPostalCode nvarchar(10) null,
ShipCountry nvarchar(15)  null, */
	IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Products ProductID INT PRIMARY KEY NOT NULL
	,ProductName NVARCHAR(40) NOT NULL
	,SupplierID INT NULL
	,-- [FK_Products_Suppliers]
	CategoryID INT NULL
	,-- [FK_Products_Categories]
	QuantityPerUnit NVARCHAR(20) NULL
	,UnitPrice MONEY NULL
	,UnitsInStock SMALLINT NULL
	,UnitsOnOrder SMALLINT NULL
	,ReorderLevel SMALLINT NULL
	,Discontinued BIT NOT NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Region -- Gerek olmadýðýný düþünüyorum
	RegionID INT PRIMARY KEY NOT NULL
	,RegionDescription NCHAR(50) NOT NULL
	,

CREATE TABLE Shippers ShipperID INT PRIMARY KEY NOT NULL
	,CompanyName NVARCHAR(40) NOT NULL
	,--(Gerek olmadýðýný düþünüyorum)
	Phone NVARCHAR(24) NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Suppliers SupplierID INT PRIMARY KEY NOT NULL
	,CompanyName NVARCHAR(40) NOT NULL
	,  --(Gerek olmadýðýný düþünüyorum)
	ContactName NVARCHAR(30) NULL
	,ContactTitle NVARCHAR(30) NULL
	,Address NVARCHAR(60) NULL
	,City NVARCHAR(15) NULL
	,Region NVARCHAR(15) NULL
	,PostalCode NVARCHAR(10) NULL
	,Country NVARCHAR(15) NULL
	,Phone NVARCHAR(24) NULL
	,Fax NVARCHAR(24) NULL
	,HomePage NTEXT NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Territories TerritoryID NVARCHAR(20) PRIMARY KEY NOT NULL
	,TerritoryDescription NCHAR(50) NOT NULL
	,RegionID INT NOT NULL
	,-- Gerek olmadýðýný düþünüyorum [FK_Territories_Region]
	IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;

CREATE TABLE Users UserID INT PRIMARY KEY NOT NULL
	,UserName NVARCHAR(50) NOT NULL
	,Password NVARCHAR(50) NOT NULL
	,IsActive BIT NOT NULL
	,IsDeleted BIT NOT NULL
	,CreatedTime DATETIME2(7) NOT NULL
	,CreatedUserId INT NOT NULL
	,ModifiedTime DATETIME2(7) NOT NULL
	,ModifiedUserId INT NOT NULL
	,DeletedTime DATETIME2(7) NULL
	,DeletedUserId INT NULL;