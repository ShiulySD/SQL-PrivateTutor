/*
					SQL Project Name : Private Tutors
					    Trainee Name : Shiuly Akter 
						  Trainee ID : 1286313    
							Batch ID : CS/PNTL-M/63/01 
*/
							------- DML --------

USE privatetutors
GO
INSERT INTO student VALUES
('Jiniya Jeba','01965376534','01687633455','jerin444@gmail.com'),
('Shirin Shila','01987645434','01726766538','shila22@gmail.com'),
('Ahmed Joni','01365434567','01726587765','joni99@gmail.com'),
('Nur Alom','01969976684','01875433455','alom111@gmail.com'),
('Kabita Islam','01965373355','01687746565','kabita543@gmail.com'),
('Keya Payel','01965376576','01882333455','keya865@gmail.com'),
('Monir Hossain','01725476544','01787633455','monir88@gmail.com'),
('Jannat Islam','01628376243','015633455','jannat55@gmail.com'),
('Ratri Islam','01715766765','01854333455','ratri123@gmail.com'),
('Priyoti Khan','01876476976','09877633455','nishi777@gmail.com')
GO
INSERT INTO Batch VALUES
(1,'Batch 1'),
(2,'Batch 2'),
(3,'Batch 3'),
(4,'Batch 4')
GO
INSERT INTO shifts VALUES
(1,'Morning'),
(2,'Afternoon'),
(3,'Evening')
GO
DECLARE @newid INT
EXEC InstLocations 'Dhaka', @newid OUTPUT
EXEC InstLocations 'Uttara', @newid OUTPUT
EXEC InstLocations 'Rampura', @newid OUTPUT
EXEC InstLocations 'Banani', @newid OUTPUT
EXEC InstLocations 'Dhanmondi',@newid OUTPUT
EXEC InstLocations 'Mirpur', @newid OUTPUT
EXEC InstLocations 'Gulshan', @newid OUTPUT
SELECT @newid
GO
EXEC UpdateLocation 7, 'Badda'
GO 
EXEC deleteLocation 7
GO
EXEC InstClassLevel 'A-level', 1 
EXEC InstClassLevel  'HSC', 2
EXEC InstClassLevel  'SSC', 3
EXEC InstClassLevel  'O-level', 4
GO
EXEC UpdateClassLevel 4, 'JSC'
GO
EXEC deleteClassLevel 4
GO
DECLARE @newid INT
EXEC InstTutor 'Abidur Rahman', '01950059848', '01705004848', 'Rahman@gmail.com' ,1, @newid OUTPUT
EXEC InstTutor 'Jerin Khan', '01811386745', NULL, 'Haque@gmail.com', 2, @newid OUTPUT
EXEC InstTutor 'Monir Hossain', '01785523222', '01578521234', NULL, 3, @newid OUTPUT
EXEC InstTutor 'Shirin Shila', '01755655723', '012254556588', NULL, 4, 4
SELECT @newid
GO

							----- Update procedure -----

EXEC UpdatetTutor 4, 'Sahidul Islam', 01775582671, NULL,NULL,4
GO

							 -----Delete procedure----- 

EXEC DeleteTutor 4
GO
EXEC Insttutorlocations 1,1
EXEC Insttutorlocations 2,2
EXEC Insttutorlocations 3,3
EXEC Insttutorlocations 4,1
EXEC Insttutorlocations 3,4
GO
EXEC Updatetutorlocations 3, 2
GO

EXEC deleteTutorLocations 4
GO

						-----Insert procedure----- 

EXEC InstSubjects 101, 'Mathematics'
EXEC InstSubjects 102, 'Physics'
EXEC InstSubjects 103, 'Chemistry'
EXEC InstSubjects 155, 'English'
EXEC InstSubjects 156, 'Biology'
GO
EXEC UpdateSubjects 155, 'Bangla'
GO
EXEC deleteSubjects 155
GO
EXEC InstTutorSubjects 1, 101
EXEC InstTutorSubjects 2, 102
EXEC InstTutorSubjects 3, 103
EXEC InstTutorSubjects 4, 103
GO
EXEC UpdateTutorSubjects 4, 102
GO
EXEC deleteTutorSubjects 4
GO
EXEC InstSubjectLimits 101, 3
EXEC InstSubjectLimits 102, 2
EXEC InstSubjectLimits 103, 2
EXEC InstSubjectLimits 121, 1
GO
EXEC UpdareSubjectLimits 101, 1
GO
EXEC deleteSubjectLimits 121
EXEC InstTutorSubjects 1, 101
EXEC InstTutorSubjects 2, 102
EXEC InstTutorSubjects 3, 103
EXEC InstTutorSubjects 4, 103
GO
EXEC UpdateTutorSubjects 4, 102
GO
EXEC deleteTutorSubjects 4
GO
EXEC InstSubjectLimits 101, 3
EXEC InstSubjectLimits 102, 2
EXEC InstSubjectLimits 103, 2
EXEC InstSubjectLimits 121, 1
GO
EXEC UpdareSubjectLimits 101, 1
GO
EXEC deleteSubjectLimits 121
GO

						----- User Defined Function -----

SELECT [dbo].[Functiontutor] ('Safique Khan')
GO
SELECT * FROM fnTutor()
GO

								----- View -----

SELECT * FROM vtutors 
GO

							----- Trigger[dbo].[Functiontutor] -----

EXEC InstTutorSubjects 2, 101
EXEC InstTutorSubjects 3, 101
EXEC InstTutorSubjects 2, 102
GO

/*
								------ Queries ------ 
*/

 -- 1 : Inner Join

SELECT t.Tutorname, lc.Locationname 'preferredlocation',  COALESCE (t.PrimaryContat, t.SecondaryContact)
AS Contact, s.Subjectname
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GO

--2 : specific loaction

SELECT t.Tutorname, lc.Locationname 'preferredlocation',  COALESCE (t.PrimaryContat, t.SecondaryContact)
AS Contact, s.Subjectname
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
WHERE lc.Locationname ='Dhanmondi'
GO

---3 : specific subject

SELECT t.Tutorname, lc.Locationname 'preferredlocation',  COALESCE (t.PrimaryContat, t.SecondaryContact) AS Contact, s.Subjectname
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
WHERE s.Subjectname ='Chemistry'
GO
--- 4 : Left outer Join

SELECT  s.Subjectname, t.Tutorname, t.PrimaryContat, t.SecondaryContact, t.Email, t.PreferredLevel
FROM  tutors  t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid 
RIGHT OUTER JOIN subjects s ON ts.Subjectid = s.Subjectid
GO

--- 5 : Same with CTE

WITH tscte AS
(
SELECT s.Subjectid, ts.Tutorid, s.Subjectname
FROM tutorsubjects ts 
RIGHT OUTER JOIN subjects s ON ts.Subjectid = s.Subjectid
)
SELECT tscte.Subjectname, t.Tutorname, t.PrimaryContat, t.SecondaryContact, t.PreferredLevel
FROM tutors t
RIGHT OUTER JOIN tscte ON t.Tutorid = tscte.Tutorid
GO

-- 6 : Left outer not matched only [No teachers yest for the subject]

SELECT  s.Subjectname, t.Tutorname, t.PrimaryContat, t.SecondaryContact, t.Email, t.PreferredLevel
FROM  tutors  t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid 
RIGHT OUTER JOIN subjects s ON ts.Subjectid = s.Subjectid
WHERE ts.Subjectid IS NULL
GO

--- 7 : same with sub-query [No teachers yest for the subject]

SELECT  s.Subjectname, t.Tutorname, t.PrimaryContat, t.SecondaryContact, t.Email, t.PreferredLevel
FROM  tutors  t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid 
RIGHT OUTER JOIN subjects s ON ts.Subjectid = s.Subjectid
WHERE t.Tutorid NOT IN (SELECT Tutorid FROM tutorsubjects)
GO

--- 8 : aggregate (location wise)

SELECT lc.Locationname, COUNT(*) 'tutorcount'
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GROUP BY lc.Locationname
GO

--- (subject wise)---

SELECT s.Subjectname, COUNT(*) 'tutorcount'
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GROUP BY s.Subjectname
GO

-- 9 : aggregate + having

SELECT lc.Locationname, COUNT(*) 'tutorcount'
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GROUP BY lc.Locationname
HAVING lc.Locationname = 'Dhanmondi'
GO
SELECT s.Subjectname, COUNT(*) 'tutorcount'
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GROUP BY s.Subjectname
HAVING s.Subjectname = 'Chemistry'
GO

--- 10 : Ranking Functions

SELECT lc.Locationname, COUNT(*)  OVER(ORDER BY lc.locationid) 'tutorcount',
ROW_NUMBER() OVER(ORDER BY lc.locationid) 'ROW #',
RANK() OVER(ORDER BY lc.locationid) 'RANK',
DENSE_RANK() OVER(ORDER BY lc.locationid) 'DENSE RANK',
NTILE(2) OVER(ORDER BY lc.locationid) 'NTILE 2'
FROM tutors t
INNER JOIN tutorsubjects ts ON t.Tutorid = ts.Tutorid
INNER JOIN subjects s ON ts.Subjectid = s.Subjectid
INNER JOIN classlevels l ON l.Levelid = t.PreferredLevel
INNER JOIN  tutorlocations tl ON t.Tutorid = t.Tutorid
INNER JOIN locations lc ON tl.Locationid =lc.Locationid
GO

--- 11 : SELECT CASE

SELECT Tutorid, Tutorname, PrimaryContat, 
CASE
	WHEN SecondaryContact IS NULL THEN 'NA'
	ELSE CAST(SecondaryContact AS VARCHAR)
END AS 'SecondaryContact', 
CASE
	WHEN Email IS NULL THEN 'NA'
	ELSE Email
END AS 'Email'
, PreferredLevel
FROM tutors
GO







