#!/usr/bin/env node

const fs = require("fs");
const path = require("path");

function parseArgs(argv) {
  const args = { target: path.join(process.env.HOME || "~", "Codex"), force: false };
  for (let i = 0; i < argv.length; i += 1) {
    const arg = argv[i];
    if (arg === "--target" && argv[i + 1]) {
      args.target = argv[i + 1];
      i += 1;
    } else if (arg === "--force") {
      args.force = true;
    }
  }
  return args;
}

function copyDir(sourceRoot, targetRoot, installRoot, force) {
  for (const entry of fs.readdirSync(sourceRoot, { withFileTypes: true })) {
    const source = path.join(sourceRoot, entry.name);
    const destination = path.join(targetRoot, entry.name);

    if (entry.isDirectory()) {
      fs.mkdirSync(destination, { recursive: true });
      copyDir(source, destination, installRoot, force);
      continue;
    }

    if (fs.existsSync(destination) && !force) {
      console.log(`skip ${destination} (exists, use --force to overwrite)`);
      continue;
    }

    fs.mkdirSync(path.dirname(destination), { recursive: true });

    if (entry.name.endsWith(".md")) {
      const content = fs.readFileSync(source, "utf8").replaceAll("__INSTALL_ROOT__", installRoot);
      fs.writeFileSync(destination, content, "utf8");
    } else {
      fs.copyFileSync(source, destination);
    }

    console.log(`write ${destination}`);
  }
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const repoRoot = path.resolve(__dirname, "..", "..");
  const templateRoot = path.join(repoRoot, "templates", "Codex");
  const installRoot = path.resolve(args.target.replace(/^~(?=$|\/|\\)/, process.env.HOME || "~"));

  fs.mkdirSync(installRoot, { recursive: true });
  copyDir(templateRoot, installRoot, installRoot, args.force);
  console.log(`\nInstalled AI brain scaffold at ${installRoot}`);
}

main();
