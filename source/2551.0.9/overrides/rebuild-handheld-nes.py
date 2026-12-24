from pathlib import Path as P
import subprocess as sp,shutil,sys
root=P(__file__).resolve().parent
target=P(sys.argv[1]).resolve()
target.mkdir(parents=True,exist_ok=True)
sdk=sp.check_output(['xcrun','--sdk','iphoneos','--show-sdk-path'],text=True).strip()
def run(c,d=target):sp.run(c,cwd=d,check=True)
for k in ('mgba','nestopia'):
 d=target/k
 if d.exists():raise FileExistsError(d)
 run(['tar','xzf',root/(k+'.tar.gz')])
 ver={'mgba':'affc86e','nestopia':'51ad831'}[k]
 cmd=['make','-j4','platform=ios-arm64','GIT_VERSION=" '+ver+'"','IOSSDK='+sdk]
 for key,tool in [('CC','clang'),('CXX','clang++')]:cmd.append(key+'='+sp.check_output(['xcrun','--sdk','iphoneos','--find',tool],text=True).strip()+" -gline-tables-only -target arm64-apple-ios15.0 -isysroot '"+sdk+"'")
 if k=='mgba':cmd+=['-f','Makefile.libretro']
 else:d=d/'libretro'
 run(cmd+['PLATFORM_DEFINES=-miphoneos-version-min=15.0'+(' -DHAVE_LOCALE -DHAVE_XLOCALE -DHAVE_STRTOF_L -DHAVE_SNPRINTF_L -DHAVE_LOCALTIME_R' if k=='mgba' else '')],d)
