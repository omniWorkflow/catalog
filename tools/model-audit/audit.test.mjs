import test from 'node:test';
import assert from 'node:assert/strict';
import { readModel, auditModel, readPolicy, auditPolicy, comparison, acceptedOf } from './audit.mjs';

/** A model from its elements and flows: [from, to, condition?] each; `default` names a gateway's default flow. */
const bpmn = (elements, flows) => `<?xml version="1.0"?>
<bpmn:definitions xmlns:bpmn="http://www.omg.org/spec/BPMN/20100524/MODEL" xmlns:camunda="http://camunda.org/schema/1.0/bpmn">
<bpmn:process id="P" isExecutable="true">
${elements}
${flows.map(([a, b, c], i) => `<bpmn:sequenceFlow id="F${i}_${a}_${b}" sourceRef="${a}" targetRef="${b}">${c ? `<bpmn:conditionExpression>${c}</bpmn:conditionExpression>` : ''}</bpmn:sequenceFlow>`).join('\n')}
</bpmn:process></bpmn:definitions>`;
const checks = (source, ctx = {}) => auditModel(readModel(source), { feature: 'Scenario: x', ...ctx }).map(f => f.check);

test('M1: a choice with no default, conditions not covering every value', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" name="Dish?"/><bpmn:task id="A"/><bpmn:task id="B"/><bpmn:endEvent id="E"/>`,
        [['S', 'G'], ['G', 'A', "data.meal == 'pasta'"], ['G', 'B', "data.meal == 'steak'"], ['A', 'E'], ['B', 'E']]);
    assert.ok(checks(m).includes('M1'));
    const yesNo = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G"/><bpmn:task id="A"/><bpmn:task id="B"/><bpmn:endEvent id="E"/>`,
        [['S', 'G'], ['G', 'A', 'data.ok == true'], ['G', 'B', 'data.ok == false'], ['A', 'E'], ['B', 'E']]);
    assert.ok(!checks(yesNo).includes('M1'), 'true and false cover a yes/no');
    const ranges = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G"/><bpmn:task id="A"/><bpmn:task id="B"/><bpmn:endEvent id="E"/>`,
        [['S', 'G'], ['G', 'A', 'data.amount &gt; 1000'], ['G', 'B', 'data.amount &lt;= 1000'], ['A', 'E'], ['B', 'E']]);
    assert.ok(!checks(ranges).includes('M1'), '> 1000 and <= 1000 cover every amount');
});

test('M2: conditions that can both hold', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" default="F3_G_C"/><bpmn:task id="A"/><bpmn:task id="B"/><bpmn:task id="C"/>`,
        [['S', 'G'], ['G', 'A', 'data.score &gt;= 80'], ['G', 'B', 'data.score &gt;= 60'], ['G', 'C']]);
    assert.ok(checks(m).includes('M2'));
    const apart = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" default="F3_G_C"/><bpmn:task id="A"/><bpmn:task id="B"/><bpmn:task id="C"/>`,
        [['S', 'G'], ['G', 'A', 'data.score &gt;= 80'], ['G', 'B', 'data.score &lt; 60'], ['G', 'C']]);
    assert.ok(!checks(apart).includes('M2'));
});

test("M3: != '' passes for a missing value", () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" default="F2_G_B"/><bpmn:task id="A"/><bpmn:task id="B"/>`,
        [['S', 'G'], ['G', 'A', "data.duplicateOf != ''"], ['G', 'B']]);
    assert.ok(checks(m).includes('M3'));
    const guarded = m.replace("data.duplicateOf != ''", "data.duplicateOf != null &amp;&amp; data.duplicateOf != ''");
    assert.ok(!checks(guarded).includes('M3'));
});

test('M4: an answer nothing reads', () => {
    const form = `<bpmn:extensionElements><camunda:formData><camunda:formField id="paid" label="Paid" type="boolean"/></camunda:formData></bpmn:extensionElements>`;
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="T" name="Wait for prepayment">${form}</bpmn:userTask><bpmn:task id="R" name="Reserve"/>`, [['S', 'T'], ['T', 'R']]);
    assert.ok(checks(m).includes('M4'));
    const read = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="T">${form}</bpmn:userTask><bpmn:exclusiveGateway id="G" default="F3_G_X"/><bpmn:task id="R"/><bpmn:endEvent id="X"/>`,
        [['S', 'T'], ['T', 'G'], ['G', 'R', 'data.paid == true'], ['G', 'X']]);
    assert.ok(!checks(read).includes('M4'));
});

test('M5: a loop nothing counts; a counted loop passes', () => {
    const loop = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="A" name="Attach the receipt"/><bpmn:exclusiveGateway id="G" default="F2_G_A"/><bpmn:endEvent id="E"/>`,
        [['S', 'A'], ['A', 'G'], ['G', 'A'], ['G', 'E', 'data.receipt == true']]);
    assert.ok(checks(loop).includes('M5'));
    const counted = bpmn(`<bpmn:startEvent id="S"/><bpmn:scriptTask id="A"><bpmn:script>data.tries = (Number(data.tries) || 0) + 1;</bpmn:script></bpmn:scriptTask><bpmn:exclusiveGateway id="G" default="F2_G_A"/><bpmn:endEvent id="E"/>`,
        [['S', 'A'], ['A', 'G'], ['G', 'A'], ['G', 'E', 'data.tries &gt; 2']]);
    assert.ok(!checks(counted).includes('M5'));
});

test('M6: asking for the work back, then ending', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:serviceTask id="C" name="Check"/><bpmn:exclusiveGateway id="G" default="F3_G_D"/><bpmn:serviceTask id="Q" name="Request clarification"/><bpmn:endEvent id="W" name="Waiting for clarification"/><bpmn:userTask id="D" name="Draft"/><bpmn:endEvent id="E"/>`,
        [['S', 'C'], ['C', 'G'], ['G', 'Q', 'data.complete == false'], ['G', 'D'], ['Q', 'W'], ['D', 'E']]);
    assert.ok(checks(m).includes('M6'));
});

test('M8: a period the description names and no timer has; a rule figure is not a deadline', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:task id="A"/><bpmn:endEvent id="E"/>`, [['S', 'A'], ['A', 'E']]);
    assert.ok(checks(m, { page: 'Reported to the regulator within 72 hours.' }).includes('M8'));
    const rule = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" default="F2_G_B"/><bpmn:task id="A"/><bpmn:task id="B"/>`,
        [['S', 'G'], ['G', 'A', 'data.hours &gt; 40'], ['G', 'B']]);
    assert.ok(!checks(rule, { page: 'Over 40 hours is overtime.' }).includes('M8'));
});

test('M11: a default way to success', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:exclusiveGateway id="G" default="F2_G_P"/><bpmn:task id="R" name="Reject the claim"/><bpmn:task id="P" name="Pay the claim"/>`,
        [['S', 'G'], ['G', 'R', "data.decision == 'reject'"], ['G', 'P']]);
    assert.ok(checks(m).includes('M11'));
});

test('a simple comparison is read both ways round', () => {
    assert.deepEqual(comparison('data.amount > 100'), { v: 'amount', op: '>', value: 100 });
    assert.deepEqual(comparison('100 < data.amount'), { v: 'amount', op: '>', value: 100 });
    assert.deepEqual(comparison('${data.ok == true}'), { v: 'ok', op: '==', value: true });
    assert.equal(comparison('data.a > 1 && data.b < 2'), null);
});

test('P1, P2, P3: a table with no catch-all, a row that never matches, no one to fall back on', () => {
    const p = readPolicy(`Policy: T
Rule: Due
  on <task created>
  then by the first row that matches:
    | \${data.amount} | <set due date> |
    | > 5000          | 2 working days |
    | > 25000         | 1 working day  |
Rule: Who
  on <task created>
  then <assign> to a 'checker'
`, 'T');
    const found = auditPolicy(p, { feature: 'Scenario: a\nScenario: b' }).map(f => f.check);
    assert.ok(found.includes('P1'));
    assert.ok(found.includes('P2'), '> 25000 below > 5000 never matches');
    assert.ok(found.includes('P3'));
});

test('accepted findings are read from the page', () => {
    assert.deepEqual(acceptedOf('---\ntitle: "X"\naudit-accepted: ["M5 Review: a person decides each round"]\n---\n# X'),
        [{ check: 'M5', at: 'Review', why: 'a person decides each round' }]);
});

test('M8 reads neither the page\'s scenario titles nor the process\'s own name', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:task id="A"/><bpmn:endEvent id="E"/>`, [['S', 'A'], ['A', 'E']]);
    const page = '---\ntitle: "Weekly Timesheet Approval"\n---\n# Weekly Timesheet Approval\n\n## Purpose\n\nHours approved.\n\n## Scenarios\n\n- Faulty after 90 days\n';
    assert.ok(!checks(m, { page }).includes('M8'));
});

test('M7: a step calling a notify service tells; "no escalation" is not a refusal', () => {
    const told = bpmn(`<bpmn:startEvent id="S"/><bpmn:serviceTask id="T" name="Card declined" camunda:delegateExpression="notify.cardDeclined"/><bpmn:endEvent id="E" name="Payment failed"/>`, [['S', 'T'], ['T', 'E']]);
    assert.ok(!checks(told).includes('M7'));
    const routine = bpmn(`<bpmn:startEvent id="S"/><bpmn:task id="T"/><bpmn:endEvent id="E" name="Routine, no escalation"/>`, [['S', 'T'], ['T', 'E']]);
    assert.ok(!checks(routine).includes('M7'));
});

test('M6: corrective action after scrapping is not work sent back', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="I" name="Inspect"/><bpmn:exclusiveGateway id="G" default="F3_G_R"/><bpmn:userTask id="C" name="Corrective action"/><bpmn:endEvent id="X" name="Scrapped"/><bpmn:task id="R"/>`,
        [['S', 'I'], ['I', 'G'], ['G', 'C', 'data.major == true'], ['G', 'R'], ['C', 'X']]);
    assert.ok(!checks(m).includes('M6'));
});

test('M8: "monthly repayment" is an amount, not a schedule', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:task id="A"/><bpmn:endEvent id="E"/>`, [['S', 'A'], ['A', 'E']]);
    assert.ok(!checks(m, { page: 'The monthly repayment must be under half the monthly income.' }).includes('M8'));
    assert.ok(checks(m, { page: 'Suppliers are paid weekly.' }).includes('M8'));
});

test('M7: an escalation end hands off to the parent, it is not an untold refusal', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:task id="T"/><bpmn:endEvent id="E" name="No venue"><bpmn:escalationEventDefinition escalationRef="X"/></bpmn:endEvent>`, [['S', 'T'], ['T', 'E']]);
    assert.ok(!checks(m).includes('M7'));
});

test('M14: a model with no business request (<name>.txt), or an empty one', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:endEvent id="E"/>`, [['S', 'E']]);
    assert.ok(checks(m, { request: null }).includes('M14'));
    assert.ok(checks(m, { request: '  \n' }).includes('M14'));
    assert.ok(!checks(m, { request: 'Hello\n\nWe need a process for greeting visitors.' }).includes('M14'));
    assert.ok(!checks(m).includes('M14'), 'not asked: a file audited on its own');
});

test('M10: a start event\'s camunda:initiator sets its field (the user who starts the case)', () => {
    const m = bpmn(`<bpmn:startEvent id="S" camunda:initiator="requester"/><bpmn:userTask id="T" camunda:assignee="\${data.requester}"/><bpmn:endEvent id="E"/>`, [['S', 'T'], ['T', 'E']]);
    assert.ok(!checks(m).includes('M10'));
});

test('M8: a repeating timer (R6/PT4H) keeps its period ("every 4 hours")', () => {
    const m = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="A"/><bpmn:boundaryEvent id="R" attachedToRef="A" cancelActivity="false"><bpmn:timerEventDefinition><bpmn:timeCycle>R6/PT4H</bpmn:timeCycle></bpmn:timerEventDefinition></bpmn:boundaryEvent><bpmn:endEvent id="E"/>`, [['S', 'A'], ['A', 'E']]);
    assert.ok(!checks(m, { page: 'A reminder every 4 hours.' }).includes('M8'));
    assert.ok(checks(m, { page: 'Escalated after 2 days.' }).includes('M8'), 'another period is still not kept');
});

test('M15: a wait on a person or a message with no deadline, reminder or escalation', () => {
    const timer = (id, on, cancel = 'false') => `<bpmn:boundaryEvent id="${id}" attachedToRef="${on}" cancelActivity="${cancel}"><bpmn:timerEventDefinition><bpmn:timeDuration>P2D</bpmn:timeDuration></bpmn:timerEventDefinition></bpmn:boundaryEvent>`;
    const at = (source, ctx) => auditModel(readModel(source), { feature: 'Scenario: x', ...ctx }).filter(f => f.check === 'M15').map(f => f.at);
    // a person's task, a receive task and a message catch, none with a timer
    const open = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="Approve"/><bpmn:receiveTask id="Reply"/><bpmn:intermediateCatchEvent id="Paid"><bpmn:messageEventDefinition/></bpmn:intermediateCatchEvent><bpmn:endEvent id="E"/>`,
        [['S', 'Approve'], ['Approve', 'Reply'], ['Reply', 'Paid'], ['Paid', 'E']]);
    assert.deepEqual(at(open), ['Approve', 'Reply', 'Paid']);
    // ways out: a timer on it (a reminder counts), one on the sub-process around it, a timed rule in its policy, a race
    // with a timer at an event-based gateway
    const out = bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="Approve"/>${timer('Remind', 'Approve')}
        <bpmn:subProcess id="Sub"><bpmn:startEvent id="SS"/><bpmn:userTask id="Inner"/><bpmn:endEvent id="SE"/>
          <bpmn:sequenceFlow id="i1" sourceRef="SS" targetRef="Inner"/><bpmn:sequenceFlow id="i2" sourceRef="Inner" targetRef="SE"/></bpmn:subProcess>${timer('Late', 'Sub', 'true')}
        <bpmn:userTask id="Ruled" owf:policy="Chased" xmlns:owf="http://omniworkflow.com/schema/owf/1.0"/>
        <bpmn:eventBasedGateway id="G"/><bpmn:intermediateCatchEvent id="Answer"><bpmn:messageEventDefinition/></bpmn:intermediateCatchEvent>
        <bpmn:intermediateCatchEvent id="Lapse"><bpmn:timerEventDefinition><bpmn:timeDuration>P7D</bpmn:timeDuration></bpmn:timerEventDefinition></bpmn:intermediateCatchEvent>
        <bpmn:endEvent id="E"/><bpmn:endEvent id="E2"/>`,
        [['S', 'Approve'], ['Approve', 'Sub'], ['Sub', 'Ruled'], ['Ruled', 'G'], ['G', 'Answer'], ['G', 'Lapse'], ['Answer', 'E'], ['Lapse', 'E2'], ['Remind', 'E2'], ['Late', 'E2']]);
    assert.deepEqual(at(out, { policyTexts: ['Rule: Chase\n  on 3 working days after <task created>\n    then <escalate> to the \'next manager up\''] }), []);
    // a policy that only sets a due date is not a way out
    assert.deepEqual(at(out, { policyTexts: ['Rule: Due\n  on <task created>\n  then <set due date> to 2 working days'] }), ['Ruled']);
});

test('M16: a task for a role is in the lane of that role, named exactly as its group', () => {
    const at = source => auditModel(readModel(source), { feature: 'Scenario: x' }).filter(f => f.check === 'M16').map(f => f.at);
    const pool = (lanes, tasks) => `<?xml version="1.0"?><bpmn:definitions xmlns:bpmn="http://www.omg.org/spec/BPMN/20100524/MODEL" xmlns:camunda="http://camunda.org/schema/1.0/bpmn">
      <bpmn:process id="P" isExecutable="true"><bpmn:laneSet id="LS">${lanes}</bpmn:laneSet>${tasks}</bpmn:process></bpmn:definitions>`;
    const lane = (name, ...refs) => `<bpmn:lane id="L_${name.replace(/\W/g, '')}" name="${name}">${refs.map(r => `<bpmn:flowNodeRef>${r}</bpmn:flowNodeRef>`).join('')}</bpmn:lane>`;
    // in the lane of its group: fine; a lane named otherwise ("App Owner" for AppOwner) offers it to another group too
    assert.deepEqual(at(pool(lane('AppOwner', 'A') + lane('App Owner', 'B'), `<bpmn:userTask id="A" camunda:candidateGroups="AppOwner"/><bpmn:userTask id="B" camunda:candidateGroups="AppOwner"/>`)), ['B']);
    // a task for one person in a lane: the lane's group may take it too
    assert.deepEqual(at(pool(lane('Requester', 'C'), `<bpmn:userTask id="C" camunda:assignee="\${data.requester}"/>`)), ['C']);
    // roles that act and no lanes at all: each task named once
    assert.deepEqual(at(bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="D" camunda:candidateGroups="Manager"/><bpmn:endEvent id="E"/>`, [['S', 'D'], ['D', 'E']])), ['D']);
    // a task with no role, or one by expression, outside lanes: not this check's
    assert.deepEqual(at(bpmn(`<bpmn:startEvent id="S"/><bpmn:userTask id="F"/><bpmn:userTask id="G" camunda:candidateGroups="\${data.team}"/><bpmn:endEvent id="E"/>`, [['S', 'F'], ['F', 'G'], ['G', 'E']])), []);
});

test('M17: an element\'s documentation is its first child, as BPMN orders it', () => {
    const at = source => auditModel(readModel(source), { feature: 'Scenario: x' }).filter(f => f.check === 'M17').map(f => [f.at, f.severity]);
    const model = body => `<?xml version="1.0"?><bpmn:definitions xmlns:bpmn="http://www.omg.org/spec/BPMN/20100524/MODEL">
      <bpmn:process id="P" isExecutable="true">${body}</bpmn:process></bpmn:definitions>`;
    // the process's lanes before its documentation: a reader of the description finds none
    assert.deepEqual(at(model(`<bpmn:laneSet id="LS"/><bpmn:documentation>What it does</bpmn:documentation><bpmn:startEvent id="S"/>`)), [['P', 'error']]);
    // a task's: after its extensions
    assert.deepEqual(at(model(`<bpmn:documentation>x</bpmn:documentation><bpmn:userTask id="T"><bpmn:extensionElements/><bpmn:documentation>y</bpmn:documentation></bpmn:userTask>`)), [['T', 'error']]);
    // first, or none: fine
    assert.deepEqual(at(model(`<bpmn:documentation>x</bpmn:documentation><bpmn:laneSet id="LS"/><bpmn:userTask id="T"><bpmn:documentation>y</bpmn:documentation><bpmn:extensionElements/></bpmn:userTask><bpmn:endEvent id="E"/>`)), []);
});
