
document.addEventListener("DOMContentLoaded", function () {
     // Password validation and strength checker
     const newPasswordInput = document.getElementById('new-password');
     const confirmPasswordInput = document.getElementById('confirm-password');
     const togglePasswordBtn = document.getElementById('toggle-password');
     const toggleConfirmPasswordBtn = document.getElementById('toggle-confirm-password');
     const strengthBar = document.getElementById('strength-bar');
     const strengthText = document.getElementById('strength-text');
     const submitBtn = document.getElementById('submit-button');
     const submitText = document.getElementById('submit-text');
     const submitLoading = document.getElementById('submit-loading');
     const passwordError = document.getElementById('password-error');
     const passwordSuccess = document.getElementById('password-success');
     const passwordErrorText = document.getElementById('password-error-text');
     const passwordSuccessText = document.getElementById('password-success-text');
     const resetTokenInput = document.getElementById('reset-token');
     const resetEmailInput = document.getElementById('reset-email');
     const tokenErrorMessage = document.getElementById('token-error-message');

     // Password requirements
     const requirements = {
          length: { element: document.getElementById('req-length'), regex: /.{8,}/ },
          uppercase: { element: document.getElementById('req-uppercase'), regex: /[A-Z]/ },
          lowercase: { element: document.getElementById('req-lowercase'), regex: /[a-z]/ },
          number: { element: document.getElementById('req-number'), regex: /[0-9]/ },
          special: { element: document.getElementById('req-special'), regex: /[!@#$%^&*(),.?":{}|<>]/ }
     };

     // Toggle password visibility
     function togglePasswordVisibility(input, button) {
          const type = input.type === 'password' ? 'text' : 'password';
          input.type = type;

          const icon = button.querySelector('svg');
          if (type === 'text') {
               icon.innerHTML = `<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.878 9.878L3 3m6.878 6.878L21 21"></path>`;
          } else {
               icon.innerHTML = `
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                        `;
          }
     }

     togglePasswordBtn.addEventListener('click', () => togglePasswordVisibility(newPasswordInput, togglePasswordBtn));
     toggleConfirmPasswordBtn.addEventListener('click', () => togglePasswordVisibility(confirmPasswordInput, toggleConfirmPasswordBtn));

     // Check password strength
     function checkPasswordStrength(password) {
          let score = 0;
          let metRequirements = 0;

          // Check each requirement
          Object.keys(requirements).forEach(req => {
               const { element, regex } = requirements[req];
               const isValid = regex.test(password);

               if (isValid) {
                    element.classList.remove('text-gray-500', 'dark:text-gray-400');
                    element.classList.add('text-green-600', 'dark:text-green-400');
                    element.querySelector('svg').innerHTML = `<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>`;
                    metRequirements++;
                    score += 20; // Each requirement adds 20 points (5 requirements = 100 points max)
               } else {
                    element.classList.remove('text-green-600', 'dark:text-green-400');
                    element.classList.add('text-gray-500', 'dark:text-gray-400');
                    element.querySelector('svg').innerHTML = `<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>`;
               }
          });

          // Additional strength factors
          if (password.length >= 12) score += 10;
          if (password.length >= 16) score += 10;
          if (/(.)\1{2,}/.test(password)) score -= 10; // Penalty for repeated characters
          if(password.length < 8) score = 20;

          return { score: Math.min(score, 100), metRequirements };

     };

     // Update strength indicator
     function updateStrengthIndicator(password) {
          const { score, metRequirements } = checkPasswordStrength(password);

          // Ensure minimum width for visibility
          let minWidth = password.length > 0 ? Math.max(score, 5) : 0;

          strengthBar.style.width = minWidth + "%";


          // Remove all existing color classes
          strengthBar.classList.remove('!bg-red-500', '!bg-yellow-500', '!bg-lime-500', '!bg-emerald-500');

          if (score < 40 || !requirements.length.regex.test(password)) {
               strengthBar.classList.add('!bg-red-500');
               strengthText.textContent = 'Weak';
               strengthText.className = 'text-xs font-semibold text-red-600 dark:text-red-400';
          } else if (score < 70) {
               strengthBar.classList.add('!bg-yellow-500');
               strengthText.textContent = 'Fair';
               strengthText.className = 'text-xs font-semibold text-yellow-600 dark:text-yellow-400';
          } else if (score < 90) {
               strengthBar.classList.add('!bg-lime-500');
               strengthText.textContent = 'Good';
               strengthText.className = 'text-xs font-semibold text-green-600 dark:text-green-400';
          } else {
               strengthBar.classList.add('!bg-emerald-500');
               strengthText.textContent = 'Strong';
               strengthText.className = 'text-xs font-semibold text-emerald-600 dark:text-emerald-400';
          }
     }

     // Validate passwords
     function validatePasswords() {
          const newPassword = newPasswordInput.value;
          const confirmPassword = confirmPasswordInput.value;

          // Hide all validation messages
          passwordError.classList.add('hidden');
          passwordSuccess.classList.add('hidden');

          // Check for empty passwords
          if (!newPassword.trim()) {
               showError('New password cannot be empty');
               return false;
          }

          if (!confirmPassword.trim()) {
               showError('Confirm password cannot be empty');
               return false;
          }

          // Check if passwords match
          if (newPassword !== confirmPassword) {
               showError('Passwords do not match');
               return false;
          }

          // Check password strength
          const { score, metRequirements } = checkPasswordStrength(newPassword);

          // Only block weak passwords (score < 40), allow fair and above
          if (!requirements.length.regex.test(newPassword) && !metRequirements <= 3 ) {
               showError('Password is too weak. Please choose a stronger password.');
               return false;
          };

          // For fair passwords (40-69), show a warning but allow
          if (score >= 40 && score < 70) {
               showSuccess('Password strength is fair. You can proceed, but consider making it stronger for better security.');
          } else {
               showSuccess();
          }

          return true;
     }

     function showError(message) {
          passwordErrorText.textContent = message;
          passwordError.classList.remove('hidden');
          passwordError.classList.add('animate-pulse');
          setTimeout(() => passwordError.classList.remove('animate-pulse'), 2000);
     }

     function showSuccess(message = 'Password is strong and secure!') {
          passwordSuccessText.textContent = message;
          passwordSuccess.classList.remove('hidden');
          passwordSuccess.classList.add('animate-pulse');
          setTimeout(() => passwordSuccess.classList.remove('animate-pulse'), 2000);
     }

     // Event listeners
     newPasswordInput.addEventListener('input', function () {
          if (this.value.trim() !== "") {
               updateStrengthIndicator(this.value);
          } else {
               // Reset strength indicator for empty password
               updateStrengthIndicator('');
          }
          updateButtonState();
     });

     confirmPasswordInput.addEventListener('input', function () {
          updateButtonState();
     });

     // Form submission
     document.getElementById('reset-password-form').addEventListener('submit', function (e) {
          e.preventDefault();

          if (!validatePasswords()) {
               return;
          }

          // Show loading state
          submitBtn.disabled = true;
          submitText.classList.add('hidden');
          submitLoading.classList.remove('hidden');
          submitLoading.classList.add('flex');

          // For now, simulate the password reset process
          // In production, this would submit to the ResetPasswordServlet
          setTimeout(() => {
               // Hide form and show success message
               document.getElementById('reset-password-form').parentElement.classList.add('hidden');
               document.getElementById('success-message').classList.remove('hidden');

               // Add entrance animation
               const successMessage = document.getElementById('success-message');
               successMessage.classList.add('animate-bounce');
               setTimeout(() => successMessage.classList.remove('animate-bounce'), 1000);

          }, 2000);
     });


     // Initialize theme on page load
     document.addEventListener('DOMContentLoaded', function () {
          validateResetToken();

          // Initialize password strength indicator
          updateStrengthIndicator('');
     });

     // Validate reset token from URL parameters
     function validateResetToken() {
          const urlParams = new URLSearchParams(window.location.search);
          const token = urlParams.get('token');
          const email = urlParams.get('email');

          // If token and email are provided, validate them
          if (token && email) {
               // Set hidden fields
               resetTokenInput.value = token;
               resetEmailInput.value = email;
               return true;
          } else {
               // For testing purposes, allow the form to work without tokens
               // In production, you would want to show the error
               return true;
          }
     }

     function showTokenError() {
          document.getElementById('reset-password-form').parentElement.classList.add('hidden');
          tokenErrorMessage.classList.remove('hidden');
          tokenErrorMessage.classList.add('animate-bounce');
          setTimeout(() => tokenErrorMessage.classList.remove('animate-bounce'), 1000);
     }

     // Update button state based on validation
     function updateButtonState() {
          const newPassword = newPasswordInput.value.trim();
          const confirmPassword = confirmPasswordInput.value.trim();

          // Disable button if passwords are empty
          if (!newPassword || !confirmPassword) {
               submitBtn.disabled = true;
               submitBtn.classList.add('opacity-50', 'cursor-not-allowed');
               return;
          }

          const isValid = validatePasswords();
          submitBtn.disabled = !isValid;

          if (isValid) {
               submitBtn.classList.remove('opacity-50', 'cursor-not-allowed');
          } else {
               submitBtn.classList.add('opacity-50', 'cursor-not-allowed');
          }
     }
});
