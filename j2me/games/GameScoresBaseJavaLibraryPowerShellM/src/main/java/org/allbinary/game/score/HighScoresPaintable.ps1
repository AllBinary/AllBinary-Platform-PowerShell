# Generated Code Do Not Modify
# package org.allbinary.game.score

class HighScoresPaintable : Paintable {
    static [string] $jinterfaces = ' ColorChangeListener UpdateMyFontInterface '
    [object] $displayInfoSingleton = $null
    [object] $myFontProcessor = $null
    [object] $basicColor = $null
    [object] $highScores = $null
    [object] $anchor = 0
    [object] $charHeight = 0

    [void] initFields_HighScoresPaintable() {
        $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
        $this.myFontProcessor = [UpdateMyFontProcessor]::new().jinit_UpdateMyFontProcessor_1($this)
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
        $this.highScores = [NullHighScoresSingletonFactory]::getInstance_0()
        $this.anchor = [Anchor]::TOP_LEFT
    }
    [object] jinit_HighScoresPaintable_0() {
        $this.jinit_Paintable_0()
        $this.initFields_HighScoresPaintable()
        return $this
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $this.charHeight = $font.getHeight_0()
        $this.myFontProcessor = [MyFontProcessor]::getInstance_0()
    }
    [void] onEvent_1($eventObject) {
        $colorChangeEvent = $eventObject
        $this.basicColor = $colorChangeEvent.getBasicColorP_0()
    }
    [void] paint_1($graphics) {
        $this.myFontProcessor.process_1($graphics)
        $width = $this.displayInfoSingleton.getLastWidth_0()
        $height = $this.displayInfoSingleton.getLastHeight_0()
        $graphics.setColor_1($this.getBasicColorP_0().intValue_0())
        $heading = $this.highScores.getHeading_0()
        $topScoresWidth = (([int]$graphics.getFont_0().stringWidth_1($heading) -shr 1))
        $charHeight_l = $this.charHeight
        $graphics.drawString_4($heading, [JR]::i32((([int]$width -shr 1)) - $topScoresWidth), $charHeight_l, $this.anchor)
        $graphics.drawString_4($this.highScores.getColumnOneHeading_0(), 10, [JR]::imul($charHeight_l, 3), $this.anchor)
        $columnTwoHeading = $this.highScores.getColumnTwoHeading_0()
        $columnTwoHeadingWidth = $graphics.getFont_0().stringWidth_1($columnTwoHeading)
        $graphics.drawString_4($columnTwoHeading, [JR]::i32([JR]::i32($width - 10) - $columnTwoHeadingWidth), [JR]::imul($charHeight_l, 3), $this.anchor)
        $index = 4
        $largestSecondColumnWidth = $columnTwoHeadingWidth
        $list = $this.highScores.getList_0()
        $size = $list.size_0()
        $vectorIndex = 0
        $highScore = $null
        while ((($vectorIndex -lt $size) -and ([JR]::imul($charHeight_l, $index) -lt [JR]::i32($height - ([JR]::imul($charHeight_l, 2)))))) {
            $highScore = $list.objectArray[$vectorIndex]
            $nextScoreWidth = $graphics.getFont_0().stringWidth_1($highScore.getScoreString_0())
            if (($nextScoreWidth -gt $largestSecondColumnWidth)) {
                $largestSecondColumnWidth = $nextScoreWidth
            }
            $vectorIndex++
        }
        $vectorIndex = 0
        while ((($vectorIndex -lt $size) -and ([JR]::imul($charHeight_l, $index) -lt [JR]::i32($height - ([JR]::imul($charHeight_l, 2)))))) {
            $highScore = $list.objectArray[$vectorIndex]
            $graphics.drawString_4($highScore.getName_0(), 10, [JR]::imul($charHeight_l, $index), $this.anchor)
            $graphics.drawString_4($highScore.getScoreString_0(), [JR]::i32([JR]::i32($width - 10) - $largestSecondColumnWidth), [JR]::imul($charHeight_l, $index), $this.anchor)
            $index++
            $vectorIndex++
        }
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setHighScores_1($highScores_l) {
        $this.highScores = $highScores_l
    }
}


