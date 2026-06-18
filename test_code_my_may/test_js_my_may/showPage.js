// showPage.js

let renderReservations = () => {}; // mock par défaut, remplacée dans l'app réelle

function showPage(pageId) {
  let pages = document.getElementsByClassName('page');
  for (let i = 0; i < pages.length; i++) {
    pages[i].classList.remove('active');
  }

  document.getElementById('page-' + pageId).classList.add('active');

  let links = document.querySelectorAll('.nav-links li a');
  for (let i = 0; i < links.length; i++) {
    links[i].classList.remove('active');
  }

  let navLink = document.getElementById('nav-' + pageId);
  if (navLink) navLink.classList.add('active');

  window.scrollTo(0, 0);
  if (pageId === 'mesres') renderReservations();
}

module.exports = { showPage, setRenderReservations: (fn) => { renderReservations = fn; } };
