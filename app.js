// Get the login form
const form = document.getElementById("loginForm");

// Get the input fields
const usernameInput = document.getElementById("username");
const passwordInput = document.getElementById("password");

// Get the error message elements
const usernameError = document.getElementById("usernameError");
const passwordError = document.getElementById("passwordError");


// Function to show validation errors
function showError(inputEl, errorEl, message) {
  errorEl.textContent = message;
  errorEl.style.display = "block";
  inputEl.classList.add("input-error");
}


// Function to clear validation errors
function clearError(inputEl, errorEl) {
  errorEl.textContent = "";
  errorEl.style.display = "none";
  inputEl.classList.remove("input-error");
}


// Handle form submission
form.addEventListener("submit", (e) => {

  e.preventDefault(); // Prevent page refresh

  // Clear old errors
  clearError(usernameInput, usernameError);
  clearError(passwordInput, passwordError);

  let ok = true;

  // Validate username
  if (usernameInput.value.trim() === "") {
    showError(usernameInput, usernameError, "Username is required.");
    ok = false;
  }

  // Validate password
  if (passwordInput.value.trim() === "") {
    showError(passwordInput, passwordError, "Password is required.");
    ok = false;
  }

  if (!ok) return;

  // Demo behavior for now
  alert("Signed in (demo). Next step: authenticate + lookup role server-side.");

});


// Clear errors while typing
usernameInput.addEventListener("input", () => clearError(usernameInput, usernameError));
passwordInput.addEventListener("input", () => clearError(passwordInput, passwordError));


// Contact admin link (demo)
document.getElementById("requestAccessLink").addEventListener("click", (e) => {
  e.preventDefault();
  alert("For this project: accounts are created by an administrator (no public sign-up).");
});