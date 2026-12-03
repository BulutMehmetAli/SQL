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

--Bölümü atanmış hocaların unvanını, adını, soyadını ve bölüm adını listele. Sonra SELECT
--listesine takma ad olmadan DepartmentID ekle ve aldığın hatayı oku.

SELECT Te.Title , Te.TeacherName , Te.TeacherSurname , De.DepartmentName
	FROM Teachers AS Te 
		INNER JOIN Departments AS De
			ON Te.DepartmentID = De.DepartmentID

--Bütün dersleri, dersi veren hocanın adı ve soyadıyla listele. Hocası atanmamış derslerde listede olsun.


SELECT Co.CourseCode , Co.CourseName , Te.TeacherName , Te.TeacherSurname  
	FROM Courses AS Co 
		LEFT JOIN Teachers AS Te 
			ON Te.TeacherID = Co.TeacherID


SELECT * FROM Departments

SELECT  Count(DISTINCT TeacherID) FROM Courses
SELECT Count(DISTINCT TeacherID) FROM Teachers

select * from Courses
select * from Teachers

