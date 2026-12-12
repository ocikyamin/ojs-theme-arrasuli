import { readFileSync, readdirSync, statSync } from 'fs';
import { join } from 'path';

const roots = ['templates', 'resources/src', 'resources/pwa', 'AyArrasuliThemePlugin.php', 'index.php'];
const allow = [];
const badPatterns = [
  /https?:\/\/cdn\./i,
  /https?:\/\/fonts\.googleapis\.com/i,
  /https?:\/\/fonts\.gstatic\.com/i,
  /https?:\/\/unpkg\.com/i,
  /https?:\/\/cdn\.jsdelivr\.net/i,
];

function walk(path) {
  const st = statSync(path);
  if (st.isDirectory()) return readdirSync(path).flatMap((n) => walk(join(path, n)));
  return [path];
}

const files = roots.flatMap((p) => {
  try { return walk(p); } catch { return []; }
}).filter((f) => /\.(tpl|php|js|css|vue|html|webmanifest|svg)$/.test(f));

const hits = [];
for (const file of files) {
  const text = readFileSync(file, 'utf8');
  for (const re of badPatterns) {
    if (re.test(text) && !allow.some((a) => file.includes(a))) {
      hits.push(`${file}: ${re}`);
    }
  }
}

if (hits.length) {
  console.error('CDN references found:\n' + hits.join('\n'));
  process.exit(1);
}
console.log(`OK: no CDN references in ${files.length} files`);
