const $ = s => document.querySelector(s);
document.documentElement.classList.add('js');

// 1. Mobile navigation
$('#menu').addEventListener('click', e => {
  const open = $('#nav').classList.toggle('open');
  e.currentTarget.setAttribute('aria-expanded', open);
});

// 2. Light/dark mode
function setTheme(dark) {
  document.documentElement.dataset.theme = dark ? 'dark' : 'light';
  $('#theme').setAttribute('aria-pressed', dark);
  try { localStorage.setItem('dark', dark); } catch {}
}
let saved = false;
try { saved = localStorage.getItem('dark') === 'true'; } catch {}
setTheme(saved);
$('#theme').addEventListener('click', () => setTheme(document.documentElement.dataset.theme !== 'dark'));

// 3. Gallery lightbox
document.addEventListener('click', e => {
  const shot = e.target.closest('.shot');
  if (!shot) return;
  const img = shot.querySelector('img'), big = $('#box img');
  big.src = img.src; big.alt = img.alt;
  $('#box').showModal();
});
$('#close')?.addEventListener('click', () => $('#box').close());

// 4. Catering price calculator
$('#calc')?.addEventListener('submit', e => {
  e.preventDefault();
  const guests = Number($('#guests').value);
  const rates = $('#set').value.split(',').map(Number);
  const rate = rates[guests <= 50 ? 0 : guests <= 100 ? 1 : 2];
  const peso = n => '₱' + n.toLocaleString('en-PH');
  const total = guests * rate;
  $('#total').textContent = `${guests} × ${peso(rate)} = ${peso(total)}. Minimum down payment: ${peso(total / 2)}. Extra fees not included.`;
});

// 5. Contact form validation
const messages = {
  name: 'Enter your name (at least 2 characters).',
  phone: 'Enter a number like 09XXXXXXXXX.',
  email: 'Enter a valid email address or leave it blank.',
  message: 'Write at least 10 characters.'
};
function check(field) {
  const value = field.value.trim();
  const ok = field.validity.valid && (!field.required || value.length >= (field.minLength > 0 ? field.minLength : 1));
  field.setAttribute('aria-invalid', !ok);
  $(`#${field.id}-e`).textContent = ok ? '' : messages[field.id];
  return ok;
}
$('#inquiry')?.addEventListener('submit', async e => {
  e.preventDefault();
  const fields = [...e.target.querySelectorAll('input, textarea')];
  const bad = fields.filter(f => !check(f));
  const status = $('#status');
  status.textContent = '';
  if (bad.length) return bad[0].focus();
  const data = Object.fromEntries(['name', 'phone', 'email', 'message'].map(id => [id, $('#' + id).value.trim()]));
  const { url, key } = window.DB || {};
  if (url && key) {
    const button = e.target.querySelector('button');
    button.disabled = true;
    status.textContent = 'Sending…';
    try {
      const res = await fetch(`${url}/rest/v1/inquiries`, {
        method: 'POST',
        headers: { apikey: key, 'Content-Type': 'application/json', Prefer: 'return=minimal' },
        body: JSON.stringify(data)
      });
      if (!res.ok) throw new Error(res.status);
      e.target.reset();
      status.textContent = 'Inquiry sent. The restaurant has not confirmed a booking yet.';
      return;
    } catch {
      status.textContent = '';
    } finally {
      button.disabled = false;
    }
  }
  const link = document.createElement('a');
  link.href = `sms:+639350961062?body=${encodeURIComponent(`${data.name} (${data.phone}): ${data.message}`)}`;
  link.textContent = 'Send it as a text message instead';
  status.append('Not sent yet. ', link);
});
