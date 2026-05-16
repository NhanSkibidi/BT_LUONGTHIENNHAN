CREATE DATABASE RetailStoreDB;
GO
USE RetailStoreDB;
GO

-- 1. Bảng Cửa hàng (Stores)
CREATE TABLE Stores (
    StoreID INT PRIMARY KEY,
    StoreName NVARCHAR(255) NOT NULL
);

-- 2. Bảng Khách hàng (Customers)
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName NVARCHAR(255) NOT NULL
);

-- 3. Bảng Hóa đơn (Sales)
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE NOT NULL,
    StoreID INT NOT NULL,
    CustomerID INT NOT NULL,
    TotalAmount DECIMAL(18, 2) NOT NULL,
    CONSTRAINT FK_Sales_Stores FOREIGN KEY (StoreID) REFERENCES Stores(StoreID),
    CONSTRAINT FK_Sales_Customers FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- 4. Bảng Chi tiết hóa đơn (SalesDetails)
CREATE TABLE SalesDetails (
    SaleDetailID INT PRIMARY KEY,
    SaleID INT NOT NULL,
    ProductID INT NOT NULL, 
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(18, 2) NOT NULL CHECK (UnitPrice >= 0),
    CONSTRAINT FK_SalesDetails_Sales FOREIGN KEY (SaleID) REFERENCES Sales(SaleID) ON DELETE CASCADE
);
SELECT TOP 3 WITH TIES 
    st.StoreName, 
    SUM(s.TotalAmount) AS TongDoanhThu
FROM dbo.Stores st
INNER JOIN dbo.Sales s ON st.StoreID = s.StoreID
WHERE s.SaleDate >= DATEFROMPARTS(YEAR(GETDATE()), ((DATEPART(quarter, GETDATE()) - 1) * 3) + 1, 1)
  AND s.SaleDate <= GETDATE()
GROUP BY st.StoreID, st.StoreName
ORDER BY TongDoanhThu DESC;
WITH TargetSales AS (
    SELECT 
        sd.ProductID, 
        SUM(sd.Quantity * sd.UnitPrice) AS DoanhThuSP
    FROM dbo.Sales s
    INNER JOIN dbo.SalesDetails sd ON s.SaleID = sd.SaleID
    WHERE s.StoreID = 5 
      AND YEAR(s.SaleDate) = YEAR(GETDATE()) - 1
    GROUP BY sd.ProductID
)
SELECT 
    ProductID, 
    DoanhThuSP,
    ROUND((DoanhThuSP / SUM(DoanhThuSP) OVER()) * 100, 2) AS TyLeDongGopPhanTram
FROM TargetSales
ORDER BY TyLeDongGopPhanTram DESC;
-- 1. Tối ưu bộ lọc theo thời gian và kết nối Store/Customer (Cho yêu cầu 1 & 3)
CREATE NONCLUSTERED INDEX IX_Sales_SaleDate_Include 
ON dbo.Sales (SaleDate) 
INCLUDE (StoreID, CustomerID, TotalAmount);

-- 2. Tối ưu truy vấn tìm kiếm riêng theo cửa hàng cụ thể (Cho yêu cầu 2)
CREATE NONCLUSTERED INDEX IX_Sales_StoreID_SaleDate 
ON dbo.Sales (StoreID, SaleDate) 
INCLUDE (SaleID);

-- 3. Tối ưu tính toán doanh thu chi tiết từ mã sản phẩm (Cho yêu cầu 2)
CREATE NONCLUSTERED INDEX IX_SalesDetails_SaleID 
ON dbo.SalesDetails (SaleID) 
INCLUDE (ProductID, Quantity, UnitPrice);