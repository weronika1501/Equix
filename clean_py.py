import sys
import re

def clean_python_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    
    cleaned = []
    in_docstring = False
    docstring_char = None
    skip_next_blank = False
    
    for line in lines:
        stripped = line.strip()
        
        if stripped.startswith('"""') or stripped.startswith("'''"):
            if not in_docstring:
                in_docstring = True
                docstring_char = stripped[:3]
                if stripped.endswith(docstring_char) and len(stripped) > 6:
                    in_docstring = False
                skip_next_blank = True
                continue
            elif stripped.endswith(docstring_char):
                in_docstring = False
                skip_next_blank = True
                continue
        
        if in_docstring:
            continue
        
        if stripped.startswith('#') and not stripped.startswith('#!'):
            continue
        
        if skip_next_blank and not stripped:
            skip_next_blank = False
            continue
        
        skip_next_blank = False
        cleaned.append(line)
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.writelines(cleaned)

if __name__ == '__main__':
    clean_python_file(sys.argv[1])
