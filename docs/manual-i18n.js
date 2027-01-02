// Always translate from the Chinese source. IDs, event numbers and GML literals stay stable.
function localizeManual(api, examples, sections, translate) {
  function lines(text) {
    return text.replace(/[^\r\n]+/g, line => {
      const key = line.trim();
      return /[一-鿿]/.test(key) ? line.replace(key, () => translate(key)) : line;
    });
  }
  function comments(source) {
    return source.replace(/"(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|\/\/([^\r\n]*)|\/\*([^]*?)\*\//g,
      (match, single, block) => single !== undefined ? '//' + lines(single) :
        block !== undefined ? '/*' + lines(block) + '*/' : match);
  }
  function entry(value, key) {
    if (typeof value === 'string') return key === 'ex' ? comments(value) : lines(value);
    if (Array.isArray(value)) return value.map(item => entry(item));
    if (!value || typeof value !== 'object') return value;
    return Object.fromEntries(Object.entries(value).map(([k, v]) => [k, entry(v, k)]));
  }
  const localized = {...api};
  for (const key of ['categories','objectsGroups','functions','objects','enemyEvents','boneTypes']) {
    localized[key] = entry(api[key]);
  }
  localized.snippets = Object.fromEntries(Object.entries(api.snippets).map(([k,v]) => [k, comments(v)]));
  return {
    api: localized,
    examples: examples.map(e => ({
      ...e, title: lines(e.title), scene: lines(e.scene), files: entry(e.files),
      code: e.code.map(c => ({...c, t: lines(c.t), b: c.lang === 'gml' ? comments(c.b) : lines(c.b)}))
    })),
    sections: sections.map(s => ({
      h: lines(s.h), lead: lines(s.lead),
      body: s.body.replace(/<(h4|p|td|th)>(.*?)<\/\1>/g, (match, tag, body) =>
        '<' + tag + '>' + lines(body) + '</' + tag + '>')
    }))
  };
}
