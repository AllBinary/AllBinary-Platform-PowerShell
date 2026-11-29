# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable

class HighScoresCanvas : GameCommandCanvas {
    static [string] $jinterfaces = ' HighScoresResultsListener '
    [object] $paintable = $null
    [object] $highScoreCommandsFactory = $null
    [object] $waitPaintable = $null
    [object] $highScoresPaintable = $null
    [object] $highScoresFactoryInterface = $null
    [object] $colorFillPaintable = $null
    [object] $highScoresHelper = $null
    [object] $gameInfo = $null
    [object] $highScoresCanvasInputProcessor = $null
    [object] $currentCommand = $null
    [object] $hasPainted = $false
    static [object] $NAME = 'HighScoresCanvas'

    [void] initFields_HighScoresCanvas() {
        $this.paintable = [NullPaintable]::getInstance_0()
        $this.highScoreCommandsFactory = [HighScoreCommandsFactory]::getInstance_0()
        $this.waitPaintable = [SimpleTextPaintable]::new().jinit_SimpleTextPaintable_2($this.commonStrings.PLEASE_WAIT_FOR_SERVER, [BasicColorFactory]::getInstance_0().WHITE)
        $this.highScoresHelper = [HighScoresHelperBase]::new().jinit_HighScoresHelperBase_0()
        $this.currentCommand = $this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[0]
        $this.hasPainted = $false
    }
    [object] jinit_HighScoresCanvas_6($commandListener_l, $allBinaryGameLayerManager, $gameInfo_l, $paintable_l, $highScoresFactoryInterface_l, $highScoresCanvasInputProcessorFactoryInterface) {
        $this.jinit_GameCommandCanvas_4($commandListener_l, [HighScoresCanvas]::NAME, $allBinaryGameLayerManager.getBackgroundBasicColor_0(), $allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.initFields_HighScoresCanvas()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.highScoresPaintable = $paintable_l
        $this.highScoresFactoryInterface = $highScoresFactoryInterface_l
        $this.highScoresCanvasInputProcessor = $highScoresCanvasInputProcessorFactoryInterface.getInstance_1($this)
        $this.gameInfo = $gameInfo_l
        $this.waitPaintable.setBasicColorP_1($allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.getHighScoresPaintable_0().setBasicColorP_1($allBinaryGameLayerManager.getForegroundBasicColor_0())
        $this.colorFillPaintable = [ColorFillPaintableFactory]::getInstance_0().getInstance_2($allBinaryGameLayerManager.getBackgroundBasicColor_0(), $false)
        if (($this.highScoresHelper.getHighScoresArray_0().Length -eq [NoHighScoresFactory]::getInstance_0().NO_HIGH_SCORES.Length)) {
            $this.setPaintable_1($this.waitPaintable)
        } else {
            $this.logUtil.putF_3('Show HighScores that are already loaded', $this, $this.commonStrings.CONSTRUCTOR)
            $this.updateCommand_1($this.currentCommand)
            $this.setPaintable_1($this.getHighScoresPaintable_0())
        }
        [SecondaryThreadPool]::getInstance_0().runTask_1([HighScoreRunnable]::new().jinit_HighScoreRunnable_1($this))
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
        $this.setCommandListener_1($cmdListener)
    }
    [void] open_0() {
        ([GameCommandCanvas]$this).open_0()
        $this.highScoresCanvasInputProcessor.open_0()
    }
    [void] close_0() {
        ([GameCommandCanvas]$this).close_0()
        $this.highScoresCanvasInputProcessor.close_0()
    }
    [void] paint_1($graphics) {
        $this.colorFillPaintable.paint_1($graphics)
        $this.paintable.paint_1($graphics)
        if ((-not [JR]::eq($this.waitPaintable, $this.paintable))) {
            $this.highScoresCanvasInputProcessor.paint_1($graphics)
        }
        ([GameCommandCanvas]$this).paint_1($graphics)
        $this.hasPainted = $true
    }
    [void] executeUpdate_0() {
        try {
            $this.highScoresFactoryInterface.fetchHighScores_2($this.getGameInfo_0(), $this)
        } catch {
            $jcaughtN85928 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85928, [Exception])) {
                $e = $jcaughtN85928
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN85928
            }
        }
    }
    [object] getHighScoresPaintable_0() {
        return $this.highScoresPaintable
        return $null
    }
    [void] setHighScoresArray_1($highScoresArray) {
        try {
            if ((-not [JR]::isNull($highScoresArray))) {
                $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).appendint_1($highScoresArray.Length).toString_0(), $this, 'setHighScoresArray')
            } else {
                $this.logUtil.putF_3($this.commonStrings.START, $this, 'setHighScoresArray')
            }
            $this.highScoresHelper.setHighScoresArray_1($highScoresArray)
            $this.updateCommand_1($this.currentCommand)
            $this.setPaintable_1($this.getHighScoresPaintable_0())
        } catch {
            $jcaughtN86155 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN86155, [Exception])) {
                $e = $jcaughtN86155
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN86155
            }
        }
    }
    [void] updateCommand_1($command) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($this.commonStrings.START).append_1($this.stringUtil.toString_1($command)).toString_0(), $this, $this.commonStrings.UPDATE)
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        if ($this.highScoreCommandsFactory.isHighScoreCommand_1($command)) {
            $index = $this.highScoreCommandsFactory.getIndex_1($command)
            $nextIndex = [JR]::i32($index + 1)
            $highScoresArray = $this.highScoresHelper.getHighScoresArray_0()
            if (($nextIndex -ge $highScoresArray.Length)) {
                $nextIndex = 0
            }
            if (($highScoresArray.Length -gt 0)) {
                $this.getHighScoresPaintable_0().setHighScores_1($highScoresArray[$index])
            } else {
                $this.getHighScoresPaintable_0().setHighScores_1([NullHighScoresSingletonFactory]::getInstance_0())
            }
            if (($index -ne $nextIndex)) {
                $this.removeAllCommands_0()
                $this.addCommand_1($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
                $this.addCommand_1($this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[$nextIndex])
            }
        }
        $this.currentCommand = $command
        $this.close_0()
        ([GameCommandCanvas]$this).initMenu_0()
        $this.open_0()
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [object] getGameInfo_0() {
        return $this.gameInfo
        return $null
    }
    [void] setPaintable_1($paintable_l) {
        $this.paintable = $paintable_l
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
}


