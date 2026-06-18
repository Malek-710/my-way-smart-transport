/* MYWAY — main.js */

/* Compteurs animés */
document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('.counter').forEach(el => {
    const target = parseInt(el.dataset.target) || 0;
    let cur = 0;
    const step = Math.max(1, Math.ceil(target / 60));
    const timer = setInterval(() => {
      cur = Math.min(cur + step, target);
      el.textContent = cur.toLocaleString('fr-FR');
      if (cur >= target) clearInterval(timer);
    }, 30);
  });
});

/* Format numéro de carte */
function formatCard(input) {
  let v = input.value.replace(/\D/g, '').substring(0, 16);
  input.value = v.match(/.{1,4}/g)?.join(' ') || v;
}

/* Toast */
function showToast(msg, type) {
  const old = document.getElementById('toast');
  if (old) old.remove();
  const t = document.createElement('div');
  t.id = 'toast';
  t.textContent = msg;
  Object.assign(t.style, {
    position:'fixed', bottom:'24px', right:'24px',
    background: type === 'error' ? '#fcebeb' : '#eaf3de',
    color: type === 'error' ? '#791F1F' : '#27500A',
    border: '1px solid ' + (type === 'error' ? '#f7c1c1' : '#9FE1CB'),
    padding:'12px 20px', borderRadius:'10px',
    boxShadow:'0 4px 20px rgba(10,36,99,0.12)',
    fontFamily:'Nunito,sans-serif', fontSize:'14px', fontWeight:'600',
    zIndex:'9999', maxWidth:'360px',
  });
  document.body.appendChild(t);
  setTimeout(() => t.remove(), 3500);
}
