
document.getElementById('upload-image-btn').addEventListener('click', function() {
    document.getElementById('image-upload').click();
});

// Image upload functionality
document.getElementById('image-upload').addEventListener('change', function(event) {
    const file = event.target.files[0];
    const reader = new FileReader();

    reader.onload = function(e) {
        document.getElementById('profile-img').src = e.target.result;
    }

    if (file) {
        reader.readAsDataURL(file);
    }
});

// Form submission
document.getElementById('profile-form').addEventListener('submit', function(event) {
    event.preventDefault(); // Prevent the default form submission

    // Gather data
    const name = document.getElementById('user-name').value;
    const address = document.getElementById('user-address').value;
    const passNumber = document.getElementById('user-pass-number').value;
    const startDate = document.getElementById('start-date').value;
    const expiryDate = document.getElementById('expiry-date').value;
    const status = document.getElementById('pass-status').value;

    // You can add code here to handle form data (e.g., send to a server)
    alert(`Profile updated:\nName: ${name}\nAddress: ${address}\nPass Number: ${passNumber}\nStart Date: ${startDate}\nExpiry Date: ${expiryDate}\nStatus: ${status}`);
});

document.getElementById('upload-image-btn').addEventListener('click', function() {
    document.getElementById('image-upload').click();
});

// Image upload functionality
document.getElementById('image-upload').addEventListener('change', function(event) {
    const file = event.target.files[0];
    const reader = new FileReader();

    reader.onload = function(e) {
        document.getElementById('profile-img').src = e.target.result;
    }

    if (file) {
        reader.readAsDataURL(file);
    }
});

// Form submission
document.getElementById('profile-form').addEventListener('submit', function(event) {
    event.preventDefault(); // Prevent the default form submission

    // Gather data
    const name = document.getElementById('user-name').value;
    const address = document.getElementById('user-address').value;
    const passNumber = document.getElementById('user-pass-number').value;
    const startDate = document.getElementById('start-date').value;
    const expiryDate = document.getElementById('expiry-date').value;
    const status = document.getElementById('pass-status').value;

    // You can add code here to handle form data (e.g., send to a server)
    alert(`Profile updated:\nName: ${name}\nAddress: ${address}\nPass Number: ${passNumber}\nStart Date: ${startDate}\nExpiry Date: ${expiryDate}\nStatus: ${status}`);
});

