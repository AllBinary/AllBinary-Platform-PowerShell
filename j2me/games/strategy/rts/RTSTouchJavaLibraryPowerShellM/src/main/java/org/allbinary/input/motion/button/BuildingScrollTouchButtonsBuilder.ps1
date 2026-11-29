# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BuildingScrollTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_BuildingScrollTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_BuildingScrollTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_BuildingScrollTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
            $commonButtons = [CommonButtons]::getInstance_0()
            $basicTouchButtonCellPositionFactory = [BasicTouchButtonCellPositionFactory]::new().jinit_BasicTouchButtonCellPositionFactory_0()
            $LEFT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().LEFT, [TouchButtonStrafeLeftResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.TOP_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $RIGHT = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().RIGHT, [TouchButtonStrafeRightResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.TOP_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
            $list.add_1($LEFT)
            $list.add_1($RIGHT)
            return $list
        } catch {
            $jcaughtN69183 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69183, [Exception])) {
                $e = $jcaughtN69183
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN69183
            }
        }
        return $null
    }
}


