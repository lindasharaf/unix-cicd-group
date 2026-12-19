// Recommendation logic, kept separate from the web server so it can be unit-tested.

// Clean up what the user typed: trim spaces and use lower case.
function normalizeWord(input) {
  if (typeof input !== 'string') return '';
  return input.trim().toLowerCase();
}

// query(sql, params) must return an array of rows.
async function recommend(query, input) {
  const word = normalizeWord(input);
  if (!word) {
    return { found: false, word, synonyms: [], restaurants: [], message: 'Please type a word.' };
  }

  // 1) Look up the synonyms of the word (both directions).
  const synRows = await query(
    `SELECT synonym AS term FROM word_synonyms WHERE word = ?
     UNION
     SELECT word AS term FROM word_synonyms WHERE synonym = ?`,
    [word, word]
  );
  const synonyms = synRows.map((r) => r.term);

  // 2) The word and its synonyms may name a cuisine; recommend restaurants for it.
  const terms = [word, ...synonyms];
  const placeholders = terms.map(() => '?').join(', ');
  const restaurants = await query(
    `SELECT name, cuisine, city, price_range, rating, description
     FROM restaurants
     WHERE cuisine IN (${placeholders})
     ORDER BY rating DESC
     LIMIT 5`,
    terms
  );

  if (synonyms.length === 0 && restaurants.length === 0) {
    return {
      found: false,
      word,
      synonyms,
      restaurants,
      message: `Sorry, we don't know "${word}" yet. Try pizza, shawarma, sushi, burger or dessert.`,
    };
  }

  return { found: true, word, synonyms, restaurants, message: '' };
}

module.exports = { normalizeWord, recommend };
