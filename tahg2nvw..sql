CREATE TABLE Curators
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(MAX) NOT NULL CHECK(Name <> ''),
    Surname NVARCHAR(MAX) NOT NULL CHECK(Surname <> '')
);



CREATE TABLE Faculties
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Financing MONEY NOT NULL DEFAULT 0 CHECK(Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK(Name <> '')
);



CREATE TABLE Departments2
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Financing2 MONEY NOT NULL DEFAULT 0 CHECK(Financing2 >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK(Name <> ''),
    FacultyId INT NOT NULL,

    FOREIGN KEY(FacultyId) REFERENCES Faculties(Id)
);




CREATE TABLE Subjects 
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK(Name <> '')
);



CREATE TABLE Teachers 
(
   Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
   Name NVARCHAR(MAX) NOT NULL CHECK(Name <> ''),
   Salary MONEY NOT NULL CHECK(Salary >= 0),
   Surname NVARCHAR(MAX) NOT NULL CHECK(Surname <> '')
);



CREATE TABLE Lectures 
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    LectureRoom NVARCHAR(MAX) NOT NULL CHECK(LectureRoom <> ''),
    SubjectId INT NOT NULL,
    TeacherId INT NOT NULL,

    FOREIGN KEY(SubjectId) REFERENCES Subjects(Id),
    FOREIGN KEY(TeacherId) REFERENCES Teachers(Id)
);



CREATE TABLE Groups 
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE CHECK(Name <> ''),
    Year INT NOT NULL CHECK(Year BETWEEN 1 AND 5),
    DepartmentId INT NOT NULL,

    FOREIGN KEY(DepartmentId) REFERENCES Departments2(Id)
);




CREATE TABLE GroupsCurators
(
    Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CuratorId INT NOT NULL,
    GroupId INT NOT NULL,

    FOREIGN KEY(CuratorId) REFERENCES Curators(Id),
    FOREIGN KEY(GroupId) REFERENCES Groups(Id)
);




CREATE TABLE GroupsLectures
(
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    GroupId INT NOT NULL,
    LectureId INT NOT NULL,

    FOREIGN KEY(GroupId) REFERENCES Groups(Id),
    FOREIGN KEY(LectureId) REFERENCES Lectures(Id)
);




INSERT INTO Faculties (Name, Financing) VALUES
('Компьютерные науки', 100000),
('Математика', 80000),
('Физика', 90000);

INSERT INTO Departments2 (Name, Financing2, FacultyId) 
VALUES
('Кафедра ПО', 60000, 1),
('Кафедра IT', 50000, 1),
('Кафедра Алгебры', 40000, 2),
('Кафедра Механики', 60000, 3);


INSERT INTO Groups (Name, Year, DepartmentId) VALUES
('P107', 3, 1),
('P108', 2, 1),
('M201', 4, 2),
('F301', 5, 3);


INSERT INTO Curators (Name, Surname) VALUES
('Ольга', 'Поликарпова'),
('Марина', 'Петренко'),
('Сергей', 'Сидоров');


INSERT INTO GroupsCurators (CuratorId, GroupId) VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO Teachers (Name, Surname, Salary) VALUES
('Samantha', 'Adams', 5000),
('John', 'Doe', 4500),
('Anna', 'Smith', 4000);


INSERT INTO Subjects (Name) VALUES
('Теория баз данных'),
('Программирование'),
('Математика');


INSERT INTO Lectures (LectureRoom, SubjectId, TeacherId) VALUES
('B103', 1, 1),
('A201', 2, 2), 
('C101', 3, 3);


INSERT INTO GroupsLectures (GroupId, LectureId) VALUES
(1, 1), 
(1, 2), 
(2, 2), 
(3, 3); 





      --1
SELECT Teachers.Surname, Groups.Name
FROM Teachers, Groups;
      --2
SELECT Name 
FROM Faculties
WHERE Financing < 
(
    SELECT SUM(Financing2)
    FROM Departments2
    WHERE Departments2.FacultyId = Faculties.Financing
);
      --3
SELECT Curators.Surname, Groups.Name
FROM GroupsCurators
JOIN Curators ON GroupsCurators.CuratorId = Curators.Id
JOIN Groups ON GroupsCurators.GroupId = Groups.Id;
      --4
SELECT Teachers.Surname
FROM Teachers
JOIN Lectures ON Lectures.TeacherId = Teachers.Id
JOIN GroupsLectures ON GroupsLectures.LectureId = Lectures.Id
JOIN Groups ON Groups.Id = GroupsLectures.GroupId
WHERE Groups.Name = 'P107';
      --5
SELECT Teachers.Surname, Faculties.Name
FROM Teachers
JOIN Lectures ON Lectures.TeacherId = Teachers.Id
JOIN GroupsLectures ON GroupsLectures.LectureId = Lectures.Id
JOIN Groups ON Groups.Id = GroupsLectures.GroupId
JOIN Departments2 ON Departments2.Id = Groups.DepartmentId
JOIN Faculties ON Faculties.Id = Departments2.FacultyId;
       --6
SELECT Departments2.Name, Groups.Name
FROM Departments2
JOIN Groups ON Groups.DepartmentId = Departments2.Id;
       --7
SELECT Subjects.Name
FROM Subjects
JOIN Lectures ON Lectures.SubjectId = Subjects.Id
JOIN Teachers ON Teachers.Id = Lectures.TeacherId
WHERE Teachers.Name = 'Samantha'
AND Teachers.Surname = 'Adams';
      --8
SELECT Departments2.Name
FROM Departments2
JOIN Groups ON Groups.DepartmentId = Departments2.Id
JOIN GroupsLectures ON GroupsLectures.GroupId = Groups.Id
JOIN Lectures ON Lectures.Id = GroupsLectures.LectureId
JOIN Subjects ON Subjects.Id = Lectures.SubjectId
WHERE Subjects.Name = 'Теория баз данных';
      --9
SELECT Groups.Name
FROM Groups
JOIN Departments2 ON Departments2.Id = Groups.DepartmentId
JOIN Faculties ON Faculties.Id = Departments2.FacultyId
WHERE Faculties.Name = 'Компьютерные науки';
      --10
SELECT Groups.Name, Faculties.Name
FROM Groups
JOIN Departments2 ON Departments2.Id = Groups.DepartmentId
JOIN Faculties ON Faculties.Id = Departments2.FacultyId
WHERE Groups.Year = 5;
      --11
SELECT Teachers.Surname, Subjects.Name, Groups.Name
FROM Teachers
JOIN Lectures ON Lectures.TeacherId = Teachers.Id
JOIN Subjects ON Subjects.Id = Lectures.SubjectId
JOIN GroupsLectures ON GroupsLectures.LectureId = Lectures.Id
JOIN Groups ON Groups.Id = GroupsLectures.GroupId
WHERE Lectures.LectureRoom = 'B103';



