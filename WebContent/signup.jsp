<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account - SelfCare Tracker</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌱</text></svg>">
</head>
<body>
    <nav class="navbar">
        <div class="container flex justify-between align-center">
            <a href="index.jsp" class="navbar-brand">🌱 SelfCare Tracker</a>
            <div class="flex align-center gap-md">
                <a href="login.jsp" class="btn btn-outline btn-sm">Sign In</a>
                <button id="theme-toggle" class="theme-toggle" title="Toggle theme">🌙</button>
            </div>
        </div>
    </nav>

    <main style="min-height: 80vh; display: flex; align-items: center;">
        <div class="container-sm">
            <div class="card">
                <div class="card-body" style="padding: var(--spacing-2xl);">
                    <div class="text-center" style="margin-bottom: var(--spacing-2xl);">
                        <div style="font-size: 4rem; margin-bottom: var(--spacing-md);">🌱</div>
                        <h1>Create Your Account</h1>
                        <p class="text-secondary">Start your wellness journey today - it's completely free!</p>
                    </div>

                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger">
                            ⚠ <%= request.getAttribute("error") %>
                        </div>
                    <% } %>

                    <form action="auth" method="post" id="signupForm" data-validate>
                        <input type="hidden" name="action" value="register" />
                        
                        <div class="form-group">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" placeholder="Enter your full name" required 
                                   value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>" />
                        </div>
                        
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" placeholder="Enter your email" required 
                                   value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>" />
                            <small class="text-muted">We'll never share your email with anyone else.</small>
                        </div>
                        
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" placeholder="Create a secure password" required minlength="6" />
                            <small class="text-muted">Password must be at least 6 characters long.</small>
                        </div>
                        
                        <div class="form-group">
                            <div style="display: flex; align-items: flex-start; gap: var(--spacing-sm);">
                                <input type="checkbox" id="terms" required style="width: auto; margin: 4px 0 0 0;" />
                                <label for="terms" style="margin: 0; font-weight: normal; color: var(--text-secondary);">
                                    I agree to the <a href="#" class="text-primary">Terms of Service</a> and <a href="#" class="text-primary">Privacy Policy</a>
                                </label>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <button type="submit" class="btn btn-primary btn-block btn-lg">
                                Create My Account
                            </button>
                        </div>
                    </form>

                    <div class="text-center" style="margin-top: var(--spacing-xl);">
                        <p class="text-secondary">Already have an account? 
                            <a href="login.jsp" class="text-primary" style="text-decoration: none; font-weight: 500;">Sign in here</a>
                        </p>
                    </div>

                    <!-- Benefits -->
                    <div style="margin-top: var(--spacing-2xl); padding-top: var(--spacing-xl); border-top: 1px solid var(--border-color);">
                        <h3 class="text-center" style="margin-bottom: var(--spacing-lg);">What you'll get:</h3>
                        <div class="row gap-md">
                            <div class="col-6">
                                <div class="flex align-center gap-sm" style="margin-bottom: var(--spacing-md);">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Daily habit tracking</span>
                                </div>
                                <div class="flex align-center gap-sm" style="margin-bottom: var(--spacing-md);">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Goal setting & progress</span>
                                </div>
                                <div class="flex align-center gap-sm">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Streak building</span>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="flex align-center gap-sm" style="margin-bottom: var(--spacing-md);">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Wellness analytics</span>
                                </div>
                                <div class="flex align-center gap-sm" style="margin-bottom: var(--spacing-md);">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Smart reminders</span>
                                </div>
                                <div class="flex align-center gap-sm">
                                    <span style="color: var(--success-color); font-size: 1.2rem;">✓</span>
                                    <span class="text-secondary">Achievement badges</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <footer style="background: var(--bg-primary); border-top: 1px solid var(--border-color); padding: var(--spacing-lg) 0;">
        <div class="container text-center">
            <p class="text-muted">Join thousands of users on their wellness journey</p>
        </div>
    </footer>

    <script src="js/app.js"></script>
    <script>
        // Auto-focus name field
        document.addEventListener('DOMContentLoaded', function() {
            const nameField = document.getElementById('name');
            if (nameField && !nameField.value) {
                nameField.focus();
            }
        });
    </script>
</body>
</html>
