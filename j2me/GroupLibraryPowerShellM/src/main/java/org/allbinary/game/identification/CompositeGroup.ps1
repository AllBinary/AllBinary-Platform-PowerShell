# Generated Code Do Not Modify
# package org.allbinary.game.identification

class CompositeGroup : JObject {
    [object] $logUtil = $null
    [object] $groupInterface = $null
    [object] $list = $null

    [void] initFields_CompositeGroup() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    [object] jinit_CompositeGroup_1($groupInterface_l) {
        $this.jinit_JObject_0()
        $this.initFields_CompositeGroup()
        $this.groupInterface = $groupInterface_l
        return $this
    }
    [void] clear_0() {
        $this.list.clear_0()
    }
    [void] add_1($groupInterface_l) {
        $commonStrings = [CommonStrings]::getInstance_0()
        $groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($groupCommonFactory.ADDING_LABEL)
        $stringBuffer.append_1($groupInterface_l.toString_0())
        $stringBuffer.append_1($groupCommonFactory.TO_LABEL)
        $stringBuffer.append_1([StringUtil]::getInstance_0().toString_1($this.groupInterface))
        $this.logUtil.putF_3($stringBuffer.toString_0(), $this, $commonStrings.ADD)
        $this.list.add_1($groupInterface_l)
    }
    [object] isInGroup_1($groupInterface_l) {
        if ($this.list.contains_1($groupInterface_l)) {
            return $true
        } else {
            return $false
        }
        return $null
    }
    [object] getGroup_0() {
        return $this.groupInterface
        return $null
    }
}


