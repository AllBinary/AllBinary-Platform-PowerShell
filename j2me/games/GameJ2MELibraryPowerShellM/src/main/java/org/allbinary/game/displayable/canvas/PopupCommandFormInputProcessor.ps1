# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class PopupCommandFormInputProcessor : CommandFormInputProcessor {

    [void] initFields_PopupCommandFormInputProcessor() {
    }
    [object] jinit_PopupCommandFormInputProcessor_5($gameKeyEventList_l, $playerInputId_l, $gameCanvas, $form_l, $popupMenuInputProcessor) {
        $this.jinit_CommandFormInputProcessor_4($gameKeyEventList_l, $playerInputId_l, $gameCanvas, $form_l)
        $this.initFields_PopupCommandFormInputProcessor()
        return $this
    }
    [object] processInput_1($key) {
        return ([CommandFormInputProcessor]$this).processInput_1($key)
        return $null
    }
    [void] processMotionInput_1($motionGestureEvent) {
        ([CommandFormInputProcessor]$this).processMotionInput_1($motionGestureEvent)
    }
}


