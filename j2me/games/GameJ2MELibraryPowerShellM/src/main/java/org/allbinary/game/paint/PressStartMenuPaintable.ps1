# Generated Code Do Not Modify
# package org.allbinary.game.paint

class PressStartMenuPaintable : Paintable {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfo = $null
    [object] $PRESS_START = $null
    [object] $KEY_START = $null
    [object] $MENU_START = $null
    [object] $myFontProcessor = $null
    [object] $startString = $null
    [object] $timeDelayHelper = $null
    [object] $flash = $false
    [object] $anchor = 0
    [object] $beginWidth = 0
    [object] $line = 0

    [void] initFields_PressStartMenuPaintable() {
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.PRESS_START = 'Press Screen To Start'
        $this.KEY_START = 'Press or Click F2 To Begin'
        $this.MENU_START = 'Press Start From The Menu To Begin'
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.startString = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.timeDelayHelper = [TimeDelayHelper]::new().jinit_TimeDelayHelper_1(1100)
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_PressStartMenuPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_PressStartMenuPaintable()
        if ([TouchScreenFactory]::getInstance_0().isTouch_0()) {
            $this.startString = $this.PRESS_START
        } elseif ([AppletUtil]::isAppletLoader_1($this)) {
            $this.startString = $this.KEY_START
        } else {
            $this.startString = $this.MENU_START
        }
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.beginWidth = (([int]$graphics.getFont_0().stringWidth_1($this.startString) -shr 1))
        $this.line = [JR]::i32(([JR]::imul(4, [MyFontProcessor]::defaultCharWidth_1($font))) + (([int]$font.getHeight_0() -shr 1)))
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] paint_1($graphics) {
        if ($this.timeDelayHelper.isTimeTNT_0()) {
            if ($this.isFlash_0()) {
                $this.setFlash_1($false)
            } else {
                $this.setFlash_1($true)
            }
        }
        if ($this.isFlash_0()) {
            $this.myFontProcessor.process_1($graphics)
            $graphics.drawString_4($this.startString, [JR]::i32($this.displayInfo.getLastHalfWidth_0() - $this.beginWidth), [JR]::i32($this.displayInfo.getLastHeight_0() - $this.line), $this.anchor)
        }
    }
    [void] setFlash_1($flash_l) {
        $this.flash = $flash_l
    }
    [object] isFlash_0() {
        return $this.flash
        return $null
    }
}


