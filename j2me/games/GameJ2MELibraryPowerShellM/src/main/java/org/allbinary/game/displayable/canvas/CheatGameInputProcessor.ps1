# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class CheatGameInputProcessor : PlayerGameInput {
    [object] $PROCESS_GAME = $null
    [object] $gameCanvas = $null
    [object] $gameKeyFactory = $null
    static [object] $inputProcessor = $null

    static CheatGameInputProcessor() {
        [CheatGameInputProcessor]::inputProcessor = [SpecialGameInputFactory]::NO_SPECIAL_GAME_INPUT
    }

    [void] initFields_CheatGameInputProcessor() {
        $this.PROCESS_GAME = 'processGame'
        $this.gameKeyFactory = [GameKeyFactory]::getInstance_0()
    }
    [object] jinit_CheatGameInputProcessor_1($gameCanvas_l) {
        $this.jinit_PlayerGameInput_3([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1))
        $this.initFields_CheatGameInputProcessor()
        $this.gameCanvas = $gameCanvas_l
        return $this
    }
    [void] update_0() {
        try {
            $gameLayerManager = $this.gameCanvas.getLayerManager_0()
            $list = $this.getGameKeyEventList_0()
            $size = $list.size_0()
            $index = 0
            for (; ($index -lt $size); $index++) {
                $anyType = $list.objectArray[$index]
                $key = [GameKeyEventUtil]::getKey_1($anyType)
                if (($key -eq $this.gameKeyFactory.LEVEL_DOWN.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.strafeLeft_0()
                    break
                } elseif (($key -eq $this.gameKeyFactory.LEVEL_UP.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.strafeRight_0()
                    break
                }
                if (($key -eq $this.gameKeyFactory.LEFT.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.left_0()
                    break
                } elseif (($key -eq $this.gameKeyFactory.RIGHT.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.right_0()
                    break
                } elseif (($key -eq $this.gameKeyFactory.UP.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.up_0()
                    break
                } elseif (($key -eq $this.gameKeyFactory.DOWN.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.down_0()
                    break
                } elseif (($key -eq $this.gameKeyFactory.KEY_NUM1.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.special1_2($gameLayerManager, [GameKeyEvent]::NONE)
                    break
                } elseif (($key -eq $this.gameKeyFactory.KEY_NUM3.getId_0())) {
                    [CheatGameInputProcessor]::inputProcessor.special2_2($gameLayerManager, [GameKeyEvent]::NONE)
                    break
                }
            }
            $list.clear_0()
        } catch {
            $jcaughtN82984 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN82984, [Exception])) {
                $e = $jcaughtN82984
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN82984
            }
        }
    }
}


