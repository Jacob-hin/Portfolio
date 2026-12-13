
// Smooth scrolling
document.querySelectorAll('a[href^="#"]').forEach
(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        document.querySelector(this.getAttribute('href')).scrollIntoView({
                behavior: 'smooth'
            });
    });
});

// Navbar scroll effect
window.addEventListener('scroll', () => {
    const navbar = document.querySelector('.navbar');
    window.scrollY > 50 ?
        navbar.style.backgroundColor = 'rgba(10, 10, 10, 0.98)' :
        navbar.style.backgroundColor = 'rgba(10, 10, 10, 0.95)';
});

// Fetch README content from GitHub API
const user = 'jacob-hin';
const repo = 'portfolio';

const readme = document.getElementById('readme');

// only fetch README if exists on current page
if (readme) {
    fetch(`https://api.github.com/repos/${user}/${repo}/readme`, {
        headers: {'Accept': 'application/vnd.github.v3.html+json'}
    })
    .then(res => {
        if (!res.ok) throw new Error('GitHub API $(res.status)');
        return res.text();
    })
    .then(html => {
        readme.innerHTML = html;
    })
    .catch(err => {
        readme.innerHTML = `<p class="readme-error">Error loading README: ${err.message}</p>`;
    })
}

// Project page routing
const projectListEl = document.getElementById('project-list');

if (projectListEl) {
  const url = `https://api.github.com/repos/${user}/${repo}/contents/`;

  fetch(url, { headers: { 'Accept': 'application/vnd.github+json' } })
    .then(res => {
      if (!res.ok) throw new Error(`GitHub API ${res.status}`);
      return res.json();
    })
    .then(items => {
      // Only top-level folders, ignore files and README
      const folders = items.filter(item => item.type === 'dir');

      if (folders.length === 0) {
        projectListEl.innerHTML = '<p class="project-empty">No projects yet.</p>';
        return;
      }

      projectListEl.innerHTML = folders.map(folder => `
        <a class="project-item" href="${folder.html_url}" target="_blank" rel="noopener">
          <div class="project-item-name">
            <i class="fa-solid fa-folder"></i>
            ${folder.name}
          </div>
          <span class="project-item-cta">
            View code <i class="fa-solid fa-arrow-up-right-from-square"></i>
          </span>
        </a>
      `).join('');
    })
    .catch(err => {
      projectListEl.innerHTML = '<p class="project-error">Could not load projects.</p>';
      console.error(err);
    });
}