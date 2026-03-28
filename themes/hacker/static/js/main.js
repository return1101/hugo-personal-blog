document.addEventListener('DOMContentLoaded', () => {
  // active nav
  const path = window.location.pathname;
  document.querySelectorAll('.nav-link').forEach(l => {
    const href = l.getAttribute('href');
    if (path === href || (href !== '/' && path.startsWith(href))) {
      l.classList.add('active');
    }
  });
});
