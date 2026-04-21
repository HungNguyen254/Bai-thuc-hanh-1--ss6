create table Department (
	DeptId int primary key,
    DeptName varchar(255)
);
create table Employees(
	EmpId int primary key,
    EmpName varchar(255),
    DeptId int,
    foreign key (DeptId) references Department(DeptId)
 );
INSERT INTO Department (DeptId, DeptName) VALUES
(1, 'IT'),
(2, 'Sales'),
(3, 'Marketing');
INSERT INTO Employees (EmpId, EmpName, DeptId) VALUES
(101, 'Nguyễn Văn Tuấn', 1),
(102, 'Trần Mai Phương', 1),
(103, 'Lê Quốc Bảo', NULL);
Select *
from department
inner join employees
on department.deptid = employees.deptid;
Select *
from department
left join employees
on department.deptid = employees.deptid;
Select *
from department
right join employees
on department.deptid = employees.deptid;