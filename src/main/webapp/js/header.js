// Theme toggle functionality
function setTheme(theme) {
    if (theme === 'dark') {
        document.documentElement.classList.add('dark');
        localStorage.setItem('theme', 'dark');
    } else {
        document.documentElement.classList.remove('dark');
        localStorage.setItem('theme', 'light');
    }
}

// Initialize theme
function initializeTheme() {

    const loader = document.getElementById('loader');
    const savedTheme = localStorage.getItem('theme');
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    
    if (savedTheme) {
        loader.classList.replace(`${savedTheme == "dark" ? "bg-white" : "bg-gray-900/95" }`,`${savedTheme == "dark" ? "bg-gray-900/95" : "bg-white" }`)
        setTheme(savedTheme);
    } else if (prefersDark) {
        loader.classList.replace("bg-white","bg-gray-900/95")
        setTheme('dark');
    } else {
        loader.classList.replace("bg-gray-900/95","bg-white")
        setTheme('light');
    }

    // Hide loader after page loads
    setTimeout(() => {
        hideLoader();
    }, 100);
}

// Loader functionality
function hideLoader() {
    const loader = document.getElementById('loader');
    const content = document.getElementById('content');
    
    if (loader && content) {
        // Add fade out animation
        loader.classList.add('loader-fade-out');
        
        // Hide loader and show content after animation
        setTimeout(() => {
            loader.style.display = 'none';
            content.classList.remove('hidden');
            content.classList.add('animate-fade-in');
        }, 500);
    }
}

// Theme toggle button click handler
function setupThemeToggle() {
    const themeToggle = document.getElementById('theme-toggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', function () {
            const isDark = document.documentElement.classList.contains('dark');
            setTheme(isDark ? 'light' : 'dark');
        });
    }
}

// function setupThemeToggle() {
//     const themeToggle = document.getElementById('theme-toggle');
//     themeToggle.addEventListener("click", (e) => {
//         document.documentElement.classList.toggle("dark");
//     })
// }



// Active header functionality
function setActiveNavigation() {
    // Get current page path
    const currentPath = window.location.pathname;
    const currentPage = currentPath.split('/').pop().replace('.jsp', '');

    // Remove active class from all navigation links
    const allNavLinks = document.querySelectorAll('.nav-link, .mobile-nav-link');
    allNavLinks.forEach(link => {
        link.classList.remove('text-blue-600', 'dark:text-blue-400', 'bg-blue-50', 'dark:bg-blue-900/20');
        link.classList.add('text-gray-600', 'dark:text-gray-300');
    });

    // Set active class based on current page
    let activePage = 'home'; // default

    if (currentPage === 'index' || currentPage === '') {
        activePage = 'home';
    } else if (currentPage === 'about') {
        activePage = 'about';
    } else if (currentPage === 'contact') {
        activePage = 'contact';
    }

    // Add active class to current page's navigation link
    const activeLinks = document.querySelectorAll(`[data-page="${activePage}"]`);
    activeLinks.forEach(link => {
        link.classList.remove('text-gray-600', 'dark:text-gray-300');
        link.classList.add('text-blue-600', 'dark:text-blue-400', 'bg-blue-50', 'dark:bg-blue-900/20');
    });

}

// Mobile menu functionality
function setupMobileMenu() {
    const mobileMenuButton = document.getElementById('mobile-menu-button');
    const mobileMenu = document.getElementById('mobile-menu');

    if (mobileMenuButton && mobileMenu) {
        mobileMenuButton.addEventListener('click', function () {
            const isHidden = mobileMenu.classList.contains('hidden');

            if (isHidden) {
                mobileMenu.classList.remove('hidden');
                mobileMenu.classList.add('animate-slide-down');
                mobileMenuButton.innerHTML = '<i class="fas fa-times"></i>';
            } else {
                mobileMenu.classList.add('hidden');
                mobileMenu.classList.remove('animate-slide-down');
                mobileMenuButton.innerHTML = '<i class="fas fa-bars"></i>';
            }
        });
    }
}

// Initialize theme on page load
document.addEventListener('DOMContentLoaded', function () {
    initializeTheme();
    setupThemeToggle();
    setActiveNavigation();
    setupMobileMenu();
}); 