document.addEventListener("DOMContentLoaded", () => {
  // Fetch notifications immediately
  fetchNotifications();

  // Handle form submission
  const form = document.getElementById("addServiceForm");
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const formData = new FormData(form);

    fetch("add_service.php", {
      method: "POST",
      body: formData
    })
    .then(res => res.json())
    .then(data => {
      alert(data.message); // Show success/error message
      form.reset();        // Clear the form
      fetchNotifications(); // Refresh notifications
    })
    .catch(err => {
      console.error(err);
      alert("Error submitting service.");
    });
  });
});

// Function to fetch notifications
function fetchNotifications() {
  fetch("get_notifications.php")
    .then(res => res.json())
    .then(data => {
      const container = document.getElementById("notifications");
      if (data.length === 0) {
        container.innerHTML = "<p>No notifications yet.</p>";
      } else {
        container.innerHTML = data.map(n => `<p>${n.message}</p>`).join("");
      }
    })
    .catch(err => {
      console.error(err);
      document.getElementById("notifications").innerHTML = "<p>Error loading notifications.</p>";
    });
}