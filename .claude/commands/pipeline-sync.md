# Pipeline Sync Command

Verify pipeline.yaml matches recent session notes (source of truth).

## Purpose

Session notes are the authoritative record of all business activities. This command ensures pipeline.yaml accurately reflects what was discussed and decided in coaching sessions.

## Instructions

1. **SEARCH RECENT SESSIONS**
   - Scan last 7 days of session files (sessions/YYYY-MM-DD_session.md)
   - Look for mentions of:
     - Company/opportunity names from pipeline.yaml
     - Key contacts mentioned in pipeline
     - Terms like "proposal", "qualified", "closed", "on hold"
     - Dollar amounts and deal values
     - Next steps and follow-up dates

2. **COMPARE WITH PIPELINE**
   For each opportunity in pipeline.yaml:
   - Find most recent session mention
   - Compare session notes with pipeline data
   - Flag discrepancies:
     - Stage changes mentioned but not updated
     - Next actions completed but still showing as pending
     - New information in sessions not reflected in pipeline
     - Opportunities marked stale/dead in sessions but active in pipeline

3. **IDENTIFY MISSING OPPORTUNITIES**
   - Look for new companies/contacts in sessions not yet in pipeline
   - Flag potential opportunities mentioned but not tracked

4. **GENERATE SYNC REPORT**
   Show discrepancies in clear format:
   ```
   ## SYNC ISSUES FOUND
   
   ### Foobar.com
   📝 Session (2025-08-01): "CTPO meeting on Tuesday"
   ⚠️ Pipeline: No mention of meeting date
   ✏️ Suggested update: Add to notes field
   
   ### John Doe
   📝 Session (2025-07-31): "sent package offer, exploring company funding"
   ⚠️ Pipeline: Still shows as "qualified" not "proposal"
   ✏️ Suggested update: Change stage to "proposal"
   ```

5. **SUGGEST UPDATES**
   - List all recommended changes
   - Ask user to confirm before updating
   - Update pipeline.yaml with approved changes
   - Update last_session_mention dates

## Search Patterns

Look for these patterns in session notes:
- "[Company] call completed"
- "sent proposal to [Name]"
- "[Company] - [stage/status]"
- "follow up with [Name] on [date]"
- "$[amount] engagement"
- "closed", "won", "lost", "on hold", "stale"
- "next steps with [Company]"

## Best Practices

- Run after each coaching session
- Pay attention to subtle status changes in conversation
- When in doubt, ask for clarification
- Keep opportunity names consistent between files
- Update last_session_mention even if nothing else changed
