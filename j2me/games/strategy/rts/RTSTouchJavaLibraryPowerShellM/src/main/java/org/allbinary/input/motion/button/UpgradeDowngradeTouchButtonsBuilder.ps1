# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class UpgradeDowngradeTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_UpgradeDowngradeTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_UpgradeDowngradeTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_UpgradeDowngradeTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $touchButtonLocationHelper = [TouchButtonLocationHelper]::new().jinit_TouchButtonLocationHelper_0()
            $cellPositionFactory = [CellPositionFactory]::getInstance_0()
            $basicTouchButtonCellPositionFactory = [BasicTouchButtonCellPositionFactory]::new().jinit_BasicTouchButtonCellPositionFactory_0()
            if (((-not [JR]::eq($basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, $cellPositionFactory.NONE)) -and (-not [JR]::eq($basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, $cellPositionFactory.NONE)))) {
                $commonButtons = [CommonButtons]::getInstance_0()
                $UP = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().SPECIAL_BUTTON_TWO, [TouchButtonUpgradeResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_LEFT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
                $DOWN = [TouchButton]::createButton_6([BasicTouchInputFactory]::getInstance_0().SPECIAL_BUTTON_ONE, [TouchButtonDowngradeResource]::getInstance_0(), $commonButtons.NORMAL_BUTTON, $basicTouchButtonCellPositionFactory.SECOND_FROM_TOP_RIGHT, $touchButtonLocationHelper.getColumnsRemainderHalf_0(), $touchButtonLocationHelper.getRowsRemainderHalf_0())
                $list.add_1($UP)
                $list.add_1($DOWN)
            }
            return $list
        } catch {
            $jcaughtN69355 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69355, [Exception])) {
                $e = $jcaughtN69355
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN69355
            }
        }
        return $null
    }
}


