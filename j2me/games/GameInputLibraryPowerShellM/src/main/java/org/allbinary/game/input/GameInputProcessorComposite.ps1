# Generated Code Do Not Modify
# package org.allbinary.game.input

class GameInputProcessorComposite : PlayerGameInput {
    [object] $name = $null
    [object] $gameInputProcessorInterface = $null
    [object] $NAME_LABEL = $null

    [void] initFields_GameInputProcessorComposite() {
        $this.NAME_LABEL = ' GameInputProcessorInterface: '
    }
    [object] jinit_GameInputProcessorComposite_2($name_l, $gameInputProcessorInterface_l) {
        $this.jinit_PlayerGameInput_3([BasicArrayListD]::new().jinit_BasicArrayListD_0(), [BasicArrayListD]::new().jinit_BasicArrayListD_0(), [JR]::i32(-1))
        $this.initFields_GameInputProcessorComposite()
        $this.name = $name_l
        $this.gameInputProcessorInterface = $gameInputProcessorInterface_l
        return $this
    }
    [void] update_0() {
        try {
            $list = $this.getGameKeyEventList_0()
            $this.gameInputProcessorInterface.onInput_1($list)
        } catch {
            $jcaughtN68230 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68230, [Exception])) {
                $e = $jcaughtN68230
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.UPDATE, $e)
            } else {
                throw $jcaughtN68230
            }
        }
    }
    [object] toString_0() {
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([PlayerGameInput]$this).toString_0()).append_1($this.NAME_LABEL).append_1($this.name).toString_0()
        return $null
    }
}


