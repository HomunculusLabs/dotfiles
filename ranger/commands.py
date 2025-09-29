from __future__ import (absolute_import, division, print_function)

import os
from ranger.api.commands import Command
from ranger.core.loader import CommandLoader

class fzf_select(Command):
    """
    :fzf_select
    Find a file using fzf.
    """
    def execute(self):
        import subprocess
        import os.path
        fzf = self.fm.execute_command("fzf +m", universal_newlines=True, stdout=subprocess.PIPE)
        stdout, stderr = fzf.communicate()
        if fzf.returncode == 0:
            fzf_file = os.path.abspath(stdout.rstrip('\n'))
            if os.path.isdir(fzf_file):
                self.fm.cd(fzf_file)
            else:
                self.fm.select_file(fzf_file)

class mkcd(Command):
    """
    :mkcd <dirname>
    Creates a directory and enters it.
    """
    def execute(self):
        from os.path import join, expanduser, lexists
        from os import makedirs
        dirname = join(self.fm.thisdir.path, expanduser(self.rest(1)))
        if not lexists(dirname):
            makedirs(dirname)
            self.fm.cd(dirname)
        else:
            self.fm.notify("file/directory exists!", bad=True)

class toggle_flat(Command):
    """
    :toggle_flat
    Flattens or unflattens the directory view.
    """
    def execute(self):
        if self.fm.thisdir.flat == 0:
            self.fm.thisdir.flat = -1
        else:
            self.fm.thisdir.flat = 0
        self.fm.thisdir.load_content()

class extract(Command):
    """
    :extract [<paths>]
    Extract archives using appropriate tools.
    """
    def execute(self):
        import os
        from ranger.core.loader import CommandLoader
        
        cwd = self.fm.thisdir
        marked_files = cwd.get_selection()
        
        if not marked_files:
            return
        
        for file in marked_files:
            filepath = file.path
            if filepath.endswith(('.zip', '.tar', '.tar.gz', '.tgz', '.tar.bz2', '.7z', '.rar')):
                if filepath.endswith('.zip'):
                    extract_cmd = ['unzip', filepath]
                elif filepath.endswith(('.tar', '.tar.gz', '.tgz', '.tar.bz2')):
                    extract_cmd = ['tar', '-xvf', filepath]
                elif filepath.endswith('.7z'):
                    extract_cmd = ['7z', 'x', filepath]
                elif filepath.endswith('.rar'):
                    extract_cmd = ['unrar', 'x', filepath]
                else:
                    continue
                    
                self.fm.loader.add(CommandLoader(extract_cmd, descr=f"Extracting {os.path.basename(filepath)}"))

class compress(Command):
    """
    :compress [<filename>]
    Compress marked files to archive.
    """
    def execute(self):
        from ranger.core.loader import CommandLoader
        
        cwd = self.fm.thisdir
        marked_files = cwd.get_selection()
        
        if not marked_files:
            return
            
        filenames = [f.basename for f in marked_files]
        archive_name = self.rest(1)
        
        if not archive_name:
            archive_name = 'archive.tar.gz'
            
        if archive_name.endswith('.zip'):
            compress_cmd = ['zip', '-r', archive_name] + filenames
        else:
            compress_cmd = ['tar', '-czf', archive_name] + filenames
            
        self.fm.loader.add(CommandLoader(compress_cmd, descr=f"Creating {archive_name}"))