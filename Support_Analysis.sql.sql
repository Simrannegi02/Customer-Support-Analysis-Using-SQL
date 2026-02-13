-- Support Ticket Analysis Project
-- Database: PostgreSQL
-- Author: Simran Negi

--1. Create Agents Table
CREATE TABLE agents (
    agent_id SERIAL PRIMARY KEY,
    agent_name VARCHAR(50),
    team VARCHAR(20),
    experience_year INT);


--2. Create Support Tickets Table
CREATE TABLE support_tickets (
    ticket_id SERIAL PRIMARY KEY,
    customer_id INT,
    issue_type VARCHAR(50),
    created_date DATE,
    resolved_date DATE,
    status VARCHAR(20),
    csat_score INT,
    sla_hours INT,agent_id INT REFERENCES agents(agent_id));


--3. Insert Sample Agent Data
INSERT INTO agents (agent_name, team, experience_year) VALUES
('Rahul','L1',2),
('Priya','L2',4),
('Neha','L1',1),
('Supriya','L2',6),
('Karan','L1',3);

SELECT * FROM agents;

INSERT INTO support_tickets
(customer_id, issue_type, created_date, resolved_date, status, csat_score, sla_hours, agent_id)
VALUES
(105,'Login Issue','2024-01-08','2024-01-09','Closed',4,24,1),
(106,'Payment Failure','2024-01-09','2024-01-11','Closed',3,48,2),
(107,'App Bug','2024-01-10',NULL,'Open',NULL,24,3),
(108,'Refund Request','2024-01-11','2024-01-13','Closed',5,48,4),
(109,'Membership Query','2024-01-12','2024-01-13','Closed',4,24,5),
(110,'Login Issue','2024-01-13','2024-01-14','Closed',5,24,1),
(111,'Payment Failure','2024-01-14','2024-01-16','Closed',2,48,2),
(112,'App Bug','2024-01-15','2024-01-17','Closed',3,48,3),
(113,'Refund Request','2024-01-16',NULL,'Open',NULL,24,4),
(114,'Membership Query','2024-01-17','2024-01-18','Closed',4,24,5),
(115,'Login Issue','2024-02-01','2024-02-02','Closed',5,24,1),
(116,'Payment Failure','2024-02-02','2024-02-04','Closed',4,48,2),
(117,'App Bug','2024-02-03','2024-02-05','Closed',3,48,3),
(118,'Refund Request','2024-02-04','2024-02-06','Closed',5,48,4),
(119,'Membership Query','2024-02-05',NULL,'Open',NULL,24,5),
(120,'Login Issue','2024-02-06','2024-02-07','Closed',4,24,1),
(121,'Payment Failure','2024-02-07','2024-02-09','Closed',5,48,2),
(122,'App Bug','2024-02-08','2024-02-10','Closed',2,48,3),
(123,'Refund Request','2024-02-09','2024-02-12','Closed',3,72,4),
(124,'Membership Query','2024-02-10','2024-02-11','Closed',5,24,5),
(125,'Login Issue','2024-02-12',NULL,'Open',NULL,24,1),
(126,'Payment Failure','2024-02-13','2024-02-15','Closed',4,48,2),
(127,'App Bug','2024-02-14','2024-02-16','Closed',5,48,3),
(128,'Refund Request','2024-02-15','2024-02-18','Closed',3,72,4),
(129,'Membership Query','2024-02-16','2024-02-17','Closed',4,24,5),
(130,'Login Issue','2024-03-01','2024-03-02','Closed',5,24,1),
(131,'Payment Failure','2024-03-02','2024-03-04','Closed',3,48,2),
(132,'App Bug','2024-03-03','2024-03-06','Closed',4,72,3),
(133,'Refund Request','2024-03-04',NULL,'Open',NULL,48,4),
(134,'Membership Query','2024-03-05','2024-03-06','Closed',5,24,5),
(135,'Login Issue','2024-03-06','2024-03-07','Closed',4,24,1),
(136,'Payment Failure','2024-03-07','2024-03-09','Closed',5,48,2),
(137,'App Bug','2024-03-08','2024-03-10','Closed',3,48,3),
(138,'Refund Request','2024-03-09','2024-03-11','Closed',4,48,4),
(139,'Membership Query','2024-03-10','2024-03-12','Closed',5,48,5),
(140,'Login Issue','2024-03-11',NULL,'Open',NULL,24,1),
(141,'Payment Failure','2024-03-12','2024-03-14','Closed',4,48,2),
(142,'App Bug','2024-03-13','2024-03-15','Closed',5,48,3),
(143,'Refund Request','2024-03-14','2024-03-17','Closed',3,72,4),
(144,'Membership Query','2024-03-15','2024-03-16','Closed',4,24,5),
(145,'Login Issue','2024-03-16','2024-03-17','Closed',5,24,1),
(146,'Payment Failure','2024-03-17','2024-03-19','Closed',2,48,2),
(147,'App Bug','2024-03-18','2024-03-20','Closed',4,48,3),
(148,'Refund Request','2024-03-19','2024-03-21','Closed',5,48,4),
(149,'Membership Query','2024-03-20','2024-03-22','Closed',4,48,5);

SELECT * FROM support_tickets;
--4. Analysis Queries
--Total Tickets
SELECT COUNT(*) FROM support_tickets;

SELECT COUNT(*) FROM support_tickets
GROUP BY status;


--5.Issue Type Distribution
SELECT issue_type, COUNT(*) AS total
FROM support_tickets
GROUP BY issue_type
ORDER BY total DESC;


--6.Average Resolution Time (Days)
SELECT
AVG(resolved_date - created_date) AS avg_resolution_days
FROM support_tickets
WHERE status = 'Closed';


--7.SLA Compliance Percentage
SELECT
ROUND(
    SUM(
        CASE
            WHEN (resolved_date - created_date) * 24 <= sla_hours
            THEN 1
            ELSE 0
        END
    ) * 100.0 / COUNT(*),
2
) AS sla_compliance_percentage
FROM support_tickets
WHERE status = 'Closed';


--8.Overall Average CSAT Score
SELECT
ROUND(AVG(csat_score),2) AS avg_csat
FROM support_tickets
WHERE status = 'Closed';

--9.Agent Workload Distribution
 SELECT
agent_id,
COUNT(*) AS total_tickets
FROM support_tickets
GROUP BY agent_id
ORDER BY total_tickets DESC;

--10.Agent-wise Average CSAT
SELECT
agent_id,
ROUND(AVG(csat_score),2) AS avg_csat
FROM support_tickets
WHERE status = 'Closed'
GROUP BY agent_id
ORDER BY avg_csat DESC;


--11.Agent Ranking Based on CSAT
SELECT
agent_id,
ROUND(AVG(csat_score),2) AS avg_csat,
RANK() OVER (ORDER BY AVG(csat_score) DESC) AS rank
FROM support_tickets
WHERE status = 'Closed'
GROUP BY agent_id;


--12.Monthly Ticket Volume Trend
SELECT
DATE_TRUNC('month', created_date) AS month,
COUNT(*) AS total_tickets
FROM support_tickets
GROUP BY month
ORDER BY month;


--13.Monthly Average CSAT Trend
SELECT
DATE_TRUNC('month', created_date) AS month,
ROUND(AVG(csat_score),2) AS avg_csat
FROM support_tickets
WHERE status = 'Closed'
GROUP BY month
ORDER BY month;

--14.Issue -wise  Average CSAT Trend
SELECT
issue_type,
ROUND(AVG(csat_score),2) AS avg_csat
FROM support_tickets
WHERE status = 'Closed'
GROUP BY issue_type
ORDER BY avg_csat ASC;

