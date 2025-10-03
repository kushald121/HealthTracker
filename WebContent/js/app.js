// Self Care Tracker - Main JavaScript File

// Theme Management
class ThemeManager {
    constructor() {
        this.theme = localStorage.getItem('theme') || 'light';
        this.init();
    }

    init() {
        document.documentElement.setAttribute('data-theme', this.theme);
        this.updateThemeToggle();
    }

    toggle() {
        this.theme = this.theme === 'light' ? 'dark' : 'light';
        document.documentElement.setAttribute('data-theme', this.theme);
        localStorage.setItem('theme', this.theme);
        this.updateThemeToggle();
    }

    updateThemeToggle() {
        const toggleBtn = document.getElementById('theme-toggle');
        if (toggleBtn) {
            toggleBtn.innerHTML = this.theme === 'light' ? '🌙' : '☀️';
            toggleBtn.title = `Switch to ${this.theme === 'light' ? 'dark' : 'light'} mode`;
        }
    }
}

// Form Validation
class FormValidator {
    static validateEmail(email) {
        const re = /^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$/;
        return re.test(email);
    }

    static validatePassword(password) {
        return password.length >= 6;
    }

    static validateRequired(value) {
        return value && value.trim().length > 0;
    }

    static validateNumber(value, min = 0, max = Infinity) {
        const num = parseFloat(value);
        return !isNaN(num) && num >= min && num <= max;
    }

    static showError(field, message) {
        const errorElement = field.parentNode.querySelector('.field-error');
        if (errorElement) {
            errorElement.textContent = message;
            errorElement.style.display = 'block';
        } else {
            const error = document.createElement('div');
            error.className = 'field-error text-danger';
            error.textContent = message;
            error.style.fontSize = '0.875rem';
            error.style.marginTop = '0.25rem';
            field.parentNode.appendChild(error);
        }
        field.classList.add('is-invalid');
    }

    static clearError(field) {
        const errorElement = field.parentNode.querySelector('.field-error');
        if (errorElement) {
            errorElement.style.display = 'none';
        }
        field.classList.remove('is-invalid');
    }

    static validateForm(formId) {
        const form = document.getElementById(formId);
        if (!form) return true;

        let isValid = true;
        const fields = form.querySelectorAll('input, textarea, select');

        fields.forEach(field => {
            this.clearError(field);

            if (field.hasAttribute('required') && !this.validateRequired(field.value)) {
                this.showError(field, 'This field is required');
                isValid = false;
            } else if (field.type === 'email' && field.value && !this.validateEmail(field.value)) {
                this.showError(field, 'Please enter a valid email address');
                isValid = false;
            } else if (field.type === 'password' && field.value && !this.validatePassword(field.value)) {
                this.showError(field, 'Password must be at least 6 characters long');
                isValid = false;
            } else if (field.type === 'number' && field.value) {
                const min = parseFloat(field.getAttribute('min')) || 0;
                const max = parseFloat(field.getAttribute('max')) || Infinity;
                if (!this.validateNumber(field.value, min, max)) {
                    this.showError(field, `Please enter a number between ${min} and ${max}`);
                    isValid = false;
                }
            }
        });

        return isValid;
    }
}

// Chart Management
class ChartManager {
    static createProgressChart(canvas, data, label) {
        const ctx = canvas.getContext('2d');
        const centerX = canvas.width / 2;
        const centerY = canvas.height / 2;
        const radius = Math.min(centerX, centerY) - 10;
        
        // Clear canvas
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        
        // Draw background circle
        ctx.beginPath();
        ctx.arc(centerX, centerY, radius, 0, 2 * Math.PI);
        ctx.strokeStyle = '#e2e8f0';
        ctx.lineWidth = 8;
        ctx.stroke();
        
        // Draw progress arc
        const percentage = Math.min(data.value / data.target, 1);
        const startAngle = -Math.PI / 2;
        const endAngle = startAngle + (2 * Math.PI * percentage);
        
        ctx.beginPath();
        ctx.arc(centerX, centerY, radius, startAngle, endAngle);
        ctx.strokeStyle = this.getProgressColor(percentage);
        ctx.lineWidth = 8;
        ctx.lineCap = 'round';
        ctx.stroke();
        
        // Draw text
        ctx.fillStyle = '#1e293b';
        ctx.font = 'bold 24px -apple-system, BlinkMacSystemFont, sans-serif';
        ctx.textAlign = 'center';
        ctx.fillText(`${Math.round(percentage * 100)}%`, centerX, centerY - 5);
        
        ctx.fillStyle = '#64748b';
        ctx.font = '14px -apple-system, BlinkMacSystemFont, sans-serif';
        ctx.fillText(label, centerX, centerY + 20);
    }
    
    static getProgressColor(percentage) {
        if (percentage >= 1) return '#10b981'; // success
        if (percentage >= 0.7) return '#f59e0b'; // warning
        return '#6366f1'; // primary
    }
    
    static createWeeklyChart(canvas, data) {
        const ctx = canvas.getContext('2d');
        const padding = 40;
        const chartWidth = canvas.width - 2 * padding;
        const chartHeight = canvas.height - 2 * padding;
        
        // Clear canvas
        ctx.clearRect(0, 0, canvas.width, canvas.height);
        
        if (!data || data.length === 0) return;
        
        const maxValue = Math.max(...data.map(d => d.value), 1);
        const barWidth = chartWidth / data.length;
        
        data.forEach((item, index) => {
            const barHeight = (item.value / maxValue) * chartHeight;
            const x = padding + index * barWidth + barWidth * 0.1;
            const y = canvas.height - padding - barHeight;
            const width = barWidth * 0.8;
            
            // Draw bar
            ctx.fillStyle = '#6366f1';
            ctx.fillRect(x, y, width, barHeight);
            
            // Draw label
            ctx.fillStyle = '#64748b';
            ctx.font = '12px -apple-system, BlinkMacSystemFont, sans-serif';
            ctx.textAlign = 'center';
            ctx.fillText(item.label, x + width / 2, canvas.height - padding + 15);
            
            // Draw value
            ctx.fillStyle = '#1e293b';
            ctx.font = 'bold 12px -apple-system, BlinkMacSystemFont, sans-serif';
            ctx.fillText(item.value, x + width / 2, y - 5);
        });
    }
}

// Analytics Calculator
class Analytics {
    static calculateWellnessScore(entry) {
        const scores = {
            water: Math.min(entry.waterIntakeMl / 2000, 1) * 100,
            sleep: Math.min(entry.sleepHours / 8, 1) * 100,
            exercise: Math.min(entry.exerciseMinutes / 30, 1) * 100,
            meditation: Math.min(entry.meditationMinutes / 10, 1) * 100,
            mood: this.getMoodScore(entry.mood),
            energy: (entry.energyLevel / 10) * 100,
            stress: ((10 - entry.stressLevel) / 10) * 100,
            productivity: (entry.productivityScore / 10) * 100
        };
        
        const totalScore = Object.values(scores).reduce((sum, score) => sum + score, 0);
        return Math.round(totalScore / Object.keys(scores).length);
    }
    
    static getMoodScore(mood) {
        const moodScores = {
            'very_sad': 20,
            'sad': 40,
            'neutral': 60,
            'happy': 80,
            'very_happy': 100
        };
        return moodScores[mood] || 60;
    }
    
    static calculateStreakProgress(lastActivityDate, currentStreak) {
        const today = new Date();
        const yesterday = new Date(today);
        yesterday.setDate(yesterday.getDate() - 1);
        
        if (!lastActivityDate) return { canExtend: true, isActive: false };
        
        const activityDate = new Date(lastActivityDate);
        const isToday = activityDate.toDateString() === today.toDateString();
        const isYesterday = activityDate.toDateString() === yesterday.toDateString();
        
        return {
            canExtend: isYesterday || isToday,
            isActive: isToday,
            currentStreak: currentStreak || 0
        };
    }
}

// Notification Manager
class NotificationManager {
    static show(message, type = 'info', duration = 5000) {
        const notification = document.createElement('div');
        notification.className = `alert alert-${type} notification`;
        notification.style.position = 'fixed';
        notification.style.top = '20px';
        notification.style.right = '20px';
        notification.style.zIndex = '9999';
        notification.style.minWidth = '300px';
        notification.style.animation = 'slideInRight 0.3s ease';
        notification.innerHTML = `
            <div style=\"display: flex; justify-content: space-between; align-items: center;\">
                <span>${message}</span>
                <button onclick=\"this.parentElement.parentElement.remove()\" 
                        style=\"background: none; border: none; font-size: 18px; cursor: pointer;\">&times;</button>
            </div>
        `;
        
        document.body.appendChild(notification);
        
        if (duration > 0) {
            setTimeout(() => {
                if (notification.parentNode) {
                    notification.style.animation = 'slideOutRight 0.3s ease';
                    setTimeout(() => notification.remove(), 300);
                }
            }, duration);
        }
    }
    
    static success(message, duration) {
        this.show(message, 'success', duration);
    }
    
    static error(message, duration) {
        this.show(message, 'danger', duration);
    }
    
    static warning(message, duration) {
        this.show(message, 'warning', duration);
    }
    
    static info(message, duration) {
        this.show(message, 'info', duration);
    }
}

// Utility Functions
class Utils {
    static formatDate(date) {
        return new Date(date).toLocaleDateString();
    }
    
    static formatTime(time) {
        return new Date(`2000-01-01T${time}`).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
    }
    
    static debounce(func, wait) {
        let timeout;
        return function executedFunction(...args) {
            const later = () => {
                clearTimeout(timeout);
                func(...args);
            };
            clearTimeout(timeout);
            timeout = setTimeout(later, wait);
        };
    }
    
    static formatNumber(num, decimals = 0) {
        return new Intl.NumberFormat('en-US', {
            minimumFractionDigits: decimals,
            maximumFractionDigits: decimals
        }).format(num);
    }
    
    static animate(element, property, from, to, duration = 300) {
        const start = performance.now();
        const change = to - from;
        
        function tick(now) {
            const elapsed = now - start;
            const progress = Math.min(elapsed / duration, 1);
            const easeProgress = 1 - Math.pow(1 - progress, 3); // easeOutCubic
            
            const currentValue = from + change * easeProgress;
            element.style[property] = currentValue + (property.includes('opacity') ? '' : 'px');
            
            if (progress < 1) {
                requestAnimationFrame(tick);
            }
        }
        
        requestAnimationFrame(tick);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    // Initialize theme manager
    window.themeManager = new ThemeManager();
    
    // Add theme toggle event listener
    const themeToggle = document.getElementById('theme-toggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', () => {
            window.themeManager.toggle();
        });
    }
    
    // Add form validation to all forms
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            if (form.hasAttribute('data-validate')) {
                e.preventDefault();
                if (FormValidator.validateForm(form.id)) {
                    form.submit();
                }
            }
        });
    });
    
    // Add real-time validation to form fields
    const formFields = document.querySelectorAll('input, textarea, select');
    formFields.forEach(field => {
        field.addEventListener('blur', function() {
            if (this.form && this.form.hasAttribute('data-validate')) {
                FormValidator.clearError(this);
                
                if (this.hasAttribute('required') && !FormValidator.validateRequired(this.value)) {
                    FormValidator.showError(this, 'This field is required');
                } else if (this.type === 'email' && this.value && !FormValidator.validateEmail(this.value)) {
                    FormValidator.showError(this, 'Please enter a valid email address');
                } else if (this.type === 'password' && this.value && !FormValidator.validatePassword(this.value)) {
                    FormValidator.showError(this, 'Password must be at least 6 characters long');
                }
            }
        });
    });
    
    // Initialize progress charts
    const progressCharts = document.querySelectorAll('.progress-chart');
    progressCharts.forEach(chart => {
        const data = {
            value: parseFloat(chart.dataset.value) || 0,
            target: parseFloat(chart.dataset.target) || 100
        };
        const label = chart.dataset.label || '';
        ChartManager.createProgressChart(chart, data, label);
    });
    
    // Initialize weekly charts
    const weeklyCharts = document.querySelectorAll('.weekly-chart');
    weeklyCharts.forEach(chart => {
        const data = JSON.parse(chart.dataset.chartData || '[]');
        ChartManager.createWeeklyChart(chart, data);
    });
    
    // Add mood selector functionality
    const moodOptions = document.querySelectorAll('.mood-option');
    moodOptions.forEach(option => {
        option.addEventListener('click', function() {
            // Remove selected class from all options
            moodOptions.forEach(opt => opt.classList.remove('selected'));
            // Add selected class to clicked option
            this.classList.add('selected');
            // Update hidden input if exists
            const hiddenInput = document.querySelector('input[name=\"mood\"]');
            if (hiddenInput) {
                hiddenInput.value = this.dataset.mood;
            }
        });
    });
    
    // Add loading states to buttons
    const buttons = document.querySelectorAll('button[type=\"submit\"]');
    buttons.forEach(button => {
        button.addEventListener('click', function() {
            const form = this.closest('form');
            if (form && !form.hasAttribute('data-validate') || FormValidator.validateForm(form.id)) {
                this.innerHTML = '<span class=\"loading\"></span> Loading...';
                this.disabled = true;
            }
        });
    });
    
    // Add smooth scrolling to anchor links
    const anchorLinks = document.querySelectorAll('a[href^=\"#\"]');
    anchorLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({ behavior: 'smooth' });
            }
        });
    });
    
    // Initialize tooltips (simple implementation)
    const tooltips = document.querySelectorAll('[data-tooltip]');
    tooltips.forEach(element => {
        element.addEventListener('mouseenter', function() {
            const tooltip = document.createElement('div');
            tooltip.className = 'tooltip';
            tooltip.textContent = this.dataset.tooltip;
            tooltip.style.cssText = `
                position: absolute;
                background: var(--text-primary);
                color: var(--text-inverse);
                padding: 8px 12px;
                border-radius: 6px;
                font-size: 14px;
                z-index: 1000;
                white-space: nowrap;
                pointer-events: none;
            `;
            document.body.appendChild(tooltip);
            
            const rect = this.getBoundingClientRect();
            tooltip.style.left = rect.left + (rect.width / 2) - (tooltip.offsetWidth / 2) + 'px';
            tooltip.style.top = rect.top - tooltip.offsetHeight - 8 + 'px';
            
            this._tooltip = tooltip;
        });
        
        element.addEventListener('mouseleave', function() {
            if (this._tooltip) {
                this._tooltip.remove();
                delete this._tooltip;
            }
        });
    });
});

// Add CSS animations
const style = document.createElement('style');
style.textContent = `
    @keyframes slideInRight {
        from {
            transform: translateX(100%);
            opacity: 0;
        }
        to {
            transform: translateX(0);
            opacity: 1;
        }
    }
    
    @keyframes slideOutRight {
        from {
            transform: translateX(0);
            opacity: 1;
        }
        to {
            transform: translateX(100%);
            opacity: 0;
        }
    }
    
    .is-invalid {
        border-color: var(--danger-color) !important;
        box-shadow: 0 0 0 3px rgb(239 68 68 / 0.1) !important;
    }
    
    .notification {
        box-shadow: var(--shadow-lg);
    }
`;
document.head.appendChild(style);

// Export for global access
window.SelfCareTracker = {
    ThemeManager,
    FormValidator,
    ChartManager,
    Analytics,
    NotificationManager,
    Utils
};