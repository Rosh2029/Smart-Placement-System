CREATE TABLE Students(
    student_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    usn VARCHAR2(20),
    email VARCHAR2(50),
    phone VARCHAR2(15),
    department VARCHAR2(30),
    cgpa NUMBER(3,2)
);

CREATE TABLE Skills (
    skill_id NUMBER PRIMARY KEY,
    skill_name VARCHAR2(50) UNIQUE NOT NULL
);

CREATE TABLE Companies(
    company_id NUMBER PRIMARY KEY,
    company_name VARCHAR2(50),
    package_lpa NUMBER(5,2),
    location VARCHAR2(50)
);

CREATE TABLE Placement_Details(
    detail_id NUMBER PRIMARY KEY,
    company_id NUMBER,
    required_cgpa NUMBER(3,2),
    required_skill VARCHAR2(50),
    detail_date DATE,
    description VARCHAR2(100),
    FOREIGN KEY(company_id) REFERENCES Companies(company_id)
);

CREATE TABLE Certifications (
    certification_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    certificate_name VARCHAR2(100),
    provider VARCHAR2(100),

    CONSTRAINT fk_cert_student
    FOREIGN KEY (student_id)
    REFERENCES Students(student_id)
);

CREATE TABLE Applications(
    application_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    detail_id NUMBER,
    status VARCHAR2(20),
    applied_on DATE,
    FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(detail_id) REFERENCES Placement_Details(detail_id)
);

CREATE TABLE Mock_Test_Scores(
    score_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    aptitude_score NUMBER,
    coding_score NUMBER,
    test_date DATE,
    FOREIGN KEY(student_id) REFERENCES Students(student_id)
);

CREATE TABLE Student_Skills (
    student_skill_id NUMBER PRIMARY KEY,
    student_id NUMBER,
    skill_id NUMBER,
    skill_level VARCHAR2(20),

    CONSTRAINT fk_ss_student
    FOREIGN KEY (student_id)
    REFERENCES Students(student_id),

    CONSTRAINT fk_ss_skill
    FOREIGN KEY (skill_id)
    REFERENCES Skills(skill_id)
);

INSERT INTO Students VALUES (101,'Roshini','1BI23CS001','roshini@gmail.com','9876543210','CSE',8.50);

INSERT INTO Students VALUES (102,'Ananya','1BI23CS002','ananya@gmail.com','9876543211','CSE',7.80);

INSERT INTO Students VALUES (103,'Rahul','1BI23CS003','rahul@gmail.com','9876543212','ISE',8.10);

INSERT INTO Students VALUES (104,'Kiran','1BI23CS004','kiran@gmail.com','9876543213','ECE',6.90);

INSERT INTO Students VALUES (105,'Sneha','1BI23CS005','sneha@gmail.com','9876543214','CSE',9.00);


INSERT INTO Skills VALUES (1,'Python');

INSERT INTO Skills VALUES (2,'SQL');

INSERT INTO Skills VALUES (3,'Java');

INSERT INTO Skills VALUES (4,'Data Analytics');

INSERT INTO Skills VALUES (5,'Web Development');
select*from skills;

INSERT INTO Companies VALUES (1,'Infosys',5.50,'Bangalore');

INSERT INTO Companies VALUES (2,'TCS',4.50,'Hyderabad');

INSERT INTO Companies VALUES (3,'Wipro',4.20,'Chennai');

INSERT INTO Companies VALUES (4,'Accenture',6.00,'Bangalore');

INSERT INTO Companies VALUES (5,'Capgemini',5.00,'Pune');

INSERT INTO Placement_Details
VALUES (201,1,7.00,'Python',
TO_DATE('15-06-2026','DD-MM-YYYY'),
'Software Developer');

INSERT INTO Placement_Details
VALUES (202,2,6.50,'Java',
TO_DATE('20-06-2026','DD-MM-YYYY'),
'Programmer Analyst');

INSERT INTO Placement_Details
VALUES (203,3,7.50,'SQL',
TO_DATE('25-06-2026','DD-MM-YYYY'),
'Database Associate');

INSERT INTO Placement_Details
VALUES (204,4,8.00,'Data Analytics',
TO_DATE('28-06-2026','DD-MM-YYYY'),
'Data Analyst');

INSERT INTO Placement_Details
VALUES (205,5,6.80,'Web Development',
TO_DATE('30-06-2026','DD-MM-YYYY'),
'Web Developer');

INSERT INTO Mock_Test_Scores
VALUES (1,101,85,90,SYSDATE);

INSERT INTO Mock_Test_Scores
VALUES (2,102,75,80,SYSDATE);

INSERT INTO Mock_Test_Scores
VALUES (3,103,65,70,SYSDATE);

INSERT INTO Mock_Test_Scores
VALUES (4,104,55,60,SYSDATE);

INSERT INTO Mock_Test_Scores
VALUES (5,105,95,92,SYSDATE);

INSERT INTO Certifications
VALUES (1,101,'Python Programming','Coursera');

INSERT INTO Certifications
VALUES (2,102,'Java Fundamentals','Udemy');

INSERT INTO Certifications
VALUES (3,103,'SQL Basics','Oracle');

INSERT INTO Certifications
VALUES (4,104,'Web Development','NPTEL');

INSERT INTO Certifications
VALUES (5,105,'Data Analytics','Coursera');

INSERT INTO Student_Skills VALUES (1,101,1,'Advanced');

INSERT INTO Student_Skills VALUES (2,102,3,'Intermediate');

INSERT INTO Student_Skills VALUES (3,103,2,'Advanced');

INSERT INTO Student_Skills VALUES (4,104,5,'Intermediate');

INSERT INTO Student_Skills VALUES (5,105,4,'Advanced');

COMMIT;

CREATE OR REPLACE TRIGGER check_eligibility
BEFORE INSERT ON Applications
FOR EACH ROW

DECLARE
    v_cgpa NUMBER;
    v_aptitude NUMBER;
    v_required NUMBER;

BEGIN

    SELECT cgpa
    INTO v_cgpa
    FROM Students
    WHERE student_id = :NEW.student_id;

    SELECT aptitude_score
    INTO v_aptitude
    FROM Mock_Test_Scores
    WHERE student_id = :NEW.student_id;

    SELECT required_cgpa
    INTO v_required
    FROM Placement_Details
    WHERE detail_id = :NEW.detail_id;

    IF v_cgpa >= v_required
       AND v_aptitude >= 70 THEN

       :NEW.status := 'Eligible';

    ELSE

       :NEW.status := 'Rejected';

    END IF;

END;
/
SET SERVEROUTPUT ON;
INSERT INTO Applications
(application_id,student_id,detail_id,status,applied_on)
VALUES
(1,101,201,NULL,SYSDATE);

INSERT INTO Applications
(application_id,student_id,detail_id,status,applied_on)
VALUES
(2,102,201,NULL,SYSDATE);
SELECT * FROM Applications;

CREATE OR REPLACE PROCEDURE GetStudentCount
AS
    total_students NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO total_students
    FROM Students;

    DBMS_OUTPUT.PUT_LINE('Total Students = ' || total_students);
END;
/
SET SERVEROUTPUT ON;
EXEC GetStudentCount;

CREATE OR REPLACE PROCEDURE DisplayStudents
IS
    CURSOR c1 IS
        SELECT student_id, name
        FROM Students;

    v_id Students.student_id%TYPE;
    v_name Students.name%TYPE;

BEGIN
    OPEN c1;

    LOOP
        FETCH c1 INTO v_id, v_name;
        EXIT WHEN c1%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(v_id || ' ' || v_name);
    END LOOP;

    CLOSE c1;
END;
/

SELECT * FROM Students;
SELECT * FROM Skills;
SELECT * FROM Student_Skills;
SELECT * FROM Companies;
SELECT * FROM Placement_Details;
SELECT * FROM Applications;
SELECT * FROM Certifications;
SELECT * FROM Mock_Test_Scores;