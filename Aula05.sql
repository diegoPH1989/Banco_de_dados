select * from hr.employees;

select department_name,location_id from departments;

select job_id,job_title,max_salary from jobs;

select job_title,max_salary,job_id from jobs;

select first_name,last_name,email,phone_number from employees;

select last_name,salary,salary+500 from employees;

select last_name,salary,salary*12 from employees;

select last_name,salary,salary*12+1000,salary*(12+1000) from employees;

select last_name,job_id,salary,commission_pct,(salary*12*commission_pct) from employees;

select last_name"Sobrenome",salary"Salario Mensal",salary*12"Salario Anual" from employees;

select concat(first_name,space(1),last_name, " ( E-mail: ",email,")"
 )AS Identificacao
from employees;

select concat( last_name,"Trabalha no Cargo",job_id,"e ganha R$" ,salary "por mês") 
AS "Apresentação do funcionario"
from employees;

select concat(job_title," : de R$ ", min_salary, " até R$ ", max_salary) AS " Faixa Salarial"
from jobs;

select distinct department_id
from employees;

select distinct job_id
from employees;

select distinct department_id, job_id 
from employees;

select
    concat(last_name, ', ', first_name) AS 'Funcionário',
    job_id AS 'Cargo',
    salary AS 'Salário Mensal',
    salary * 12 AS 'Salário Anual',
    (salary * 12 * commission_pct) AS 'Comissão Anual',
    ((salary * 12) + (salary * 12 * commission_pct)) AS 'Remuneração Anual Total'
from employees;

select
    concat(last_name, ', ', first_name) AS 'Funcionário',
    job_id AS 'Cargo',
    salary AS 'Salário Mensal',
    salary * 12 AS 'Salário Anual',
    (salary * 12 * IFNULL(commission_pct, 0)) AS 'Comissão Anual',
    ((salary * 12) + (salary * 12 * IFNULL(commission_pct, 0))) AS 'Remuneração Anual Total'
from employees;

SELECT e.last_name,
       j.job_title,
       d.department_name
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN jobs j
    ON e.job_id = j.job_id;
    
    SELECT e.last_name,
       d.department_name,
       l.location_id
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN locations l
    ON d.location_id = l.location_id;
    
    SELECT d.department_name,
       e.last_name
FROM departments d
LEFT JOIN employees e
    ON d.department_id = e.department_id;
    
    SELECT CONCAT(e.first_name, ' ', e.last_name) AS funcionario,
       CONCAT(m.first_name, ' ', m.last_name) AS chefe
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id;
    
SELECT 	e.last_name,
		e.salary,
        j.min_salary,
        j.max_salary
FROM employees e
Join jobs j
on e.salary
BETWEEN j.min_salary and j.max_salary;