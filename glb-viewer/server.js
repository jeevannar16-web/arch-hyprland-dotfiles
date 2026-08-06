const http = require('http');
const fs = require('fs');
const path = require('path');
const { exec } = require('child_process');
const os = require('os');

const filePath = process.argv[2];
if (!filePath || !fs.existsSync(filePath)) {
    console.error('Usage: glb-viewer <file.glb>');
    process.exit(1);
}

const absPath = path.resolve(filePath);
const port = 54321;

const server = http.createServer((req, res) => {
    if (req.url === '/' || req.url === '/viewer.html') {
        const html = fs.readFileSync(path.join(__dirname, 'viewer.html'), 'utf-8');
        res.writeHead(200, { 'Content-Type': 'text/html' });
        res.end(html);
    } else if (req.url === '/file') {
        const stat = fs.statSync(absPath);
        res.writeHead(200, {
            'Content-Type': 'application/octet-stream',
            'Content-Length': stat.size,
            'Content-Disposition': `inline; filename="${path.basename(absPath)}"`,
        });
        fs.createReadStream(absPath).pipe(res);
    } else {
        res.writeHead(404);
        res.end('Not found');
    }
});

server.listen(port, () => {
    const url = `http://localhost:${port}/viewer.html?file=${encodeURIComponent('/file')}`;
    const browser = os.platform() === 'linux' ? 'xdg-open' : 'open';
    exec(`${browser} "${url}"`, (err) => {
        if (err) console.error('Failed to open browser:', err);
    });
    setTimeout(() => server.close(), 5000);
});