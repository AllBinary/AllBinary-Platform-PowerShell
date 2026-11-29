# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class SingleAnalogControllerVisitor : AnalogControllerVisitor {
    [object] $playerInputId = 0

    [void] initFields_SingleAnalogControllerVisitor() {
    }
    [object] jinit_SingleAnalogControllerVisitor_1($playerInputId_l) {
        $this.jinit_AnalogControllerVisitor_0()
        $this.initFields_SingleAnalogControllerVisitor()
        $this.playerInputId = $playerInputId_l
        return $this
    }
    [void] process_2($allbinaryLayerManager, $analogLocationInputProcessor) {
        $analogLocationInput = [AnalogLocationInputFactory]::getInstance_0().getInstanceForPlayer_1($this.playerInputId)
        $analogLocationInputProcessor.process_2($allbinaryLayerManager, $analogLocationInput)
    }
}


