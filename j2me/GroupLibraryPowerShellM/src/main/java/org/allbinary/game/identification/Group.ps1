# Generated Code Do Not Modify
# package org.allbinary.game.identification

class Group : JObject {
    static [string] $jinterfaces = ' GroupInterface '
    [object] $name = $null
    [object] $teamId = 0
    [object] $string = $null

    [void] initFields_Group() {
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.string = [StringUtil]::getInstance_0().EMPTY_STRING
    }
    [object] jinit_Group_2($teamName, $teamId_l) {
        $this.jinit_JObject_0()
        $this.initFields_Group()
        $this.teamId = $teamId_l
        $this.setName_1($teamName)
        return $this
    }
    [object] getGroupName_0() {
        return $this.name
        return $null
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
        $groupCommonFactory = [GroupCommonFactory]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($groupCommonFactory.GROUP_NAME_LABEL)
        $stringBuffer.append_1($this.name)
        $stringBuffer.append_1($groupCommonFactory.ID_LABEL)
        $stringBuffer.appendshort_1($this.teamId)
        $this.string = $stringBuffer.toString_0()
    }
    [object] getGroupId_0() {
        return $this.teamId
        return $null
    }
    [object] toString_0() {
        return $this.string
        return $null
    }
}


