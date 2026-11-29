# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class CurrentlyPressedTouchButtonSingletonDebug : CurrentlyPressedTouchButtonSingleton {
    [object] $string = $null
    [object] $listString = $null
    [object] $appendText = $null
    [object] $PRESSED_AND_FIRED = $null
    [object] $PRESSED_AND_NOT_FIRED = $null
    [object] $ASSOCIATED_RELEASED_AND_FIRED = $null
    [object] $RELEASED_AND_FIRED = $null
    [object] $RELEASED_AND_FIRED_2 = $null
    [object] $RELEASED_AND_NOT_FIRED = $null
    static [object] $instanceC = $null

    static CurrentlyPressedTouchButtonSingletonDebug() {
        [CurrentlyPressedTouchButtonSingletonDebug]::instanceC = [CurrentlyPressedTouchButtonSingletonDebug]::new().jinit_CurrentlyPressedTouchButtonSingletonDebug_0()
    }

    [void] initFields_CurrentlyPressedTouchButtonSingletonDebug() {
        $this.string = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.listString = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.appendText = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.PRESSED_AND_FIRED = 'pressed & fired'
        $this.PRESSED_AND_NOT_FIRED = 'pressed in button but not fired'
        $this.ASSOCIATED_RELEASED_AND_FIRED = 'assoc. rel & fired'
        $this.RELEASED_AND_FIRED = 'rel & fired 1'
        $this.RELEASED_AND_FIRED_2 = 'rel & fired 2'
        $this.RELEASED_AND_NOT_FIRED = 'rel & not fired'
    }

    [object] jinit_CurrentlyPressedTouchButtonSingletonDebug_0() {
        $this.jinit_CurrentlyPressedTouchButtonSingleton_0()
        $this.initFields_CurrentlyPressedTouchButtonSingletonDebug()
        return $this
    }
    static [object] getInstance_0() {
        return [CurrentlyPressedTouchButtonSingletonDebug]::instanceC
        return $null
    }
    [void] appendTouchButtonInput_2($append, $touchButtonInput) {
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1($touchButtonInput.toString_0())
        $stringBuffer.append_1([CommonSeps]::getInstance_0().SPACE)
        $stringBuffer.append_1($append)
        $this.appendText = $stringBuffer.toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
    }
    [void] append_1($append) {
        $this.appendText = [StringMaker]::new().jinit_StringMaker_0().append_1($this.appendText).append_1($append).toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
    }
    [void] clearLog_2($x, $y) {
        $this.appendText = [StringMaker]::new().jinit_StringMaker_0().append_1([GPoint]::toStringStatic_3($x, $y, 0)).append_1([CommonSeps]::getInstance_0().SPACE).toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
    }
    [void] releaseAndNotFired_0() {
        $this.append_1($this.RELEASED_AND_NOT_FIRED)
    }
    [void] releaseAndFired_1($touchButtonInput) {
        $this.appendTouchButtonInput_2($this.RELEASED_AND_FIRED, $touchButtonInput)
    }
    [void] releaseAndFired2_1($touchButtonInput) {
        $this.appendTouchButtonInput_2($this.RELEASED_AND_FIRED_2, $touchButtonInput)
    }
    [void] releaseAndFiredAssociated_1($touchButtonInput) {
        $this.appendTouchButtonInput_2($this.ASSOCIATED_RELEASED_AND_FIRED, $touchButtonInput)
    }
    [void] pressedAndFired_1($touchButtonInput) {
        $this.appendTouchButtonInput_2($this.PRESSED_AND_FIRED, $touchButtonInput)
    }
    [void] pressedAndNotFired_1($touchButtonInput) {
        $this.appendTouchButtonInput_2($this.PRESSED_AND_NOT_FIRED, $touchButtonInput)
    }
    [object] removeAt_1($index) {
        $touchButtonInput = ([CurrentlyPressedTouchButtonSingleton]$this).removeAt_1($index)
        $this.listString = $this.list.toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
        return $touchButtonInput
        return $null
    }
    [object] remove_1($touchButtonInput) {
        $isRemoved = ([CurrentlyPressedTouchButtonSingleton]$this).remove_1($touchButtonInput)
        $this.listString = $this.list.toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
        return $isRemoved
        return $null
    }
    [void] add_1($touchButtonInput) {
        ([CurrentlyPressedTouchButtonSingleton]$this).add_1($touchButtonInput)
        $this.listString = $this.list.toString_0()
        $this.string = [StringMaker]::new().jinit_StringMaker_0().append_1($this.listString).append_1($this.appendText).toString_0()
    }
    [object] toString_0() {
        return $this.string
        return $null
    }
}


