# Generated Code Do Not Modify
# package org.allbinary.game.identification

class BasicGroupFactory : JObject {
    [object] $NAME = $null
    [object] $NO_SUCH_GROUP = $null
    [object] $GOOD = $null
    [object] $ENEMY = $null
    [object] $ENEMY_ON_LEVEL = $null
    [object] $NONE = $null
    [object] $GOOD_ARRAY = $null
    [object] $ENEMY_ARRAY = $null
    [object] $ENEMY_ON_LEVEL_ARRAY = $null
    [object] $NONE_ARRAY = $null
    static [object] $instance = $null

    static BasicGroupFactory() {
        [BasicGroupFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_BasicGroupFactory() {
        $this.NAME = 'GROUP_NAME'
        $this.NO_SUCH_GROUP = 'No Such Group: '
        $this.GOOD = [Group]::new().jinit_Group_2('Good Guys', [JR]::i16(0))
        $this.ENEMY = [Group]::new().jinit_Group_2('Bad Guys', [JR]::i16(1))
        $this.ENEMY_ON_LEVEL = [Group]::new().jinit_Group_2('Bad Guys on Level', [JR]::i16(2))
        $this.NONE = [Group]::new().jinit_Group_2('Not On A Team', [JR]::i16(3))
        $this.GOOD_ARRAY = [object[]]@(,($this.GOOD))
        $this.ENEMY_ARRAY = [object[]]@(,($this.ENEMY))
        $this.ENEMY_ON_LEVEL_ARRAY = [object[]]@($this.ENEMY, $this.ENEMY_ON_LEVEL)
        $this.NONE_ARRAY = [object[]]@(,($this.NONE))
    }

    [object] jinit_BasicGroupFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicGroupFactory()
        return $this
    }
    static [object] getInstance_0() {
        if (([JR]::eq([BasicGroupFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [BasicGroupFactory]::instance = [BasicGroupFactory]::new().jinit_BasicGroupFactory_0()
        }
        return [BasicGroupFactory]::instance
        return $null
    }
}


