-- Joins


-- 1.Inner Join

SELECT Si.StudentNumber , Si.StudentName , Sa.AdressDetail 
	FROM StudentInformation Si 
		INNER JOIN StudentAddress Sa
			ON Si.StudentNumber = Sa.StudentNumber

SELECT SUM(ExpenseAmount) AS ToplamHarcama
	FROM CanteenExpenses
		WHERE StudentNumber = 2020001;
		
SELECT StudentNumber ,  SUM(ExpenseAmount) as Total_Expense  
	FROM CanteenExpenses 
		GROUP BY StudentNumber
			HAVING SUM(ExpenseAmount) > 300;


SELECT StudentNumber, SUM(ExpenseAmount) AS ToplamHarcama
	FROM CanteenExpenses
		GROUP BY StudentNumber
			ORDER BY ToplamHarcama DESC;

SELECT Si.StudentNumber, Si.StudentName, Si.StudentSurname , SUM(Ce.ExpenseAmount) AS TotalExpense
	FROM StudentInformation Si
		INNER JOIN CanteenExpenses Ce
			ON Si.StudentNumber = Ce.StudentNumber
				GROUP BY Si.StudentNumber, Si.StudentName , Si.StudentSurname
					ORDER BY TotalExpense DESC;

SELECT i.StudentName, i.StudentSurname, SUM(c.ExpenseAmount) AS ToplamHarcama
	FROM CanteenExpenses c
		INNER JOIN StudentInformation i 
			ON c.StudentNumber = i.StudentNumber
				GROUP BY i.StudentName, i.StudentSurname;

SELECT i.StudentName, i.StudentSurname, SUM(c.ExpenseAmount) AS ToplamHarcama
	FROM CanteenExpenses c
		INNER JOIN StudentInformation i 
			ON c.StudentNumber = i.StudentNumber
				WHERE i.StudentName = 'Mehmet'
					GROUP BY i.StudentName, i.StudentSurname;

SELECT COALESCE(NULL, NULL, 5, 7);   -- 5

-- Harcaması olmayan 150 öğrencide SUM, NULL döndürür. COALESCE bu NULL'ları 0'a çevirir. Raporda "NULL" yazması yerine "0" yazması, okuyan kişi için çok daha anlaşılır.SELECT Si.StudentNumber, Si.StudentName
SELECT Si.StudentNumber, Si.StudentName,
       COALESCE(SUM(Ce.ExpenseAmount), 0) AS TotalExpense
        FROM StudentInformation Si
            LEFT JOIN CanteenExpenses Ce 
                ON Si.StudentNumber = Ce.StudentNumber
                    GROUP BY Si.StudentNumber, Si.StudentName;

SELECT T.TeacherName, T.TeacherSurname,
       COALESCE(D.DepartmentName, 'Bölüm atanmamış') AS Department
            FROM Teachers T
                 LEFT JOIN Departments D 
                        ON T.DepartmentID = D.DepartmentID;


SELECT AVG(FinalGrade * 1.0)              AS Ortalama1,   
       AVG(COALESCE(FinalGrade, 0) * 1.0) AS Ortalama2   
             FROM Enrollments
                    WHERE TermID = 16;
--Birinci sorgu NULL'ları atlar ve 520 kaydın ortalamasını alır.
--İkinci sorgu sınava girmeyenleri 0 almış sayar ve 537 kaydın ortalamasını alır.

SELECT
    Si.StudentNumber AS InfoNumber,
    Si.StudentName,
    Si.StudentSurname,
    Sa.StudentNumber AS AddressNumber,
    Sa.AdressDetail,
    Sa.City
FROM StudentInformation Si
    FULL OUTER JOIN StudentAddress Sa
        ON Si.StudentNumber = Sa.StudentNumber
ORDER BY COALESCE(Si.StudentNumber, Sa.StudentNumber);

SELECT Si.StudentNumber, Si.StudentName, Sa.StudentNumber, Sa.AdressDetail
FROM StudentInformation Si
    FULL OUTER JOIN StudentAddress Sa
        ON Si.StudentNumber = Sa.StudentNumber
WHERE Si.StudentNumber IS NULL      -- adresi olup öğrenci kaydı olmayanlar
   OR Sa.StudentNumber IS NULL;     -- öğrenci kaydı olup adresi olmayanlar

USE StudentInformationDB

-- Left Outer 
use StudentInformationDB

SELECT Si.StudentNumber, Si.StudentName, Si.StudentSurname,
       Sa.AdressDetail, Sa.City
       FROM StudentInformation Si
            LEFT OUTER JOIN StudentAddress Sa
                ON Si.StudentNumber = Sa.StudentNumber
                    WHERE Sa.StudentNumber IS NULL
                        ORDER BY Si.StudentNumber;

SELECT Si.StudentNumber, Si.StudentName, Si.StudentSurname,
       Sa.AdressDetail, Sa.City
FROM StudentInformation Si
FULL JOIN StudentAddress Sa
    ON Si.StudentNumber = Sa.StudentNumber

SELECT COALESCE(Si.StudentNumber, Sa.StudentNumber) AS StudentNumber,
       CASE
           WHEN Si.StudentNumber IS NULL THEN 'Sadece adres tablosunda'
           WHEN Sa.StudentNumber IS NULL THEN 'Sadece öğrenci tablosunda'
       END AS Durum
FROM StudentInformation Si
FULL OUTER JOIN StudentAddress Sa
    ON Si.StudentNumber = Sa.StudentNumber
WHERE Si.StudentNumber IS NULL OR Sa.StudentNumber IS NULL;

SELECT StudentNumber, COUNT(*)
FROM StudentAddress
GROUP BY StudentNumber
HAVING COUNT(*) > 1;   -- boş dönerse tekrar yok

SELECT Si.StudentNumber AS InfoNumber, Si.StudentName,
       Sa.StudentNumber AS AddressNumber, Sa.AdressDetail
       FROM StudentInformation Si
            FULL OUTER JOIN StudentAddress Sa
                ON Si.StudentNumber = Sa.StudentNumber
                    ORDER BY 
                        CASE 
                            WHEN Sa.StudentNumber IS NULL THEN 1   -- A: sadece solda
                            WHEN Si.StudentNumber IS NULL THEN 3   -- C: sadece sağda
                            ELSE 2                                 -- B: ortak
                        END,
         COALESCE(Si.StudentNumber, Sa.StudentNumber);



