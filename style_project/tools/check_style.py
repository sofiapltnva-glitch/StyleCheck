import re, sys, pathlib

def strip(line):
    line = re.sub(r'"(\\.|[^"\\])*"', '""', line)
    return re.sub(r'//.*', '', line)

def main(root):
    errors = []
    for f in pathlib.Path(root).rglob('*.cpp'):
        in_block = False
        for n, raw in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
            line = raw
            if in_block:
                if '*/' in line:
                    in_block = False
                    line = line.split('*/', 1)[1]
                else:
                    continue
            if '/*' in line:
                before, after = line.split('/*', 1)
                if '*/' in after:
                    line = before + after.split('*/', 1)[1]
                else:
                    line = before
                    in_block = True
            indent = re.match(r'[ \t]*', raw).group()
            if '\t' in indent:
                errors.append(f'{f}:{n}: error STYLE1: tab in indent, use 2 spaces')
            elif len(indent) % 2 != 0:
                errors.append(f'{f}:{n}: error STYLE1: indent must be a multiple of 2 spaces')
            code = strip(line)
            if re.search(r'\bwhile\(', code):
                errors.append(f'{f}:{n}: error STYLE2: need a space between while and (')
    for e in errors:
        print(e)
    return 1 if errors else 0

if __name__ == '__main__':
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else 'src'))
