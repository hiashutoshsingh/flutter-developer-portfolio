"""Deploy build/web to Firebase Hosting through the Hosting REST API.

Usage: python3 tool/deploy_hosting.py build/web

Auth: set GOOGLE_ACCESS_TOKEN (CI gets it from google-github-actions/auth).
Without it, requests go out unauthenticated (for a proxy that adds auth).
"""
import gzip, hashlib, json, os, subprocess, sys, tempfile

SITE = 'portfolio-b1887'
API = 'https://firebasehosting.googleapis.com/v1beta1'
ROOT = sys.argv[1]
HDR = ['-H', 'x-goog-user-project: portfolio-b1887']
if os.environ.get('GOOGLE_ACCESS_TOKEN'):
    HDR += ['-H', 'Authorization: Bearer ' + os.environ['GOOGLE_ACCESS_TOKEN']]

def call(method, url, body=None, data_file=None, ctype='application/json'):
    cmd = ['curl', '-sS', '--retry', '3', '-X', method, url, *HDR, '-H', f'Content-Type: {ctype}', '-w', '\n%{http_code}']
    if body is not None:
        cmd += ['--data-binary', json.dumps(body)]
    if data_file:
        cmd += ['--data-binary', '@' + data_file]
    out = subprocess.run(cmd, capture_output=True, text=True).stdout
    text, code = out.rsplit('\n', 1)
    if not code.startswith('2'):
        sys.exit(f'{method} {url} -> {code}\n{text}')
    return json.loads(text) if text.strip() else {}

fb = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'firebase.json')))['hosting']
config = {
    'rewrites': [{'glob': r['source'], 'path': r['destination']} for r in fb['rewrites']],
    'headers': [{'glob': h['source'], 'headers': {x['key']: x['value'] for x in h['headers']}} for h in fb['headers']],
}

version = call('POST', f'{API}/sites/{SITE}/versions', {'config': config})['name']
print('version', version)

tmp = tempfile.mkdtemp()
files, blobs = {}, {}
for d, _, fs in os.walk(ROOT):
    for f in fs:
        p = os.path.join(d, f)
        rel = '/' + os.path.relpath(p, ROOT)
        if any(part.startswith('.') for part in rel.split('/')):
            continue
        gz = gzip.compress(open(p, 'rb').read(), mtime=0)
        h = hashlib.sha256(gz).hexdigest()
        files[rel] = h
        blobs[h] = gz
print('files', len(files))

res = call('POST', f'{API}/{version}:populateFiles', {'files': files})
need = res.get('uploadRequiredHashes', [])
print('upload needed', len(need))
for h in need:
    fp = os.path.join(tmp, h)
    open(fp, 'wb').write(blobs[h])
    call('POST', f"{res['uploadUrl']}/{h}", data_file=fp, ctype='application/octet-stream')

call('PATCH', f'{API}/{version}?update_mask=status', {'status': 'FINALIZED'})
rel = call('POST', f'{API}/sites/{SITE}/releases?versionName={version}', {'message': os.environ.get('GITHUB_SHA', 'manual deploy')[:40]})
print('released', rel.get('name'), rel.get('releaseTime'))
