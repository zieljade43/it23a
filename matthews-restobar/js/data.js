// Loads page content from Supabase. If it fails, the built-in HTML stays.
(async () => {
  const { url, key } = window.DB || {};
  if (!url || !key) return;
  const get = async query => {
    const res = await fetch(`${url}/rest/v1/${query}`, { headers: { apikey: key } });
    if (!res.ok) throw new Error(`${query}: ${res.status}`);
    return res.json();
  };
  const el = (tag, text = '', ...children) => {
    const node = document.createElement(tag);
    node.textContent = text;
    node.append(...children);
    return node;
  };
  const fill = async (name, query, build) => {
    const box = document.querySelector(`[data-db="${name}"]`);
    if (!box) return;
    try {
      const rows = await get(query);
      if (rows.length) box.replaceChildren(...build(rows));
    } catch (err) {
      console.error(err);
    }
  };

  fill('menu', 'menu_items?order=sort', rows =>
    [...new Set(rows.map(r => r.category))].map(cat => {
      const body = el('tbody', '', ...rows.filter(r => r.category === cat).map(r => {
        const th = el('th', r.name);
        th.scope = 'row';
        return el('tr', '', th, el('td', `₱${r.price}`));
      }));
      return el('article', '', el('table', '', el('caption', cat), body));
    }));

  ['Regular', 'Special'].forEach(type =>
    fill(`sets-${type}`, `catering_sets?type=eq.${type}&order=sort`, rows =>
      rows.map(r => {
      const card = el('article', '', el('h3', r.code), el('ul', '', ...r.dishes.map(d => el('li', d))));
      if (r.image) {
        const img = el('img');
        img.src = r.image;
        img.alt = r.image_alt || '';
        img.className = 'dish';
        card.querySelector('h3').after(img);
      }
      return card;
    })));

  ['events', 'food', 'gallery'].forEach(section =>
    fill(`photos-${section}`, `photos?section=eq.${section}&order=sort`, rows => rows.map(r => {
      const img = el('img');
      img.src = r.src;
      img.alt = r.alt;
      img.loading = 'lazy';
      const button = el('button', '', img);
      button.className = 'shot';
      return r.caption ? el('figure', '', button, el('figcaption', r.caption)) : button;
    })));

  fill('terms', 'terms?order=sort', rows => rows.map(r => el('li', r.body)));

  fill('contacts', 'contacts?order=sort', rows => rows.flatMap((r, i) => {
    const link = el('a', r.phone);
    link.href = `tel:${r.phone.replace(/\s/g, '')}`;
    return [i ? ', ' : '', link, ` (${r.label})`];
  }));

  // Calculator rates and the price lines
  const select = document.querySelector('#set');
  if (!select) return;
  try {
    for (const r of await get('catering_rates?order=id')) {
      const option = [...select.options].find(o => o.text === r.type);
      if (option) option.value = [r.small, r.medium, r.large].join(',');
      const line = document.querySelector(`[data-db="sets-${r.type}"]`)?.previousElementSibling;
      if (line) line.textContent = `Per person: ₱${r.small} (1–50 guests), ₱${r.medium} (51–100), ₱${r.large} (101 and up).`;
    }
  } catch (err) {
    console.error(err);
  }
})();
