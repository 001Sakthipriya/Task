
CREATE DATABASE Student;
USE Student


CREATE TABLE dbo.Students
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Mobile NVARCHAR(10) NOT NULL,
    Gender NVARCHAR(10) NOT NULL,
    Email NVARCHAR(150) NOT NULL,
    Address NVARCHAR(500) NULL,
    DOB DATE NOT NULL,
    Class NVARCHAR(50) NOT NULL,
    FatherName NVARCHAR(100) NOT NULL,
    MotherName NVARCHAR(100) NOT NULL
);


SELECT * FROM Students
CREATE PROCEDURE dbo.sp_InsertStudent
    @Name NVARCHAR(100),
    @Mobile NVARCHAR(10),
    @Gender NVARCHAR(10),
    @Email NVARCHAR(150),
    @Address NVARCHAR(500),
    @DOB DATE,
    @Class NVARCHAR(50),
    @FatherName NVARCHAR(100),
    @MotherName NVARCHAR(100)
AS
BEGIN
    INSERT INTO dbo.Students (Name, Mobile, Gender, Email, Address, DOB, Class, FatherName, MotherName)
    VALUES (@Name, @Mobile, @Gender, @Email, @Address, @DOB, @Class, @FatherName, @MotherName);

    SELECT SCOPE_IDENTITY() AS NewId;
END

CREATE PROCEDURE dbo.sp_GetAllStudents
AS
BEGIN
    SELECT * FROM dbo.Students ORDER BY Id DESC;
END


-- Get by id
CREATE PROCEDURE dbo.sp_GetStudentById
    @Id INT
AS
BEGIN
    SELECT * FROM dbo.Students WHERE Id = @Id;
END


CREATE PROCEDURE dbo.sp_UpdateStudent
    @Id INT,
    @Name NVARCHAR(100),
    @Mobile NVARCHAR(10),
    @Gender NVARCHAR(10),
    @Email NVARCHAR(150),
    @Address NVARCHAR(500),
    @DOB DATE,
    @Class NVARCHAR(50),
    @FatherName NVARCHAR(100),
    @MotherName NVARCHAR(100)
AS
BEGIN
    UPDATE dbo.Students
    SET Name=@Name, Mobile=@Mobile, Gender=@Gender, Email=@Email, Address=@Address, DOB=@DOB, Class=@Class, FatherName=@FatherName, MotherName=@MotherName
    WHERE Id=@Id;
END


CREATE PROCEDURE dbo.sp_DeleteStudent
    @Id INT
AS
BEGIN
    DELETE FROM dbo.Students WHERE Id = @Id;
END
