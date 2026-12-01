#!/usr/bin/env node
'use strict';

// `npm run trace` — refresh gherkin-trace's picture and print its report.
//
// The picture joins three sources: the feature files, the committed run
// manifests, and the project's treecontext journal. The journal lives outside
// the repository, in the developer's home directory, so its path is resolved
// here rather than written into package.json (a `~` in an npm script is not
// expanded on Windows). CCR_TRACE_JOURNAL names another store; where no store
// exists the refresh runs without one and gherkin-trace's report says which
// signal families are dark.
//
// Dev-time only. Nothing here ships: scripts/ is outside the package's files
// list except launch.sh.

const { spawnSync } = require('node:child_process');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');

const root = path.join(__dirname, '..');
const gt = path.join(root, 'node_modules', 'gherkin-trace', 'bin', 'gt.js');
const journal = process.env.CCR_TRACE_JOURNAL
  || path.join(os.homedir(), '.treecontext', 'stores', 'ccr', 'treecontext.db');

/** @param {string[]} args */
function run(args) {
  const r = spawnSync(process.execPath, [gt, ...args], { cwd: root, stdio: 'inherit' });
  if (r.error) throw r.error;
  return r.status ?? 1;
}

const refresh = ['refresh'];
if (fs.existsSync(journal)) refresh.push('--journal', journal);

// The refresh prints the picture as JSON; the report is what a person reads.
const quiet = spawnSync(process.execPath, [gt, ...refresh], { cwd: root, stdio: ['ignore', 'ignore', 'inherit'] });
if (quiet.error) throw quiet.error;
if (quiet.status !== 0) process.exit(quiet.status ?? 1);
process.exit(run(['report']));
