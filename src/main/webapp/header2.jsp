<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %> --%>
<%-- <!DOCTYPE html> --%>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Computer & Accessories</title>
    <%-- <script src="https://cdn.tailwindcss.com"></script> --%>
    <%-- <script src="js/tailwind-config.js"></script> --%>
    <script src="js/header.js"></script> 
    <link rel="stylesheet" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-50 dark:bg-gray-900 transition-colors duration-300">

    <!-- <div id="loader" class="fixed top-0 left-0 w-full z-50 flex items-center justify-center h-screen bg-white dark:bg-gray-900/95 backdrop-blur-sm"> -->
    <div id="loader" class="fixed top-0 left-0 w-full z-50 flex items-center justify-center h-screen bg-white backdrop-blur-sm">
        <div class="loader-container">
            <div class="loader-spinner"></div>
            <div class="loader-text">
                <span class="loader-dot">L</span>
                <span class="loader-dot">o</span>
                <span class="loader-dot">a</span>
                <span class="loader-dot">d</span>
                <span class="loader-dot">i</span>
                <span class="loader-dot">n</span>
                <span class="loader-dot">g</span>
                <span class="loader-dot">.</span>
                <span class="loader-dot">.</span>
                <span class="loader-dot">.</span>
            </div>
        </div>
    </div>

    <div id="content" class="hidden">
    <!-- Header -->
    <header class="bg-white dark:bg-gray-800 shadow-lg border-b border-gray-200 dark:border-gray-700 sticky top-0 z-50">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex justify-between items-center h-16">
                <!-- Logo -->
                <div class="flex items-center space-x-3">
                    <div class="flex-shrink-0">
                        <img src="images/logo.svg" alt="Logo" class="dark:!hidden h-8 w-auto"> 
                        <img src="images/light-logo.svg" alt="Logo" class="!hidden dark:!block  h-8 w-auto"> 
                    </div>
                </div>

                <!-- Navigation Links -->
                <nav class="hidden md:flex space-x-8">
                    <a href="index.jsp" class="nav-link text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 px-3 py-2 rounded-md text-sm font-medium transition-colors duration-200" data-page="home">
                        <i class="fas fa-home mr-2"></i>Home
                    </a>
                    <a href="about.jsp" class="nav-link text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 px-3 py-2 rounded-md text-sm font-medium transition-colors duration-200" data-page="about">
                        <i class="fas fa-info-circle mr-2"></i>About
                    </a>
                    <a href="contact.jsp" class="nav-link text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 px-3 py-2 rounded-md text-sm font-medium transition-colors duration-200" data-page="contact">
                        <i class="fas fa-envelope mr-2"></i>Contact
                    </a>
                </nav>

                <!-- Right side buttons -->
                <div class="flex items-center space-x-4">
                    <!-- Theme Toggle -->
                    <button id="theme-toggle" class="w-10 flex justify-center items-center h-10 text-gray-500 dark:text-gray-400 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-lg transition-colors duration-200">
                        <i class="fas fa-moon dark:hidden"></i>
                        <%-- <i class="fas fa-sun !hidden dark:!block"></i> --%>
                        <svg id="theme-toggle-dark-icon" class="w-5 h-5 !hidden dark:!block" fill="currentColor" viewBox="0 0 20 20"
                              xmlns="http://www.w3.org/2000/svg">
                              <path d="M10 2a1 1 0 011 1v1a1 1 0 11-2 0V3a1 1 0 011-1zm4 8a4 4 0 11-8 0 4 4 0 018 0zm-.464 4.95l.707.707a1 1 0 001.414-1.414l-.707-.707a1 1 0 00-1.414 1.414zm2.12-10.607a1 1 0 010 1.414l-.706.707a1 1 0 11-1.414-1.414l.707-.707a1 1 0 011.414 0zM17 11a1 1 0 100-2h-1a1 1 0 100 2h1zm-7 4a1 1 0 011 1v1a1 1 0 11-2 0v-1a1 1 0 011-1zM5.05 6.464A1 1 0 106.465 5.05l-.708-.707a1 1 0 00-1.414 1.414l.707.707zm1.414 8.486l-.707.707a1 1 0 01-1.414-1.414l.707-.707a1 1 0 011.414 1.414zM4 11a1 1 0 100-2H3a1 1 0 000 2h1z"
                                   fill-rule="evenodd" clip-rule="evenodd"></path>
                         </svg>
                    </button>

                    <!-- Auth Buttons -->
                    <div class="flex items-center space-x-2">
                        <a href="auth.jsp" class="text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 px-3 py-2 rounded-md text-sm font-medium transition-colors duration-200">
                            <i class="fas fa-sign-in-alt mr-2"></i>Login
                        </a>
                        <a href="auth.jsp" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md text-sm font-medium transition-colors duration-200">
                            <i class="fas fa-user-plus mr-2"></i>Sign Up
                        </a>
                    </div>

                    <!-- Mobile menu button -->
                    <button id="mobile-menu-button" class="md:hidden p-2 text-gray-500 dark:text-gray-400 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-lg transition-colors duration-200">
                        <i class="fas fa-bars"></i>
                    </button>
                </div>
            </div>

            <!-- Mobile Navigation -->
            <div id="mobile-menu" class="hidden md:hidden">
                <div class="px-2 pt-2 pb-3 space-y-1 sm:px-3 border-t border-gray-200 dark:border-gray-700">
                    <a href="index.jsp" class="mobile-nav-link block px-3 py-2 rounded-md text-base font-medium text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 hover:bg-gray-100 dark:hover:bg-gray-700 transition-colors duration-200" data-page="home">
                        <i class="fas fa-home mr-2"></i>Home
                    </a>
                    <a href="about.jsp" class="mobile-nav-link block px-3 py-2 rounded-md text-base font-medium text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 hover:bg-gray-100 dark:hover:bg-gray-700 transition-colors duration-200" data-page="about">
                        <i class="fas fa-info-circle mr-2"></i>About
                    </a>
                    <a href="contact.jsp" class="mobile-nav-link block px-3 py-2 rounded-md text-base font-medium text-gray-600 dark:text-gray-300 hover:text-blue-600 dark:hover:text-blue-400 hover:bg-gray-100 dark:hover:bg-gray-700 transition-colors duration-200" data-page="contact">
                        <i class="fas fa-envelope mr-2"></i>Contact
                    </a>
                </div>
            </div>
        </div>
    </header>

    <!-- Include JavaScript -->
    <script>
        
    </script>