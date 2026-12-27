// node --test tools/diagrams/diagrams.test.mjs
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { diagrams } from './diagrams.mjs';

// a stand-in renderer: the model's text in a picture, none for a model without a layout
const render = async xml => xml.includes('nolayout') ? null : `<svg>${xml}</svg>`;

function folder(files) {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'diagrams-'));
    for (const [name, text] of Object.entries(files)) { fs.mkdirSync(path.dirname(path.join(dir, name)), { recursive: true }); fs.writeFileSync(path.join(dir, name), text); }
    return dir;
}

test('a diagram of an older model is drawn again; a current one is left; a model with none gets one only with --all', async () => {
    const dir = folder({ 'a/a.bpmn': 'A2', 'a/a.svg': '<svg>A1</svg>', 'b/b.bpmn': 'B', 'b/b.svg': '<svg>B</svg>\n', 'c/c.bpmn': 'C' });
    const status = r => Object.fromEntries(r.map(x => [path.basename(x.svg), x.status]));
    assert.deepEqual(status(await diagrams([dir], render, { write: false })), { 'a.svg': 'stale', 'b.svg': 'current' });
    assert.equal(fs.readFileSync(path.join(dir, 'a/a.svg'), 'utf8'), '<svg>A1</svg>', '--check writes nothing');
    assert.deepEqual(status(await diagrams([dir], render, { all: true })), { 'a.svg': 'stale', 'b.svg': 'current', 'c.svg': 'missing' });
    assert.equal(fs.readFileSync(path.join(dir, 'a/a.svg'), 'utf8'), '<svg>A2</svg>\n');
    assert.ok(fs.existsSync(path.join(dir, 'c/c.svg')));
    assert.deepEqual(status(await diagrams([dir], render, { all: true, write: false })), { 'a.svg': 'current', 'b.svg': 'current', 'c.svg': 'current' });
});

test('a model with no layout is reported, not given an empty picture; test cases are not models', async () => {
    const dir = folder({ 'x/x.bpmn': 'nolayout', 'x/test-cases/t.bpmn': 'T' });
    const r = await diagrams([dir], render, { all: true });
    assert.deepEqual(r.map(x => [path.basename(x.svg), x.status]), [['x.svg', 'undrawable']]);
    assert.ok(!fs.existsSync(path.join(dir, 'x/x.svg')));
});
