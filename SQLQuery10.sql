
-- Joins


-- 1.Inner Join

SELECT Si.StudentNumber , Si.StudentName , Sa.AdressDetail 
	FROM StudentInformation Si 
		INNER JOIN StudentAddress Sa
			ON Si.StudentNumber = Sa.StudentNumber

SELECT SUM(ExpenseAmount) AS ToplamHarcama
	FROM CanteenExpenses
		WHERE StudentNumber = 2020001;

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

SELECT i.StudentName , i.StudentSurname, SUM(c.ExpenseAmount) AS ToplamHarcama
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

SELECT Si.StudentNumber, Si.StudentName, Si.StudentSurname,
       Sa.AdressDetail, Sa.City
FROM StudentInformation Si
LEFT OUTER JOIN StudentAddress Sa
    ON Si.StudentNumber = Sa.StudentNumber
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

USE StudentInformationDB

-- Bu ikisi aynı sonucu verir:
SELECT si.StudentName, sa.AdressDetail
FROM StudentInformation si
LEFT JOIN StudentAddress sa ON si.StudentNumber = sa.StudentNumber;

SELECT si.StudentName, sa.AdressDetail
FROM StudentInformation si
LEFT OUTER JOIN StudentAddress sa ON si.StudentNumber = sa.StudentNumber;

USE StudentInformationDB

SELECT si.StudentNumber AS BilgiTablosu,
       sa.StudentNumber AS AdresTablosu
FROM StudentInformation si
FULL OUTER JOIN StudentAddress sa
    ON si.StudentNumber = sa.StudentNumber
WHERE si.StudentNumber IS NULL      -- adresi var ama öğrenci kaydı yok
   OR sa.StudentNumber IS NULL;     -- öğrenci kaydı var ama adresi yok