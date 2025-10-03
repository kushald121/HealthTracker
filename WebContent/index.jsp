<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SelfCare Tracker - Your Personal Wellness Journey</title>
    <link rel="stylesheet" href="css/styles.css">
    <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌱</text></svg>">
</head>
<body>
    <nav class="navbar">
        <div class="container flex justify-between align-center">
            <a href="index.jsp" class="navbar-brand">🌱 SelfCare Tracker</a>
            <div class="flex align-center gap-md">
                <button id="theme-toggle" class="theme-toggle" title="Toggle theme">🌙</button>
            </div>
        </div>
    </nav>

    <main>
        <!-- Hero Section -->
        <section class="hero" style="background: linear-gradient(135deg, var(--primary-color), var(--primary-light)); color: var(--text-inverse); padding: 4rem 0;">
            <div class="container text-center">
                <h1 style="font-size: 3.5rem; margin-bottom: var(--spacing-lg); color: var(--text-inverse);">Welcome to Your Wellness Journey</h1>
                <p style="font-size: 1.25rem; margin-bottom: var(--spacing-2xl); color: var(--text-inverse); opacity: 0.9;">Track your daily habits, set meaningful goals, and build lasting streaks for a healthier, happier you.</p>
                <div class="flex justify-center gap-lg" style="flex-wrap: wrap;">
                    <a href="signup.jsp" class="btn btn-secondary btn-lg">Get Started Free</a>
                    <a href="login.jsp" class="btn btn-outline btn-lg" style="border-color: white; color: white;">Sign In</a>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section style="padding: 4rem 0;">
            <div class="container">
                <div class="text-center" style="margin-bottom: var(--spacing-2xl);">
                    <h2>Everything You Need for Self-Care</h2>
                    <p class="text-secondary">Comprehensive tools to track, analyze, and improve your wellness journey</p>
                </div>
                
                <div class="row gap-lg">
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">💧</div>
                                <h3>Daily Tracking</h3>
                                <p>Monitor water intake, sleep, exercise, meditation, and mood with intuitive tracking tools.</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">🎯</div>
                                <h3>Smart Goals</h3>
                                <p>Set personalized goals and track your progress with visual analytics and insights.</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">🔥</div>
                                <h3>Streak Building</h3>
                                <p>Build momentum with streak tracking and gamified achievements to stay motivated.</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row gap-lg" style="margin-top: var(--spacing-xl);">
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">📊</div>
                                <h3>Analytics</h3>
                                <p>Gain insights with wellness scores, trends, and personalized recommendations.</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">⏰</div>
                                <h3>Smart Reminders</h3>
                                <p>Never miss your self-care routine with customizable reminders and notifications.</p>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-4">
                        <div class="card text-center">
                            <div class="card-body">
                                <div style="font-size: 3rem; margin-bottom: var(--spacing-md);">🏆</div>
                                <h3>Achievements</h3>
                                <p>Earn badges and celebrate milestones as you progress on your wellness journey.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA Section -->
        <section style="background: var(--bg-tertiary); padding: 4rem 0;">
            <div class="container text-center">
                <h2>Ready to Start Your Journey?</h2>
                <p class="text-secondary" style="margin-bottom: var(--spacing-2xl);">Join thousands of users who are already transforming their lives with SelfCare Tracker</p>
                <div class="flex justify-center gap-lg" style="flex-wrap: wrap;">
                    <a href="signup.jsp" class="btn btn-primary btn-lg">Create Your Account</a>
                    <a href="login.jsp" class="btn btn-secondary btn-lg">Sign In</a>
                </div>
            </div>
        </section>
    </main>

    <footer style="background: var(--bg-primary); border-top: 1px solid var(--border-color); padding: var(--spacing-xl) 0;">
        <div class="container text-center">
            <p class="text-muted">&copy; 2024 SelfCare Tracker. Built with ❤️ for your wellness journey.</p>
        </div>
    </footer>

    <script src="js/app.js"></script>
</body>
</html>
