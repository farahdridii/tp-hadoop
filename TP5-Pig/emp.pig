-- Charger les employés
emp = LOAD '/app/emp.txt' USING PigStorage(',')
      AS (id:int, name:chararray, dep:chararray, job:chararray, loc:chararray);
DUMP emp;

-- Nom et poste
emp_names_job = FOREACH emp GENERATE name, job;
DUMP emp_names_job;

-- Employés à Chicago
emp_chicago = FILTER emp BY loc == 'CHICAGO';
DUMP emp_chicago;

-- Tri par identifiant décroissant
sorted_emp = ORDER emp BY id DESC;
DUMP sorted_emp;

-- Groupement par département
emp_dept = GROUP emp BY dep;
DUMP emp_dept;

-- Nombre d'employés par département
dept_count = FOREACH emp_dept GENERATE group AS dep, COUNT(emp) AS nb;
DUMP dept_count;

STORE dept_count INTO '/app/out';
