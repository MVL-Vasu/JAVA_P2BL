<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>OTP Verification - Computer and Accessories Store</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <script src="https://cdn.tailwindcss.com"></script>
        <script src="js/tailwind-config.js"></script>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body class="bg-gradient-to-br from-blue-50 via-white to-purple-50 dark:from-gray-900 dark:via-gray-800 dark:to-gray-900 min-h-screen transition-colors duration-300">
        
    
    <!-- New header include -->
    <%@ include file="header2.jsp" %>
        
        <!-- Hero Section -->
        <div class="relative overflow-hidden bg-gradient-to-r from-blue-600 to-purple-700 dark:from-blue-800 dark:to-purple-900">
            <div class="absolute inset-0 bg-black opacity-20"></div>
            <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
                <div class="text-center">
                    <h1 class="text-3xl md:text-5xl font-bold text-white mb-4">
                        Verify Your <span class="text-yellow-300">OTP</span>
                    </h1>
                    <p class="text-lg text-blue-100 mb-8 max-w-2xl mx-auto">
                        We've sent a 6-digit verification code to your email. Enter it below to reset your password.
                    </p>
                </div>
            </div>
            <!-- Decorative elements -->
            <div class="absolute top-0 left-0 w-72 h-72 bg-purple-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-blob"></div>
            <div class="absolute top-0 right-0 w-72 h-72 bg-yellow-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-blob animation-delay-2000"></div>
            <div class="absolute -bottom-8 left-20 w-72 h-72 bg-pink-300 rounded-full mix-blend-multiply filter blur-xl opacity-70 animate-blob animation-delay-4000"></div>
        </div>

        <!-- OTP Verification Form Section -->
        <div class="relative -mt-16 px-4 sm:px-6 lg:px-8 pb-16">
            <div class="max-w-md mx-auto">
                <div class="bg-white/90 dark:bg-gray-800/90 backdrop-blur-sm py-8 px-8 shadow-2xl rounded-2xl border border-white/20 dark:border-gray-700/20 mt-6">
                    <div class="text-center mb-8">
                        <div class="w-16 h-16 bg-gradient-to-r from-green-500 to-blue-600 rounded-full flex items-center justify-center mx-auto mb-4">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <h2 class="text-3xl font-bold text-gray-900 dark:text-white mb-2">Enter OTP</h2>
                        <p class="text-gray-600 dark:text-gray-300">Enter the 6-digit code sent to your email</p>
                    </div>
                    
                                         <form class="space-y-6" action="#" method="POST" id="otp-form">
                         <div class="space-y-4">
                             <label class="block text-sm font-semibold text-gray-700 dark:text-gray-300 text-center">Verification Code</label>
                             <div class="flex justify-center space-x-2" id="otp-inputs">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="0">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="1">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="2">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="3">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="4">
                                 <input type="text" maxlength="1" class="w-12 h-12 text-center text-lg font-bold border-2 border-gray-300 dark:border-gray-600 rounded-lg focus:border-green-500 dark:focus:border-green-400 focus:outline-none bg-white dark:bg-gray-700 text-gray-900 dark:text-white transition-all duration-200 otp-input" data-index="5">
                             </div>
                             
                             <!-- Validation Messages -->
                             <div id="validation-messages" class="space-y-2 mt-4">
                                 <div id="otp-error" class="hidden flex items-center p-3 bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-lg">
                                     <svg class="w-5 h-5 text-red-500 mr-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                     </svg>
                                     <span class="text-sm text-red-700 dark:text-red-300" id="otp-error-text">Please enter a valid 6-digit OTP</span>
                                 </div>
                                 
                                 <div id="otp-success" class="hidden flex items-center p-3 bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-lg">
                                     <svg class="w-5 h-5 text-green-500 mr-2 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                         <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                     </svg>
                                     <span class="text-sm text-green-700 dark:text-green-300">OTP format is valid</span>
                                 </div>
                             </div>
                         </div>

                        <div>
                            <button type="submit" 
                                    class="group relative w-full flex justify-center py-3 px-4 border border-transparent text-sm font-semibold rounded-xl text-white bg-gradient-to-r from-green-600 to-blue-600 hover:from-green-700 hover:to-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 transition-all duration-200 transform hover:scale-105 shadow-lg">
                                <span class="absolute left-0 inset-y-0 flex items-center pl-3">
                                    <svg class="h-5 w-5 text-green-300 group-hover:text-green-200" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                                    </svg>
                                </span>
                                Verify OTP
                            </button>
                        </div>
                    </form>

                    <div class="mt-6 text-center">
                        <p class="text-sm text-gray-600 dark:text-gray-400">
                            Didn't receive the code? 
                            <button id="resend-btn" class="font-medium text-green-600 hover:text-green-500 dark:text-green-400 dark:hover:text-green-300 transition-colors duration-200">
                                Resend OTP
                            </button>
                        </p>
                        <p class="text-xs text-gray-500 dark:text-gray-500 mt-2">
                            Code expires in <span id="timer" class="font-semibold">05:00</span>
                        </p>
                    </div>
                </div>

                <!-- Success Message (Hidden by default) -->
                <div id="success-message" class="bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-xl p-6 mt-6 hidden">
                    <div class="flex items-center">
                        <div class="flex-shrink-0">
                            <svg class="h-8 w-8 text-green-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                        </div>
                        <div class="ml-3">
                            <h3 class="text-lg font-medium text-green-800 dark:text-green-200">OTP Verified Successfully!</h3>
                            <p class="mt-2 text-sm text-green-700 dark:text-green-300">
                                Your email has been verified. Redirecting to password reset page...
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Footer Section -->
        <div class="bg-gradient-to-r from-gray-100 via-gray-200 to-gray-300 dark:from-gray-800 dark:via-gray-900 dark:to-gray-800 text-gray-900 dark:text-white py-16">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                <div class="text-center">
                    <h3 class="text-3xl font-bold mb-8 text-gray-900 dark:text-white">Secure Verification</h3>
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                        <div class="bg-white/10 backdrop-blur-sm rounded-xl p-6 border border-white/20 shadow-lg hover:shadow-xl transition-shadow duration-200">
                            <div class="w-12 h-12 bg-blue-500 rounded-full flex items-center justify-center mx-auto mb-4">
                                <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                                </svg>
                            </div>
                            <h4 class="text-xl font-semibold mb-2">Secure Code</h4>
                            <p class="text-gray-300">Your OTP is encrypted and secure. It will expire in 5 minutes for your safety.</p>
                        </div>
                        <div class="bg-white/10 backdrop-blur-sm rounded-xl p-6 border border-white/20 shadow-lg hover:shadow-xl transition-shadow duration-200">
                            <div class="w-12 h-12 bg-green-500 rounded-full flex items-center justify-center mx-auto mb-4">
                                <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"></path>
                                </svg>
                            </div>
                            <h4 class="text-xl font-semibold mb-2">Instant Delivery</h4>
                            <p class="text-gray-300">OTP is sent immediately to your registered email address.</p>
                        </div>
                        <div class="bg-white/10 backdrop-blur-sm rounded-xl p-6 border border-white/20 shadow-lg hover:shadow-xl transition-shadow duration-200">
                            <div class="w-12 h-12 bg-purple-500 rounded-full flex items-center justify-center mx-auto mb-4">
                                <svg class="w-6 h-6 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.172l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z"></path>
                                </svg>
                            </div>
                            <h4 class="text-xl font-semibold mb-2">24/7 Support</h4>
                            <p class="text-gray-300">Need help? Our support team is available around the clock.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <style>
            @keyframes blob {
                0% { transform: translate(0px, 0px) scale(1); }
                33% { transform: translate(30px, -50px) scale(1.1); }
                66% { transform: translate(-20px, 20px) scale(0.9); }
                100% { transform: translate(0px, 0px) scale(1); }
            }
            .animate-blob {
                animation: blob 7s infinite;
            }
            .animation-delay-2000 {
                animation-delay: 2s;
            }
            .animation-delay-4000 {
                animation-delay: 4s;
            }
        </style>

        <script>
            // OTP Input Functionality with Beautiful Validation
            const otpInputs = document.querySelectorAll('#otp-inputs input');
            const otpError = document.getElementById('otp-error');
            const otpSuccess = document.getElementById('otp-success');
            const otpErrorText = document.getElementById('otp-error-text');
            
            // Validation states
            let isOtpValid = false;
            let hasAttemptedSubmit = false;
            
            // Validation function
            function validateOTP() {
                const otp = Array.from(otpInputs).map(input => input.value).join('');
                const otpLength = otp.length;
                
                // Hide all validation messages first
                otpError.classList.add('hidden');
                otpSuccess.classList.add('hidden');
                
                // Remove all validation classes from inputs
                otpInputs.forEach(input => {
                    input.classList.remove('border-red-500', 'border-green-500', 'bg-red-50', 'bg-green-50', 'dark:bg-red-900/20', 'dark:bg-green-900/20');
                    input.classList.add('border-gray-300', 'dark:border-gray-600');
                });
                
                if (otpLength === 0) {
                    // No input yet
                    return false;
                } else if (otpLength < 6) {
                    // Incomplete OTP
                    showError('Please enter all 6 digits of the OTP');
                    highlightIncompleteInputs(otpLength);
                    return false;
                } else if (!/^\d{6}$/.test(otp)) {
                    // Invalid characters
                    showError('OTP must contain only numbers');
                    highlightAllInputsAsError();
                    return false;
                } else {
                    // Valid OTP
                    showSuccess();
                    highlightAllInputsAsSuccess();
                    return true;
                }
            }
            
            // Show error message with animation
            function showError(message) {
                otpErrorText.textContent = message;
                otpError.classList.remove('hidden');
                otpError.classList.add('animate-pulse');
                
                // Remove pulse animation after 2 seconds
                setTimeout(() => {
                    otpError.classList.remove('animate-pulse');
                }, 2000);
            }
            
            // Show success message with animation
            function showSuccess() {
                otpSuccess.classList.remove('hidden');
                otpSuccess.classList.add('animate-pulse');
                
                // Remove pulse animation after 2 seconds
                setTimeout(() => {
                    otpSuccess.classList.remove('animate-pulse');
                }, 2000);
            }
            
            // Highlight incomplete inputs as error
            function highlightIncompleteInputs(filledCount) {
                otpInputs.forEach((input, index) => {
                    if (index < filledCount) {
                        // Valid filled inputs
                        input.classList.remove('border-gray-300', 'dark:border-gray-600');
                        input.classList.add('border-green-500', 'bg-green-50', 'dark:bg-green-900/20');
                    } else {
                        // Empty inputs that need to be filled
                        input.classList.remove('border-gray-300', 'dark:border-gray-600');
                        input.classList.add('border-red-500', 'bg-red-50', 'dark:bg-red-900/20');
                    }
                });
            }
            
            // Highlight all inputs as error
            function highlightAllInputsAsError() {
                otpInputs.forEach(input => {
                    input.classList.remove('border-gray-300', 'dark:border-gray-600');
                    input.classList.add('border-red-500', 'bg-red-50', 'dark:bg-red-900/20');
                });
            }
            
            // Highlight all inputs as success
            function highlightAllInputsAsSuccess() {
                otpInputs.forEach(input => {
                    input.classList.remove('border-gray-300', 'dark:border-gray-600');
                    input.classList.add('border-green-500', 'bg-green-50', 'dark:bg-green-900/20');
                });
            }
            
            // Reset validation state
            function resetValidation() {
                otpError.classList.add('hidden');
                otpSuccess.classList.add('hidden');
                otpInputs.forEach(input => {
                    input.classList.remove('border-red-500', 'border-green-500', 'bg-red-50', 'bg-green-50', 'dark:bg-red-900/20', 'dark:bg-green-900/20');
                    input.classList.add('border-gray-300', 'dark:border-gray-600');
                });
            }
            
            otpInputs.forEach((input, index) => {
                input.addEventListener('input', function(e) {
                    const value = e.target.value;
                    
                    // Only allow numbers
                    if (!/^\d*$/.test(value)) {
                        e.target.value = '';
                        return;
                    }
                    
                    // Move to next input if value is entered
                    if (value && index < otpInputs.length - 1) {
                        otpInputs[index + 1].focus();
                    }
                    
                    // Validate OTP in real-time
                    validateOTP();
                });
                
                input.addEventListener('keydown', function(e) {
                    // Move to previous input on backspace if current input is empty
                    if (e.key === 'Backspace' && !e.target.value && index > 0) {
                        otpInputs[index - 1].focus();
                    }
                });
                
                input.addEventListener('paste', function(e) {
                    e.preventDefault();
                    const pastedData = e.clipboardData.getData('text').slice(0, 6);
                    
                    if (/^\d{6}$/.test(pastedData)) {
                        otpInputs.forEach((input, i) => {
                            input.value = pastedData[i] || '';
                        });
                        otpInputs[5].focus();
                        validateOTP();
                    } else {
                        showError('Please paste a valid 6-digit OTP');
                    }
                });
                
                // Add focus effects
                input.addEventListener('focus', function() {
                    if (!hasAttemptedSubmit) {
                        resetValidation();
                    }
                });
            });

            // Timer functionality
            let timeLeft = 300; // 5 minutes in seconds
            const timerElement = document.getElementById('timer');
            const resendBtn = document.getElementById('resend-btn');
            
            function updateTimer() {
                const minutes = Math.floor(timeLeft / 60);
                const seconds = timeLeft % 60;
                timerElement.textContent = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
                
                if (timeLeft <= 0) {
                    resendBtn.disabled = false;
                    resendBtn.classList.remove('text-gray-400', 'cursor-not-allowed');
                    resendBtn.classList.add('text-green-600', 'hover:text-green-500');
                    timerElement.textContent = '00:00';
                } else {
                    timeLeft--;
                    setTimeout(updateTimer, 1000);
                }
            }
            
            // Start timer
            updateTimer();
            
            // Resend button functionality
            resendBtn.addEventListener('click', function() {
                if (timeLeft <= 0) {
                    // Reset timer
                    timeLeft = 300;
                    updateTimer();
                    
                    // Disable resend button
                    resendBtn.disabled = true;
                    resendBtn.classList.add('text-gray-400', 'cursor-not-allowed');
                    resendBtn.classList.remove('text-green-600', 'hover:text-green-500');
                    
                    // Show loading state
                    const originalText = resendBtn.textContent;
                    resendBtn.textContent = 'Sending...';
                    
                    setTimeout(() => {
                        resendBtn.textContent = originalText;
                    }, 2000);
                }
            });

            // Form submission handler with enhanced validation
            document.getElementById('otp-form').addEventListener('submit', function(e) {
                e.preventDefault();
                
                hasAttemptedSubmit = true;
                
                // Validate OTP
                const isValid = validateOTP();
                
                if (!isValid) {
                    // Shake animation for invalid submission
                    const form = document.getElementById('otp-form');
                    form.classList.add('animate-pulse');
                    setTimeout(() => {
                        form.classList.remove('animate-pulse');
                    }, 500);
                    
                    // Focus on first empty input
                    const firstEmptyInput = Array.from(otpInputs).find(input => !input.value);
                    if (firstEmptyInput) {
                        firstEmptyInput.focus();
                    }
                    return;
                }
                
                // Simulate form submission
                const submitButton = e.target.querySelector('button[type="submit"]');
                const originalText = submitButton.innerHTML;
                
                // Show loading state with enhanced animation
                submitButton.innerHTML = `
                    <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                    Verifying...
                `;
                submitButton.disabled = true;
                
                // Add success animation to inputs
                otpInputs.forEach((input, index) => {
                    setTimeout(() => {
                        input.classList.add('scale-110', 'shadow-lg');
                        setTimeout(() => {
                            input.classList.remove('scale-110', 'shadow-lg');
                        }, 200);
                    }, index * 100);
                });
                
                // Simulate API call
                setTimeout(() => {
                    // Hide the form and show success message
                    document.getElementById('otp-form').parentElement.classList.add('hidden');
                    document.getElementById('success-message').classList.remove('hidden');
                    
                    // Add entrance animation to success message
                    const successMessage = document.getElementById('success-message');
                    successMessage.classList.add('animate-bounce');
                    setTimeout(() => {
                        successMessage.classList.remove('animate-bounce');
                    }, 1000);
                    
                    // Redirect to reset password page after 3 seconds
                    setTimeout(() => {
                        window.location.href = 'reset-password.jsp';
                    }, 3000);
                }, 2000);
            });

            
        </script>
    </body>
</html> 