CREATE database	quanlysinhvien;
use quanlysinhvien;
CREATE TABLE Class(
         ClassID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
          ClassName VARCHAR(60) NOT NULL,
          StartDate DATE NOT NULL,
          Status BIT
);
CREATE TABLE Student(
          StudentId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
          StudentName VARCHAR(30) NOT NULL,
          Address VARCHAR(50),
          Phone VARCHAR(20) ,
          Status BIT,
          ClassId INT NOT NULL,
          FOREIGN KEY (ClassId) REFERENCES Class (ClassID)
);
CREATE TABLE Subject(
         SubId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
         SubName VARCHAR(30) NOT NULL,
         Credit TINYINT NOT NULL DEFAULT 1 CHECK ( Credit >= 1 ),
         Status BIT DEFAULT 1
);
CREATE TABLE Mark(
        MarkId INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
        SubId INT NOT NULL,
        StudentId INT NOT NULL,
        Mark FLOAT DEFAULT 0 CHECK ( Mark BETWEEN 0 AND 100),
        ExamTimes TINYINT DEFAULT 1,
        UNIQUE (SubId, StudentId),
        FOREIGN KEY (SubId) REFERENCES Subject (SubId),
        FOREIGN KEY (StudentId) REFERENCES Student (StudentId)
 );
 insert into Class (ClassName,StartDate,Status)
 values ('A1','2008-12-20',1),
	   ('A2','2008-12-22',1),
       ('B3','2008-5-11',0);
insert into `Student` (StudentName,Address,Phone,Status,ClassID)
values
	('Hung','Ha noi','0912113113',1,1),
    ('Hoa', 'Hai phong',null, 1,1),
    ('Manh','HCM','0123123123',0,2)
;
insert into `Subject` (Subname, Credit, Status) 
values
	('CF',5,1),
    ('C',6,1),
    ('HDJ',5,1),
	('RDBMS',10,1);
insert into `Mark` (SubID, StudentID,Mark,ExamTimes ) 
values
	(1,1,8,1),
    (1,2,10,2),
    (2,1,12,1);
select * from `Mark`;
select * from `student`;
select * from `student` 
where status = true;
select * from `Subject` 
where credit < 10;
select S.studentID , S.StudentName, C.ClassName
from Student S 
join Class C 
on S.ClassID = C.ClassID
where C.ClassName = 'A1';
select S.StudentID , S.StudentName, Sub.SubName, M.Mark
from Student S 
join Mark M 
on S.studentID = M.StudentID 
join `Subject` Sub 
on Sub.SubID = M.SubID
where Sub.SubName = 'CF';
select *
from Student 
where  StudentName like 'h%';
select * from Class 
where MONTH(StartDate) = 12;
select * from `Subject` 
where credit > 3 and credit <= 5;

update Student
set ClassID = 2 
where  StudentName = 'Hung' and StudentID = 1 ;
select StudentName , subname , mark 
from student S 
join mark M 
join subject 
order by M.mark desc , S.studentName asc;