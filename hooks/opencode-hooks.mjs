import { spawnSync } from "node:child_process"
import { dirname, resolve } from "node:path"
import { fileURLToPath } from "node:url"

const here = dirname(fileURLToPath(import.meta.url))

function extractCommand(input, output) {
  return input?.args?.command
    ?? input?.tool_input?.command
    ?? input?.command
    ?? output?.args?.command
    ?? output?.tool_input?.command
    ?? ""
}

function extractTool(input) {
  return input?.tool
    ?? input?.toolName
    ?? input?.name
    ?? input?.metadata?.tool
    ?? ""
}

function runHook(name, args = [], stdin = "") {
  const result = spawnSync(resolve(here, name), args, {
    input: stdin,
    encoding: "utf8",
    shell: false,
  })

  if (result.status !== 0) {
    const message = [result.stdout, result.stderr].filter(Boolean).join("\n").trim()
    throw new Error(message || `${name} failed`)
  }
}

export default async function rzykHooks() {
  return {
    "tool.execute.before": async (input, output) => {
      const command = extractCommand(input, output)
      if (command) {
        runHook("destructive-action-guard.sh", [], JSON.stringify({ command }))
      }
    },
    "tool.execute.after": async (input) => {
      if (process.env.RZYK_ENABLE_POST_EDIT_VALIDATION !== "1") return

      const tool = extractTool(input)
      if (!["edit", "write"].includes(String(tool).toLowerCase())) return

      const cwd = input?.cwd ?? process.cwd()
      runHook("post-edit-validation.sh", ["detect", cwd])
    },
  }
}
