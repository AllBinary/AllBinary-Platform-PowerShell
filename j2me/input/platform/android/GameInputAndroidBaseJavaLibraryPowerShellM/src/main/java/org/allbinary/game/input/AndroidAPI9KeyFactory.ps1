# Generated Code Do Not Modify
# package org.allbinary.game.input

class AndroidAPI9KeyFactory : AndroidKeyFactory {
    static [object] $instance = $null

    static AndroidAPI9KeyFactory() {
        [AndroidAPI9KeyFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_AndroidAPI9KeyFactory() {
    }
    static [object] getInstance_0() {
        if (([JR]::eq([AndroidAPI9KeyFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AndroidAPI9KeyFactory]::instance = [AndroidAPI9KeyFactory]::new().jinit_AndroidAPI9KeyFactory_0()
        }
        return [AndroidAPI9KeyFactory]::instance
        return $null
    }
    [object] jinit_AndroidAPI9KeyFactory_0() {
        $this.jinit_AndroidKeyFactory_0()
        $this.initFields_AndroidAPI9KeyFactory()
        $this.KEYCODE_BUTTON_L1 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_L1, 'BUTTON L1')
        $this.KEYCODE_BUTTON_R1 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_R1, 'BUTTON R1')
        $this.KEYCODE_BUTTON_THUMBR = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_THUMBR, 'BUTTON THUMBR')
        $this.KEYCODE_BUTTON_THUMBL = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_THUMBL, 'BUTTON THUMBL')
        $this.KEYCODE_BUTTON_START = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_START, 'BUTTON START')
        $this.KEYCODE_BUTTON_MODE = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_MODE, 'BUTTON MODE')
        $this.KEYCODE_BUTTON_B = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_B, 'BUTTON B')
        $this.KEYCODE_BUTTON_A = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_A, 'BUTTON A')
        $this.KEYCODE_BUTTON_X = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_X, 'BUTTON X')
        $this.KEYCODE_BUTTON_Y = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_Y, 'BUTTON Y')
        $this.KEYCODE_BUTTON_L2 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_L2, 'BUTTON L2')
        $this.KEYCODE_BUTTON_R2 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_R2, 'BUTTON R2')
        $this.KEYCODE_BUTTON_SELECT = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_SELECT, 'BUTTON SELECT')
        $this.KEYCODE_BUTTON_C = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_C, 'BUTTON C')
        $this.KEYCODE_BUTTON_Z = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_Z, 'BUTTON Z')
        return $this
    }
}


