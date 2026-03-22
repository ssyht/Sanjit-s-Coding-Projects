// Navigation scroll effect
window.addEventListener('scroll', () => {
    const nav = document.getElementById('nav');
    if (window.scrollY > 50) {
        nav.classList.add('scrolled');
    } else {
        nav.classList.remove('scrolled');
    }
});

// Page navigation functions
function showHome() {
    document.getElementById('home-page').style.display = 'block';
    document.getElementById('recruiter-page').classList.remove('active');
    document.getElementById('user-page').classList.remove('active');
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

function showRecruiterPage() {
    document.getElementById('home-page').style.display = 'none';
    document.getElementById('recruiter-page').classList.add('active');
    document.getElementById('user-page').classList.remove('active');
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

function showUserPage() {
    document.getElementById('home-page').style.display = 'none';
    document.getElementById('recruiter-page').classList.remove('active');
    document.getElementById('user-page').classList.add('active');
    window.scrollTo({ top: 0, behavior: 'smooth' });
}

// Smooth scroll for anchor links
document.addEventListener('DOMContentLoaded', function() {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            const href = this.getAttribute('href');
            if (href !== '#' && !href.includes('selection')) {
                e.preventDefault();
                const target = document.querySelector(href);
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            }
        });
    });
});

// Add fade-in animation on scroll
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
        }
    });
}, observerOptions);

// Observe all cards and sections for animation
document.addEventListener('DOMContentLoaded', function() {
    const animatedElements = document.querySelectorAll('.experience-card, .project-card, .skill-category, .page-card');
    
    animatedElements.forEach(el => {
        el.style.opacity = '0';
        el.style.transform = 'translateY(20px)';
        el.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(el);
    });
});
