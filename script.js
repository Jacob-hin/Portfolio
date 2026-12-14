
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

// Format folder names for display
function formatFolderName(name) {
    return name.replace(/_/g, ' ');
}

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
        if (!res.ok) throw new Error(`GitHub API ${res.status}`);
        return res.text();
    })
    .then(html => {
        readme.innerHTML = html;
    })
    .catch(err => {
        readme.innerHTML = `<p class="readme-error">Error loading README: ${err.message}</p>`;
    });
}

// Project page routing
const projectListEl = document.getElementById('project-list');

if (projectListEl) {
  const url = `https://api.github.com/repos/${user}/${repo}/contents/Projects?ref=main`;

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
        <div class="project-item">
            <div class="project-item-name">
                <i class="fa-solid fa-folder"></i>
                ${formatFolderName(folder.name)}
            </div>
            <div class="project-item-actions">
                <button class="project-item-readmore" data-name="${folder.name}">
                    Read project narrative
                </button>
                <a class="project-item-cta" href="${folder.html_url}" target="_blank" rel="noopener">
                    View code <i class="fa-solid fa-arrow-up-right-from-square" color="white"></i>
                </a>
            </div>
        </div>
      `).join('');
    })
    .catch(err => {
      projectListEl.innerHTML = '<p class="project-error">Could not load projects.</p>';
      console.error(err);
    });
}

// Project modal functionality
const projectModal = document.getElementById('project-modal');
const projectModalContent = document.getElementById('project-modal-content');

if (projectModal && projectModalContent) {
    document.addEventListener('click', async (e) => {
        const btn = e.target.closest('.project-item-readmore');
        if (!btn) return;

        const name = btn.dataset.name;
        projectModal.hidden = false;
        projectModalContent.innerHTML = '';

        try {
            const res = await fetch(`Projects/${name}.md`);
            if (!res.ok) throw new Error(`HTTP ${res.status}`);
            const md = await res.text();
            projectModalContent.innerHTML = marked.parse(md);
        } catch (err) {
            projectModalContent.innerHTML = '<p class="readme-error">Could not load project details.</p>';
            console.error(err);
        }
    });

    projectModal.addEventListener('click', (e) => {
        if (e.target === projectModal || e.target.closest('.project-modal-close')) {
            projectModal.hidden = true;
        }
    });

    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape') projectModal.hidden = true;
    });
}