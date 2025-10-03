<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*,com.selfcare.model.Entry" %>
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
    <title>Add New Entry - SelfCare Tracker</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌱</text></svg>\">
</head>
<body>
    <nav class="navbar">
        <div class="container flex justify-between align-center">
            <a href="dashboard.jsp" class="navbar-brand">🌱 SelfCare Tracker</a>
            <ul class="navbar-nav flex align-center">
                <li><a href="dashboard.jsp" class="nav-link">Overview</a></li>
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
        <div class="container" style="padding-top: 2rem;">
            <div class="row gap-lg">
                <div class="col-8">
                    <div class="card">
                        <div class="card-header">
                            <h1>Add New Entry</h1>
                            <p class="text-secondary">Track your daily wellness activities</p>
                        </div>
                        <div class="card-body">
                            <% if(request.getAttribute("error") != null) { %>
                                <div class="alert alert-danger">
                                    ⚠ <%= request.getAttribute("error") %>
                                </div>
                            <% } %>

                            <form action="entry" method="post" id="entryForm" data-validate>
                                <input type="hidden" name="action" value="add" />
                                <div class="row gap-md">
                                    <div class="col-6">
                                        <div class="form-group">
                                            <label for="entryDate">📅 Date</label>
                                            <input type="date" id="entryDate" name="entryDate" required 
                                                   value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>"/>
                                        </div>
                                    </div>
                                </div>

                                <div class="row gap-md">
                                    <div class="col-6">
                                        <div class="form-group">
                                            <label for="waterIntake">💧 Water Intake (ml)</label>
                                            <input type="number" id="waterIntake" name="waterIntake" 
                                                   min="0" max="10000" placeholder="2000" value="0" />
                                            <small class="text-muted">Recommended: 2000ml per day</small>
                                        </div>
                                    </div>
                                    
                                    <div class="col-6">
                                        <div class="form-group">
                                            <label for="sleepHours">😴 Sleep Hours</label>
                                            <input type="number" id="sleepHours" name="sleepHours" 
                                                   min="0" max="24" step="0.5" placeholder="8.0" value="0" />
                                            <small class="text-muted">Recommended: 7-9 hours per night</small>
                                        </div>
                                    </div>
                                </div>

                                <div class="row gap-md">
                                    <div class="col-6">
                                        <div class="form-group">
                                            <label for="exerciseMinutes">🏃 Exercise (minutes)</label>
                                            <input type="number" id="exerciseMinutes" name="exerciseMinutes" 
                                                   min="0" max="1440" placeholder="30" value="0" />
                                            <small class="text-muted">Recommended: 30+ minutes per day</small>
                                        </div>
                                    </div>
                                    
                                    <div class="col-6">
                                        <div class="form-group">
                                            <label for="meditationMinutes">🧘 Meditation (minutes)</label>
                                            <input type="number" id="meditationMinutes" name="meditationMinutes" 
                                                   min="0" max="1440" placeholder="10" value="0" />
                                            <small class="text-muted">Even 5-10 minutes helps!</small>
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label>😊 How are you feeling today?</label>
                                    <div class="mood-selector">
                                        <div class="mood-option" data-mood="very_sad">
                                            <span class="mood-emoji">😢</span>
                                            <div>Very Sad</div>
                                        </div>
                                        <div class="mood-option" data-mood="sad">
                                            <span class="mood-emoji">😔</span>
                                            <div>Sad</div>
                                        </div>
                                        <div class="mood-option selected" data-mood="neutral">
                                            <span class="mood-emoji">😐</span>
                                            <div>Neutral</div>
                                        </div>
                                        <div class="mood-option" data-mood="happy">
                                            <span class="mood-emoji">😊</span>
                                            <div>Happy</div>
                                        </div>
                                        <div class="mood-option" data-mood="very_happy">
                                            <span class="mood-emoji">😄</span>
                                            <div>Very Happy</div>
                                        </div>
                                    </div>
                                    <input type="hidden" name="mood" value="neutral" />
                                </div>

                                <div class="row gap-md">
                                    <div class="col-4">
                                        <div class="form-group">
                                            <label for="energyLevel">⚡ Energy Level (1-10)</label>
                                            <input type="range" id="energyLevel" name="energyLevel" 
                                                   min="1" max="10" value="5" class="form-range" />
                                            <div class="flex justify-between text-sm text-muted">
                                                <span>Low</span><span>Medium</span><span>High</span>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="col-4">
                                        <div class="form-group">
                                            <label for="stressLevel">😰 Stress Level (1-10)</label>
                                            <input type="range" id="stressLevel" name="stressLevel" 
                                                   min="1" max="10" value="5" class="form-range" />
                                            <div class="flex justify-between text-sm text-muted">
                                                <span>Low</span><span>Medium</span><span>High</span>
                                            </div>
                                        </div>
                                    </div>
                                    
                                    <div class="col-4">
                                        <div class="form-group">
                                            <label for="productivityScore">🎯 Productivity (1-10)</label>
                                            <input type="range" id="productivityScore" name="productivityScore" 
                                                   min="1" max="10" value="5" class="form-range" />
                                            <div class="flex justify-between text-sm text-muted">
                                                <span>Low</span><span>Medium</span><span>High</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="notes">📝 Notes (optional)</label>
                                    <textarea id="notes" name="notes" rows="4" 
                                              placeholder="How was your day? Any observations or thoughts..."></textarea>
                                </div>

                                <div class="flex gap-md">
                                    <button type="submit" class="btn btn-primary btn-lg">Save Entry</button>
                                    <a href="dashboard.jsp" class="btn btn-secondary btn-lg">Cancel</a>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                
                <div class="col-4">
                    <!-- Quick Tips -->
                    <div class="card" style="margin-bottom: 1.5rem;">
                        <div class="card-header">
                            <h3>💡 Quick Tips</h3>
                        </div>
                        <div class="card-body">
                            <div class="alert alert-info" style="margin-bottom: 1rem;">
                                <strong>💧 Hydration:</strong> Aim for 8 glasses (2000ml) of water daily. Your body needs it!
                            </div>
                            <div class="alert alert-success" style="margin-bottom: 1rem;">
                                <strong>😴 Sleep:</strong> 7-9 hours of quality sleep improves mood and productivity.
                            </div>
                            <div class="alert alert-warning" style="margin-bottom: 1rem;">
                                <strong>🏃 Exercise:</strong> Even 30 minutes of movement can boost your energy.
                            </div>
                            <div class="alert alert-primary">
                                <strong>🧘 Mindfulness:</strong> 10 minutes of meditation can reduce stress significantly.
                            </div>
                        </div>
                    </div>
                    
                    <!-- Today's Goals -->
                    <div class="card">
                        <div class="card-header">
                            <h3>🎯 Today's Goals</h3>
                        </div>
                        <div class="card-body">
                            <div style="margin-bottom: 1rem;">
                                <div class="flex justify-between align-center" style="margin-bottom: 0.25rem;">
                                    <span class="text-sm">💧 Water Goal</span>
                                    <span class="text-sm text-muted">0 / 2000ml</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 0%;"></div>
                                </div>
                            </div>
                            
                            <div style="margin-bottom: 1rem;">
                                <div class="flex justify-between align-center" style="margin-bottom: 0.25rem;">
                                    <span class="text-sm">🏃 Exercise Goal</span>
                                    <span class="text-sm text-muted">0 / 30min</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 0%;"></div>
                                </div>
                            </div>
                            
                            <div>
                                <div class="flex justify-between align-center" style="margin-bottom: 0.25rem;">
                                    <span class="text-sm">🧘 Meditation Goal</span>
                                    <span class="text-sm text-muted">0 / 10min</span>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar" style="width: 0%;"></div>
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
        // Update range input displays
        document.addEventListener('DOMContentLoaded', function() {
            const ranges = document.querySelectorAll('input[type="range"]');
            ranges.forEach(range => {
                const updateDisplay = () => {
                    const label = range.previousElementSibling;
                    const baseText = label.textContent.split('(')[0].trim();
                    label.textContent = `${baseText} (${range.value}/10)`;
                };
                
                updateDisplay();
                range.addEventListener('input', updateDisplay);
            });
            
            // Auto-update goal progress as user types
            const waterInput = document.getElementById('waterIntake');
            const exerciseInput = document.getElementById('exerciseMinutes');
            const meditationInput = document.getElementById('meditationMinutes');
            
            const updateProgress = (input, goalValue, progressBar) => {
                const value = parseFloat(input.value) || 0;
                const percentage = Math.min((value / goalValue) * 100, 100);
                progressBar.style.width = percentage + '%';
                
                // Update text display
                const textSpan = progressBar.parentElement.previousElementSibling.lastElementChild;
                textSpan.textContent = `${value} / ${goalValue}${goalValue >= 1000 ? 'ml' : 'min'}`;

                // Update progress bar color
                progressBar.className = 'progress-bar';
                if (percentage >= 100) progressBar.classList.add('progress-bar-success');
                else if (percentage >= 70) progressBar.classList.add('progress-bar-warning');
                else progressBar.classList.add('progress-bar-danger');
            };
            
            if (waterInput) {
                const progressBar = document.querySelector('.card:last-child .progress-bar');
                waterInput.addEventListener('input', () => updateProgress(waterInput, 2000, progressBar));
            }
        });

    </script>
</body>
</html>
