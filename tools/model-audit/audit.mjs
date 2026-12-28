#!/usr/bin/env node
// The model audit (AUDIT.md): checks a process model's business logic, and a policy's rules, for the defects
// structure checks cannot see: a case that gets stuck, a decision that ignores its answer, a loop with no way out,
// rework that never comes back for review, a deadline the documentation promises and the model does not keep.
//
//   node tools/model-audit/audit.mjs [file-or-folder ...] [--json] [--policies <folder>] [--engine <bpmn-server>]
//
// With no file, the catalog's processes/ and policies/. A model is <name>.bpmn; its tests <name>.feature and its page
// <name>.md beside it are read when they are there. --engine names a bpmn-server checkout, or the installed package's folder (default: ../bpmn-server
// beside the catalog, when built): its `verify` runs first, as the audit's structure layer (S-*).
// Exits 1 when an error is found.
import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const CATALOG = path.resolve(HERE, '..', '..');

// ---------------------------------------------------------------- XML: a small, tolerant reader for BPMN

const ENTITIES = { lt: '<', gt: '>', amp: '&', quot: '"', apos: "'" };
const unescape = s => s.replace(/&(#x[0-9a-f]+|#\d+|\w+);/gi, (m, e) =>
    e[0] === '#' ? String.fromCodePoint(e[1] === 'x' || e[1] === 'X' ? parseInt(e.slice(2), 16) : Number(e.slice(1))) : ENTITIES[e] ?? m);
const local = name => name.includes(':') ? name.slice(name.indexOf(':') + 1) : name;

export function parseXml(text) {
    const root = { name: '#root', attrs: {}, children: [], text: '' };
    const stack = [root];
    const re = /<!--[\s\S]*?-->|<\?[\s\S]*?\?>|<!\[CDATA\[([\s\S]*?)\]\]>|<!DOCTYPE[^>]*>|<(\/?)([\w:.-]+)((?:\s+[\w:.-]+\s*=\s*(?:"[^"]*"|'[^']*'))*)\s*(\/?)>|([^<]+)/g;
    let m;
    while ((m = re.exec(text))) {
        const top = stack[stack.length - 1];
        if (m[1] !== undefined) top.text += m[1];
        else if (m[3]) {
            if (m[2]) { if (stack.length > 1) stack.pop(); continue; }
            const attrs = {};
            for (const a of m[4].matchAll(/([\w:.-]+)\s*=\s*(?:"([^"]*)"|'([^']*)')/g)) attrs[local(a[1])] = unescape(a[2] ?? a[3]);
            const el = { name: local(m[3]), attrs, children: [], text: '', parent: top };
            top.children.push(el);
            if (!m[5]) stack.push(el);
        }
        else if (m[6]) top.text += unescape(m[6]);
    }
    return root;
}
const all = (el, name, out = []) => { for (const c of el.children) { if (!name || c.name === name) out.push(c); all(c, name, out); } return out; };
const kids = (el, name) => el.children.filter(c => c.name === name);
const textOf = el => el.text + el.children.map(textOf).join('');

// ---------------------------------------------------------------- the model, read

const FLOW_NODE = /^(task|userTask|serviceTask|scriptTask|sendTask|receiveTask|manualTask|businessRuleTask|callActivity|subProcess|transaction|adHocSubProcess|startEvent|endEvent|intermediateCatchEvent|intermediateThrowEvent|boundaryEvent|exclusiveGateway|inclusiveGateway|parallelGateway|eventBasedGateway|complexGateway)$/;

/** What data an expression reads: data.x, ${data.x}, this.data.x, and the names of a plain ${x}. */
const readsOf = text => {
    const out = new Set();
    for (const m of String(text).matchAll(/\b(?:data|item\.data|this\.data|token\.data)\s*(?:\.\s*([A-Za-z_$][\w$]*)|\[\s*['"]([^'"]+)['"]\s*\])/g)) out.add(m[1] ?? m[2]);
    for (const m of String(text).matchAll(/\$\{\s*([A-Za-z_$][\w$]*)\s*\}/g)) if (!['data', 'output', 'input', 'user', 'item'].includes(m[1])) out.add(m[1]);
    return out;
};
/** What a script sets: data.x = ..., data.x += ..., data.x++. */
const writesOfScript = text => {
    const out = new Set();
    for (const m of String(text).matchAll(/\b(?:data|item\.data|this\.data|token\.data)\s*\.\s*([A-Za-z_$][\w$]*)\s*(?:[-+*/%]?=(?!=)|\+\+|--)/g)) out.add(m[1]);
    return out;
};
const countersOfScript = text => {
    const out = new Set();
    for (const m of String(text).matchAll(/\bdata\s*\.\s*([A-Za-z_$][\w$]*)\s*(?:\+\+|\+=\s*1\b|=\s*\(?\s*(?:Number\()?\s*(?:data\s*\.\s*\1)[^;]*\+\s*1\b)/g)) out.add(m[1]);
    for (const m of String(text).matchAll(/\bdata\s*\.\s*([A-Za-z_$][\w$]*)\s*=[^;]*\bdata\s*\.\s*\1\b[^;]*\+\s*1\b/g)) out.add(m[1]);
    return out;
};

export function readModel(source, file = '') {
    const doc = parseXml(source);
    const nodes = new Map(), flows = [];
    const processes = all(doc, 'process');
    for (const p of processes) for (const el of all(p)) {
        if (FLOW_NODE.test(el.name) && el.attrs.id) nodes.set(el.attrs.id, { id: el.attrs.id, type: el.name, name: (el.attrs.name ?? '').replace(/\s+/g, ' ').trim(), el, out: [], in: [] });
        if (el.name === 'sequenceFlow') {
            const cond = kids(el, 'conditionExpression')[0];
            flows.push({ id: el.attrs.id, from: el.attrs.sourceRef, to: el.attrs.targetRef, condition: cond ? textOf(cond).trim() : null, name: el.attrs.name ?? '' });
        }
    }
    for (const f of flows) { nodes.get(f.from)?.out.push(f); nodes.get(f.to)?.in.push(f); }
    const label = n => n ? (n.name ? `'${n.name}' (${n.id})` : n.id) : '?';

    // data: what is written (forms, outputs, scripts, results) and read (conditions, scripts, inputs, expressions)
    const writes = new Map(), reads = new Map(), fields = [];
    const note = (map, name, where) => { if (!map.has(name)) map.set(name, new Set()); map.get(name).add(where); };
    for (const n of nodes.values()) {
        for (const f of all(n.el, 'formField')) {
            const values = all(f, 'value').map(v => v.attrs.id).filter(Boolean);
            fields.push({ node: n, id: f.attrs.id, type: f.attrs.type ?? 'string', label: f.attrs.label ?? '', values });
            note(writes, f.attrs.id, n.id);
        }
        for (const o of all(n.el, 'outputParameter')) { note(writes, o.attrs.name, n.id); for (const r of readsOf(textOf(o))) note(reads, r, n.id); }
        for (const i of all(n.el, 'inputParameter')) for (const r of readsOf(textOf(i))) note(reads, r, n.id);
        for (const s of all(n.el, 'script')) { for (const w of writesOfScript(textOf(s))) note(writes, w, n.id); for (const r of readsOf(textOf(s).replace(/\bdata\s*\.\s*[\w$]+\s*(?:[-+*/%]?=(?!=))/g, ''))) note(reads, r, n.id); }
        if (n.el.attrs.resultVariable) note(writes, n.el.attrs.resultVariable, n.id);
        // a start event's initiator: the engine sets that field to the user who starts the case
        if (n.type === 'startEvent' && n.el.attrs.initiator) note(writes, n.el.attrs.initiator, n.id);
        for (const [k, v] of Object.entries(n.el.attrs)) if (/\$\{|data\./.test(v) && !['id', 'name'].includes(k)) for (const r of readsOf(v)) note(reads, r, n.id);
        for (const t of [...all(n.el, 'timeDuration'), ...all(n.el, 'timeDate'), ...all(n.el, 'timeCycle'), ...all(n.el, 'loopCardinality'), ...all(n.el, 'completionCondition')]) for (const r of readsOf(textOf(t))) note(reads, r, n.id);
        if (n.el.attrs.collection) for (const r of readsOf(n.el.attrs.collection)) note(reads, r, n.id);
        for (const [k, v] of Object.entries(n.el.attrs)) if (k === 'policy') n.policies = v.split(',').map(s => s.trim()).filter(Boolean);
    }
    for (const f of flows) if (f.condition) for (const r of readsOf(f.condition)) note(reads, r, f.from);
    const policies = new Set();
    for (const el of all(doc)) if (el.attrs.policy) el.attrs.policy.split(',').map(s => s.trim()).filter(Boolean).forEach(p => policies.add(p));
    const timers = all(doc, 'timerEventDefinition').map(t => {
        const owner = t.parent;
        const spec = [...all(t, 'timeDuration'), ...all(t, 'timeDate'), ...all(t, 'timeCycle')][0];
        return { owner: owner.attrs.id, kind: spec?.name ?? null, value: spec ? textOf(spec).trim() : '' };
    });
    const documentation = all(doc, 'documentation').map(textOf).join('\n');
    // the numbers the logic uses (conditions, scripts, inputs): a rule's figure, not a deadline
    const numbers = new Set([...flows.map(f => f.condition ?? ''), ...all(doc, 'script').map(textOf), ...all(doc, 'inputParameter').map(textOf)].flatMap(t => [...t.matchAll(/(?<![\w.])(\d+(?:\.\d+)?)(?![\w.])/g)].map(m => Number(m[1]))));
    // lanes: each one's name and the elements in it (a nested lane's elements are its parent's too)
    const lanes = all(doc, 'lane').map(l => ({ id: l.attrs.id, name: (l.attrs.name ?? '').trim(), refs: new Set(kids(l, 'flowNodeRef').map(r => textOf(r).trim())) }));
    const processPolicies = processes.flatMap(p => (p.attrs.policy ?? '').split(',').map(s => s.trim()).filter(Boolean));
    // elements whose documentation is not their first child (BPMN orders documentation first: a reader looking there misses it)
    const docsOutOfPlace = all(doc).filter(el => el.children.some((c, i) => i > 0 && c.name === 'documentation')).map(el => el.attrs.id ?? el.name);
    return { file, nodes, flows, writes, reads, fields, policies, processPolicies, lanes, timers, documentation, numbers, label, processes: processes.length, docsOutOfPlace };
}

// ---------------------------------------------------------------- conditions: a simple reading of comparisons

const LIT = String.raw`(-?\d+(?:\.\d+)?|true|false|null|undefined|'[^']*'|"[^"]*")`;
/** A condition as one comparison of one data field with a literal, when it is that simple: { v, op, value }. */
export function comparison(cond) {
    if (!cond) return null;
    let c = cond.trim().replace(/^\$\{([\s\S]*)\}$/, '$1').trim().replace(/;$/, '');
    while (/^\(([^()]*)\)$/.test(c)) c = c.slice(1, -1).trim();
    const field = String.raw`(?:Number\(\s*)?data\s*\.\s*([A-Za-z_$][\w$]*)(?:\s*\))?`;
    let m = new RegExp(`^${field}\\s*(===|!==|==|!=|>=|<=|>|<)\\s*${LIT}$`).exec(c);
    if (m) return { v: m[1], op: m[2].replace('===', '==').replace('!==', '!='), value: lit(m[3]) };
    m = new RegExp(`^${LIT}\\s*(===|!==|==|!=|>=|<=|>|<)\\s*${field}$`).exec(c);
    if (m) { const flip = { '>': '<', '<': '>', '>=': '<=', '<=': '>=' }; const op = m[2].replace('===', '==').replace('!==', '!='); return { v: m[3], op: flip[op] ?? op, value: lit(m[1]) }; }
    m = new RegExp(`^(!?)\\s*${field}$`).exec(c);
    if (m) return { v: m[2], op: m[1] ? 'falsy' : 'truthy', value: null };
    return null;
}
const lit = s => /^-?\d/.test(s) ? Number(s) : s === 'true' ? true : s === 'false' ? false : s === 'null' || s === 'undefined' ? null : s.slice(1, -1);

/** The numbers a comparison accepts, as an interval [lo, hi] with open ends; null when not numeric. */
const interval = c => {
    if (typeof c.value !== 'number') return null;
    const x = c.value;
    switch (c.op) {
        case '>': return { lo: x, loOpen: true, hi: Infinity, hiOpen: true };
        case '>=': return { lo: x, loOpen: false, hi: Infinity, hiOpen: true };
        case '<': return { lo: -Infinity, loOpen: true, hi: x, hiOpen: true };
        case '<=': return { lo: -Infinity, loOpen: true, hi: x, hiOpen: false };
        case '==': return { lo: x, loOpen: false, hi: x, hiOpen: false };
        default: return null;
    }
};
const overlaps = (a, b) => {
    const lo = Math.max(a.lo, b.lo), hi = Math.min(a.hi, b.hi);
    if (lo < hi) return true;
    if (lo > hi) return false;
    const loOpen = (a.lo === lo && a.loOpen) || (b.lo === lo && b.loOpen);
    const hiOpen = (a.hi === hi && a.hiOpen) || (b.hi === hi && b.hiOpen);
    return !loOpen && !hiOpen && Number.isFinite(lo);
};
/** Whether numeric intervals cover every number. */
const coversAll = list => {
    const s = [...list].sort((a, b) => a.lo - b.lo || (a.loOpen ? 1 : 0) - (b.loOpen ? 1 : 0));
    if (!s.length || s[0].lo !== -Infinity) return false;
    let hi = s[0].hi, hiOpen = s[0].hiOpen;
    for (const i of s.slice(1)) {
        if (i.lo > hi || (i.lo === hi && hiOpen && i.loOpen)) return false;
        if (i.hi > hi || (i.hi === hi && !i.hiOpen)) { hi = i.hi; hiOpen = i.hiOpen; }
    }
    return hi === Infinity;
};

// ---------------------------------------------------------------- the graph: loops

/** The strongly connected parts of the flow (each a loop when it has more than one node, or a node to itself). */
function loops(model) {
    const succ = new Map([...model.nodes.keys()].map(id => [id, []]));
    for (const f of model.flows) succ.get(f.from)?.push(f.to);
    for (const n of model.nodes.values()) if (n.type === 'boundaryEvent' && n.el.attrs.attachedToRef) succ.get(n.el.attrs.attachedToRef)?.push(n.id);
    let index = 0; const idx = new Map(), low = new Map(), on = new Set(), stack = [], out = [];
    const visit = v => {
        idx.set(v, index); low.set(v, index); index++; stack.push(v); on.add(v);
        for (const w of succ.get(v) ?? []) {
            if (!idx.has(w)) { visit(w); low.set(v, Math.min(low.get(v), low.get(w))); }
            else if (on.has(w)) low.set(v, Math.min(low.get(v), idx.get(w)));
        }
        if (low.get(v) === idx.get(v)) {
            const part = []; let w;
            do { w = stack.pop(); on.delete(w); part.push(w); } while (w !== v);
            if (part.length > 1 || (succ.get(v) ?? []).includes(v)) out.push(part);
        }
    };
    for (const v of succ.keys()) if (!idx.has(v)) visit(v);
    return { parts: out, succ };
}

// ---------------------------------------------------------------- words

const REWORK = /\b(revis|correct(?!ive)|fix|rework|resubmit|re-submit|clarif|amend|redo|re-do|rewrite)/i;
const REVIEWS = /\b(review|check|approv|validat|verif|inspect|assess|decide|sign|accept|test|audit|screen|evaluat)/i;
const NEGATIVE = /\b(reject|refus|declin|cancel|withdraw|fail|lapse|expire|denied|deny|not |unpaid|abandon|lost|closed without|written off|overturn)/i;
const TELLS = /\b(notif|inform|tell|told|email|e-mail|send|sent|letter|message|reply|respond|explain|announce|alert|page|call the|ask|confirm the|let .* know)/i;
const POSITIVE = /\b(approv|pay|paid|release|create|award|publish|accept|onboard|activate|grant|issue|book|confirm|post|ship|dispatch|complete|close as|resolve|settle)/i;
const DECISION_FIELD = /(decision|approved|approve|outcome|result|ok$|passed|accepted|accept|confirmed|complete|valid|verified|paid|repaired|deployed|contained|upheld|agreed|eligible|found|available)/i;

// ---------------------------------------------------------------- the model checks

const DURATION = /\bP(?:(\d+)Y)?(?:(\d+)M)?(?:(\d+)W)?(?:(\d+)D)?(?:T(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?)?\b/;
const hoursOf = iso => {
    const m = DURATION.exec(iso);
    if (!m || m[0] === 'P') return null;
    const [, y, mo, w, d, h, mi, s] = m.map(x => Number(x) || 0);
    return y * 8760 + mo * 730 + w * 168 + d * 24 + h + mi / 60 + s / 3600;
};
const NUMBER_WORDS = { one: 1, two: 2, three: 3, four: 4, five: 5, six: 6, seven: 7, eight: 8, nine: 9, ten: 10, eleven: 11, twelve: 12, fourteen: 14, fifteen: 15, twenty: 20, thirty: 30, sixty: 60, ninety: 90, 'forty-eight': 48, 'seventy-two': 72, 'twenty-four': 24 };
const UNIT_HOURS = { minute: 1 / 60, hour: 1, day: 24, week: 168, month: 730, year: 8760 };

export function auditModel(model, ctx = {}) {
    const findings = [];
    const add = (check, severity, message, at = null) => findings.push({ check, severity, message, at });
    const { nodes, flows, label } = model;
    const featureText = ctx.feature ?? '';
    const featureInputs = new Set([...featureText.matchAll(/^\s*\|\s*([A-Za-z_$][\w$.]*)\s*\|/gm)].map(m => m[1].split('.')[0]));
    const policyReads = new Set((ctx.policyTexts ?? []).flatMap(t => [...readsOf(t)]));
    const isRead = v => model.reads.has(v) || policyReads.has(v);
    const isWritten = v => model.writes.has(v) || featureInputs.has(v);
    const startFields = new Set([...nodes.values()].filter(n => n.type === 'startEvent').flatMap(n => all(n.el, 'formField').map(f => f.attrs.id)));

    // M1 a choice with no way on when no condition holds; M2 conditions that overlap; M3 an emptiness test that passes for nothing
    for (const g of nodes.values()) {
        if (!/^(exclusiveGateway|inclusiveGateway)$/.test(g.type) || g.out.length < 2) continue;
        const def = g.el.attrs.default;
        const conditional = g.out.filter(f => f.id !== def && f.condition);
        const parsed = conditional.map(f => ({ f, c: comparison(f.condition) }));
        for (const f of conditional) if (/!==?\s*(''|"")/.test(f.condition) && !/null|undefined|\?\?|typeof/.test(f.condition))
            add('M3', 'warning', `${label(g)}: the condition \`${f.condition}\` treats a missing value as not empty (undefined != '' is true): when nothing is returned it takes this way`, f.id);
        if (!def) {
            const simple = parsed.every(p => p.c) && new Set(parsed.map(p => p.c.v)).size === 1 && parsed.length === conditional.length;
            let exhaustive = false, closedByForm = false;
            if (simple) {
                const v = parsed[0].c.v, cs = parsed.map(p => p.c);
                const has = (op, value) => cs.some(c => c.op === op && c.value === value);
                if ((has('==', true) || has('truthy', null)) && (has('==', false) || has('!=', true) || has('falsy', null))) exhaustive = true;
                const ints = cs.map(interval);
                if (ints.every(Boolean) && coversAll(ints)) exhaustive = true;
                if (cs.some((c, i) => cs.some((d, j) => i !== j && c.value === d.value && ((c.op === '==' && d.op === '!=') || (c.op === '!=' && d.op === '==')))) ) exhaustive = true;
                const field = model.fields.find(fl => fl.id === v);
                if (!exhaustive && field?.values.length && field.values.every(val => has('==', val))) closedByForm = true;
                if (!exhaustive && field?.type === 'boolean' && has('==', true) && cs.length === 1) exhaustive = false;
            }
            if (conditional.length !== g.out.length && g.out.some(f => !f.condition && f.id !== def)) { /* an unconditional way out: always taken, structure check's business */ }
            else if (!exhaustive)
                add('M1', closedByForm ? 'info' : 'error', `${label(g)}: no default way, and its conditions ${simple ? `on ${parsed[0].c.v}` : ''} do not cover every value: ${closedByForm ? 'only the form\'s choices are covered; any other value' : 'a value none of them matches'} leaves the case stuck here`, g.id);
        }
        if (g.type === 'exclusiveGateway') {
            const numeric = parsed.filter(p => p.c && interval(p.c));
            for (let i = 0; i < numeric.length; i++) for (let j = i + 1; j < numeric.length; j++) {
                const a = numeric[i], b = numeric[j];
                if (a.c.v === b.c.v && overlaps(interval(a.c), interval(b.c)))
                    add('M2', 'warning', `${label(g)}: \`${a.f.condition}\` and \`${b.f.condition}\` can both hold: which way is taken depends on the order of the flows, not on the rule`, g.id);
            }
            const eq = parsed.filter(p => p.c && p.c.op === '==');
            for (let i = 0; i < eq.length; i++) for (let j = i + 1; j < eq.length; j++)
                if (eq[i].c.v === eq[j].c.v && eq[i].c.value === eq[j].c.value) add('M2', 'error', `${label(g)}: two ways test the same value (\`${eq[i].f.condition}\`): the second is never taken`, g.id);
        }
    }

    // M4 an answer that nothing depends on: a decision asked of a person, then not read
    for (const fl of model.fields) {
        if (fl.node.type === 'startEvent') continue;
        const decision = fl.type === 'boolean' || fl.type === 'enum' || DECISION_FIELD.test(fl.id);
        if (decision && !isRead(fl.id))
            add('M4', 'warning', `${label(fl.node)} asks for '${fl.label || fl.id}' (${fl.id}, ${fl.type}), and nothing depends on the answer: no condition, script, service or policy reads it`, fl.node.id);
    }

    // M5 a loop with no limit: nothing in it counts the rounds, and no timer leaves it
    const { parts } = loops(model);
    for (const part of parts) {
        const inPart = new Set(part);
        const counters = new Set(part.flatMap(id => all(nodes.get(id)?.el ?? { children: [] }, 'script').flatMap(s => [...countersOfScript(textOf(s))])));
        const exits = flows.filter(f => inPart.has(f.from) && !inPart.has(f.to));
        const boundaryExits = [...nodes.values()].filter(n => n.type === 'boundaryEvent' && inPart.has(n.el.attrs.attachedToRef) && !inPart.has(n.id));
        const timerOut = boundaryExits.some(n => all(n.el, 'timerEventDefinition').length) || part.some(id => nodes.get(id)?.type === 'boundaryEvent' && all(nodes.get(id).el, 'timerEventDefinition').length && flows.some(f => f.from === id && !inPart.has(f.to)));
        const counted = exits.some(f => f.condition && [...readsOf(f.condition)].some(v => counters.has(v)))
            || part.some(id => nodes.get(id)?.out.some(f => f.condition && [...readsOf(f.condition)].some(v => counters.has(v))));
        const multiInstance = part.length === 1 && all(nodes.get(part[0])?.el ?? { children: [] }, 'multiInstanceLoopCharacteristics').length;
        if (!counted && !timerOut && !multiInstance) {
            const people = part.map(id => nodes.get(id)).filter(n => n && /^(userTask|manualTask)$/.test(n.type));
            const shown = part.map(id => nodes.get(id)).filter(n => n && !/Gateway$/.test(n.type)).map(n => n.name || n.id);
            add('M5', exits.length || boundaryExits.length ? 'warning' : 'error',
                `a loop with no limit through ${shown.slice(0, 6).join(' → ')}${shown.length > 6 ? ' …' : ''}: nothing counts its rounds and no timer leaves it${exits.length || boundaryExits.length ? (people.length ? ' (a person decides each round)' : '') : ', and there is no way out of it at all'}`, part[0]);
        }
    }

    // M6 rework that never comes back: a revise/correct task from which the work is not reviewed again
    const inLoop = new Set(parts.flat());
    // M6, the other shape: a step asks for something back (clarification, missing documents, changes, another date)
    // and the case ends right after it, at an end that is really a wait ("Waiting for…", "…incomplete", "…returned")
    for (const n of nodes.values()) {
        if (!/Task$|^task$/.test(n.type) || inLoop.has(n.id) || n.out.length !== 1) continue;
        const next = nodes.get(n.out[0].to);
        if (next?.type !== 'endEvent') continue;
        const asks = /^(request|ask|chase|choose another|pick another|send (it )?back|get the)\b/i.test(n.name) || REWORK.test(n.name);
        const pending = /\b(wait|requested|incomplete|moved|returned|pending|on hold|sent back|awaiting|resubmi|to be)\b/i.test(next.name);
        if (asks && (pending || REWORK.test(n.name)) && !REVIEWS.test(n.name.split(/\s+/)[0]))
            add('M6', 'warning', `${label(n)} asks for the work back, and the case then ends at ${label(next)}: what comes back is never taken in, checked or reviewed`, n.id);
    }
    const flagged6 = new Set(findings.filter(f => f.check === 'M6').map(f => f.at));
    for (const n of nodes.values()) {
        if (flagged6.has(n.id)) continue;
        if (!/^(userTask|manualTask|task)$/.test(n.type) || !REWORK.test(n.name) || inLoop.has(n.id)) continue;
        if (REVIEWS.test(n.name.split(/\s+/).slice(0, 2).join(' ')) && !/^(revise|correct|fix|rework|amend)/i.test(n.name)) continue;
        // rework: what comes before it is a review's decision (a gateway after a review, or a review itself)
        const before = n.in.map(f => nodes.get(f.from)).filter(Boolean);
        const afterReview = before.some(b => REVIEWS.test(b.name) || (/Gateway$/.test(b.type) && b.in.some(f => REVIEWS.test(nodes.get(f.from)?.name ?? '') || REVIEWS.test(b.name))));
        if (!afterReview) continue;
        add('M6', 'warning', `${label(n)}: the work is revised or corrected here, but the process never takes it back for checking or review: it goes on${reachesOnlyEnd(model, n) ? ' to an end' : ''} without the corrected work being looked at again`, n.id);
    }

    // M7 an outcome no one is told about: a refusal or failure ending with nothing sent on the way
    for (const e of nodes.values()) {
        if (e.type !== 'endEvent' || !NEGATIVE.test(e.name)) continue;
        if (all(e.el, 'messageEventDefinition').length || all(e.el, 'escalationEventDefinition').length || all(e.el, 'errorEventDefinition').length || TELLS.test(e.name)) continue;  // a message, or a hand-off to the parent
        const chain = backChain(model, e);
        const told = chain.some(n => n.type === 'sendTask' || (n.type === 'intermediateThrowEvent' && all(n.el, 'messageEventDefinition').length) || TELLS.test(n.name) || TELLS.test(all(n.el, 'documentation').map(textOf).join(' ')) || /notif|tell|inform|email|message/i.test(n.el.attrs.delegateExpression ?? n.el.attrs.expression ?? ''));
        if (!told) add('M7', 'info', `${label(e)}: the case ends this way with no step that tells anyone (no message, notice or reply since ${chain.length ? label(chain[chain.length - 1]) : 'the decision'})`, e.id);
    }

    // M8 a promise of time the model does not keep: the page or documentation names a period no timer has
    const page = (ctx.page ?? '').replace(/^##\s+Scenarios[\s\S]*?(?=^##\s|(?![\s\S]))/m, '').replace(/^---\n[\s\S]*?\n---/, '');
    const title = /^title:\s*"?([^"\n]*)"?/m.exec(ctx.page ?? '')?.[1] ?? '';
    const claims = (page + '\n' + model.documentation).split(title).join(title ? ' ' : '').replace(/[\w.-]+\.(bpmn|feature|md|rules|svg|txt)\b/g, ' ');
    const titleWords = new Set(title.toLowerCase().split(/[^a-z-]+/).filter(w => w.length > 3));
    // a duration's period, and a cycle's (R6/PT4H: every 4 hours)
    const timerHours = model.timers.map(t => t.kind === 'timeDuration' ? hoursOf(t.value) : t.kind === 'timeCycle' ? hoursOf(String(t.value).split('/').pop()) : null).filter(h => h != null);
    const hasCycle = model.timers.some(t => t.kind === 'timeCycle' || t.kind === 'timeDate');
    const seen = new Set();
    for (const m of claims.matchAll(/\b(\d+|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|fourteen|fifteen|twenty|thirty|sixty|ninety|forty-eight|seventy-two|twenty-four)[\s-]+(working[\s-]+|business[\s-]+|calendar[\s-]+)?(minute|hour|day|week|month|year)s?\b/gi)) {
        const n = /^\d/.test(m[1]) ? Number(m[1]) : NUMBER_WORDS[m[1].toLowerCase()];
        const hours = n * UNIT_HOURS[m[3].toLowerCase()];
        const key = `${n} ${m[3]}`;
        if (seen.has(key)) continue; seen.add(key);
        const kept = timerHours.some(h => Math.abs(h - hours) < 0.01) || (m[2] && /working|business/i.test(m[2]) && timerHours.some(h => Math.abs(h - n * (m[3].toLowerCase() === 'day' ? 24 : UNIT_HOURS[m[3].toLowerCase()])) < 0.01));
        const ruleNumber = (ctx.policyTexts ?? []).some(t => t.includes(`${n} ${m[3]}`) || t.includes(`${n} working ${m[3]}`)) || model.numbers.has(n);
        if (!kept && !ruleNumber) add('M8', 'warning', `the description names "${m[0]}", and no timer in the model is ${m[0]}${timerHours.length ? ` (its timers: ${model.timers.filter(t => t.kind === 'timeDuration').map(t => t.value).join(', ')})` : ' (it has no timers)'}`);
        else if (kept && m[2] && /working|business/i.test(m[2])) add('M8', 'info', `the description names "${m[0]}"; the model's timer counts calendar time, not working time`);
    }
    for (const m of claims.matchAll(/\b(weekly|monthly|daily|nightly|each night|every (?:day|week|month|night)|each (?:day|week|month)|on the first of the month|quarterly|annually|yearly)\b/gi)) {
        const nextWord = (claims.slice(m.index + m[0].length).match(/^\s+([A-Za-z-]+)/)?.[1] ?? '').toLowerCase();
        if (titleWords.has(nextWord)) continue;  // "a weekly timesheet": what it is about
        if (/^(repayments?|income|incomes|payments?|salary|salaries|fees?|rent|instal?lments?|interest|premiums?|costs?|charges?|budgets?|spend|sales|revenue|volume|limits?|amounts?|totals?)$/.test(nextWord)) continue;  // "monthly repayment": an amount, not a schedule
        if (!hasCycle && !seen.has(m[1].toLowerCase())) { seen.add(m[1].toLowerCase()); add('M8', 'warning', `the description says "${m[1]}", and nothing in the model starts or repeats it on a schedule (no timer cycle or date)`); }
    }

    // M9 a value worked out and never used; M10 a condition on data nothing sets
    for (const [v, where] of model.writes) {
        if (isRead(v) || startFields.has(v) || model.fields.some(f => f.id === v)) continue;
        const asserted = new RegExp(`data\\.${v}\\b`).test(featureText);
        const byScript = [...where].some(id => nodes.get(id)?.type === 'scriptTask');
        if (byScript && !asserted) add('M9', 'info', `${[...where].map(id => label(nodes.get(id))).join(', ')} works out '${v}', and nothing uses it afterwards`, [...where][0]);
    }
    for (const [v, where] of model.reads) {
        if (isWritten(v) || ['user', 'output', 'input', 'item', 'Math', 'Number', 'String', 'Date', 'JSON', 'data'].includes(v)) continue;
        add('M10', 'warning', `'${v}' is read by ${[...where].map(id => label(nodes.get(id))).join(', ')}, and nothing sets it (no form, service output, script or start input): the decision always sees it missing`, [...where][0]);
    }

    // M11 a decision taken on missing information: the default way of a check leads to success
    for (const g of nodes.values()) {
        if (g.type !== 'exclusiveGateway' || !g.el.attrs.default) continue;
        const def = flows.find(f => f.id === g.el.attrs.default);
        const target = def && nodes.get(def.to);
        const others = g.out.filter(f => f !== def).map(f => nodes.get(f.to));
        if (inLoop.has(g.id) && inLoop.has(target?.id) && parts.some(p => p.includes(g.id) && p.includes(target.id))) continue;
        if (target && POSITIVE.test(target.name) && !NEGATIVE.test(target.name) && others.length && others.every(o => o && NEGATIVE.test(o.name + ' ' + (o.out[0] ? nodes.get(o.out[0].to)?.name ?? '' : ''))))
            add('M11', 'warning', `${label(g)}: when no condition holds (an answer left empty, a check that returned nothing) it goes on to ${label(target)}: missing information is treated as success`, g.id);
    }

    // M12 an outcome no test reaches: an end the scenarios never check
    if (featureText) for (const e of nodes.values())
        if (e.type === 'endEvent' && !new RegExp(`element:${e.id}\\b`).test(featureText)) add('M12', 'info', `${label(e)}: no scenario checks that a case ends here`, e.id);
    if (!featureText) add('M12', 'warning', 'no tests (.feature) beside the model');

    // M13 a policy the model names and the catalog does not have
    for (const p of model.policies) if (ctx.policyNames && !ctx.policyNames.has(p)) add('M13', 'error', `the model attaches the policy '${p}', and there is no ${p}.rules`);

    // M15 a wait with no way out: a person's task, a receive task or a message catch with no timer on it or on a
    // sub-process around it, no timed rule (a reminder, an escalation) in its policy, and no timer it races at an
    // event-based gateway: the case can wait for ever
    {
        const timed = new Set(model.timers.map(t => t.owner));
        const timerOnto = new Set([...nodes.values()].filter(n => n.type === 'boundaryEvent' && timed.has(n.id)).map(n => n.el.attrs.attachedToRef));
        const names = [...model.policies];
        const timedRule = p => /\bon\s+\d+[^\n]*\b(after|before)\b|<remind>|<escalate>/i.test(ctx.policyTexts?.[names.indexOf(p)] ?? '');
        const hasWayOut = n => {
            if (timerOnto.has(n.id)) return true;
            for (let el = n.el.parent; el && el.name !== 'process'; el = el.parent) if (timerOnto.has(el.attrs.id)) return true;
            if ([...(n.policies ?? []), ...(model.processPolicies ?? [])].some(timedRule)) return true;
            // a catch at an event-based gateway that also waits on a timer
            return n.in.some(f => { const g = nodes.get(f.from); return g?.type === 'eventBasedGateway' && g.out.some(o => timed.has(o.to)); });
        };
        for (const n of nodes.values()) {
            const waits = ['userTask', 'receiveTask', 'manualTask'].includes(n.type)
                || (n.type === 'intermediateCatchEvent' && (all(n.el, 'messageEventDefinition').length || all(n.el, 'signalEventDefinition').length));
            if (waits && !hasWayOut(n))
                add('M15', 'warning', `${model.label(n)} waits ${n.type === 'userTask' || n.type === 'manualTask' ? 'on a person' : 'for an answer from outside'} with no deadline, reminder or escalation (no timer on it or around it, no timed rule in its policy): the case can wait for ever`, n.id);
        }
    }

    // M16 lanes and roles: OWF offers a user task in a lane to the group of the lane's name too, so a task for a role is
    // in the lane named exactly as its group; a task for one person in a lane is offered to the lane's group as well
    {
        const lanes = model.lanes ?? [];
        for (const n of nodes.values()) {
            if (n.type !== 'userTask') continue;
            const groups = (n.el.attrs.candidateGroups ?? '').split(',').map(g => g.trim()).filter(g => g && !/[$#{]/.test(g));
            const person = n.el.attrs.assignee || n.el.attrs.candidateUsers;
            const in_ = lanes.filter(l => l.refs.has(n.id));
            if (!in_.length) {
                if (groups.length) add('M16', 'warning', `${model.label(n)} is for ${groups.join(', ')} and is in no lane: give each role that acts its own lane, named as its group`, n.id);
                continue;
            }
            if (person && !groups.length) add('M16', 'warning', `${model.label(n)} is for one person (${person}) and is in the lane '${in_.map(l => l.name).join("', '")}': OWF offers it to that group too`, n.id);
            else if (groups.length && !in_.some(l => groups.includes(l.name)))
                add('M16', 'warning', `${model.label(n)} is for ${groups.join(', ')} and is in the lane '${in_.map(l => l.name).join("', '")}': OWF offers it to the lane's group too; name the lane as the group`, n.id);
        }
    }

    // M17 documentation out of place: BPMN puts an element's documentation before anything else in it; a model with its
    // lanes or extensions first is not valid BPMN, and a reader that looks for the description where it belongs finds none
    for (const id of model.docsOutOfPlace ?? [])
        add('M17', 'error', `the documentation of ${nodes.has(id) ? model.label(nodes.get(id)) : id} is not its first child: BPMN puts it before anything else in the element, where a reader looks for it`, id);

    // M14 no business request (<name>.txt): what a user would ask for, from which an AI should make this model again
    if ('request' in ctx && !String(ctx.request ?? '').trim())
        add('M14', 'error', `there is no business request (${path.basename(model.file ?? 'the model', '.bpmn')}.txt): the model can not be checked against what was asked for, nor made again from it`);
    return findings;
}

/** Whether every way on from n ends without coming back. */
function reachesOnlyEnd(model, n) {
    const seen = new Set([n.id]); const queue = [n];
    while (queue.length) {
        const x = queue.shift();
        for (const f of x.out) { const y = model.nodes.get(f.to); if (y && !seen.has(y.id)) { seen.add(y.id); queue.push(y); } }
    }
    return [...seen].every(id => { const y = model.nodes.get(id); return y.type !== 'userTask' || y === n; });
}
/** The steps before an end, back to the last decision (a gateway or a person's task). */
function backChain(model, end) {
    const chain = []; let x = end; const seen = new Set();
    while (x && x.in.length === 1 && !seen.has(x.id)) {
        seen.add(x.id);
        const prev = model.nodes.get(x.in[0].from);
        if (!prev) break;
        chain.push(prev);
        if (/Gateway$/.test(prev.type) || prev.type === 'userTask' || prev.type === 'boundaryEvent') break;
        x = prev;
    }
    return chain;
}

// ---------------------------------------------------------------- the policy checks

export function readPolicy(text, name) {
    const rules = []; let rule = null;
    for (const line of text.split('\n')) {
        const r = /^\s*Rule:\s*(.+)$/.exec(line);
        if (r) { rule = { title: r[1].trim(), lines: [] }; rules.push(rule); continue; }
        if (rule) rule.lines.push(line);
    }
    return { name, text, rules };
}

export function auditPolicy(policy, ctx = {}) {
    const findings = [];
    const add = (check, severity, message) => findings.push({ check, severity, message, at: null });
    for (const rule of policy.rules) {
        const body = rule.lines.join('\n');
        // P1 a table of first-match rows with no row for everything else; P2 a row that can never match
        if (/first row that matches/i.test(body)) {
            const rows = rule.lines.filter(l => /^\s*\|/.test(l)).map(l => l.trim().replace(/^\||\|$/g, '').split('|').map(c => c.trim()));
            const data = rows.slice(1);
            const firstCol = data.map(r => r[0]);
            const catchAll = firstCol.findIndex(c => c === '-' || c === '' || c === '*');
            if (catchAll < 0) add('P1', 'warning', `Rule '${rule.title}': no last row for everything else ('-'): a value that matches no row gets nothing (no due date, no priority, no one assigned)`);
            if (catchAll >= 0 && catchAll < firstCol.length - 1) add('P2', 'error', `Rule '${rule.title}': the rows after the catch-all row ('-') never match`);
            for (let i = 0; i < data.length; i++) for (let j = i + 1; j < data.length; j++) {
                const a = /^(>=?|<=?)\s*(-?\d+(?:\.\d+)?)$/.exec(firstCol[i]), b = /^(>=?|<=?)\s*(-?\d+(?:\.\d+)?)$/.exec(firstCol[j]);
                if (!a || !b || a[1][0] !== b[1][0]) continue;
                const [x, y] = [Number(a[2]), Number(b[2])];
                const shadowed = a[1][0] === '>' ? (y > x || (y === x && (a[1] === '>=' || b[1] === '>'))) : (y < x || (y === x && (a[1] === '<=' || b[1] === '<')));
                if (shadowed) add('P2', 'error', `Rule '${rule.title}': the row '${firstCol[j]}' never matches: '${firstCol[i]}' above it takes every value it would`);
            }
        }
        // P3 an assignment with no one to fall back on
        if (/<assign>/.test(body) && !/\bor to\b[^\n]*\bif there is none\b|\bor to (role|group|user)\b/i.test(body) && !/to role\b|to group\b|to user\b/i.test(body))
            add('P3', 'warning', `Rule '${rule.title}': assigns to whoever the definition finds, with no role to fall back on: when no one matches, the task is left unassigned`);
    }
    // P4 data the policy needs that no model attaching it sets
    const needs = [...readsOf(policy.text)].filter(v => !['user', 'actors', 'task', 'now'].includes(v));
    const attached = ctx.attachedBy ?? [];
    if (!attached.length) add('P4', 'info', 'no model in the catalog attaches this policy');
    for (const v of needs) {
        const missing = attached.filter(m => !m.writes.has(v) && !(m.featureInputs ?? new Set()).has(v));
        if (missing.length) add('P4', 'warning', `reads '${v}', which ${missing.map(m => path.basename(m.file, '.bpmn')).join(', ')} never sets: the rule sees it missing there`);
    }
    // P5 rules its tests do not exercise
    const tests = ctx.feature ?? '';
    if (!tests) add('P5', 'warning', 'no tests (.rules.feature) beside the policy');
    else {
        const scenarios = (tests.match(/^\s*Scenario/gm) ?? []).length;
        if (scenarios < policy.rules.length) add('P5', 'info', `${policy.rules.length} rules and ${scenarios} scenarios: at least one rule has no test of its own`);
        if (/<deny>/.test(policy.text) && !/denied|is refused|cannot|may not|deny/i.test(tests)) add('P5', 'warning', 'it denies an action, and no scenario checks the denial');
    }
    return findings;
}

// ---------------------------------------------------------------- the structure layer: the engine's verify

function engineVerify(files, engine) {
    // a bpmn-server checkout (packages/bpmn-server), or the package installed (node_modules/bpmn-server: CI)
    const cli = [path.join(engine, 'packages', 'bpmn-server', 'dist', 'cli.js'), path.join(engine, 'dist', 'cli.js')].find(f => fs.existsSync(f));
    if (!cli) return null;
    const out = new Map();
    try {
        const json = execFileSync(process.execPath, [cli, 'verify', ...files, '--json'], { encoding: 'utf8', maxBuffer: 64 << 20, stdio: ['ignore', 'pipe', 'ignore'] });
        const parsed = JSON.parse(json.slice(json.indexOf('[')));
        for (const r of parsed) out.set(path.resolve(r.file), (r.issues ?? []).filter(i => i.severity !== 'info'));
    } catch (e) {
        const text = String(e.stdout ?? '');
        try { for (const r of JSON.parse(text.slice(text.indexOf('[')))) out.set(path.resolve(r.file), (r.issues ?? []).filter(i => i.severity !== 'info')); } catch { return null; }
    }
    return out;
}

// ---------------------------------------------------------------- running it

/** The page's audit-accepted list: "<check> [<element id>]: <why>" each. */
export function acceptedOf(page) {
    const fm = /^---\n([\s\S]*?)\n---/.exec(page)?.[1] ?? '';
    const line = /^audit-accepted:\s*(\[[\s\S]*?\])\s*$/m.exec(fm)?.[1];
    if (!line) return [];
    let list = [];
    try { list = JSON.parse(line); } catch { return []; }
    return list.map(s => /^(\S+)(?:\s+([^:\s]+))?\s*:\s*(.+)$/.exec(String(s))).filter(Boolean).map(m => ({ check: m[1], at: m[2] ?? null, why: m[3] }));
}

const walk = d => fs.readdirSync(d, { withFileTypes: true }).filter(e => !e.name.startsWith('.'))
    .flatMap(e => e.isDirectory() ? walk(path.join(d, e.name)) : [path.join(d, e.name)]);
const read = f => fs.existsSync(f) ? fs.readFileSync(f, 'utf8') : null;

export function run(args) {
    const json = args.includes('--json');
    const opt = name => { const i = args.indexOf(name); return i >= 0 ? args[i + 1] : null; };
    const rest = args.filter((a, i) => !a.startsWith('--') && !['--policies', '--engine'].includes(args[i - 1]));
    const targets = rest.length ? rest.map(a => path.resolve(a)) : [path.join(CATALOG, 'processes'), path.join(CATALOG, 'policies')];
    const files = targets.flatMap(t => fs.statSync(t).isDirectory() ? walk(t) : [t]);
    const models = files.filter(f => f.endsWith('.bpmn'));
    const policyFiles = files.filter(f => f.endsWith('.rules'));
    const policiesDir = path.resolve(opt('--policies') ?? path.join(CATALOG, 'policies'));
    const allPolicies = fs.existsSync(policiesDir) ? walk(policiesDir).filter(f => f.endsWith('.rules')) : [];
    const policyNames = new Set(allPolicies.map(f => path.basename(f, '.rules')));
    const policyText = name => read(path.join(policiesDir, `${name}.rules`)) ?? '';

    const engine = path.resolve(opt('--engine') ?? path.join(CATALOG, '..', 'bpmn-server'));
    const structure = models.length ? engineVerify(models, engine) : null;

    const report = [];
    const readModels = [];
    for (const file of models) {
        const base = file.slice(0, -'.bpmn'.length);
        const model = readModel(read(file), file);
        const feature = read(`${base}.feature`) ?? '';
        model.featureInputs = new Set([...feature.matchAll(/^\s*\|\s*([A-Za-z_$][\w$]*)\s*\|/gm)].map(m => m[1]));
        readModels.push(model);
        const findings = auditModel(model, { feature, page: read(`${base}.md`) ?? '', request: read(`${base}.txt`), policyTexts: [...model.policies].map(policyText), policyNames });
        for (const issue of structure?.get(path.resolve(file)) ?? [])
            findings.unshift({ check: `S:${issue.code}`, severity: issue.severity, message: `${issue.elementName ? `'${String(issue.elementName).replace(/\s+/g, ' ')}' (${issue.elementId})` : issue.elementId ?? ''}: ${issue.message}`, at: issue.elementId ?? null });
        // what a reviewer accepted (the page's front matter: audit-accepted: ["M5 Review: why"]): shown as accepted, not counted
        const accepted = acceptedOf(read(`${base}.md`) ?? '');
        for (const f of findings) { const a = accepted.find(a => a.check === f.check && (!a.at || a.at === f.at)); if (a) { f.severity = 'accepted'; f.message += ` (accepted: ${a.why})`; } }
        report.push({ kind: 'model', file, findings });
    }
    // a policy audited without its models: the catalog's, to know which attach it and what they set
    if (policyFiles.length && !readModels.length && fs.existsSync(path.join(CATALOG, 'processes')))
        for (const file of walk(path.join(CATALOG, 'processes')).filter(f => f.endsWith('.bpmn'))) {
            const model = readModel(read(file), file);
            const feature = read(`${file.slice(0, -5)}.feature`) ?? '';
            model.featureInputs = new Set([...feature.matchAll(/^\s*\|\s*([A-Za-z_$][\w$]*)\s*\|/gm)].map(m => m[1]));
            readModels.push(model);
        }
    for (const file of policyFiles) {
        const name = path.basename(file, '.rules');
        const attachedBy = readModels.filter(m => m.policies.has(name));
        report.push({ kind: 'policy', file, findings: auditPolicy(readPolicy(read(file), name), { feature: read(`${file}.feature`) ?? '', attachedBy }) });
    }

    const errors = report.reduce((n, r) => n + r.findings.filter(f => f.severity === 'error').length, 0);
    if (json) process.stdout.write(JSON.stringify({ structure: structure ? 'bpmn-server verify' : 'not run (no built bpmn-server)', report }, null, 1) + '\n');
    else {
        for (const r of report) {
            if (!r.findings.length) continue;
            console.log(`\n${path.relative(process.cwd(), r.file)}`);
            for (const f of r.findings) console.log(`  ${f.severity.padEnd(8)} ${f.check.padEnd(5)} ${f.message}${f.at && f.check === 'M5' ? ` [at ${f.at}]` : ''}`);
        }
        const by = {};
        for (const r of report) for (const f of r.findings) { const k = `${f.check} ${f.severity}`; by[k] = (by[k] ?? 0) + 1; }
        const flagged = report.filter(r => r.findings.some(f => f.severity === 'error' || f.severity === 'warning')).length;
        console.log(`\n${models.length} models, ${policyFiles.length} policies; ${flagged} with an error or warning. Structure layer: ${structure ? 'bpmn-server verify' : 'not run (build bpmn-server, or --engine)'}`);
        for (const [k, n] of Object.entries(by).sort()) console.log(`  ${k.padEnd(28)} ${n}`);
    }
    return errors ? 1 : 0;
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) process.exitCode = run(process.argv.slice(2));
