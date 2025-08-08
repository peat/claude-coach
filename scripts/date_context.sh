#\!/bin/bash
# Generate date context for coaching sessions

echo "=== DATE CONTEXT ==="
echo "Today: $(date '+%A, %Y-%m-%d at %I:%M %p %Z')"
echo ""
echo "Next 14 days:"
for i in {1..14}; do
    printf "  %-10s %s\n" "$(date -d "+$i days" '+%a %b %d:')" "$(date -d "+$i days" '+%Y-%m-%d')"
done
echo ""
echo "Previous 7 days:"
for i in {7..1}; do
    printf "  %-10s %s\n" "$(date -d "-$i days" '+%a %b %d:')" "$(date -d "-$i days" '+%Y-%m-%d')"
done
echo ""
echo "Quick conversions:"
echo "  next monday: $(date -d 'next monday' '+%Y-%m-%d')"
echo "  next friday: $(date -d 'next friday' '+%Y-%m-%d')"
echo "  in 1 week: $(date -d '1 week' '+%Y-%m-%d')"
echo "  in 2 weeks: $(date -d '2 weeks' '+%Y-%m-%d')"
echo "  in 1 month: $(date -d '1 month' '+%Y-%m-%d')"
