# Generated Code Do Not Modify
# package org.allbinary.direction

class DirectionFactory : JObject {
    [object] $NAME = $null
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $DOWN = $null
    [object] $UP = $null
    [object] $UP_LEFT = $null
    [object] $UP_RIGHT = $null
    [object] $DOWN_LEFT = $null
    [object] $DOWN_RIGHT = $null
    [object] $NOT_BORDERED_WITH = $null
    [object] $NO_DIRECTION = $null
    [object] $TOP = $null
    [object] $BOTTOM = $null
    [object] $ALL_DIRECTION = $null
    static [object] $instance = $null

    static DirectionFactory() {
        [DirectionFactory]::instance = [DirectionFactory]::new().jinit_DirectionFactory_0()
    }

    [void] initFields_DirectionFactory() {
        $this.NAME = 'DIRECTION'
        $this.LEFT = [Direction]::new().jinit_Direction_4([CommonPhoneStrings]::getInstance_0().LEFT, 'WEST', 0, 1)
        $this.RIGHT = [Direction]::new().jinit_Direction_4([CommonPhoneStrings]::getInstance_0().RIGHT, 'EAST', 1, 0)
        $this.DOWN = [Direction]::new().jinit_Direction_4([CommonPhoneStrings]::getInstance_0().DOWN, 'SOUTH', 2, 0)
        $this.UP = [Direction]::new().jinit_Direction_4([CommonPhoneStrings]::getInstance_0().UP, 'NORTH', 3, 0)
        $this.NOT_BORDERED_WITH = [Direction]::new().jinit_Direction_4('NOT_BORDERED_WITH', 'NOT_BORDERED_WITH', 8, 0)
        $this.NO_DIRECTION = [Direction]::new().jinit_Direction_4('NO_DIRECTION', 'NO_DIRECTION', 9, 0)
        $this.TOP = [Direction]::new().jinit_Direction_4('TOP', 'TOP', 10, 0)
        $this.BOTTOM = [Direction]::new().jinit_Direction_4('BOTTOM', 'BOTTOM', 11, 0)
        $this.ALL_DIRECTION = [Direction]::new().jinit_Direction_4('ALL_DIRECTION', 'ALL_DIRECTION', 12, 0)
    }
    static [object] getInstance_0() {
        return [DirectionFactory]::instance
        return $null
    }
    [object] jinit_DirectionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_DirectionFactory()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $commonSeps = [CommonSeps]::getInstance_0()
        $this.UP_LEFT = [Direction]::new().jinit_Direction_4('UP LEFT', $stringBuffer.append_1($this.UP.getOtherName_0()).append_1($commonSeps.SPACE).append_1($this.LEFT.getOtherName_0()).toString_0(), 4, 0)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $this.UP_RIGHT = [Direction]::new().jinit_Direction_4('UP RIGHT', $stringBuffer.append_1($this.UP.getOtherName_0()).append_1($commonSeps.SPACE).append_1($this.RIGHT.getOtherName_0()).toString_0(), 5, 0)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $this.DOWN_LEFT = [Direction]::new().jinit_Direction_4('DOWN LEFT', $stringBuffer.append_1($this.DOWN.getOtherName_0()).append_1($commonSeps.SPACE).append_1($this.LEFT.getOtherName_0()).toString_0(), 6, 0)
        $stringBuffer.delete_2(0, $stringBuffer.length_0())
        $this.DOWN_RIGHT = [Direction]::new().jinit_Direction_4('DOWN RIGHT', $stringBuffer.append_1($this.DOWN.getOtherName_0()).append_1($commonSeps.SPACE).append_1($this.RIGHT.getOtherName_0()).toString_0(), 7, 0)
        return $this
    }
}


