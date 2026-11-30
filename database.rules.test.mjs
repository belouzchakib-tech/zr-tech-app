// Checks database.rules.json (orders reads, stock writes). Run: node database.rules.test.mjs
// ponytail: evaluates the rule expressions as JS with mocked snapshots, not the Firebase engine;
// use the Firebase emulator if the rules start relying on engine-specific behaviour.
import fs from 'node:fs';

String.prototype.matches = function (re) { return re.test(this); };
const at = (o, p) => p.reduce((v, k) => (v == null || typeof v !== 'object' ? undefined : v[k]), o);
const snap = (tree, path = []) => {
  const v = at(tree, path);
  return {
    val: () => (v === undefined ? null : v),
    exists: () => v !== undefined && v !== null,
    isNumber: () => typeof v === 'number',
    isString: () => typeof v === 'string',
    hasChildren: ks => ks.every(k => at(v, [k]) !== undefined),
    child: k => { if (typeof k !== 'string') throw Error('child(null)'); return snap(tree, [...path, ...k.split('/')]); },
    parent: () => { if (!path.length) throw Error('parent of root'); return snap(tree, path.slice(0, -1)); },
  };
};
const run = (expr, scope) => {
  if (typeof expr === 'boolean') return expr;
  try { return !!Function(...Object.keys(scope), `return (${expr})`)(...Object.values(scope)); }
  catch { return false; } // a rule that errors is denied
};
// True when some rule on the way from the root to `path` grants `kind`.
const allowed = (rules, kind, path, before, after, uid, query) => {
  let node = rules, vars = {};
  for (let i = 0; ; i++) {
    const p = path.slice(0, i);
    const scope = { ...vars, auth: uid ? { uid } : null, root: snap(before), data: snap(before, p), newData: snap(after, p),
      query: { orderByChild: null, equalTo: null, ...query } };
    if (node[kind] !== undefined && run(node[kind], scope)) return true;
    if (i === path.length) return false;
    const key = path[i], wild = Object.keys(node).find(k => k.startsWith('$'));
    if (node[key] !== undefined) node = node[key];
    else if (wild) { vars = { ...vars, [wild]: key }; node = node[wild]; }
    else return false;
  }
};
const db = () => ({
  users: { adm: { role: 'admin' }, ok: { role: 'user', status: 'approved' }, wait: { role: 'user', status: 'pending' } },
  orders: Object.fromEntries(['detail', 'gros'].map(t => [`old_${t}`, { productId: 'p1', categoryId: 'c', subcategoryId: 's', shoppingType: t, quantity: 3 }])),
  products: Object.fromEntries(['detail', 'gros'].map(t => [t, { c: {
    s: { p1: { name: 'A', price: 100, quantity: 10, lastOrder: `old_${t}` }, p2: { name: 'B', price: 5, quantity: 10 },
      p3: { name: 'D', price: 5, quantity: 10, lastOrder: 'deleted' }, p4: { name: 'E', price: 5, lastOrder: 'deleted' } },
    s2: { p1: { name: 'C', price: 5, quantity: 10 } } } }])),
});
const put = (o, path, v) => { const k = path.at(-1); const p = path.slice(0, -1).reduce((n, x) => (n[x] ??= {}), o); if (v === null) delete p[k]; else p[k] = v; };
// Multi-path update: every path must be granted, against the state after the whole update.
const update = (rules, uid, changes) => {
  const before = db(), after = db();
  for (const [p, v] of Object.entries(changes)) put(after, p.split('/'), v);
  return Object.keys(changes).every(p => allowed(rules, '.write', p.split('/'), before, after, uid));
};
const order = (o = {}) => ({ userId: '', productId: 'p1', categoryId: 'c', subcategoryId: 's', shoppingType: 'detail', quantity: 3, ...o });
const buy = (qty, o, { type = 'detail', sub = 's', prod = 'p1', id = 'new1', extra } = {}) => ({
  [`orders/${id}`]: order({ shoppingType: type, ...o }),
  [`products/${type}/c/${sub}/${prod}/quantity`]: qty,
  [`products/${type}/c/${sub}/${prod}/lastOrder`]: id, ...extra });
const P = 'products/detail/c/s/p1';

for (const f of ['database.rules.json', 'zr_tech_app/database.rules.json']) {
  const { rules } = JSON.parse(fs.readFileSync(f, 'utf8'));
  const read = (uid, query) => allowed(rules, '.read', ['orders'], db(), db(), uid, query);
  const mine = uid => ({ orderByChild: 'userId', equalTo: uid });
  const u = (uid, c) => update(rules, uid, c);
  const cases = [
    ['lecture: anonyme', read(null), false],
    ['lecture: admin, tout', read('adm'), true],
    ['lecture: client, les siennes', read('ok', mine('ok')), true],
    ['lecture: client, tout', read('ok'), false],
    ['lecture: client, celles d un autre', read('ok', mine('wait')), false],
    ['admin fixe le stock', u('adm', { 'products/detail/c/s/p1/quantity': 500 }), true],
    ['admin modifie le produit', u('adm', { 'products/gros/c/s/p1': { name: 'A', price: 1, quantity: 4 } }), true],
    ['commande sans toucher au stock (secours)', u(null, { 'orders/new1': order() }), true],
    ['detail: visiteur commande', u(null, buy(7)), true],
    ['gros: visiteur', u(null, buy(7, {}, { type: 'gros' })), false],
    ['gros: visiteur, lastOrder seul', u(null, { 'orders/new1': order(), 'products/gros/c/s/p1/lastOrder': 'new1' }), false],
    ['gros: client en attente', u('wait', buy(7, {}, { type: 'gros' })), false],
    ['gros: en attente, lastOrder seul', u('wait', { 'orders/new1': order(), 'products/gros/c/s/p1/lastOrder': 'new1' }), false],
    ['gros: en attente, commande supprimee recreee', u('wait', { 'orders/deleted': order({ productId: 'p3', shoppingType: 'gros' }), 'products/gros/c/s/p3/quantity': 7 }), false],
    ['une commande detail pour baisser le gros', u('ok', { ...buy(7), 'products/gros/c/s/p1/quantity': 7, 'products/gros/c/s/p1/lastOrder': 'new1' }), false],
    ['une commande gros pour baisser le detail', u('ok', { ...buy(7, {}, { type: 'gros' }), [`${P}/quantity`]: 7, [`${P}/lastOrder`]: 'new1' }), false],
    ...['detail', 'gros'].flatMap(type => {
      const Q = `products/${type}/c/s/p1`, b = (qty, o, opt) => u('ok', buy(qty, o, { type, ...opt }));
      return [
        ['commande 3 sur 10', b(7), true],
        ['commande de tout le stock', b(0, { quantity: 10 }), true],
        ['commande plus grande que le stock -> 0', b(0, { quantity: 12 }), true],
        ['premiere commande du produit', b(9, { productId: 'p2', quantity: 1 }, { prod: 'p2' }), true],
        ['stock a 0 sans commande', u('ok', { [`${Q}/quantity`]: 0 }), false],
        ['stock augmente', u('ok', { [`${Q}/quantity`]: 999 }), false],
        ['stock negatif', b(-1), false],
        ['baisse plus forte que la commande', b(0), false],
        ['hausse avec commande', b(13), false],
        ['quantite negative', b(13, { quantity: -3 }), false],
        ['quantite nulle', b(10, { quantity: 0 }), false],
        ['quantite decimale', b(8.5, { quantity: 1.5 }), false],
        ['quantite texte', b(7, { quantity: '3' }), false],
        ['stock texte', b('7'), false],
        ['suppression du stock', b(null), false],
        ['ancienne commande reutilisee', u('ok', { [`${Q}/quantity`]: 7, [`${Q}/lastOrder`]: `old_${type}` }), false],
        ['baisse repetee avec la meme commande', u('ok', { [`${Q}/quantity`]: 7 }), false],
        ['lastOrder seul, sans commande', u('ok', { [`${Q}/lastOrder`]: 'zzz' }), false],
        ['lastOrder vers une ancienne commande', u('ok', { [`${Q}/lastOrder`]: `old_${type}` }), false],
        ['lastOrder avec chemin', u('ok', { 'orders/x': { y: order({ shoppingType: type }) }, [`${Q}/quantity`]: 7, [`${Q}/lastOrder`]: 'x/y' }), false],
        ['commande d un autre produit', b(7, { productId: 'p2' }), false],
        ['autre sous-categorie, meme id', b(7, {}, { sub: 's2' }), false],
        ['autre categorie, meme id', b(7, { categoryId: 'c2' }), false],
        ['produit fantome', b(0, { productId: 'ghost' }, { prod: 'ghost' }), false],
        ['produit fantome, lastOrder seul', u('ok', { 'orders/new1': order({ productId: 'ghost' }), [`products/${type}/c/s/ghost/lastOrder`]: 'new1' }), false],
        ['produit fantome, stock seul', u('ok', { 'orders/new1': order({ productId: 'ghost', shoppingType: type }), [`products/${type}/c/s/ghost/quantity`]: 0 }), false],
        ['stock cree sur un produit sans stock', u('ok', { 'orders/deleted': order({ productId: 'p4', shoppingType: type }), [`products/${type}/c/s/p4/quantity`]: 0 }), false],
        ['prix modifie en meme temps', b(7, {}, { extra: { [`${Q}/price`]: 1 } }), false],
      ].map(([n, ...r]) => [`${type}: ${n}`, ...r]);
    }),
    ['modifier une commande existante', u('ok', { 'orders/old_detail': order({ quantity: 1 }) }), false],
  ];
  const bad = cases.filter(c => c[1] !== c[2]);
  console.log(`${f}: ${cases.length - bad.length}/${cases.length}`);
  for (const b of bad) console.log(`  ECHEC ${b[0]} (obtenu ${b[1]})`);
  if (bad.length) process.exitCode = 1;
}
