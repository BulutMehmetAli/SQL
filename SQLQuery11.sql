CREATE TABLE Cities (
    CityCode  TINYINT      NOT NULL PRIMARY KEY,   -- plaka kodu, StudentAddress.City ile eşleşir
    CityName  NVARCHAR(30) NOT NULL,
    Region    NVARCHAR(30) NOT NULL                -- coğrafi bölge
);
CREATE TABLE Departments (
    DepartmentID   INT          NOT NULL PRIMARY KEY,
    DepartmentName NVARCHAR(50) NOT NULL,
    FacultyName    NVARCHAR(60) NOT NULL
);
CREATE TABLE StudentMajors (
    StudentNumber INT NOT NULL,                    -- StudentInformation.StudentNumber
    DepartmentID  INT NOT NULL,                    -- Departments.DepartmentID
    IsPrimary     BIT NOT NULL,                    -- 1 = birincil bölüm, 0 = çift anadal (ikinci bölüm)
    PRIMARY KEY (StudentNumber, DepartmentID)
);

CREATE TABLE Teachers (
    TeacherID      INT          NOT NULL PRIMARY KEY,
    Title          NVARCHAR(20) NOT NULL,
    TeacherName    NVARCHAR(30) NOT NULL,
    TeacherSurname NVARCHAR(30) NOT NULL,
    DepartmentID   INT          NULL,              -- NULL = henüz bölüme atanmamış
    ManagerID      INT          NULL,              -- bağlı olduğu yönetici (Teachers.TeacherID), NULL = dekan
    Salary         INT          NOT NULL,
    HireDate       DATE         NOT NULL
);

CREATE TABLE Courses (
    CourseID       INT          NOT NULL PRIMARY KEY,
    CourseCode     VARCHAR(10)  NOT NULL UNIQUE,
    CourseName     NVARCHAR(60) NOT NULL,
    Credit         TINYINT      NOT NULL,
    DepartmentID   INT          NOT NULL,          -- dersin bağlı olduğu bölüm
    TeacherID      INT          NULL,              -- NULL = hocası atanmamış
    PrerequisiteID INT          NULL               -- ön koşul dersi (Courses.CourseID), NULL = ön koşul yok
);

CREATE TABLE Terms (
    TermID    INT          NOT NULL PRIMARY KEY,   -- kronolojik sırada artar
    TermName  NVARCHAR(20) NOT NULL,
    StartDate DATE         NOT NULL,
    EndDate   DATE         NOT NULL                -- dahil
);

CREATE TABLE Enrollments (
    EnrollmentID  INT     NOT NULL PRIMARY KEY,
    StudentNumber INT     NOT NULL,
    CourseID      INT     NOT NULL,
    TermID        INT     NOT NULL,
    MidtermGrade  TINYINT NULL,                    -- vize, NULL = sınava girmedi
    FinalGrade    TINYINT NULL                     -- final, NULL = girmedi ya da dönem devam ediyor
);

CREATE TABLE GradeScale (
    LetterGrade CHAR(2)      NOT NULL PRIMARY KEY,
    MinScore    DECIMAL(5,2) NOT NULL,             -- dahil
    MaxScore    DECIMAL(5,2) NOT NULL,             -- hariç (AA için 101: 100 de AA olsun diye)
    GradePoint  DECIMAL(3,2) NOT NULL
);