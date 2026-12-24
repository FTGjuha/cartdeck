from pathlib import Path as P
import sys,subprocess as sp
for k in sys.argv[1:]:
 b=P('.')/dict(azahar='azbuild',ppsspp='pspbuild',melondsds='melon-out')[k]
 p=b/'build.ninja'
 s=p.read_text()
 targets=[l for l in s.splitlines() if l.startswith('build ') and 'libretro' in l.split(':')[0].lower() and '_LINKER' in l and ('.dylib:' in l or '.so:' in l)]
 assert len(targets)==1,[l[:85] for l in targets]
 t=targets[0];name=t.split(':')[0].split()[1]
 a=s.index(t);z=s.index('\n\n',a)
 block=s[a:z]
 if 'object_path_lto' not in block:
  old=next(l for l in block.splitlines() if l.startswith('  LINK_FLAGS ='))
  new=old+' -Wl,-object_path_lto,'+str((b/'cartdeck-lto.o').resolve())
  p.write_text(s[:a]+block.replace(old,new)+s[z:])
 sp.run(['ninja','-C',b,'-j4',name],check=True)
