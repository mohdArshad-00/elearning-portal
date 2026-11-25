document.addEventListener("DOMContentLoaded", function () {
    // Confirm delete forms
    document.querySelectorAll("form.confirm-delete").forEach(function (form) {
        form.addEventListener("submit", function (e) {
            if (!confirm("Are you sure you want to delete this item? This action cannot be undone.")) {
                e.preventDefault();
            }
        });
    });

    // Quick-fill demo credentials on login page
    document.querySelectorAll(".demo-fill-btn").forEach(function (btn) {
        btn.addEventListener("click", function () {
            const emailInput = document.getElementById("loginEmail");
            const passInput = document.getElementById("loginPassword");
            if (emailInput && passInput) {
                emailInput.value = this.dataset.email;
                passInput.value = "password123";
            }
        });
    });
});
