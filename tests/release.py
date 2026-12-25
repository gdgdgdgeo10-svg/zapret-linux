import runpy, subprocess
from pathlib import Path
from unittest.mock import patch
u=runpy.run_path(str(Path(__file__).resolve().parents[1]/'usr/lib/zapret-linux/update'))['latest'].__globals__
url=f"https://github.com/{u['REPO']}/releases/tag/v1.5.0-1"
line=b'a'*64+b'  zapret-linux_1.5.0-1_amd64.deb'
for sums in (line,line+b'\n'+line,b'bad'):
    with patch('platform.freedesktop_os_release',return_value={'ID':'debian'}),patch('subprocess.check_output',side_effect=[subprocess.CalledProcessError(22,'curl'),url,sums]):
        try: item=u['latest']()
        except ValueError: assert sums!=line
        else: assert sums==line and item[-1]=='a'*64

for distro,manager in [('arch','pacman -U'),('fedora','dnf install'),('debian','apt install'),('ubuntu','apt install'),('linuxmint','apt install')]:
    name,cmd=u['package']('1.5.0-1',distro)
    link=url.replace('/tag/','/download/')+'/'+name
    line=u['terminal_command'](('1.5.0-1',name,cmd,link,'a'*64))
    assert link in line and 'a'*64 in line and 'sha256sum -c - && sudo '+manager+' ./'+name in line
    subprocess.run(['bash','-n','-c',line],check=True)
