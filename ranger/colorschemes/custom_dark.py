from ranger.gui.colorscheme import ColorScheme
from ranger.gui.color import *

class CustomDark(ColorScheme):
    progress_bar_color = 67

    def use(self, context):
        fg, bg, attr = default_colors

        if context.reset:
            return default_colors

        elif context.in_browser:
            if context.selected:
                fg = 188
                bg = 237
                attr = normal
            else:
                fg = 188
                bg = default
                attr = normal
            if context.empty or context.error:
                fg = 131
                bg = default
            if context.border:
                fg = 59
            if context.image:
                fg = 73
            if context.video:
                fg = 131
            if context.audio:
                fg = 143
            if context.document:
                fg = 139
            if context.container:
                fg = 131
            if context.directory:
                fg = 67
                attr |= bold
            elif context.executable and not \
                    any((context.media, context.container,
                         context.fifo, context.socket)):
                fg = 108
                attr |= bold
            if context.socket:
                fg = 139
                attr |= bold
            if context.fifo or context.device:
                fg = 143
                if context.device:
                    attr |= bold
            if context.link:
                fg = 73 if context.good else 131
            if context.tag_marker and not context.selected:
                attr |= bold
                if fg in (131, 139):
                    fg = 188
                else:
                    fg = 131
            if not context.selected and (context.cut or context.copied):
                fg = 243
                attr |= bold
            if context.main_column:
                if context.selected:
                    attr |= bold
                if context.marked:
                    attr |= bold
                    fg = 143
            if context.badinfo:
                if attr & reverse:
                    bg = 131
                else:
                    fg = 131

        elif context.in_titlebar:
            attr |= bold
            if context.hostname:
                fg = 131 if context.bad else 108
            elif context.directory:
                fg = 67
            elif context.tab:
                if context.good:
                    bg = 237
            elif context.link:
                fg = 73

        elif context.in_statusbar:
            if context.permissions:
                if context.good:
                    fg = 73
                elif context.bad:
                    fg = 131
            if context.marked:
                attr |= bold | reverse
                fg = 143
            if context.message:
                if context.bad:
                    attr |= bold
                    fg = 131
            if context.loaded:
                bg = 237
            if context.vcsinfo:
                fg = 67
                attr &= ~bold
            if context.vcscommit:
                fg = 143
                attr &= ~bold

        if context.text:
            if context.highlight:
                attr |= reverse

        if context.in_taskview:
            if context.title:
                fg = 67

            if context.selected:
                attr |= reverse

            if context.loaded:
                if context.selected:
                    fg = 237
                else:
                    bg = 237

        if context.vcsfile and not context.selected:
            attr &= ~bold
            if context.vcsconflict:
                fg = 131
            elif context.vcschanged:
                fg = 143
            elif context.vcsunknown:
                fg = 139
            elif context.vcsstaged:
                fg = 108
            elif context.vcssync:
                fg = 108
            elif context.vcsignored:
                fg = default

        elif context.vcsremote and not context.selected:
            attr &= ~bold
            if context.vcssync:
                fg = 108
            elif context.vcsbehind:
                fg = 139
            elif context.vcsahead:
                fg = 67
            elif context.vcsdiverged:
                fg = 131
            elif context.vcsunknown:
                fg = 139

        return fg, bg, attr