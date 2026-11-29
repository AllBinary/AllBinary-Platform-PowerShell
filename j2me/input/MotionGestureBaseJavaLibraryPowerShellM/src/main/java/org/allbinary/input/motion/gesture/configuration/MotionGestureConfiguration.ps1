# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.configuration

class MotionGestureConfiguration : JObject {
    [object] $diagonalMotionGestureAllowed = $false
    [object] $diagonalTolerance = 0
    [object] $minimumMotionGesture = 0
    [object] $button = $null
    [object] $color = $null
    [object] $executingActions = $false
    [object] $mouseButtonMask = 0
    [object] $activeCommands = $null

    [void] initFields_MotionGestureConfiguration() {
        $this.diagonalMotionGestureAllowed = $true
        $this.diagonalTolerance = 7
        $this.minimumMotionGesture = 9
        $this.button = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.color = [BasicColorFactory]::getInstance_0().BLUE
        $this.executingActions = $true
        $this.mouseButtonMask = 0
        $this.activeCommands = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_MotionGestureConfiguration_0() {
        $this.jinit_JObject_0()
        $this.initFields_MotionGestureConfiguration()
        return $this
    }
    [void] addMotionGestureAction_2($list, $commandAction) {
        $this.activeCommands.add_1([MotionGestureToMotionGestureActionAssociation]::new().jinit_MotionGestureToMotionGestureActionAssociation_2($list, $commandAction))
    }
    [void] clearMotionGestureAction_0() {
        $this.activeCommands.clear_0()
    }
    [object] getAssociateCommandActionsList_0() {
        return $this.activeCommands
        return $null
    }
    [object] isDiagonalMotionGestureAllowed_0() {
        return $this.diagonalMotionGestureAllowed
        return $null
    }
    [object] isExecutingActionsAllowed_0() {
        return $this.executingActions
        return $null
    }
    [void] setExecutingActionsAllowed_1($executingActionAllowed) {
        $this.executingActions = $executingActionAllowed
    }
    [void] setDiagonalMotionGestureAllowed_1($diagonalMotionGestureAllowed_l) {
        $this.diagonalMotionGestureAllowed = $diagonalMotionGestureAllowed_l
    }
    [object] getDiagonalTolerance_0() {
        return $this.diagonalTolerance
        return $null
    }
    [void] setDiagonalTolerance_1($diagonalTolerance_l) {
        $this.diagonalTolerance = $diagonalTolerance_l
    }
    [object] getMinimumMotionGesture_0() {
        return $this.minimumMotionGesture
        return $null
    }
    [void] setMinimumMotionGesture_1($minimumMotionGesture_l) {
        $this.minimumMotionGesture = $minimumMotionGesture_l
    }
    [object] getButton_0() {
        return $this.button
        return $null
    }
    [void] setButton_1($button_l) {
        $this.button = $button_l
    }
    [object] getColor_0() {
        return $this.color
        return $null
    }
    [void] setColor_1($color_l) {
        $this.color = $color_l
    }
    [object] getMouseButtonMask_0() {
        return $this.mouseButtonMask
        return $null
    }
    [void] setMouseButtonMask_1($mouseButtonMask_l) {
        $this.mouseButtonMask = $mouseButtonMask_l
    }
}


