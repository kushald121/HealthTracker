<%@ page import="com.selfcare.model.Entry" %>
<%@ page session="true" %>
<%
  Entry e = (Entry) request.getAttribute("entry");
  if (e == null) { response.sendRedirect("dashboard.jsp"); return; }
%>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Edit Entry</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <div class="container">
    <h2>Edit Entry</h2>
    <form action="entry" method="post">
      <input type="hidden" name="action" value="update" />
      <input type="hidden" name="id" value="<%= e.getId() %>" />
      <label>Date</label>
      <input type="date" name="entry_date" value="<%= e.getEntryDate() %>" required />
      <label>Water intake (ml)</label>
      <input type="number" name="water_intake_ml" value="<%= e.getWaterIntakeMl() %>" />
      <label>Sleep (hours)</label>
      <input type="number" step="0.1" name="sleep_hours" value="<%= e.getSleepHours() %>" />
      <label>Exercise (minutes)</label>
      <input type="number" name="exercise_minutes" value="<%= e.getExerciseMinutes() %>" />
      <label>Meditation (minutes)</label>
      <input type="number" name="meditation_minutes" value="<%= e.getMeditationMinutes() %>" />
      <label>Mood</label>
      <input type="text" name="mood" value="<%= e.getMood() %>" />
      <label>Notes</label>
      <textarea name="notes"><%= e.getNotes() == null ? "" : e.getNotes() %></textarea>
      <button type="submit">Update</button>
    </form>
    <a href="dashboard.jsp">Back</a>
  </div>
</body>
</html>
