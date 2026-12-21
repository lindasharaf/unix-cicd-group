const test = require('node:test');
const assert = require('node:assert');
const { normalizeWord, recommend } = require('../recommend');

// A fake database so the tests run without MySQL.
function fakeDb() {
  const synonyms = [
    { word: 'pizza', synonym: 'italian' },
    { word: 'pasta', synonym: 'italian' },
  ];
  const restaurants = [
    { name: 'Roma Corner', cuisine: 'italian', rating: 4.6 },
    { name: 'Burger Hub', cuisine: 'american', rating: 4.2 },
  ];
  return async (sql, params) => {
    if (sql.includes('word_synonyms')) {
      const w = params[0];
      return [
        ...synonyms.filter((s) => s.word === w).map((s) => ({ term: s.synonym })),
        ...synonyms.filter((s) => s.synonym === w).map((s) => ({ term: s.word })),
      ];
    }
    return restaurants.filter((r) => params.includes(r.cuisine));
  };
}

test('normalizeWord trims and lowercases', () => {
  assert.strictEqual(normalizeWord('  PiZZa '), 'pizza');
  assert.strictEqual(normalizeWord(undefined), '');
});

test('a food word returns its synonym and matching restaurants', async () => {
  const result = await recommend(fakeDb(), 'Pizza');
  assert.strictEqual(result.found, true);
  assert.deepStrictEqual(result.synonyms, ['italian']);
  assert.strictEqual(result.restaurants[0].name, 'Roma Corner');
});

test('a cuisine name returns its words as synonyms', async () => {
  const result = await recommend(fakeDb(), 'italian');
  assert.deepStrictEqual(result.synonyms, ['pizza', 'pasta']);
});

test('an unknown word is reported as not found', async () => {
  const result = await recommend(fakeDb(), 'xyz');
  assert.strictEqual(result.found, false);
});

test('an empty input asks the user to type a word', async () => {
  const result = await recommend(fakeDb(), '   ');
  assert.strictEqual(result.found, false);
});
