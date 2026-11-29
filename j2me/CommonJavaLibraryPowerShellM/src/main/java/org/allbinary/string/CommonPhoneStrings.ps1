# Generated Code Do Not Modify
# package org.allbinary.string

class CommonPhoneStrings : JObject {
    [object] $UP = $null
    [object] $DOWN = $null
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $ZERO = $null
    [object] $ONE = $null
    [object] $TWO = $null
    [object] $THREE = $null
    [object] $FOUR = $null
    [object] $FIVE = $null
    [object] $SIX = $null
    [object] $SEVEN = $null
    [object] $EIGHT = $null
    [object] $NINE = $null
    [object] $POUND = $null
    [object] $STAR = $null
    [object] $FIRE = $null
    static [object] $instance = $null

    static CommonPhoneStrings() {
        [CommonPhoneStrings]::instance = [CommonPhoneStrings]::new().jinit_CommonPhoneStrings_0()
    }

    [void] initFields_CommonPhoneStrings() {
        $this.UP = 'UP'
        $this.DOWN = 'DOWN'
        $this.LEFT = 'LEFT'
        $this.RIGHT = 'RIGHT'
        $this.ZERO = '0'
        $this.ONE = '1'
        $this.TWO = '2'
        $this.THREE = '3'
        $this.FOUR = '4'
        $this.FIVE = '5'
        $this.SIX = '6'
        $this.SEVEN = '7'
        $this.EIGHT = '8'
        $this.NINE = '9'
        $this.POUND = '#'
        $this.STAR = '*'
        $this.FIRE = 'FIRE'
    }

    [object] jinit_CommonPhoneStrings_0() {
        $this.jinit_JObject_0()
        $this.initFields_CommonPhoneStrings()
        return $this
    }
    static [object] getInstance_0() {
        return [CommonPhoneStrings]::instance
        return $null
    }
}


