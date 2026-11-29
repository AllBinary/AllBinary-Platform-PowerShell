# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresCanvasLevelChangeInputProcessor : HighScoresCanvasInputProcessor {
    static [string] $jinterfaces = ' UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $INSTRUCTIONS = $null
    [object] $myFontProcessor = $null
    [object] $anchor = 0
    [object] $fontHeight = 0

    [void] initFields_HighScoresCanvasLevelChangeInputProcessor() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.INSTRUCTIONS = '(Right = Next Track, Left = Previous Track)'
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.anchor = [Anchor]::TOP_LEFT
        $this.fontHeight = 0
    }
    [object] jinit_HighScoresCanvasLevelChangeInputProcessor_1($highScoresCanvas_l) {
        $this.jinit_HighScoresCanvasInputProcessor_1($highScoresCanvas_l)
        $this.initFields_HighScoresCanvasLevelChangeInputProcessor()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.fontHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] open_0() {
        [GameKeyEventHandler]::getInstance_0().addListener_1($this)
    }
    [void] close_0() {
        [GameKeyEventHandler]::getInstance_0().removeListener_1($this)
    }
    [void] update_0() {
        $list = $this.getGameKeyEventList_0()
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list.objectArray[$index]
            $key = [GameKeyEventUtil]::getKey_1($anyType)
            if (([JR]::eq($key, [Canvas]::RIGHT))) {
                $this.getHighScoresCanvas_0().getGameInfo_0().nextGameLevel_0()
            } elseif (([JR]::eq($key, [Canvas]::LEFT))) {
                $this.getHighScoresCanvas_0().getGameInfo_0().previousGameLevel_0()
            }
            $this.getHighScoresCanvas_0().executeUpdate_0()
        }
        $list.clear_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $width = $this.displayInfoSingleton.getLastWidth_0()
        $topScoresWidth = (([int]$graphics.getFont_0().stringWidth_1($this.INSTRUCTIONS) -shr 1))
        $graphics.drawString_4($this.INSTRUCTIONS, [JR]::i32((([int]$width -shr 1)) - $topScoresWidth), [JR]::imul($this.fontHeight, 2), $this.anchor)
    }
}


