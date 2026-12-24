from pathlib import Path as P
import os,subprocess as s,sys
bundle=P(__file__).resolve().parent.parent
target=P(sys.argv[1]).resolve()
src=target/'melondsds'
out=target/'melon-out'
pins={a[1].split('/')[1]:a[3] for a in (x.split('\t') for x in (bundle/'baseline-dependencies.tsv').read_text().splitlines()) if a[0]=='melondsds' and a[1].startswith('_vendor/')}
vendor=src/'_vendor';deps=out/'_deps';deps.mkdir(parents=True,exist_ok=True)
for name in ['melonds','embed-binaries']:
 if not (deps/(name+'-src')).exists():(deps/(name+'-src')).symlink_to(vendor/name)
flags=[]
for p in vendor.iterdir():
 key=p.name.upper()
 flags+=['-DFETCHCONTENT_SOURCE_DIR_'+key+'='+str(p),'-D'+key.replace('-','_')+'_REPOSITORY_TAG='+pins[p.name]]
s.run(['cmake','-S',src,'-B',out,'-G','Ninja','--toolchain',src/'cmake/toolchain/ios.toolchain.cmake','-DCMAKE_BUILD_TYPE=Release','-DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON','-DCMAKE_POLICY_VERSION_MINIMUM=3.5','-DBUILD_AS_SHARED_LIBRARY=ON','-DCMAKE_OSX_ARCHITECTURES=arm64','-DENABLE_JIT=OFF','-DENABLE_OPENGL=OFF','-DBUILD_TESTING=OFF','-DFETCHCONTENT_FULLY_DISCONNECTED=ON','-DPLATFORM=OS64','-DDEPLOYMENT_TARGET=15.0','-DENABLE_BITCODE=OFF','-DCMAKE_C_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only', '-DCMAKE_CXX_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only', '-DCMAKE_OBJC_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only', '-DCMAKE_OBJCXX_FLAGS_RELEASE=-O3 -DNDEBUG -gline-tables-only',*flags],check=True)
s.run(['cmake','--build',out,'--parallel','5'],check=True)
