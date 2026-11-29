# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class BasicMenuInputProcessor : PlayerGameInput {
    static [string] $jinterfaces = ' BaseMotionGestureEventListener '
    [object] $motionGestureEventList = $null
    [object] $canvas = $null

    [void] initFields_BasicMenuInputProcessor() {
        $this.motionGestureEventList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.canvas = [NullCanvas]::NULL_CANVAS
    }
    [object] jinit_BasicMenuInputProcessor_3($gameKeyEventList_l, $playerInputId_l, $gameCanvas) {
        $this.jinit_PlayerGameInput_3($gameKeyEventList_l, [BasicArrayListD]::new().jinit_BasicArrayListD_0(), $playerInputId_l)
        $this.initFields_BasicMenuInputProcessor()
        $this.canvas = $gameCanvas
        return $this
    }
    [void] onMotionGestureEvent_1($motionGestureEvent) {
        $this.motionGestureEventList.add_1($motionGestureEvent)
    }
    [void] onScrolledMotionGestureEvent_1($motionGestureEvent) {
    }
    [void] setCanvas_1($canvas_l) {
        $this.canvas = $canvas_l
    }
    [object] getCanvas_0() {
        return $this.canvas
        return $null
    }
    [object] processInputList_0() {
        return [JR]::i32(-1)
        return $null
    }
}


