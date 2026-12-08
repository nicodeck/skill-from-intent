// Writes the human's description in the frontmatter of an intent-first skill's SKILL.md.
// Written as a YAML double-quoted string, so a `:` cannot break the frontmatter.
// Only the first `description:` line inside the frontmatter (between the first two `---`) changes.
//
//   node set-description.mts <skill-name> "<description>"
//
// Exit 1 on a refusal, 2 on a usage error.
import { existsSync, readFileSync, writeFileSync } from 'node:fs'
import { dirname, join } from 'node:path'

const USAGE = 'usage: node set-description.mts <skill-name> "<description>"'

const args = process.argv.slice(2)
if (args.length !== 2) fail(USAGE, 2)
const [name, description] = args

const skillDir = dirname(import.meta.dirname)
const file = join(dirname(skillDir), name, 'SKILL.md')
if (!existsSync(file)) fail(`refused: ${file} does not exist`)

// YAML double-quoted string: escape backslashes, then double quotes
const escaped = description.replaceAll('\\', '\\\\').replaceAll('"', '\\"')

let fences = 0
let replaced = false
const lines = readFileSync(file, 'utf8')
  .split('\n')
  .map((line) => {
    if (line === '---') fences += 1
    if (fences === 1 && !replaced && line.startsWith('description:')) {
      replaced = true
      return `description: "${escaped}"`
    }
    return line
  })

if (!replaced) fail(`refused: no description line in the frontmatter of ${file}`)

writeFileSync(file, lines.join('\n'))
console.log(`description set: ${file}`)

function fail(message: string, code = 1): never {
  console.error(message)
  process.exit(code)
}
