# Generated Code Do Not Modify
# package org.allbinary.game.input

class AndroidAPI12KeyFactory : AndroidAPI9KeyFactory {
    static [object] $instance12 = $null

    static AndroidAPI12KeyFactory() {
        [AndroidAPI12KeyFactory]::instance12 = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_AndroidAPI12KeyFactory() {
    }
    static [object] getAPI12Instance_0() {
        if (([JR]::eq([AndroidAPI12KeyFactory]::instance12, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [AndroidAPI12KeyFactory]::instance12 = [AndroidAPI12KeyFactory]::new().jinit_AndroidAPI12KeyFactory_0()
        }
        return [AndroidAPI12KeyFactory]::instance12
        return $null
    }
    [object] jinit_AndroidAPI12KeyFactory_0() {
        $this.jinit_AndroidAPI9KeyFactory_0()
        $this.initFields_AndroidAPI12KeyFactory()
        $this.KEYCODE_BUTTON_1 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_1, 'BUTTON 1')
        $this.KEYCODE_BUTTON_10 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_10, 'BUTTON 10')
        $this.KEYCODE_BUTTON_11 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_11, 'BUTTON 11')
        $this.KEYCODE_BUTTON_12 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_12, 'BUTTON 12')
        $this.KEYCODE_BUTTON_13 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_13, 'BUTTON 13')
        $this.KEYCODE_BUTTON_14 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_14, 'BUTTON 14')
        $this.KEYCODE_BUTTON_15 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_15, 'BUTTON 15')
        $this.KEYCODE_BUTTON_16 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_16, 'BUTTON 16')
        $this.KEYCODE_BUTTON_2 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_2, 'BUTTON 2')
        $this.KEYCODE_BUTTON_3 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_3, 'BUTTON 3')
        $this.KEYCODE_BUTTON_4 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_4, 'BUTTON 4')
        $this.KEYCODE_BUTTON_5 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_5, 'BUTTON 5')
        $this.KEYCODE_BUTTON_6 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_6, 'BUTTON 6')
        $this.KEYCODE_BUTTON_7 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_7, 'BUTTON 7')
        $this.KEYCODE_BUTTON_8 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_8, 'BUTTON 8')
        $this.KEYCODE_BUTTON_9 = [AndroidGameKey]::new().jinit_AndroidGameKey_2([KeyEvent]::KEYCODE_BUTTON_9, 'BUTTON 9')
        return $this
    }
}


