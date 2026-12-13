import fs from 'fs';
import path from 'path';

const dist = new URL('../resources/dist/', import.meta.url);
const jsPath = new URL('theme.js', dist);
const cssPath = new URL('app.css', dist);

if (fs.existsSync(cssPath)) {
  console.log('app.css exists');
  process.exit(0);
}
if (!fs.existsSync(jsPath)) {
  console.error('theme.js missing');
  process.exit(1);
}
const js = fs.readFileSync(jsPath, 'utf8');
let css = null;
let m = js.match(/__vite_style__\(\{[^}]*\},\s*"([\s\S]*?)"\);/);
if (m) {
  css = m[1].replace(/\\n/g,'\n').replace(/\\t/g,'\t').replace(/\\r/g,'\r').replace(/\\"/g,'"').replace(/\\\\/g,'\\');
} else {
  const m2 = js.match(/\.textContent\s*=\s*`([\s\S]*?)`\s*,\s*document\.head\.appendChild/);
  if (m2) css = m2[1];
}
if (!css) {
  console.error('no-inline-css-found');
  process.exit(1);
}
fs.writeFileSync(cssPath, css);
console.log('extracted app.css', css.length);
