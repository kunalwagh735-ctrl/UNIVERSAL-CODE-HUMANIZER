#!/usr/bin/env node
/**
 * Universal Code Humanizer v2.1.0 — Zero-Dependency Static Code-Smell Scanner
 *
 * IMPORTANT:
 *   This is a lightweight regex-based static pattern scanner for common code
 *   smells (decorative banners, narrating comments, stray debug prints, silent
 *   catch blocks, and generic placeholder names).
 *   It is NOT an AI detector, CANNOT reliably determine whether code was
 *   written by a human or AI, and does NOT automatically modify files.
 *
 * Usage:
 *   node scripts/audit-slop.mjs <file-or-directory> [--json] [--fail-on-findings]
 *   node scripts/audit-slop.mjs --help
 */

import fs from "node:fs";
import path from "node:path";

const CODE_EXTENSIONS = new Set([
  ".ts", ".tsx", ".js", ".jsx", ".mjs", ".cjs",
  ".py", ".go", ".rs", ".java", ".kt", ".cs",
  ".c", ".cpp", ".cc", ".h", ".hpp",
  ".php", ".rb", ".swift", ".dart", ".sql", ".sh", ".ps1", ".sol",
]);

const SKIP_DIRS = new Set([
  "node_modules", ".git", "dist", "build", "out", ".next",
  "__pycache__", ".venv", "venv", "target", "vendor",
  "coverage", ".cache", ".claude", ".agents",
]);

const MAX_FILE_BYTES = 2 * 1024 * 1024; // 2 MB safety guard

const RULES = [
  {
    id: "B3",
    category: "banner-comment",
    severity: "high",
    pattern: /^\s*(?:\/\/|#|\/\*|--)\s*[=\-*~#]{5,}.*$/,
    message: "Decorative ASCII section banner comment",
  },
  {
    id: "B2",
    category: "step-comment",
    severity: "high",
    pattern: /^\s*(?:\/\/|#|--)\s*step\s+\d+\s*[:.-]/i,
    message: "Numbered tutorial step comment",
  },
  {
    id: "B1",
    category: "narrating-comment",
    severity: "medium",
    pattern: /^\s*(?:\/\/|#|--)\s*(?:initialize|check if|loop through|iterate (?:through|over)|return (?:the )?(?:final )?result|create (?:a |the )?(?:new )?|store the|add (?:the )?\w+ to|set the|define (?:the )?)\b/i,
    message: "Syntax-narrating comment repeating obvious code",
  },
  {
    id: "B4",
    category: "emoji-in-code",
    severity: "medium",
    pattern: /[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}]/u,
    message: "Emoji character inside source code, comment, or log string",
  },
  {
    id: "B6",
    category: "filler-prose",
    severity: "medium",
    pattern: /\b(?:gracefully handle|seamlessly integrate|robustly ensures?|comprehensive validation)\b/i,
    message: "Promotional or vague filler phrasing in comment or log",
  },
  {
    id: "A1",
    category: "generic-identifier",
    severity: "medium",
    pattern: /\b(?:processData|handleItem|performOperation|executeLogic|dataManager|helperUtils|resultObj|tempVal|itemListArray|totalResultValue|finalOutput|parsedDataObj)\b/,
    message: "Generic placeholder identifier instead of domain-specific name",
  },
  {
    id: "E1",
    category: "silent-catch",
    severity: "high",
    pattern: /(?:catch\s*(?:\([^)]*\))?\s*\{\s*\}|except\s*(?:Exception(?:\s+as\s+\w+)?)?\s*:\s*pass\b)/,
    message: "Silent exception swallowing hides runtime failures",
  },
  {
    id: "F2",
    category: "debug-debris",
    severity: "medium",
    pattern: /\b(?:console\.log\(\s*['"`](?:debug|test|here|result)|print\(\s*f?['"`](?:debug|test|here|error loading))/i,
    message: "Leftover debug print statement",
  },
];

function printHelp() {
  console.log(`Universal Code Humanizer v2.1.0 — Static Pattern Scanner

Note: Scans source files for common boilerplate/code-smell patterns only.
      It is NOT an AI detector and does NOT modify files.

Usage:
  node scripts/audit-slop.mjs <file-or-directory> [options]

Options:
  --json               Output machine-readable JSON report
  --fail-on-findings   Exit with status code 2 if any findings are reported
  -h, --help           Show this help message

Exit codes:
  0  Scan completed (or no findings when --fail-on-findings is set)
  1  Invalid arguments or target path could not be accessed
  2  Findings detected while --fail-on-findings is enabled`);
}

function isLikelyRegexDefinition(line) {
  const trimmed = line.trim();
  return (
    trimmed.startsWith("pattern:") ||
    /^const\s+\w+\s*=\s*\//.test(trimmed) ||
    trimmed.startsWith("/\\b(?:")
  );
}

function collectFiles(targetPath, warnings) {
  let stat;
  try {
    stat = fs.lstatSync(targetPath);
  } catch (err) {
    warnings.push({ file: targetPath, reason: `Cannot stat path: ${err.message}` });
    return [];
  }

  if (stat.isSymbolicLink()) {
    warnings.push({ file: targetPath, reason: "Skipped symbolic link" });
    return [];
  }

  if (stat.isFile()) {
    return [targetPath];
  }

  if (!stat.isDirectory()) {
    return [];
  }

  let entries;
  try {
    entries = fs.readdirSync(targetPath, { withFileTypes: true });
  } catch (err) {
    warnings.push({ file: targetPath, reason: `Cannot read directory: ${err.message}` });
    return [];
  }

  const results = [];
  for (const entry of entries) {
    if (SKIP_DIRS.has(entry.name)) continue;
    const full = path.join(targetPath, entry.name);
    if (entry.isSymbolicLink()) {
      warnings.push({ file: full, reason: "Skipped symbolic link" });
      continue;
    }
    if (entry.isDirectory()) {
      results.push(...collectFiles(full, warnings));
    } else if (entry.isFile() && CODE_EXTENSIONS.has(path.extname(entry.name).toLowerCase())) {
      results.push(full);
    }
  }
  return results;
}

function scanFile(filePath, warnings) {
  let stat;
  try {
    stat = fs.statSync(filePath);
  } catch (err) {
    warnings.push({ file: filePath, reason: `Unreadable file: ${err.message}` });
    return null;
  }

  if (stat.size > MAX_FILE_BYTES) {
    warnings.push({ file: filePath, reason: `Skipped file larger than ${MAX_FILE_BYTES} bytes` });
    return null;
  }

  let buffer;
  try {
    buffer = fs.readFileSync(filePath);
  } catch (err) {
    warnings.push({ file: filePath, reason: `Read failed: ${err.message}` });
    return null;
  }

  // Skip binary files containing null bytes
  if (buffer.includes(0)) {
    warnings.push({ file: filePath, reason: "Skipped binary file" });
    return null;
  }

  const content = buffer.toString("utf8");
  const lines = content.split(/\r?\n/);
  const findings = [];

  lines.forEach((line, idx) => {
    if (isLikelyRegexDefinition(line)) return;
    for (const rule of RULES) {
      if (rule.pattern.test(line)) {
        findings.push({
          file: filePath,
          line: idx + 1,
          ruleId: rule.id,
          category: rule.category,
          severity: rule.severity,
          message: rule.message,
          snippet: line.trim().slice(0, 120),
        });
      }
    }
  });

  return { file: filePath, lineCount: lines.length, findings };
}

function main() {
  const args = process.argv.slice(2);
  if (args.includes("--help") || args.includes("-h")) {
    printHelp();
    process.exit(0);
  }

  const jsonMode = args.includes("--json");
  const failOnFindings = args.includes("--fail-on-findings");
  const unknownFlags = args.filter(
    (a) => a.startsWith("-") && !["--json", "--fail-on-findings", "--help", "-h"].includes(a)
  );
  if (unknownFlags.length > 0) {
    console.error(`Unknown option(s): ${unknownFlags.join(", ")}. Run with --help for usage.`);
    process.exit(1);
  }

  const target = args.find((a) => !a.startsWith("-"));
  if (!target) {
    console.error("Error: Missing <file-or-directory>. Run with --help for usage.");
    process.exit(1);
  }

  if (!fs.existsSync(target)) {
    console.error(`Error: Path not found: ${target}`);
    process.exit(1);
  }

  const warnings = [];
  const files = collectFiles(target, warnings);
  const reports = files.map((f) => scanFile(f, warnings)).filter(Boolean);
  const totalFindings = reports.reduce((sum, r) => sum + r.findings.length, 0);

  if (jsonMode) {
    console.log(
      JSON.stringify(
        {
          scanner: "universal-code-humanizer-static-pattern-scanner",
          version: "2.1.0",
          disclaimer:
            "Heuristic boilerplate/code-smell scanner only; cannot determine human vs AI authorship.",
          filesScanned: reports.length,
          totalFindings,
          warnings,
          reports,
        },
        null,
        2
      )
    );
  } else {
    console.log(
      `Static Pattern Scan (v2.1.0) — ${reports.length} file(s) scanned, ${totalFindings} finding(s)`
    );
    console.log(
      "Note: Reports common boilerplate/code-smell heuristics only; not an AI-authorship detector.\n"
    );

    for (const report of reports) {
      if (report.findings.length === 0) continue;
      console.log(`${report.file} (${report.findings.length} finding(s)):`);
      for (const f of report.findings) {
        console.log(`  L${f.line} [${f.ruleId}/${f.severity}] ${f.message}`);
        console.log(`      ${f.snippet}`);
      }
      console.log("");
    }

    if (totalFindings === 0) {
      console.log("No matching static pattern findings detected.");
    }

    if (warnings.length > 0) {
      console.log(`\nSkipped / Warnings (${warnings.length}):`);
      for (const w of warnings) {
        console.log(`  - ${w.file}: ${w.reason}`);
      }
    }
  }

  if (failOnFindings && totalFindings > 0) {
    process.exit(2);
  }
}

main();
