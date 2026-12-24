"""Run from a trusted reviewed source set. Supply a separate build directory."""
from pathlib import Path as P
import sys,subprocess as sp,concurrent.futures as cf,json,shutil
recipes=P(__file__).resolve().parent
bundle=recipes.parent
target=P(sys.argv[1]).resolve()
target.mkdir(parents=True,exist_ok=True)
sdk=sp.check_output(['xcrun','--sdk','iphoneos','--show-sdk-path'],text=True).strip()
for core in sys.argv[2:]:
 assert core in ('clownmdemu','bsnes','gearsystem','pcsx.rearmed','mednafen.pce','mupen64plus.next','melondsds','mame')
 d=target/core
 if not d.exists() or (core=='mame' and not (d/'Makefile.libretro').exists()) or (core=='melondsds' and not (d/'CMakeLists.txt').exists()):sp.run(['tar','xzf',bundle/(core+'.tar.gz'),'-C',target],check=True)
 if core=='gearsystem':d=d/'platforms/libretro'
 if core=='pcsx.rearmed':(d/'include/revision.h').write_text('#define REV "0"\n')
 def run(a):
  sp.run(a,cwd=d,check=True)
 spec=recipes/(core+'.commands.json')
 if spec.exists():
  jobs=json.loads(spec.read_text().replace('$SDK',sdk))
  for a in jobs[:-1]:a.insert(1,'-gline-tables-only')
  for a in jobs:
   assert a[0] in ('clang','c++','cc') and not any(x.startswith(('@','-fplugin','-Xclang')) for x in a)
  with cf.ThreadPoolExecutor(4) as pool:list(pool.map(run,jobs[:-1]))
  run(jobs[-1])
 elif core=='mednafen.pce':
  run(['make','-j4','platform=ios-arm64','IOSSDK='+sdk,'GIT_VERSION=" 974fe08"','CC=clang -include stdio.h -gline-tables-only -arch arm64 -isysroot '+sdk,'CXX=clang++ -gline-tables-only -arch arm64 -isysroot '+sdk,'PLATFORM_DEFINES=-miphoneos-version-min=18.0'])
 elif core=='mupen64plus.next':
  shutil.copyfile(recipes/'n64-compat.h',d/'cartdeck-compat.h')
  run(['make','-j4','platform=ios-arm64','CC=clang -gline-tables-only -arch arm64 -include '+str(d/'cartdeck-compat.h')+' -isysroot '+sdk,'IOSSDK='+sdk,'CXX=clang++ -gline-tables-only -arch arm64 -isysroot '+sdk,'GIT_VERSION=" 8623e49"','HAVE_PARALLEL_RSP=0','HAVE_PARALLEL_RDP=0','WITH_DYNAREC='])
 elif core=='melondsds':
  run([sys.executable,recipes/'melon.py',target])
 elif core=='mame':
  run(['make','-j5','-f','Makefile.libretro','platform=ios-arm64','ARCHOPTS=-gline-tables-only -target arm64-apple-ios18.0 -isysroot '+sdk,'LDOPTS=-Wl,-headerpad_max_install_names','NEW_GIT_VERSION=5f5a0774','TARGET=mame','SUBTARGET=cartdeck','SOURCES='+','.join((recipes/'mame-sources.txt').read_text().splitlines())])
 print('Built',core,flush=True)
