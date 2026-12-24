# Customer Support Operational Performance Analysis

**Prepared by Shalisha Broaddus**

*Business analysis report | PostgreSQL | Synthetic dataset*

## 1. Business objective

Evaluate technical support operations to identify workload patterns, assess ticket completion and SLA compliance, and recommend opportunities to improve service delivery.

## 2. Executive summary

| Metric | Result |
|---|---:|
| Total tickets | 1,250 |
| Completion rate | 92.08% |
| Average completion time | 8.94 hrs |
| Completed ticket SLA compliance | 87.92% |
| Completed tickets | 1,151 |
| Escalated tickets | 99 |

High and Critical tickets have the fastest average completion times but the lowest SLA compliance. Network generates the highest operational demand, while Hardware requires the longest average completion time.

## 3. Key findings

### Operational demand

| Ticket type | Tickets | Share |
|---|---:|---:|
| Network | 280 | 22.40% |
| Account Access | 253 | 20.24% |
| Software | 215 | 17.20% |
| Hardware | 186 | 14.88% |
| Email | 165 | 13.20% |
| VPN | 144 | 11.52% |
| Unknown | 7 | 0.56% |

Network and Account Access collectively account for 42.64% of total ticket volume.

### Completion time

Hardware tickets average 15.50 hours to complete, compared with the overall completed-ticket average of 8.94 hours. This warrants investigation into potential resolution delays.

### SLA performance gaps

| Priority | Completed ticket SLA compliance |
|---|---:|
| Low | 99.59% |
| Medium | 94.56% |
| High | 74.55% |
| Critical | 53.09% |

Critical and High-priority tickets have the lowest completed-ticket SLA compliance rates despite faster average completion times than Medium and Low priorities.

## 4. Business recommendations

| Rank | Recommendation | Business justification |
|---|---|---|
| 1 | Investigate Critical SLA failures | 46.91% of completed Critical tickets missed SLA. |
| 2 | Review High-priority resolution processes | 25.45% of completed High-priority tickets missed SLA. |
| 3 | Investigate Hardware resolution delays | Highest average completion time: 15.50 hours. |
| 4 | Review Network support demand | Largest ticket category: 22.40% of volume. |

## 5. Data quality and limitations

- Removed eight duplicate records from 1,258 raw records.
- Standardized categorical values and corrected identified completion time errors.
- Validated all 1,151 completed ticket SLA outcomes against recorded hours and deadlines; zero discrepancies under the rule that completion at or before the deadline is compliant.
- Individual technician productivity analysis was excluded because availability and working-hour data were insufficient.
- The dataset is synthetic; findings demonstrate analytical methodology, not actual company performance.

## 6. Conclusion

Prioritize investigation of Critical and High-priority SLA failures, followed by Hardware resolution delays and Network support demand. The analysis identifies opportunities for improvement, not confirmed root causes.
