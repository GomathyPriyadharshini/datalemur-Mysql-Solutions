--Problem Statement:
--Companies often perform salary analyses to ensure fair compensation practices. One useful analysis is to check if there are any employees earning more than their direct managers.

--As a HR Analyst, you're asked to identify all employees who earn more than their direct managers. The result should include the employee's ID and name.

-- Pattern: Self Join
-- Technique: INNER JOIN with salary comparison between an employee and their direct manager.
-- Time complexity idea: O(n) expected with efficient indexing on employee_id and manager_id; the join may take O(n²) without suitable indexing.

--Solution:

SELECT E1.employee_id,
       E1.name AS employee_name
FROM employee E1
INNER JOIN employee E2
    ON E1.manager_id = E2.employee_id
   AND E1.salary > E2.salary;
