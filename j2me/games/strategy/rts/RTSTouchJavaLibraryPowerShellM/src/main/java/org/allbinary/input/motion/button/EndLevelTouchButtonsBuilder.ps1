# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class EndLevelTouchButtonsBuilder : TouchButtonsListBuilder {
    [object] $logUtil = $null

    [void] initFields_EndLevelTouchButtonsBuilder() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_EndLevelTouchButtonsBuilder_0() {
        $this.jinit_TouchButtonsListBuilder_0()
        $this.initFields_EndLevelTouchButtonsBuilder()
        return $this
    }
    [object] getList_0() {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
            $list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
            $list.addAllList_1([BasicTouchButtonsBuilder]::new().jinit_BasicTouchButtonsBuilder_0().getList_0())
            $list.addAllList_1([BuildingScrollTouchButtonsBuilder]::new().jinit_BuildingScrollTouchButtonsBuilder_0().getList_0())
            $list.addAllList_1([UpgradeDowngradeTouchButtonsBuilder]::new().jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0())
            $this.addList_1($list)
            return $list
        } catch {
            $jcaughtN67971 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67971, [Exception])) {
                $e = $jcaughtN67971
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            return [BasicArrayListUtil]::getInstance_0().getImmutableInstance_0()
            } else {
                throw $jcaughtN67971
            }
        }
        return $null
    }
}


