/// Pure day-selection rules for the "Bible in a year" plan.
///
/// Kept free of storage and widgets so the rules can be unit tested directly.
/// Days are 1-based; [releasedDays] is how many the calendar has unlocked.
library;

/// The first released day that hasn't been finished — where "continue" goes.
///
/// Days may be finished out of order, so this scans rather than assuming all
/// days below the finished count are done.
int nextUnreadDay(Set<int> completed, int releasedDays) {
  for (var day = 1; day <= releasedDays; day++) {
    if (!completed.contains(day)) return day;
  }
  // Everything released is finished; the latest released day is "now".
  return releasedDays;
}

/// How many released days are still unfinished (the catch-up backlog).
int unreadCount(Set<int> completed, int releasedDays) {
  var count = 0;
  for (var day = 1; day <= releasedDays; day++) {
    if (!completed.contains(day)) count++;
  }
  return count;
}

/// True when [day] falls inside the released window.
bool isDayReleased(int day, int releasedDays) =>
    day >= 1 && day <= releasedDays;
