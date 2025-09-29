from ranger.gui.colorscheme import ColorScheme
from ranger.gui.color import *

class Gruvbox(ColorScheme):
    progress_bar_color = 108

    def use(self, context):
        fg, bg, attr = default_colors

        if context.reset:
            return default_colors

        elif context.in_browser:
            if context.selected:
                fg = 223
                bg = 237
                attr = normal
            else:
                fg = 223
                bg = default
                attr = normal
            if context.empty or context.error:
                fg = 124
                bg = default
            if context.border:
                fg = 246
            if context.image:
                fg = 108
            if context.video:
                fg = 208
            if context.audio:
                fg = 214
            if context.document:
                fg = 175
            if context.container:
                fg = 124
            if context.directory:
                fg = 72
                attr |= bold
            elif context.executable and not \
                    any((context.media, context.container,
                         context.fifo, context.socket)):
                fg = 142
                attr |= bold
            if context.socket:
                fg = 175
                attr |= bold
            if context.fifo or context.device:
                fg = 214
                if context.device:
                    attr |= bold
            if context.link:
                fg = 109 if context.good else 124
            if context.tag_marker and not context.selected:
                attr |= bold
                if fg in (124, 175):
                    fg = 223
                else:
                    fg = 124
            if not context.selected and (context.cut or context.copied):
                fg = 243
                attr |= bold
            if context.main_column:
                if context.selected:
                    attr |= bold
                if context.marked:
                    attr |= bold
                    fg = 214
            if context.badinfo:
                if attr & reverse:
                    bg = 124
                else:
                    fg = 124

        elif context.in_titlebar:
            attr |= bold
            if context.hostname:
                fg = 124 if context.bad else 142
            elif context.directory:
                fg = 72
            elif context.tab:
                if context.good:
                    bg = 237
            elif context.link:
                fg = 109

        elif context.in_statusbar:
            if context.permissions:
                if context.good:
                    fg = 108
                elif context.bad:
                    fg = 124
            if context.marked:
                attr |= bold | reverse
                fg = 214
            if context.message:
                if context.bad:
                    attr |= bold
                    fg = 124
            if context.loaded:
                bg = 237
            if context.vcsinfo:
                fg = 108
                attr &= ~bold
            if context.vcscommit:
                fg = 214
                attr &= ~bold

        if context.text:
            if context.highlight:
                attr |= reverse

        if context.in_taskview:
            if context.title:
                fg = 108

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
                fg = 124
            elif context.vcschanged:
                fg = 214
            elif context.vcsunknown:
                fg = 175
            elif context.vcsstaged:
                fg = 142
            elif context.vcssync:
                fg = 142
            elif context.vcsignored:
                fg = default

        elif context.vcsremote and not context.selected:
            attr &= ~bold
            if context.vcssync:
                fg = 142
            elif context.vcsbehind:
                fg = 175
            elif context.vcsahead:
                fg = 108
            elif context.vcsdiverged:
                fg = 124
            elif context.vcsunknown:
                fg = 175

        return fg, bg, attr