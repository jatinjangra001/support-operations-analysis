# Monthly volume note: most complaints sit in April to June 2015

Checked on 28 Dec 2026 against monthly_summary.csv in this repo. The 12 monthly counts add up to 2,224, which matches the project total in the README.

| Month | Tickets | Share of year (percent) |
| --- | ---: | ---: |
| 2015-01 | 55 | 2.5 |
| 2015-02 | 59 | 2.7 |
| 2015-03 | 45 | 2.0 |
| 2015-04 | 375 | 16.9 |
| 2015-05 | 317 | 14.3 |
| 2015-06 | 1,046 | 47.0 |
| 2015-07 | 49 | 2.2 |
| 2015-08 | 67 | 3.0 |
| 2015-09 | 55 | 2.5 |
| 2015-10 | 53 | 2.4 |
| 2015-11 | 38 | 1.7 |
| 2015-12 | 65 | 2.9 |

## What this shows

- April to June together hold 1,738 of 2,224 complaints, which is 78.1 percent of the year in this dataset.
- June alone has 1,046 complaints, 47.0 percent of the total and about 2.8 times April, the next biggest month.
- The other nine months add up to only 486 complaints, an average of 54 a month. The median month is 57 tickets, while the mean is about 185, so the mean is pulled up hard by June.
- For staffing, the median month is the safer picture of a normal month here. Planning from the yearly mean would overstate normal demand by more than three times.

## Caveat

This shape may reflect how the complaints were collected, not only real customer demand. The README already flags this for June. Before acting on it, an analyst should ask whether a service incident, a publicity push, or a data collection change explains April to June. December also ends on 6 Dec 2015 in this dataset, so December is a partial month.

## SQL to reproduce the shares

```sql
SELECT
  DATE_FORMAT(date, '%Y-%m') AS month,
  COUNT(*) AS tickets,
  ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM complaints
GROUP BY month
ORDER BY month;
```

SUM(COUNT(*)) OVER () gives the grand total on every row, so each month can be divided by the same total without a second query.

Source: Comcast Telecom Consumer Complaints, credited in the README. Numbers computed from monthly_summary.csv in this repo.
