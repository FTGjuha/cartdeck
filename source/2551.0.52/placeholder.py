"""Generate an unbranded build fixture for the optional announcement art."""
import sys,struct,zlib
from pathlib import Path
def chunk(name,data):
    return struct.pack('>I',len(data))+name+data+struct.pack('>I',zlib.crc32(name+data))
def pixel(x,y):
    a,b=sorted((abs(2*x-639),abs(2*y-319)))
    if 162<b<216 and a<145 and (a+12)%24<9: return '65d9c0'
    if 152<b<166: return '65d9c0'
    if b<115: return '284c50'
    return '17242b'
rows=b''.join(b'\0'+bytes.fromhex(''.join(pixel(x,y) for x in range(640))) for y in range(320))
Path(sys.argv[1]).write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',640,320,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(rows))+chunk(b'IEND',b''))
