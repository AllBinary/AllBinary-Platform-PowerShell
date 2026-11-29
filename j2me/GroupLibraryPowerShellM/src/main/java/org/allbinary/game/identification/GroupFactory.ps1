# Generated Code Do Not Modify
# package org.allbinary.game.identification

class GroupFactory : JObject {
    [object] $logUtil = $null
    [object] $NULL_GROUP_ARRAY = $null
    [object] $list = $null
    [object] $index = 0
    static [object] $instance = $null

    static GroupFactory() {
        [GroupFactory]::instance = [GroupFactory]::new().jinit_GroupFactory_0()
    }

    [void] initFields_GroupFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.NULL_GROUP_ARRAY = [object[]]::new(0)
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
        $this.index = 0
    }

    [object] jinit_GroupFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GroupFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GroupFactory]::instance
        return $null
    }
    [object] getNextGroup_0() {
        $group = $this.list.objectArray[$this.index]
        $this.index++
        return $group
        return $null
    }
    [object] getNextGroupByName_1($name) {
        $group = $this.getNextGroup_0()
        $group.setName_1($name)
        return $group
        return $null
    }
    [void] init_2($groups, $nameArray) {
        $stringMaker = [StringMaker]::new().jinit_StringMaker_0()
        $stringUtil = [StringUtil]::getInstance_0()
        $TEAM = 'Team '
        $this.list.clear_0()
        $this.index = 0
        $size = $this.list.size_0()
        $name = $null
        while (($size -lt $groups)) {
            $name = $stringUtil.EMPTY_STRING
            if (($size -lt $nameArray.Length)) {
                $name = $nameArray[$size]
            } else {
                $stringMaker.delete_2(0, $stringMaker.length_0())
                $name = $stringMaker.append_1($TEAM).appendint_1($size).toString_0()
            }
            $this.list.add_1([Group]::new().jinit_Group_2($name, [JR]::i16(([JR]::i32($size + 3)))))
            $size++
        }
    }
}


