<%@ page import="java.util.*,com.selfcare.model.Entry,com.selfcare.model.Goal,com.selfcare.model.Streak" %>
<%@ page session="true" %>
<%
  Integer userId = (Integer) session.getAttribute("userId");
  String userName = (String) session.getAttribute("userName");
  if (userId == null) {
    response.sendRedirect("login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - SelfCare Tracker</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌱</text></svg>">
</head>
<body>
    <nav class="navbar">
        <div class="container flex justify-between align-center">
            <a href="dashboard.jsp" class="navbar-brand">🌱 SelfCare Tracker</a>
            <ul class="navbar-nav flex align-center">
                <li><a href="dashboard.jsp" class="nav-link active">Overview</a></li>
                <li><a href="goals.jsp" class="nav-link">Goals</a></li>
                <li><a href="analytics.jsp" class="nav-link">Analytics</a></li>
                <li><a href="reminders.jsp" class="nav-link">Reminders</a></li>
            </ul>
            <div class="flex align-center gap-md">
                <span class="text-secondary">Hello, <%= userName %></span>
                <button id="theme-toggle" class="theme-toggle" title="Toggle theme">🌙</button>
                <a href="auth?action=logout" class="btn btn-outline btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <main>
        <div class="container" style="padding-top: var(--spacing-xl);">
            <!-- Welcome Section -->
            <div class="row gap-lg" style="margin-bottom: var(--spacing-2xl);">
                <div class="col-8">
                    <div class="card">
                        <div class="card-body">
                            <h1 style="margin-bottom: var(--spacing-sm);">Welcome back, <%= userName %>! 😊</h1>
                            <p class="text-secondary">Here's your wellness journey at a glance. Keep up the great work!</p>
                            
                            <!-- Quick Actions -->
                            <div class="flex gap-md" style="margin-top: var(--spacing-lg);">
                                <a href="addEntry.jsp" class="btn btn-primary">
                                    <span>➕</span> Add Today's Entry
                                </a>
                                <a href="goals.jsp" class="btn btn-secondary">
                                    <span>🎯</span> Manage Goals
                                </a>
                                <a href="analytics.jsp" class="btn btn-info">
                                    <span>📊</span> View Analytics
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <h3>Today's Wellness Score</h3>
                            <canvas class="progress-chart" width="120" height="120" 
                                    data-value="75" data-target="100" data-label="Overall">
                            </canvas>
                            <p class="text-muted">Based on your recent activities</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Stats Overview -->
            <div class="row gap-lg" style="margin-bottom: var(--spacing-2xl);">
                <div class="col-3">
                    <div class="card stat-card">
                        <div class="stat-number">7</div>
                        <div class="stat-label">Current Streak</div>
                        <div class="streak-indicator">
                            <span>🔥</span> Days
                        </div>
                    </div>
                </div>
                
                <div class="col-3">
                    <div class="card stat-card">
                        <div class="stat-number">15</div>
                        <div class="stat-label">Active Goals</div>
                        <div class="badge badge-success">3 completed this week</div>
                    </div>
                </div>
                
                <div class="col-3">
                    <div class="card stat-card">
                        <div class="stat-number">1,850</div>
                        <div class="stat-label">Water Today (ml)</div>
                        <div class="progress">
                            <div class="progress-bar" style="width: 85%;"></div>
                        </div>
                    </div>
                </div>
                
                <div class="col-3">
                    <div class="card stat-card">
                        <div class="stat-number">7.5</div>
                        <div class="stat-label">Sleep Last Night (hrs)</div>
                        <div class="badge badge-success">Good</div>
                    </div>
                </div>
            </div>

            <!-- Recent Entries -->
            <div class="row gap-lg">
                <div class="col-8">
                    <div class="card">
                        <div class="card-header flex justify-between align-center">
                            <h3>Recent Entries</h3>
                            <a href="addEntry.jsp" class="btn btn-primary btn-sm">Add Entry</a>
                        </div>
                        <div class="card-body" style="padding: 0;">
                            <%
                              List<Entry> entries = (List<Entry>) request.getAttribute("entries");
                              if (entries == null) {
                                com.selfcare.dao.EntryDAO dao = new com.selfcare.dao.EntryDAO();
                                entries = com.selfcare.dao.EntryDAO.getEntriesForUser(userId);
                                // Limit to recent 5 entries for dashboard
                                if (entries.size() > 5) {
                                  entries = entries.subList(0, 5);
                                }
                              }
                              if (entries.isEmpty()) {
                            %>
                                <div style="padding: 3rem; text-align: center;">
                                    <div style="font-size: 3rem; margin-bottom: var(--spacing-md); opacity: 0.5;">📋</div>
                                    <h4>No entries yet</h4>
                                    <p class="text-secondary">Start tracking your wellness journey by adding your first entry!</p>
                                    <a href="addEntry.jsp" class="btn btn-primary">Add Your First Entry</a>
                                </div>
                            <% } else { %>
                                <div class="table-responsive">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>Date</th>
                                                <th>Mood</th>
                                                <th>Water</th>
                                                <th>Sleep</th>
                                                <th>Exercise</th>
                                                <th>Wellness Score</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% for (Entry e : entries) { %>
                                                <tr>
                                                    <td><%= e.getEntryDate() %></td>
                                                    <td>
                                                        <span title="<%= e.getMoodDisplayName() %>">
                                                            <%= e.getMoodEmoji() %>
                                                        </span>
                                                    </td>
                                                    <td><%= e.getWaterIntakeMl() %>ml</td>
                                                    <td><%= String.format("%.1f", e.getSleepHours()) %>h</td>
                                                    <td><%= e.getExerciseMinutes() %>min</td>
                                                    <td>
                                                        <div class="badge badge-<%= e.getWellnessScore() >= 80 ? "success" : e.getWellnessScore() >= 60 ? "warning" : "danger" %>">
                                                            <%= String.format("%.0f%%", e.getWellnessScore()) %>
                                                        </div>
                                                    </td>
                                                    <td>
                                                        <div class="flex gap-sm">
                                                            <a href="entry?op=edit&id=<%= e.getId() %>" class="btn btn-secondary btn-sm">Edit</a>
                                                            <a href="entry?op=delete&id=<%= e.getId() %>" 
                                                               onclick="return confirm('Are you sure you want to delete this entry?')" 
                                                               class="btn btn-danger btn-sm">Delete</a>
                                                        </div>
                                                    </td>
                                                </tr>
                                            <% } %>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="card-footer text-center">
                                    <a href="entries.jsp" class="text-primary">View All Entries →</a>
                                </div>
                            <% } %>
                        </div>
                    </div>
                </div>
                
                <div class="col-4">
                    <!-- Active Streaks -->
                    <div class="card" style="margin-bottom: var(--spacing-lg);">
                        <div class="card-header">
                            <h3>Active Streaks 🔥</h3>
                        </div>
                        <div class="card-body">
                            <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-md);">
                                <div class="flex align-center gap-sm">
                                    <span>💧</span>
                                    <span>Water Intake</span>
                                </div>
                                <div class="streak-indicator">7 days</div>
                            </div>
                            
                            <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-md);">
                                <div class="flex align-center gap-sm">
                                    <span>🏃</span>
                                    <span>Exercise</span>
                                </div>
                                <div class="streak-indicator">3 days</div>
                            </div>
                            
                            <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-md);">
                                <div class="flex align-center gap-sm">
                                    <span>🧘</span>
                                    <span>Meditation</span>
                                </div>
                                <div class="streak-indicator">12 days</div>
                            </div>
                            
                            <div class="flex justify-between align-center">
                                <div class="flex align-center gap-sm">
                                    <span>📋</span>
                                    <span>Daily Entry</span>
                                </div>
                                <div class="streak-indicator">15 days</div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Quick Goals -->
                    <div class="card">
                        <div class="card-header flex justify-between align-center">
                            <h3>Today's Goals</h3>
                            <a href="goals.jsp" class="text-primary text-sm">View All</a>
                        </div>
                        <div class="card-body">
                            <div style="margin-bottom: var(--spacing-md);">
                                <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-xs);">
                                    <span class="text-sm">💧 Drink 2L Water</span>
                                    <span class="text-sm text-muted">1.8L / 2L</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-success" style="width: 90%;"></div>
                                </div>
                            </div>
                            
                            <div style="margin-bottom: var(--spacing-md);">
                                <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-xs);">
                                    <span class="text-sm">🏃 Exercise 30min</span>
                                    <span class="text-sm text-muted">20min / 30min</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-warning" style="width: 67%;"></div>
                                </div>
                            </div>
                            
                            <div>
                                <div class="flex justify-between align-center" style="margin-bottom: var(--spacing-xs);">
                                    <span class="text-sm">🧘 Meditate 10min</span>
                                    <span class="text-sm text-muted">0min / 10min</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar progress-bar-danger" style="width: 0%;"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="js/app.js"></script>
    <script>
        // Initialize dashboard charts and animations
        document.addEventListener('DOMContentLoaded', function() {
            // Animate stats on page load
            const statNumbers = document.querySelectorAll('.stat-number');
            statNumbers.forEach((stat, index) => {
                setTimeout(() => {
                    stat.style.transform = 'scale(1.1)';
                    setTimeout(() => {
                        stat.style.transform = 'scale(1)';
                    }, 200);
                }, index * 100);
            });
            
            // Auto-refresh wellness score every 30 seconds
            setInterval(function() {
                const progressCharts = document.querySelectorAll('.progress-chart');
                progressCharts.forEach(chart => {
                    // Simulate data update - in real app, fetch from server
                    const currentValue = parseFloat(chart.dataset.value);
                    const newValue = Math.min(currentValue + Math.random() * 5, 100);
                    chart.dataset.value = newValue;
                    
                    const data = {
                        value: newValue,
                        target: parseFloat(chart.dataset.target) || 100
                    };
                    const label = chart.dataset.label || '';
                    SelfCareTracker.ChartManager.createProgressChart(chart, data, label);
                });
            }, 30000);
        });
    </script>
</body>
</html>
