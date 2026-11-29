# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class DemoCanvasBasicStartInputProcessor : BasicMenuInputProcessor {

    [void] initFields_DemoCanvasBasicStartInputProcessor() {
    }
    [object] jinit_DemoCanvasBasicStartInputProcessor_2($gameKeyEventList_l, $gameCanvas) {
        $this.jinit_BasicMenuInputProcessor_3($gameKeyEventList_l, [JR]::i32(-1), $gameCanvas)
        $this.initFields_DemoCanvasBasicStartInputProcessor()
        return $this
    }
    [object] processInputList_0() {
        $list = $this.getGameKeyEventList_0()
        $size = $list.size_0()
        $gameKeyEvent = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $gameKeyEvent = $list.objectArray[$index]
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1('Start GameKey: ').append_1([StringUtil]::getInstance_0().toString_1($gameKeyEvent)).toString_0(), $this, [GameInputStrings]::getInstance_0().PROCESS_INPUT)
        }
        $this.getCanvas_0().getCustomCommandListener_0().commandAction_2([GameCommandsFactory]::getInstance_0().START_COMMAND, [NullCanvas]::NULL_CANVAS)
        return $size
        return $null
    }
}


