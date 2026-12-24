
# Customer Support Operations Analytics

**Prepared by Shalisha Broaddus**

## Project Overview

This project demonstrates an end-to-end data analytics workflow using PostgreSQL and Tableau to evaluate customer support operations, identify service delivery gaps, and develop data-driven business recommendations.

## Business Objectives

- Evaluate customer support ticket volume and workload distribution.
- Measure ticket completion rates and resolution times.
- Assess Service Level Agreement (SLA) compliance.
- Identify opportunities to improve operational performance.

## Tools and Technologies

- PostgreSQL
- pgAdmin
- SQL
- Tableau Public
- GitHub
- CSV and Markdown

## Technical Skills Demonstrated

- Data profiling and exploratory analysis
- Data cleaning and standardization
- Duplicate record identification and removal
- Missing value handling
- SQL window functions and subqueries
- Conditional aggregation
- Data quality validation
- KPI development
- Dashboard development and data visualization
- Business reporting and recommendations

## Data Preparation

The original synthetic dataset contained 1,258 customer support ticket records. Data profiling identified several quality issues that were addressed before analysis.

- Removed 8 duplicate records.
- Addressed missing ticket categories and technician values.
- Corrected 3 negative completion time values.
- Standardized inconsistent categorical values.
- Validated SLA calculations against recorded completion times and deadlines.

The final validated dataset contains 1,250 unique tickets.

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Tickets | 1,250 |
| Completed Tickets | 1,151 |
| Escalated Tickets | 99 |
| Completion Rate | 92.08% |
| Average Completion Time | 8.94 hours |
| Completed Ticket SLA Compliance | 87.92% |

## Key Business Findings

- Network tickets represent the largest workload category, accounting for 22.40% of total ticket volume.
- Hardware tickets have the longest average completion time at 15.50 hours.
- Critical-priority tickets have the lowest SLA compliance rate at 53.09%.
- High-priority tickets have an SLA compliance rate of 74.55%.
- Low-priority tickets achieve the highest SLA compliance rate at 99.59%.

## Business Recommendations

1. Investigate Critical-priority SLA failures.
2. Review High-priority ticket resolution processes.
3. Investigate Hardware ticket resolution delays.
4. Evaluate Network support demand and resource requirements.

## Interactive Tableau Dashboard

[View the Customer Support Operations Dashboard](https://public.tableau.com/app/profile/shalisha.broaddus7758/viz/customer_support_operations_dashboard/CustomerSupportOperationsDashboard)

The dashboard presents operational KPIs, ticket workload distribution, average completion times, and SLA compliance by priority.

## Project Structure

| Directory | Description |
|---|---|
| [data](data/) | Original and cleaned datasets |
| [sql](sql/) | Data profiling, cleaning, validation, and business analysis scripts |
| [documentation](documentation/) | Business analysis report and recommendations |
| [tableau](tableau/) | Tableau packaged workbook |

## Business Analysis Report

[Read the full business analysis report](documentation/business_analysis_report.md)

## Data Limitations

This project uses a synthetic dataset for portfolio and professional development purposes. Findings demonstrate analytical methodology rather than actual company performance.

Individual technician productivity was excluded because sufficient availability and working-hour data were not provided. Identified performance gaps represent opportunities for further investigation rather than confirmed root causes.

## Author

**Shalisha Broaddus**

Data Analytics and Information Technology Portfolio
