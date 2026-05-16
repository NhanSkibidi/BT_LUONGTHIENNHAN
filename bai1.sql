CREATE TABLE Books(
	Book_id INT PRIMARY KEY , 
    Title VARCHAR(255) , 
    Author VARCHAR(255) , 
    Price DECIMAL(10,2) , 
    Publication_date date 

); 
SELECT * FROM Books ; 
SELECT Author , Title FROM Books WHERE  (Price > 50) ; 