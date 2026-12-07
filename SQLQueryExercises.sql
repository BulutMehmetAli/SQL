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

--Enrollments tablosunda hiç kaydı olmayan öğrencilerin numarasını, adını ve soyadını listele

SELECT * FROM StudentInformation as Se 
	left join  Enrollments as En 
		on Se.StudentNumber = En.StudentNumber 
			where En.StudentNumber is null

SELECT * FROM Enrollments 

SELECT * FROM StudentInformation

-- Departments ile GradeScale tablolarını CROSS JOIN ile birleştir, bölüm adını ve harf
-- notunu getir. Çalıştırmadan önce kaç satır geleceğini tahmin et.

SELECT De.DepartmentName , Gs.LetterGrade
	FROM Departments De 
		cross join GradeScale Gs

SELECT * FROM Departments

SELECT * FROM GradeScale

--Her öğrencinin numarasını, adını, soyadını ve birincil bölümünün ( IsPrimary = 1 )
--adını listele. Sonra IsPrimary filtresini kaldırıp satır sayısına tekrar bak

select Si.StudentNumber , Si.StudentName , Si.StudentSurname , D.DepartmentName
	from StudentInformation as Si 
		inner join StudentMajors as Sm
			on Si.StudentNumber = Sm.StudentNumber
				inner join Departments D on Sm.DepartmentID = D.DepartmentID
					where Sm.IsPrimary = 1;

select * from StudentInformation
select * from StudentMajors
select * from Departments

--Her hocanın adını, soyadını ve bağlı olduğu yöneticinin adını, soyadını listele. Yöneticisi
--olmayanlar da listede olsun.

select Te.TeacherName , Te.TeacherSurname , M.TeacherName AS ManagerName, M.TeacherSurname AS ManagerSurname
	from Teachers as Te 
		left join Teachers as M
			on Te.ManagerID = M.TeacherID
--ON satırı: Te.ManagerID = M.TeacherID
--Bunu bir cümle gibi oku: "Çalışanın yönetici numarası, yönetici kopyasındaki hoca numarasına eşit olsun."

select * from Teachers

--Birincil bölümüne göre her bölümde kaç öğrenci olduğunu bölüm adıyla listele, en kalabalıktan başlayarak.

select Sm.IsPrimary , D.DepartmentName,  COUNT(Sm.DepartmentID) as Amount
	from StudentMajors as  Sm
		inner join Departments as D
			on Sm.DepartmentID = D.DepartmentID
				Where Sm.Isprimary = 1
				 group by Sm.IsPrimary , D.DepartmentName 
						order by Amount desc

select Isprimary , DepartmentID , count(DepartmentID) from StudentMajors group by IsPrimary , DepartmentID order by IsPrimary desc
select Isprimary , count(distinct DepartmentID) from StudentMajors group by IsPrimary order by IsPrimary desc

select * from Departments

--2026-2027 Güz dönemindeki ders kayıtlarını öğrenci numarası, ders kodu ve ders
--adıyla listele. Dönemi TermID ile değil, Terms tablosundaki TermName ile filtrele.

select Si.StudentNumber , Co.CourseCode , Co.CourseName from StudentInformation as Si
inner join Enrollments as En on Si.StudentNumber = En.StudentNumber
inner join Terms as T On En.TermID = T.TermID
inner join Courses as Co on En.CourseID = Co.CourseID
	where T.TermName like '2026-2027 Güz'

select * from StudentInformation

select * from Enrollments
select * from StudentMajors 
select * from Departments
select * from Courses
select * from Terms 

--Her bölümün ders sayısını listele; hiç dersi olmayan bölüm 0 ile görünsün. Sonra
--COUNT(C.CourseID) yerine COUNT(*) yaz ve o bölüm için ne çıktığına bak.

select * from Courses


