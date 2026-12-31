# Backlog status note

Checked totals from this project: 2,224 complaints in total.

| Status | Complaints | Share of total |
| --- | ---: | ---: |
| Solved | 973 | 43.8 percent |
| Closed | 734 | 33.0 percent |
| Open | 363 | 16.3 percent |
| Pending | 154 | 6.9 percent |

## What this means

- Solved plus Closed is 1,707 complaints, which is 76.8 percent of the total.
- Open plus Pending is 517 complaints, which is 23.2 percent of the total. This is the backlog to clear first.
- Inside the backlog, Open is 363 of 517, which is 70.2 percent. Pending is 154 of 517, which is 29.8 percent.
- So the first operational question is simple: why are 363 complaints still Open, and are they waiting on the company, on the customer, or on a process step with no owner?
- A useful next cut, if the raw data is reloaded, is backlog by month and by channel. Old Open complaints matter more than recent Open complaints, because age shows where follow-up has stalled.

## SQL used for this check

```sql
SELECT
    status,
    COUNT(*) AS complaints,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_percent
FROM complaints
GROUP BY status
ORDER BY
    CASE status
        WHEN 'Solved' THEN 1
        WHEN 'Closed' THEN 2
        WHEN 'Open' THEN 3
        WHEN 'Pending' THEN 4
        ELSE 5
    END;
```

The CASE in ORDER BY puts statuses in business order, not alphabetical order. SUM(COUNT(*)) OVER () puts the grand total on every row, so each share uses the same denominator, 2,224.

## Caveat

Status in this dataset is a snapshot, not a timeline. There are no response time, resolution time, agent, AHT or CSAT fields, so this note cannot say how long the backlog waited or whether any SLA was missed. It only sizes the backlog and shows where to look first.

Source: Comcast Telecom Consumer Complaints, mirrored on GitHub and credited in the project README. Consumer filings about Comcast services in 2015, used for portfolio analysis only.
