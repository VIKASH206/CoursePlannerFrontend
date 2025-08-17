<%@ include file="/WEB-INF/jsp/includes/header.jsp" %>

<h3>Calendar</h3>
<div id="calendar"></div>

<script>
document.addEventListener('DOMContentLoaded', () => {
  authGuard();
  const calendarEl = document.getElementById('calendar');
  const calendar = new FullCalendar.Calendar(calendarEl, {
    initialView: 'dayGridMonth',
    height: 650,
    events: async (info, successCallback, failureCallback) => {
      try {
        const events = await apiFetch('/api/calendar/events');
        // map backend events to FullCalendar format
        successCallback((events || []).map(e => ({
          id: e.id,
          title: e.title,
          start: e.start,
          end: e.end,
          extendedProps: e
        })));
      } catch (err) {
        console.error(err); failureCallback(err);
      }
    },
    eventClick: (info) => {
      alert('Event: ' + info.event.title + '\n' + info.event.start);
    }
  });
  calendar.render();
});
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jsp" %>
