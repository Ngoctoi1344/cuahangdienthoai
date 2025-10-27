// Admin Menu JavaScript
function toggleAdminDropdown() {
    const dropdown = document.getElementById('adminDropdown');
    dropdown.classList.toggle('show');
}

// Đóng dropdown khi click bên ngoài
document.addEventListener('click', function(event) {
    const adminMenu = document.querySelector('.admin-menu');
    const dropdown = document.getElementById('adminDropdown');
    
    if (adminMenu && dropdown && !adminMenu.contains(event.target)) {
        dropdown.classList.remove('show');
    }
});
