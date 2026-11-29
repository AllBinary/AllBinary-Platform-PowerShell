# Generated Code Do Not Modify
# package org.allbinary.direction

class Direction : JObject {
    [object] $name = $null
    [object] $otherName = $null
    [object] $value = 0
    [object] $frameFactor = 0
    static [object] $directionArray = $null

    static Direction() {
        [Direction]::directionArray = [object[]]::new(13)
    }

    [void] initFields_Direction() {
    }
    [object] jinit_Direction_4($name_l, $otherName_l, $value_l, $frameFactor_l) {
        $this.jinit_JObject_0()
        $this.initFields_Direction()
        $this.name = $name_l
        $this.otherName = $otherName_l
        $this.value = $value_l
        $this.frameFactor = $frameFactor_l
        [Direction]::directionArray[$value_l] = $this
        return $this
    }
    static [object] getInstance_1($direction) {
        return [Direction]::directionArray[$direction]
        return $null
    }
    [object] getValue_0() {
        return $this.value
        return $null
    }
    [object] getFrameFactor_0() {
        return $this.frameFactor
        return $null
    }
    [object] getOtherName_0() {
        return $this.otherName
        return $null
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [object] toString_0() {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('Direction: ')
        $stringBuffer.append_1($this.getName_0())
        $stringBuffer.append_1(' Or: ')
        $stringBuffer.append_1($this.getOtherName_0())
        $stringBuffer.append_1(' Value: ')
        $stringBuffer.appendint_1($this.value)
        return $stringBuffer.toString_0()
        return $null
    }
}


