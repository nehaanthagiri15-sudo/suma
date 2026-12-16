Create table lab_staff (
staff_id int Primary key,
dept_name varchar(30),
staff_name varchar(50),
performance_score int
);
Insert into lab_staff 
values
(101, 'sales', 'arjun', 95),
(102, 'sales', 'priya', 95),
(103, 'sales', 'rahul', 88),
(104, 'support', 'sneha', 92);
select * from lab_staff;
Select dept_name, staff_name, performance_score,
rank() over (partition by dept_name order by performance_score desc) as rnk,
dense_rank() over (partition by dept_name 
order by performance_score desc) as dense_rnk
FROM lab_staff;