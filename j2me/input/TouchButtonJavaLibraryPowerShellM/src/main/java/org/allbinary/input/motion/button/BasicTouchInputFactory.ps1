# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class BasicTouchInputFactory : JObject {
    [object] $logUtil = $null
    [object] $SPECIAL_BUTTON_SEVEN_TESTING_ONLY = $null
    [object] $SPECIAL_BUTTON_EIGHT_TESTING_ONLY = $null
    [object] $SPECIAL_BUTTON_SIX = $null
    [object] $SPECIAL_BUTTON_FIVE = $null
    [object] $SPECIAL_BUTTON_FOUR = $null
    [object] $SPECIAL_BUTTON_THREE = $null
    [object] $SPECIAL_BUTTON_TWO = $null
    [object] $SPECIAL_BUTTON_ONE = $null
    [object] $UP = $null
    [object] $LEFT = $null
    [object] $RIGHT = $null
    [object] $DOWN = $null
    [object] $NONE = $null
    [object] $initialized = $false
    [object] $list = $null
    static [object] $instance = $null

    static BasicTouchInputFactory() {
        [BasicTouchInputFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_BasicTouchInputFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.initialized = $false
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        if (([JR]::eq([BasicTouchInputFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [BasicTouchInputFactory]::instance = [BasicTouchInputFactory]::new().jinit_BasicTouchInputFactory_0()
        }
        return [BasicTouchInputFactory]::instance
        return $null
    }
    [object] jinit_BasicTouchInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_BasicTouchInputFactory()
        $MAX = [InputFactory]::getInstance_0().MAX
        $this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 41), 'Button 7 - Testing Only May Cross Over Key Values')
        $this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 42), 'Button 8 - Testing Only May Cross Over Key Values')
        $this.SPECIAL_BUTTON_SIX = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 30), 'Button 6')
        $this.SPECIAL_BUTTON_FIVE = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 31), 'Button 5')
        $this.SPECIAL_BUTTON_FOUR = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 32), 'Button 4')
        $this.SPECIAL_BUTTON_THREE = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 33), 'Button 3')
        $this.SPECIAL_BUTTON_TWO = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 34), 'Button 2')
        $this.SPECIAL_BUTTON_ONE = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 35), 'Button 1')
        $this.UP = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 36), 'Up Button')
        $this.LEFT = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 37), 'Left Button')
        $this.RIGHT = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 38), 'Right Button')
        $this.DOWN = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 39), 'Down Button')
        $this.NONE = [TouchButtonInput]::new().jinit_TouchButtonInput_2([JR]::i32($MAX - 40), 'No Button')
        return $this
    }
    [void] init_1($inputToGameKeyMapping) {
        if ((-not $this.initialized)) {
            $this.initialized = $true
            $this.list.add_1($this.UP)
            $this.list.add_1($this.LEFT)
            $this.list.add_1($this.RIGHT)
            $this.list.add_1($this.DOWN)
            $this.list.add_1($this.SPECIAL_BUTTON_TWO)
            $this.list.add_1($this.SPECIAL_BUTTON_FOUR)
            $this.list.add_1($this.SPECIAL_BUTTON_THREE)
            $this.list.add_1($this.SPECIAL_BUTTON_ONE)
            $this.list.add_1($this.SPECIAL_BUTTON_FIVE)
            $this.list.add_1($this.SPECIAL_BUTTON_SIX)
            $this.list.add_1($this.SPECIAL_BUTTON_SIX)
            $this.list.add_1($this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
            $this.list.add_1($this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
            $this.updateAllFromList_2($this.list, $inputToGameKeyMapping)
        }
    }
    [void] updateAll_1($inputToGameKeyMapping) {
        $this.updateAllFromList_2($this.list, $inputToGameKeyMapping)
    }
    [void] updateAllFromList_2($list_l, $inputToGameKeyMapping) {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).appendint_1($list_l.size_0()).toString_0(), $this, 'updateAll')
        $touchButtonInput = $null
        $index = [JR]::i32($list_l.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $touchButtonInput = $list_l.objectArray[$index]
            $touchButtonInput.update_1($inputToGameKeyMapping)
        }
    }
    [object] getList_0() {
        return $this.list
        return $null
    }
}


