-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

SELECT company_id, COUNT(*) as open_complaints,
       RANK() OVER (ORDER BY COUNT(*) DESC) as complaint_rank
FROM complaints WHERE status = 'OPEN' GROUP BY company_id;

SELECT date_received, COUNT(*) as daily_count,
       SUM(COUNT(*)) OVER (ORDER BY date_received) as running_total
FROM complaints GROUP BY date_received;

SELECT complaint_id, date_received, response_deadline,
       LAG(response_deadline, 1) OVER (ORDER BY date_received) as prev_deadline
FROM complaints;
