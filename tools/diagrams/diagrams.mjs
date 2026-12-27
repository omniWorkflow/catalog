// A model's diagram (<name>.svg beside <name>.bpmn), drawn again from its model: the picture OWF draws (bpmn-web's
// bpmnToSvg, the one the model page and the catalog site draw), so a diagram never shows an older model.
//
//   node tools/diagrams/diagrams.mjs [file-or-folder ...] [--all] [--check] [--engine <bpmn-server checkout or bpmn-web package>]
//
// With no file, the catalog's processes/. It draws again every diagram there is; --all also draws one for each model
// that has none. --check writes nothing and exits 1 when a diagram is not its model's as drawn now (or, with --all,
// when a model has none): CI runs it. --engine: a bpmn-server checkout (default ../bpmn-server beside the catalog, when
// built), or an installed bpmn-web (CI: its folder, node_modules/bpmn-web).
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const CATALOG = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..', '..');

/** The renderer from a bpmn-server checkout or an installed bpmn-web; null when there is none built. */
export async function renderer(engine) {
    const file = [path.join(engine, 'packages', 'bpmn-web', 'dist', 'routes', 'bpmnToSvg.js'), path.join(engine, 'dist', 'routes', 'bpmnToSvg.js')]
        .find(f => fs.existsSync(f));
    return file ? (await import(pathToFileURL(file).href)).bpmnToSvg : null;
}

const walk = d => fs.statSync(d).isFile() ? [d] : fs.readdirSync(d, { withFileTypes: true }).filter(e => !e.name.startsWith('.') && e.name !== 'test-cases')
    .flatMap(e => e.isDirectory() ? walk(path.join(d, e.name)) : [path.join(d, e.name)]);

/**
 * Each model's diagram against its model as drawn now: `status` current, stale (it differs), missing (none, and `all`),
 * or undrawable (the model has no diagram layout). Written when `write` and it is stale or missing.
 */
export async function diagrams(paths, render, { all = false, write = true } = {}) {
    const models = [...new Set(paths.flatMap(walk).filter(f => f.endsWith('.bpmn')))].sort();
    const out = [];
    for (const bpmn of models) {
        const svgFile = bpmn.slice(0, -'.bpmn'.length) + '.svg';
        const has = fs.existsSync(svgFile);
        if (!has && !all) continue;
        let svg = null;
        try { svg = await render(fs.readFileSync(bpmn, 'utf8')); } catch { /* not drawable */ }
        if (!svg) { out.push({ bpmn, svg: svgFile, status: 'undrawable' }); continue; }
        const status = !has ? 'missing' : fs.readFileSync(svgFile, 'utf8').trim() === svg.trim() ? 'current' : 'stale';
        if (write && status !== 'current') fs.writeFileSync(svgFile, svg.endsWith('\n') ? svg : svg + '\n');
        out.push({ bpmn, svg: svgFile, status });
    }
    return out;
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
    const args = process.argv.slice(2);
    const opt = n => { const i = args.indexOf(n); return i >= 0 ? args[i + 1] : null; };
    const paths = args.filter((a, i) => !a.startsWith('--') && args[i - 1] !== '--engine').map(p => path.resolve(p));
    const check = args.includes('--check'), all = args.includes('--all');
    const engine = path.resolve(opt('--engine') ?? path.join(CATALOG, '..', 'bpmn-server'));
    const render = await renderer(engine);
    if (!render) { console.error(`No built bpmn-web at ${engine} (build bpmn-server, or --engine)`); process.exit(2); }
    const results = await diagrams(paths.length ? paths : [path.join(CATALOG, 'processes')], render, { all, write: !check });
    const rel = f => path.relative(process.cwd(), f);
    const changed = results.filter(r => r.status === 'stale' || r.status === 'missing');
    for (const r of results.filter(r => r.status !== 'current'))
        console.log(`  ${check ? r.status.padEnd(10) : (r.status === 'undrawable' ? 'undrawable' : r.status === 'missing' ? 'drawn' : 'redrawn').padEnd(10)} ${rel(r.svg)}`);
    console.log(`${results.length} diagrams: ${results.filter(r => r.status === 'current').length} current, ${changed.length} ${check ? 'to draw again (node tools/diagrams/diagrams.mjs' + (all ? ' --all' : '') + ')' : 'drawn again'}${results.some(r => r.status === 'undrawable') ? `, ${results.filter(r => r.status === 'undrawable').length} with no layout` : ''}`);
    process.exit(check && changed.length ? 1 : 0);
}
