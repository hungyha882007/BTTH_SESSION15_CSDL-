-- tạo database 
CREATE DATABASE StudentManagement;

USE StudentManagement;
-- tạo bảng 
-- bảng students 

CREATE TABLE students(
student_id varchar(5) primary key ,
full_name varchar(50) not null ,
total_debt decimal(10,2) default 0 
);

-- bảng sujects 
CREATE TABLE sujects(
suject_id varchar(5) primary key ,
suject_name varchar(50) not null ,
credits int check (credits > 0) 
);

-- bảng grades
CREATE TABLE grades(
student_id varchar (5) primary key ,
suject_id varchar(5) primary key ,
score decimal (4,2) ,
foreign key(student_id)  references students(student_id),
foreign key(subject_id) references subjects(subject_id)

);

-- bảng grades_log
CREATE TABLE grades_log (
log_id int primary key auto_increment , 
student_id varchar(5) ,
old_score decimal (4,2) ,
new_score decimal (4,2) ,
change_date datetime default current_timestamp,
foreign key(student_id) references students (student_id) 
);

-- câu 1 
// DELIMITER 
CREATE TRIGGER tg_check_score 
BEFORE INSERT   
ON gardes 
FOR EACH ROW  
BEGIN  
    IF  new.score < 0 THEN  
    set new.score = 0 ;
    END IF  ; 
    IF new.score > 10 THEN  
    set new.score = 10 ;
    END IF  ;
	
END  // 
DELIMITER ; 

-- câu 3 
DELIMITER //

CREATE TRIGGER tg_log_grade_update
AFTER UPDATE 
ON grades
FOR EACH ROW
BEGIN

    INSERT INTO grade_log(
        student_id,
        old_score,
        new_score,
        change_date
    )
    VALUES(
        OLD.student_id,
        OLD.score,
        NEW.score,
        NOW()
    );

END //

DELIMITER ;

-- dữ liệu mẫu 
INSERT INTO students
VALUES
('SV01', 'Nguyen Van A', 7000000);

INSERT INTO subjects
VALUES
('MH01', 'Database', 3);

-- test câu 1 
INSERT INTO grades
VALUES
('SV01', 'MH01', 15);

-- test câu 3 
UPDATE grades
SET score = 8
WHERE student_id = 'SV01'
AND subject_id = 'MH01';





