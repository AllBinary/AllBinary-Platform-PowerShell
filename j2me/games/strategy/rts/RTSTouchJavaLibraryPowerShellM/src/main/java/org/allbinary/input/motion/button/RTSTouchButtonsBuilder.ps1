# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class RTSTouchButtonsBuilder : BaseTouchInput {
    [object] $logUtil = $null

    [void] initFields_RTSTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_RTSTouchButtonsBuilder_0() {
        $this.jinit_BaseTouchInput_0()
        $this.initFields_RTSTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.addAllList_1([BasicTouchButtonsBuilder]::new().jinit_BasicTouchButtonsBuilder_0().getList_0())
            $list.addAllList_1([BuildingScrollTouchButtonsBuilder]::new().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0())
            $list.addAllList_1([UpgradeDowngradeTouchButtonsBuilder]::new().jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0())
            return $list
        } catch {
            $jcaughtN67946 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67946, [Exception])) {
                $e = $jcaughtN67946
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN67946
            }
        }
        return $null
    }
}


