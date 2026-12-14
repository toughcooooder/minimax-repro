from summary import *
from markdown_it import MarkdownIt
data={name+str(i):dataset(name,i) for name in ['main','holdout'] for i in [0,1]}
doc=MarkdownIt('commonmark').enable('table').render(Path('README.md').read_text())
s=Path('view.html').read_text().replace('DOC_HERE',doc).replace('DATA_HERE',json.dumps(data,separators=(',',':')))
Path('delivery/report.html').write_text(s)
