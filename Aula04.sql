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

select concat(last_name,' trabalha no cargo ',job_id,' e ganha R$ ',salary,' por mês.'
) AS 'Apresentação do Funcionário'
from employees;

select concat(job_title,': de R$ ',min_salary,' ate R$ ',max_salary
) as 'Faixa Salarial'
from jobs;

select concat(job_title,': de R$ ',min_salary,' até R$ ',max_salary
) AS 'Faixa Salarial'
from jobs;

select distinct department_id from employees;

select distinct job_id from employees;

select distinct department_id, job_id from employees;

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