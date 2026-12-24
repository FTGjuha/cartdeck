from pathlib import Path as P
import subprocess as sp,sys
import json
sdk=sp.check_output(['xcrun','--sdk','iphoneos','--show-sdk-path'],text=True).strip()
a=json.loads((P(sys.argv[1])/'recipes/gearsystem.commands.json').read_text().replace('$SDK',sdk))[-1]
a.insert(1,'-Wl,-object_path_lto,'+str(P('gear-lto.o').resolve()))
sp.run(a,cwd='gearsystem/platforms/libretro',check=True)
