const fs = require('fs');
const path = require('path');

const inputPath = path.resolve(process.argv[2] || 'oncall-feishu-crawl-result.json');
const outputRoot = path.resolve(process.argv[3] || path.join('feishu_docs', '智能 OnCall Agent 项目'));

function sanitizeName(value) {
  return String(value || 'untitled')
    .replace(/[\\/:*?"<>|]/g, '_')
    .replace(/[\u200b\ufeff]/g, '')
    .trim()
    .slice(0, 80) || 'untitled';
}

function ensureDir(dir) {
  fs.mkdirSync(dir, { recursive: true });
}

function readPayload(filePath) {
  const raw = fs.readFileSync(filePath, 'utf8');
  const parsed = JSON.parse(raw);
  return typeof parsed === 'string' ? JSON.parse(parsed) : parsed;
}

function frontMatter(page, payload) {
  return [
    '---',
    `title: ${JSON.stringify(page.title)}`,
    `wiki_token: ${page.token}`,
    `obj_token: ${page.obj_token || ''}`,
    `obj_type: ${page.obj_type || ''}`,
    `source_url: ${page.source_url}`,
    `captured_at: ${page.captured_at || payload.captured_at || ''}`,
    '---',
    '',
  ].join('\n');
}

function toMarkdown(page) {
  const content = String(page.content || page.rawText || '').trim();
  if (!content) return `# ${page.title}\n`;
  return content.startsWith('# ') ? `${content}\n` : `# ${page.title}\n\n${content}\n`;
}

function main() {
  const payload = readPayload(inputPath);
  fs.rmSync(outputRoot, { recursive: true, force: true });
  ensureDir(outputRoot);

  const manifest = [];
  for (const page of payload.pages || []) {
    const prefix = page.indexes?.length
      ? `${page.indexes.map((n) => String(n).padStart(2, '0')).join('.')}-`
      : '';
    const parentDirs = (page.titles || []).slice(1).map((title, index) => {
      const idx = page.indexes?.[index] || index + 1;
      return `${String(idx).padStart(2, '0')}-${sanitizeName(title)}`;
    });
    const dir = page.depth === 0
      ? outputRoot
      : path.join(outputRoot, ...parentDirs, `${prefix}${sanitizeName(page.title)}`);
    ensureDir(dir);
    const file = path.join(dir, 'index.md');
    fs.writeFileSync(file, `${frontMatter(page, payload)}${toMarkdown(page)}`, 'utf8');
    manifest.push({
      title: page.title,
      token: page.token,
      obj_token: page.obj_token,
      depth: page.depth,
      source_url: page.source_url,
      file: path.relative(outputRoot, file).replace(/\\/g, '/'),
    });
  }

  fs.writeFileSync(
    path.join(outputRoot, '_manifest.json'),
    JSON.stringify({ ...payload, manifest }, null, 2),
    'utf8',
  );

  const toc = manifest
    .map((item) => `${'  '.repeat(item.depth)}- [${item.title}](${item.file})`)
    .join('\n');
  fs.writeFileSync(
    path.join(outputRoot, 'README.md'),
    [
      '# 智能 OnCall Agent 项目',
      '',
      `来源：${payload.pages?.[0]?.source_url || ''}`,
      '',
      `抓取时间：${payload.captured_at || ''}`,
      '',
      `文档数量：${manifest.length}`,
      '',
      '## 目录',
      '',
      toc,
      '',
    ].join('\n'),
    'utf8',
  );

  console.log(JSON.stringify({ outputRoot, count: manifest.length }, null, 2));
}

main();
