# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class PreGameScrollSelectionTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_PreGameScrollSelectionTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_PreGameScrollSelectionTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_PreGameScrollSelectionTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.GET_LIST)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
            $commonButtons = [CommonButtons]::getInstance_0()
            $basicTouchButtonCellPositionFactory = [BasicTouchButtonCellPositionFactory]::new().jinit_BasicTouchButtonCellPositionFactory_0()
            $LEFT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().LEFT, [TouchButtonStrafeLeftResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.TOP_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $RIGHT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().RIGHT, [TouchButtonStrafeRightResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.TOP_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $START = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().SPECIAL_BUTTON_FIVE, [TouchButtonStartResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $list.add_1($LEFT)
            $list.add_1($RIGHT)
            $list.add_1($START)
            return $list
        } catch {
            $jcaughtN69205 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69205, [Exception])) {
                $e = $jcaughtN69205
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_LIST, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN69205
            }
        }
        return $null
    }
}


