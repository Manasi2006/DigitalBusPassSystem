// Toggle the dropdown when the profile icon is clicked
function toggleDropdown() {
    var dropdown = document.getElementById('profile-dropdown');
    dropdown.style.display = (dropdown.style.display === 'block') ? 'none' : 'block';
}

// Close the dropdown if clicked outside of it
window.onclick = function(event) {
    if (!event.target.closest('#profile-icon') && !event.target.closest('.dropdown')) {
        var dropdown = document.getElementById('profile-dropdown');
        if (dropdown.style.display === 'block') {
            dropdown.style.display = 'none';
        }
    }
};
