-- Q1
select dept_name , count(*)
from worker w inner join department d on w.dept_id = d.id
group by dept_name;

-- Q2
select First_Name, Last_Name, Title, AFFECTED_FROM
from Worker w inner join Title T on w.worker_id =T.worker_ref_id
    inner join designation d on d.id = t.designation_id
where first_name ='Malik' and Last_name='Zain'
order by T.Affected_from DESC;

-- Q3
select dept_name, sum(salary) 
from worker w inner join department D on w.dept_id=D.id
where D.dept_name = 'Admin'
group by dept_name

-- Q4
select First_name, last_name, salary, 
    CASE WHEN dept_name is null THEN 'No Department'
    ELSE dept_name
    END
from worker w left join department D on w.dept_id=D.id;

-- Q5
select first_name, last_name, convert(date,joining_date) as joining_date, datediff(year, joining_date, getdate()) as years
from worker;

-- Q6
select * from worker;
select * from department;

-- Q7
select worker_id, first_name, last_name, joining_date
from worker w left join title t on w.worker_id = t.worker_ref_id
left join department d on d.id = w.dept_id
where t.worker_ref_id is null and d.id is null;

-- Q8
select dept_name, max(salary)
from department d inner join worker w on d.id = w.dept_id
group by dept_name;

-- q9

select distinct first_name, last_name, 
    (select top 1 d3.title 
        from Title t3 inner join designation d3 on t3.designation_id = d3.id
     where t3.worker_ref_id = w.worker_id order by t3.affected_from desc ) as Title ,
    (select top 1 affected_from from Title t2
     where t2.worker_ref_id = w.worker_id order by t2.affected_from desc ) as affected_from
from worker w inner join title tx on w.worker_id = tx.worker_ref_id;


-- q10
select dept_name
from department d left join worker w on d.id = w.dept_id
where w.dept_id is null;

select distinct w1.first_name, w1.last_name from worker w1 inner join worker w2 on w1.joining_date = w2.joining_date and w1.worker_id <> w2.worker_id;

-- q11
select distinct w.first_name, w.last_name, 
	convert(date, w.joining_date) joining_date1
from worker w inner join worker w2 
    on convert(date,w.joining_date ) = convert(date, w2.joining_date)
	and w.WORKER_ID <> w2.WORKER_ID
order by joining_date1 desc;

--q 12
select first_name, last_name, joining_date
from worker w left join bonus b 
    on w.worker_id = b.worker_ref_id
where b.worker_ref_id is null
order by first_name,last_name;


--q13
select FIRST_NAME,LAST_NAME, DEPT_NAME as Department, SALARY
from worker w  inner join department d on w.DEPT_ID = d.id
where salary > (select avg(salary) from worker w2 where w2.dept_id = w.dept_id)

-- q14
select first_name, last_name, sum(isnull(bonus_amount,0))
from worker w left join bonus b on w.worker_id = b.worker_ref_id
group by first_name, last_name
order by sum(isnull(bonus_amount,0)) desc;


--q15
select first_name, dept_name as department, year(bonus_date) as bonus_year, count(worker_ref_id) as no_of_bonuses
from department join worker on department.id = worker.dept_id 
inner join bonus on worker.worker_id = bonus.worker_ref_id 
group by first_name, dept_name, year(bonus_date)
having count(worker_ref_id) > 1;

--q16
select first_name, last_name, dept_name, salary
from worker w inner join Department d on w.DEPT_ID = d.ID
where salary = (select top 1 salary from (
	select distinct top 2 salary from worker order by salary desc) X 
	order by salary asc);

select first_name, last_name, dept_name, sum(bonus_amount) as total_bonus_amount 
from department inner join worker on department.id = worker.dept_id 
inner join bonus on worker.worker_id = bonus.worker_ref_id 
where bonus.worker_ref_id in ( (select worker_ref_id from bonus where year(bonus_date) = 2017) 
								except
							(select worker_ref_id from bonus where year(bonus_date) = 2018))
group by first_name, last_name, dept_name;

-- q17
select w.first_name, w.last_name, d.dept_name, sum(bonus_amount) as total_bonus_amount
from worker w inner join Department d on w.DEPT_ID = d.id
	inner join Bonus B on b.WORKER_REF_ID = w.WORKER_ID
	inner join (select WORKER_REF_ID from bonus 
				where datepart(year,bonus_date) = 2017) Bonus17
		ON w.WORKER_ID = Bonus17.WORKER_REF_ID
	left join (select Worker_ref_id from bonus
				where DATEPART(year,bonus_date) = 2018) Bonus18
			ON W.WORKER_ID = Bonus18.WORKER_REF_ID
where Bonus18.WORKER_REF_ID is null
group by w.FIRST_NAME,w.LAST_NAME,d.DEPT_NAME