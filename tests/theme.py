import os, runpy
from pathlib import Path
from unittest.mock import Mock
os.environ['GSETTINGS_BACKEND']='memory'
from gi.repository import Gio
follow=runpy.run_path(str(Path(__file__).resolve().parents[1]/'usr/lib/zapret-linux/flow'))['follow_theme']
settings=Mock()
assert follow(settings,Gio) is None
settings.find_property.return_value=None
desktop=follow(settings,Gio)
for mode in ('prefer-dark','prefer-light'):
    desktop.set_string('color-scheme',mode)
    assert settings.props.gtk_application_prefer_dark_theme==(mode=='prefer-dark')
desktop.set_string('color-scheme','default')
settings.reset_property.assert_called_with('gtk-application-prefer-dark-theme')
