# Review Pipeline Command

Comprehensive pipeline review with daily actions, stats, and revenue forecasting.

## Instructions

1. **TODAY'S PRIORITIES** (Show First!)
   - List all overdue actions (highlight in red/urgent)
   - List today's required actions
   - Show opportunities missing next_action_date

2. **PIPELINE HEALTH STATISTICS**
   Calculate for ACTIVE opportunities only (exclude closed_won, closed_lost, stale):
   - Total active opportunities count
   - Total pipeline value
   - Weighted pipeline value (Σ value × probability)
   - Breakdown by stage with counts and values
   - Average days in current stage

3. **MONTHLY REVENUE FORECAST**
   Based on est_close_date and probability:
   - This month: Expected revenue (Σ value × probability)
   - Next 3 months: Monthly breakdown
   - Opportunities missing est_close_date

4. **DETAILED OPPORTUNITY REVIEW**
   For each active opportunity, show:
   - All current details in readable format
   - Days since last_session_mention (flag if >7 days)
   - Highlight any missing required fields
   - Flag stale opportunities (no progress 30+ days)

5. **SYNC CHECK**
   - Note which opportunities haven't been mentioned in recent sessions
   - Suggest running /pipeline-sync if discrepancies suspected

6. **UPDATE PROCESS**
   - Ask about updates for each opportunity
   - Track what changed
   - Update pipeline.yaml
   - Show summary of changes

## Display Format

```
## TODAY'S ACTIONS (2025-08-02)
⚠️ OVERDUE:
- [Opportunity]: [Action] (due [date] - X days overdue)

📅 DUE TODAY:
- [Opportunity]: [Action]

## PIPELINE SUMMARY
Active Opportunities: X
Total Value: $XXX,XXX
Weighted Value: $XXX,XXX (adjusted by probability)

BY STAGE:
- Lead: X opportunities ($XXX,XXX)
- Qualified: X opportunities ($XXX,XXX)
- Proposal: X opportunities ($XXX,XXX)

## REVENUE FORECAST
August 2025: $XX,XXX expected
September 2025: $XX,XXX expected
October 2025: $XX,XXX expected

## OPPORTUNITY DETAILS
[Show each with days since last session mention]
```