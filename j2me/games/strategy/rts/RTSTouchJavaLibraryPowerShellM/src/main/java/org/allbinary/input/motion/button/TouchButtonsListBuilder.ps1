# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class TouchButtonsListBuilder : BaseTouchInput {
    [object] $baseTouchInputList = $null

    [void] initFields_TouchButtonsListBuilder() {
        $this.baseTouchInputList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_TouchButtonsListBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_TouchButtonsListBuilder()
        return $this
    }
    [void] addList_1($list) {
        $size = $this.baseTouchInputList.size_0()
        $baseTouchInput = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $baseTouchInput = $this.baseTouchInputList.get_1($index)
            $list.addAllList_1($baseTouchInput.getList_0())
        }
    }
    [void] add_1($baseTouchInput) {
        $this.baseTouchInputList.add_1($baseTouchInput)
    }
}


