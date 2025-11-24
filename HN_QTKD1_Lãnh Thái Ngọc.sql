-- Tạo cơ sở dữ liệu mới 
create database StudentScoreManagement;
use StudentScoreManagement;

-- Tạo bảng student 
create table student (
	StudentId VARCHAR(10) primary key,
    FullName VARCHAR(100) not null,
    DateOfBirth DATE,
    Gender ENUM('Nam', 'Nu') default('Nam'),
    Email VARCHAR(100) unique
);

-- Tạo bảng subjects
create table subjects(
	SubjectId VARCHAR(10) primary key,
    SubjectName VARCHAR(100) not null,
    Credit INT not null
);

-- Tạo bảng result
create table result (
	StudentId VARCHAR(10), 
    foreign key (studentid) references student(studentid),
    SubjectId VARCHAR(10), 
    foreign key (subjectid) references subjects(subjectid),
    Score DECIMAL(4, 2),
    primary key (subjectid,studentid)
);

-- PHẦN 2: THÊM DỮ LIỆU 
-- thêm dữ liệu vào bảng student
insert into student
values 
('SV001', 'Nguyen Van A', '2000-01-15', 'Nam', 'a.nguyen@email.com'),
('SV002', 'Tran Thi B', '2001-05-20', 'Nu', 'b.tran@email.com'),
('SV003', 'Le Van C', '1999-11-02', 'Nam', 'c.le@email.com'),
('SV004', 'Pham Thi D', '2002-03-10', 'Nu', 'd.pham@email.com'),
('SV005', 'Hoang Van E', '2000-08-25', 'Nam', 'e.hoang@email.com');

-- thêm dữ liệu vào bảng subjects
insert into subjects 
values 
('MH01', 'Co So Du Lieu', 3),
('MH02', 'Lap Trinh Java', 4),
('MH03', 'Lap Trinh Web', 3);

-- thêm dữ liệu vào bảng result 
insert into result
values
('SV001', 'MH01', 8.5),
('SV001', 'MH02', 7.0),
('SV002', 'MH01', 9.0),
('SV002', 'MH02', 6.5),
('SV003', 'MH01', 5.5),
('SV003', 'MH03', 8.0),
('SV004', 'MH02', 4.0);

-- Sửa tên môn học có mã 'MH01' thành 'Co So Du Lieu Nang Cao'.
        update subjects
        set subjectname = 'Co So Du Lieu Nang Cao'
        where subjectid = 'MH01';
        
-- Cập nhật điểm thi của sinh viên có mã 'SV004' trong môn 'MH02' thành 5.5.
        update result
        set score = 5.5
        where studentid = 'SV004' and subjectid = 'MH02';
        
-- Xóa kết quả thi của sinh viên có mã 'SV001' và mã môn 'MH02' khỏi bảng Result.
        delete from result
        where studentid = 'SV001' and SubjectId = 'MH02';


-- PHẦN 3: TRUY VẤN DỮ LIỆU 
-- 1. Lấy toàn bộ thông tin sinh viên có giới tính là 'Nu'
select Studentid, Fullname, Dateofbirth, Gender, Email
from Student
where Gender = 'Nu';

-- 2. Lấy danh sách các môn học có số tín chỉ >= 4
select Subjectid, Subjectname, Credit
from Subject
where Credit >= 4;

-- 3. Lấy danh sách kết quả thi của môn 'MH01', sắp xếp theo điểm giảm dần
select StudentId, SubjectId, Score
from Result
where SubjectId = 'MH01'
order by Score desc;

-- 4. Lấy tất cả thông tin của sinh viên có họ là "Nguyen"
select *
from Student
where FullName like 'Nguyen%';

-- 5. Lấy danh sách kết quả thi có điểm từ 8.0 đến 10.0
select StudentId, SubjectId, Score
from Result
where Score between 8.0 and 10.0;

-- 6. Lấy 3 sinh viên đầu tiên theo ngày sinh tăng dần
select *
from Student
order by DateOfBirth asc
limit 3;

-- Câu 5: TRUY VẤN NÂNG CAO 
-- 1. Thống kê số lượng sinh viên theo từng giới tính
select Gender, COUNT(*) as Amount
from Student
group by Gender;




