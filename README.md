# Customer Support Operations Analysis

## Dashboard preview

![Dashboard preview](dashboard_preview.png)

![Monthly complaint volume](monthly_volume.png)

![Complaints by channel](by_channel.png)

## Key findings

- Total complaints: 2,224
- Backlog (Open plus Pending): 23.2 percent
- Channel split: 50.3 percent Customer Care Call vs 49.7 percent Internet
- Top theme: internet speed and connectivity, 647 complaints

## Problem
A telecom support operation needs to know complaint volume by month and channel, resolution status mix, geographic hotspots, and the main complaint themes, so staffing and quality efforts can be targeted.

## Data source
Real public data: Comcast Telecom Consumer Complaints, mirrored on GitHub at https://github.com/kuhimans/Comcast-Telecom-Consumer-Complaints-Analysis . Direct CSV used: https://raw.githubusercontent.com/kuhimans/Comcast-Telecom-Consumer-Complaints-Analysis/master/Comcast_telecom_complaints_data.csv . Note on licence: the mirror repository does not state an explicit licence, so this project credits the source, uses the data for portfolio analysis only, and does not claim ownership. Original complaints are consumer filings about Comcast services in 2015.

## Tools
Python (pandas, matplotlib, openpyxl), SQL, Excel.

## Method
Loaded 2,224 complaint records, 4 Jan 2015 to 6 Dec 2015, across 43 states and 928 cities. Parsed dates, trimmed text fields, grouped by month, channel, status and state. Complaint themes use transparent keyword matching on the complaint title, so a ticket can match more than one theme.

## Detailed findings (computed from the data)
- Total complaints: 2,224. Peak month: June 2015 with 1,046 complaints, 47.0 percent of the year total in this dataset, which suggests either a service incident period or a data collection change. This needs operational context before acting.
- Channel split is almost even: Customer Care Call 1,119 tickets (50.3 percent), Internet 1,105 tickets (49.7 percent).
- Status mix: Solved 973 (43.8 percent), Closed 734 (33.0 percent), Open 363 (16.3 percent), Pending 154 (6.9 percent). Open plus Pending is 517 tickets, 23.2 percent, the backlog to clear first.
- Top state: Georgia with 288 complaints.
- Top keyword theme: internet speed and connectivity, matching 647 complaint titles.
- 9.1 percent of complaints were filed on behalf of someone else.

## Limitations
No response time, resolution time, agent, AHT or CSAT fields exist in this dataset, so SLA and satisfaction analysis is not possible from this source. Status is a snapshot, not a timeline.

## Files
- monthly_summary.csv, channel_summary.csv, status_summary.csv
- dashboard_preview.png, monthly_volume.png, by_channel.png
- support_operations_dashboard.xlsx (KPI, monthly, channel, status, state and theme sheets with charts)
- queries.sql (10 business questions)
- kpis.json

## How to run
1. Download the CSV from the direct link above into data/comcast_complaints.csv.
2. Install pandas, matplotlib, openpyxl.
3. Run the shared build script from the parent projects folder: python build_projects.py
