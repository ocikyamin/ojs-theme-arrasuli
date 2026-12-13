import fs from 'fs';

const dist = new URL('../resources/dist/', import.meta.url);
const source = new URL('../resources/src/css/wizard.css', import.meta.url);
const target = new URL('wizard.css', dist);

fs.mkdirSync(dist, { recursive: true });
fs.copyFileSync(source, target);
console.log('copied wizard.css', fs.statSync(target).size);
