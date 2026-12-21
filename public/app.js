const form = document.getElementById('search-form');
const input = document.getElementById('word');
const result = document.getElementById('result');

// Escape text before putting it in the page.
function esc(text) {
  const div = document.createElement('div');
  div.textContent = String(text);
  return div.innerHTML;
}

form.addEventListener('submit', async (event) => {
  event.preventDefault();
  const word = input.value.trim();
  if (!word) return;

  result.innerHTML = '<p>Searching...</p>';

  try {
    const response = await fetch('/api/recommend?word=' + encodeURIComponent(word));
    const data = await response.json();

    if (!data.found) {
      result.innerHTML = `<p class="error">${esc(data.message)}</p>`;
      return;
    }

    let html = '';
    if (data.synonyms.length > 0) {
      html += '<div class="synonyms"><strong>Synonyms:</strong> ';
      html += data.synonyms.map((s) => `<span class="tag">${esc(s)}</span>`).join('');
      html += '</div>';
    }

    if (data.restaurants.length > 0) {
      html += '<h2>Recommended for you</h2>';
      for (const r of data.restaurants) {
        html += `
          <div class="restaurant">
            <h3>${esc(r.name)}</h3>
            <div class="meta">${esc(r.cuisine)} · ${esc(r.city)} · ${esc(r.price_range)} · ⭐ ${esc(r.rating)}</div>
            <p>${esc(r.description)}</p>
          </div>`;
      }
    }

    result.innerHTML = html;
  } catch (err) {
    result.innerHTML = '<p class="error">Could not reach the server.</p>';
  }
});
