# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BasicNeededTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_BasicNeededTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BasicNeededTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_BasicNeededTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
            $basicTouchButtonCellPositionFactory = [BasicTouchButtonCellPositionFactory]::new().jinit_BasicTouchButtonCellPositionFactory_0()
            $commonButtons = [CommonButtons]::getInstance_0()
            $animationInterface = [NullAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
            $UP = [TouchButton]::new().jinit_TouchButton_7([BasicTouchInputFactory]::getInstance_0().UP, $animationInterface, $animationInterface, $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.SECOND_FROM_BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $DOWN = [TouchButton]::new().jinit_TouchButton_7([BasicTouchInputFactory]::getInstance_0().DOWN, $animationInterface, $animationInterface, $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $LEFT = [TouchButton]::new().jinit_TouchButton_7([BasicTouchInputFactory]::getInstance_0().LEFT, $animationInterface, $animationInterface, $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_SECOND_FROM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $RIGHT = [TouchButton]::new().jinit_TouchButton_7([BasicTouchInputFactory]::getInstance_0().RIGHT, $animationInterface, $animationInterface, $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.BOTTOM_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $list.add_1($UP)
            $list.add_1($DOWN)
            $list.add_1($LEFT)
            $list.add_1($RIGHT)
            return $list
        } catch {
            $jcaughtN68131 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68131, [Exception])) {
                $e = $jcaughtN68131
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.GET_LIST, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN68131
            }
        }
        return $null
    }
}


