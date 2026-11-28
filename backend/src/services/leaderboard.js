// Leaderboard rows from user docs, highest score first (the query already
// sorts). Learners who turned on "Beni sıralamada gösterme" are left out and
// the ranks close up behind them (accessibility Phase 6).

function isHidden(data) {
  return !!(data && data.preferences && data.preferences.hideMeFromLeaderboard === true);
}

/** @param {{id:string, data:object}[]} docs  @param {number} limit */
function buildLeaders(docs, limit) {
  return docs
    .filter((d) => !isHidden(d.data))
    .slice(0, limit)
    .map((d, idx) => {
      const data = d.data || {};
      const fullName = `${data.name || ''} ${data.surname || ''}`.trim();
      const fallback = (data.email || 'Anon').split('@')[0];
      return {
        uid: d.id,
        rank: idx + 1,
        name: fullName.length > 0 ? fullName : fallback,
        score: data.totalScore || 0,
      };
    });
}

module.exports = { buildLeaders, isHidden };
