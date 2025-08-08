# Fix Dates Command

This command reviews the current coaching session file and converts all relative dates to the standard YYYY-MM-DD format.

## Instructions

1. Check today's date using the Bash date command
2. Read the current session file (sessions/YYYY-MM-DD_session.md based on today's date)
3. Identify all relative date references like:
   - "tomorrow", "next week", "this evening"
   - Day names like "Tuesday", "Thursday"
   - Phrases like "EOD", "morning", "afternoon"
   - Relative timeframes like "in 3 months"
4. Calculate the actual dates for each reference
5. Show a preview of all date conversions to be made
6. Update the file with proper YYYY-MM-DD format dates

## Example Conversions

- "Follow up tomorrow" → "Follow up (2025-08-03)"
- "Meeting next Tuesday" → "Meeting (2025-08-05)"
- "Check in EOD" → "Check in (2025-08-02)"
- "Review in 3 months" → "Review (2025-11-02)"

## Usage

Simply type `/fix-dates` during or after a coaching session to standardize all date formats in the current session notes.