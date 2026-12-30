from pathlib import Path
import re,sys
p=Path(sys.argv[1])
for mode in ('','-se','-cover','-duo','-duo-flex'):
 src=(p/f'dreamcast{mode}-touch.cfg').read_text()
 s=re.sub(r'^overlay[01]_overlay = .*\n','',src,flags=re.M).replace('cd-3ds-w-circle','cd-wf-circle').replace('cd-dc-start.png','cd-wf-dc-start.png').replace('cd-dc-','cd-wf-')
 s=re.sub(r'cd-wf-([abxy])\.png',r'cd-wf-ds-\1.png',s)
 for name in re.findall(r'_overlay = "(.+?)"',src+s):assert (p/name).stat().st_size>0,name
 assert s.count('_name = ')==2 and s.count('cd-wf-ds-')==8
 assert 'cd-dreamcast-' not in s
 (p/f'dreamcast-full{mode}-touch.cfg').write_text(s.replace('Neon A','Neon A / wireframe'))
