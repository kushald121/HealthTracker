<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In - SelfCare Tracker</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌱</text></svg>">
</head>
<body>
    <nav class="navbar">
        <div class="container flex justify-between align-center">
            <a href="index.jsp" class="navbar-brand">🌱 SelfCare Tracker</a>
            <div class="flex align-center gap-md">
                <a href="signup.jsp" class="btn btn-outline btn-sm">Sign Up</a>
                <button id="theme-toggle" class="theme-toggle" title="Toggle theme">🌙</button>
            </div>
        </div>
    </nav>

    <main style="min-height: 80vh; display: flex; align-items: center;">
        <div class="container-sm">
            <div class="card">
                <div class="card-body" style="padding: var(--spacing-2xl);">
                    <div class="text-center" style="margin-bottom: var(--spacing-2xl);">
                        <div style="font-size: 4rem; margin-bottom: var(--spacing-md);">🔑</div>
                        <h1>Welcome Back</h1>
                        <p class="text-secondary">Sign in to continue your wellness journey</p>
                    </div>

                    <% if(request.getParameter("msg") != null && "registered".equals(request.getParameter("msg"))) { %>
                        <div class="alert alert-success">
                            ✓ Account created successfully! Please sign in with your credentials.
                        </div>
                    <% } %>

                    <% if(request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger">
                            ⚠ <%= request.getAttribute("error") %>
                        </div>
                    <% } %>

                    <form action="auth" method="post" id="loginForm" data-validate>
                        <input type="hidden" name="action" value="login" />
                        
                        <div class="form-group">
                            <label for="email">Email Address</label>
                            <input type="email" id="email" name="email" placeholder="Enter your email" required 
                                   value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>" />
                        </div>
                        
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" placeholder="Enter your password" required />
                        </div>
                        
                        <div class="form-group">
                            <button type="submit" class="btn btn-primary btn-block btn-lg">
                                Sign In
                            </button>
                        </div>
                    </form>

                    <div class="text-center" style="margin-top: var(--spacing-xl);">
                        <p class="text-secondary">Don't have an account? 
                            <a href="signup.jsp" class="text-primary" style="text-decoration: none; font-weight: 500;">Create one here</a>
                        </p>
                    </div>

                    <!-- Demo Account Info -->
                    <div class="alert alert-info" style="margin-top: var(--spacing-xl);">
                        <strong>🚀 Quick Demo:</strong><br>
                        Email: <code>demo@example.com</code><br>
                        Password: <code>secret123</code>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <footer style="background: var(--bg-primary); border-top: 1px solid var(--border-color); padding: var(--spacing-lg) 0;">
        <div class="container text-center">
            <p class="text-muted">Secure login powered by SelfCare Tracker</p>
        </div>
    </footer>

    <script src="js/app.js"></script>
    <script>
        // Auto-focus email field
        document.addEventListener('DOMContentLoaded', function() {
            const emailField = document.getElementById('email');
            if (emailField && !emailField.value) {
                emailField.focus();
            }
        });
    </script>
</body>
</html>
