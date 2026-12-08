// Creates an intent-first skill's SKILL.md from the template, at the start of a creation.
// The description stays the template's placeholder: set-description.mts writes it at the end.
//
//   node scaffold.mts [--replace] <skill-name>
//
//   --replace  an old skill being converted: its SKILL.md is moved to SKILL.old.md first
//
// Exit 1 on a refusal, 2 on a usage error.
import { existsSync, readFileSync, renameSync, writeFileSync } from 'node:fs'
import { dirname, join } from 'node:path'

const LAYER2_TITLE = '# Layer 2 — Implementation'
const USAGE = 'usage: node scaffold.mts [--replace] <skill-name>'

const args = process.argv.slice(2)
const replace = args[0] === '--replace'
if (replace) args.shift()
if (args.length !== 1) fail(USAGE, 2)
const name = args[0]

const skillDir = dirname(import.meta.dirname)
const dir = join(dirname(skillDir), name)
const skillFile = join(dir, 'SKILL.md')
const oldFile = join(dir, 'SKILL.old.md')

if (!existsSync(join(dir, 'intent.md'))) fail(`refused: ${dir}/intent.md does not exist`)

if (existsSync(skillFile)) {
  if (readFileSync(skillFile, 'utf8').split('\n').includes(LAYER2_TITLE)) {
    fail(`refused: ${skillFile} is already an intent-first skill`)
  }
  if (!replace) fail(`refused: ${skillFile} already exists (use --replace to convert an old skill)`)
  if (existsSync(oldFile)) fail(`refused: ${oldFile} already exists`)
  renameSync(skillFile, oldFile)
  console.log(`moved: ${skillFile} → SKILL.old.md`)
}

const template = readFileSync(join(skillDir, 'assets', 'template.md'), 'utf8')
const content = template.replaceAll('<skill-name>', name)
writeFileSync(skillFile, content.endsWith('\n') ? content : `${content}\n`)
console.log(`created: ${skillFile}`)

function fail(message: string, code = 1): never {
  console.error(message)
  process.exit(code)
}
