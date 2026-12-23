-- Support operations: 10 business questions (table: complaints)
-- Q1 Total complaints and date range
SELECT COUNT(*) AS tickets, MIN(date) AS first_date, MAX(date) AS last_date FROM complaints;
-- Q2 Monthly volume trend
SELECT DATE_FORMAT(date,'%Y-%m') AS month, COUNT(*) AS tickets FROM complaints GROUP BY month ORDER BY month;
-- Q3 Channel mix with share
SELECT received_via, COUNT(*) AS tickets, 100*COUNT(*)/SUM(COUNT(*)) OVER () AS share_pct FROM complaints GROUP BY received_via ORDER BY tickets DESC;
-- Q4 Status mix and backlog
SELECT status, COUNT(*) AS tickets FROM complaints GROUP BY status ORDER BY tickets DESC;
-- Q5 Backlog share (Open plus Pending)
SELECT 100*AVG(status IN ('Open','Pending')) AS backlog_pct FROM complaints;
-- Q6 Top 10 states
SELECT state, COUNT(*) AS tickets FROM complaints GROUP BY state ORDER BY tickets DESC LIMIT 10;
-- Q7 Top 10 cities
SELECT city, state, COUNT(*) AS tickets FROM complaints GROUP BY city, state ORDER BY tickets DESC LIMIT 10;
-- Q8 Channel by status percentage
SELECT received_via, status, COUNT(*) AS tickets, 100*COUNT(*)/SUM(COUNT(*)) OVER (PARTITION BY received_via) AS pct_in_channel FROM complaints GROUP BY received_via, status;
-- Q9 Internet speed theme volume
SELECT COUNT(*) AS speed_tickets FROM complaints WHERE LOWER(complaint) LIKE '%speed%' OR LOWER(complaint) LIKE '%internet%';
-- Q10 Filed on behalf share by channel
SELECT received_via, 100*AVG(on_behalf='Yes') AS on_behalf_pct FROM complaints GROUP BY received_via;
