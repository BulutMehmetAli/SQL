USE StudentInformationDB

-- Her dersin kodunu, adını ve bağlı olduğu bölümün adını listele.

SELECT Co.CourseCode , Co.CourseName , De.DepartmentID
	FROM Courses AS Co 
		INNER JOIN Departments AS De
			ON Co.DepartmentID = De.DepartmentID


-- StudentAddress tablosundaki bütün adres kayıtlarını şehir adı ve bölgesiyle listele.
-- Dikkat: eşleştirme kolonlarının adı farklı, StudentAddress.City ile Cities.CityCode.
-- Kontrol: 200 satır; bunların 22 tanesi Marmara bölgesinde.

SELECT Sa.StudentNumber, Sa.AdressDetail, Ci.CityName, Ci.Region
	FROM StudentAddress AS Sa
		INNER JOIN Cities AS Ci
			ON Ci.CityCode = Sa.City
				ORDER BY Ci.Region, Ci.CityName;


SELECT Ci.Region, COUNT(*) AS AddressCount, COUNT(DISTINCT Ci.CityName)  AS CityCount
			FROM StudentAddress AS Sa
				INNER JOIN Cities AS Ci
				    ON Ci.CityCode = Sa.City
						GROUP BY Ci.Region
							ORDER BY AddressCount DESC;