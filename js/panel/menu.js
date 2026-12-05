(() => {
  const shell = document.querySelector(".admin-shell");
  const sidebar = document.querySelector(".admin-sidebar");
  const toggles = document.querySelectorAll("[data-nav-toggle]");
  if (!shell || !sidebar || !toggles.length) return;

  const setExpanded = value => toggles.forEach(t => t.setAttribute("aria-expanded", String(value)));

  const close = () => {
    shell.classList.remove("admin-nav-open");
    setExpanded(false);
  };

  toggles.forEach(toggle => toggle.addEventListener("click", event => {
    event.stopPropagation();
    const opened = shell.classList.toggle("admin-nav-open");
    setExpanded(opened);
  }));

  sidebar.querySelectorAll("a").forEach(link => link.addEventListener("click", close));
  document.addEventListener("keydown", event => {
    if (event.key === "Escape") close();
  });
  document.addEventListener("click", event => {
    if (shell.classList.contains("admin-nav-open") && !sidebar.contains(event.target)) {
      close();
    }
  });
})();
