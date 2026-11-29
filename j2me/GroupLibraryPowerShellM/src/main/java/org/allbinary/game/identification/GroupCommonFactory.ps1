# Generated Code Do Not Modify
# package org.allbinary.game.identification

class GroupCommonFactory : JObject {
    [object] $ID = $null
    [object] $GROUP_NAME_LABEL = $null
    [object] $ID_LABEL = $null
    [object] $ADDING_LABEL = $null
    [object] $TO_LABEL = $null
    static [object] $instance = $null

    static GroupCommonFactory() {
        [GroupCommonFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GroupCommonFactory() {
        $this.ID = [SmallIntegerSingletonFactory]::getInstance_0().getAt_1(10)
        $this.GROUP_NAME_LABEL = 'Group Name: '
        $this.ID_LABEL = ' Id: '
        $this.ADDING_LABEL = 'Adding: '
        $this.TO_LABEL = ' to: '
    }

    [object] jinit_GroupCommonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GroupCommonFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GroupCommonFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GroupCommonFactory]::instance = [GroupCommonFactory]::new().jinit_GroupCommonFactory_0()
        }
        return [GroupCommonFactory]::instance
        return $null
    }
}


