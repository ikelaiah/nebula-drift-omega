"""Minimal stdio LSP fixture. Positions refer to the snippets in tokens.lua."""
import json
import sys

types = ['parameter', 'property', 'method']
tokens = {
    'python': [0, 9, 4, 0, 0],
    'cpp': [0, 5, 4, 2, 0],
    'go': [0, 19, 4, 1, 0, 1, 14, 5, 2, 0],
}
stream = sys.stdin.buffer
while line := stream.readline():
    if line.lower().startswith(b'content-length:'):
        length = int(line.split(b':')[1])
    if line.strip():
        continue
    msg = json.loads(stream.read(length))
    method = msg.get('method')
    if method == 'exit':
        break
    if 'id' not in msg:
        continue
    result = None
    if method == 'initialize':
        result = {'capabilities': {'semanticTokensProvider': {
            'legend': {'tokenTypes': types, 'tokenModifiers': []}, 'full': True}}}
    elif method == 'textDocument/semanticTokens/full':
        result = {'data': tokens[sys.argv[1]]}
    body = json.dumps({'jsonrpc': '2.0', 'id': msg['id'], 'result': result})
    print(f'Content-Length: {len(body)}\r\n\r\n{body}', end='', flush=True)
