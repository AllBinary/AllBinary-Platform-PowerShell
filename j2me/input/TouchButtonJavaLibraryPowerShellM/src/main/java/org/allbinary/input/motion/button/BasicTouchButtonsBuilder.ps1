# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BasicTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_BasicTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BasicTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_BasicTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $commonButtons = [CommonButtons]::getInstance_0()
            $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
            $basicTouchButtonCellPositionFactory = [BasicTouchButtonCellPositionFactory]::new().jinit_BasicTouchButtonCellPositionFactory_0()
            $UP = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().UP, [TouchButtonUpResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $DOWN = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().DOWN, [TouchButtonDownResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $LEFT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().SPECIAL_BUTTON_FOUR, [TouchButtonTurnLeftResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $RIGHT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().SPECIAL_BUTTON_THREE, [TouchButtonTurnRightResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $list.add_1($UP)
            $list.add_1($LEFT)
            $list.add_1($RIGHT)
            $list.add_1($DOWN)
            return $list
        } catch {
            $jcaughtN69238 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69238, [Exception])) {
                $e = $jcaughtN69238
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_LIST, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN69238
            }
        }
        return $null
    }
}


