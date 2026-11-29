# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BasicTouchButtonCellPositionFactory : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $TOP_RIGHT = $null
    [object] $TOP_LEFT = $null
    [object] $SECOND_FROM_TOP_LEFT = $null
    [object] $SECOND_FROM_TOP_RIGHT = $null
    [object] $TOP_SECOND_FROM_LEFT = $null
    [object] $TOP_SECOND_FROM_RIGHT = $null
    [object] $BOTTOM_RIGHT = $null
    [object] $BOTTOM_SECOND_FROM_RIGHT = $null
    [object] $SECOND_FROM_BOTTOM_RIGHT = $null
    [object] $THIRD_FROM_BOTTOM_RIGHT = $null
    [object] $FOURTH_FROM_BOTTOM_RIGHT = $null
    [object] $SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = $null
    [object] $SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = $null
    [object] $SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = $null
    [object] $BOTTOM_THIRD_FROM_RIGHT = $null
    [object] $BOTTOM_FOURTH_FROM_RIGHT = $null
    [object] $BOTTOM_SECOND_FROM_LEFT = $null
    [object] $SECOND_FROM_BOTTOM_LEFT = $null
    [object] $THIRD_FROM_BOTTOM_LEFT = $null
    [object] $BOTTOM_LEFT = $null
    [object] $SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = $null

    [void] initFields_BasicTouchButtonCellPositionFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_BasicTouchButtonCellPositionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicTouchButtonCellPositionFactory()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
        $cellPositionFactory = [CellPositionFactory]::getInstance_0()
        $cellPositionFactory.init_2($touchButtonLocationHelper.getTotalColumns_0(), $touchButtonLocationHelper.getTotalRows_0())
        $this.TOP_LEFT = $cellPositionFactory.getInstanceColRow_2(0, 0)
        $this.TOP_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), 0)
        $this.BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
        $this.BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
        $this.BOTTOM_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 2), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
        $this.SECOND_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
        $this.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 2), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
        $this.BOTTOM_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
        $this.SECOND_FROM_BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
        $this.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
        if (($touchButtonLocationHelper.getTotalRows_0() -gt 2)) {
            $this.SECOND_FROM_TOP_LEFT = $cellPositionFactory.getInstanceColRow_2(0, 1)
            $this.SECOND_FROM_TOP_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), 1)
        } else {
            $this.SECOND_FROM_TOP_LEFT = $cellPositionFactory.NONE
            $this.SECOND_FROM_TOP_RIGHT = $cellPositionFactory.NONE
        }
        if (($touchButtonLocationHelper.getTotalRows_0() -ge 4)) {
            $this.THIRD_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 3))
            $this.FOURTH_FROM_BOTTOM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 1), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 4))
            $this.THIRD_FROM_BOTTOM_LEFT = $cellPositionFactory.getInstanceColRow_2(0, [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 3))
        } else {
            $this.THIRD_FROM_BOTTOM_RIGHT = $cellPositionFactory.NONE
            $this.FOURTH_FROM_BOTTOM_RIGHT = $cellPositionFactory.NONE
            $this.THIRD_FROM_BOTTOM_LEFT = $cellPositionFactory.NONE
        }
        if (($touchButtonLocationHelper.getTotalColumns_0() -ge 4)) {
            $this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 3), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
            $this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 4), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 2))
            $this.BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 3), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
            $this.BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 4), [JR]::i32($touchButtonLocationHelper.getTotalRows_0() - 1))
            $this.TOP_SECOND_FROM_LEFT = $cellPositionFactory.getInstanceColRow_2(1, 0)
            $this.TOP_SECOND_FROM_RIGHT = $cellPositionFactory.getInstanceColRow_2([JR]::i32($touchButtonLocationHelper.getTotalColumns_0() - 2), 0)
        } else {
            $this.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.NONE
            $this.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.NONE
            $this.BOTTOM_THIRD_FROM_RIGHT = $cellPositionFactory.NONE
            $this.BOTTOM_FOURTH_FROM_RIGHT = $cellPositionFactory.NONE
            $this.TOP_SECOND_FROM_LEFT = $cellPositionFactory.NONE
            $this.TOP_SECOND_FROM_RIGHT = $cellPositionFactory.NONE
        }
        return $this
    }
}


