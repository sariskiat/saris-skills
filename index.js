import { readFileSync, readdirSync } from 'fs'
import { fileURLToPath } from 'url'
import { dirname, join } from 'path'

const __dirname = dirname(fileURLToPath(import.meta.url))
const skillsDir = join(__dirname, 'plugins', 'saris-skill', 'skills')

function loadSkills() {
  const names = readdirSync(skillsDir).sort()
  return names
    .map(name => {
      const content = readFileSync(join(skillsDir, name, 'SKILL.md'), 'utf-8')
      return `## saris-skill:${name}\n\n${content}`
    })
    .join('\n\n---\n\n')
}

export const server = async (_input, _options) => {
  const skills = loadSkills()
  return {
    'experimental.chat.system.transform': async (_input, output) => {
      output.system.push(skills)
    }
  }
}
