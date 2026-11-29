# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class AllAnalogControllerVisitor : AnalogControllerVisitor {

    [void] initFields_AllAnalogControllerVisitor() {
    }

    [object] jinit_AllAnalogControllerVisitor_0() {
        $this.jinit_AnalogControllerVisitor_0()
        $this.initFields_AllAnalogControllerVisitor()
        return $this
    }
    [void] process_2($allbinaryLayerManager, $analogLocationInputProcessor) {
        $analogLocationInputList = [AnalogLocationInputFactory]::getInstance_0().getList_0()
        $analogLocationInput = $null
        $index = [JR]::i32($analogLocationInputList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $analogLocationInput = $analogLocationInputList.get_1($index)
            $analogLocationInputProcessor.process_2($allbinaryLayerManager, $analogLocationInput)
        }
    }
}


