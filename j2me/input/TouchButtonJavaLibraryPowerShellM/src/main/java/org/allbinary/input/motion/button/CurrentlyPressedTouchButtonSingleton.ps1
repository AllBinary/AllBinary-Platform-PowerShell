# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class CurrentlyPressedTouchButtonSingleton : JObject {
    [object] $list = $null
    static [object] $instance = $null

    static CurrentlyPressedTouchButtonSingleton() {
        [CurrentlyPressedTouchButtonSingleton]::instance = [CurrentlyPressedTouchButtonSingleton]::new().jinit_CurrentlyPressedTouchButtonSingleton_0()
    }

    [void] initFields_CurrentlyPressedTouchButtonSingleton() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [CurrentlyPressedTouchButtonSingleton]::instance
        return $null
    }
    [object] jinit_CurrentlyPressedTouchButtonSingleton_0() {
        $this.jinit_JObject_0()
        $this.initFields_CurrentlyPressedTouchButtonSingleton()
        return $this
    }
    [object] size_0() {
        return $this.list.size_0()
        return $null
    }
    [object] removeAt_1($index) {
        return $this.list.removeAt_1($index)
        return $null
    }
    [object] remove_1($touchButtonInput) {
        return $this.list.remove_1($touchButtonInput)
        return $null
    }
    [object] get_1($index) {
        return $this.list.objectArray[$index]
        return $null
    }
    [object] contains_1($touchButtonInput) {
        return $this.list.contains_1($touchButtonInput)
        return $null
    }
    [void] add_1($touchButtonInput) {
        $this.list.add_1($touchButtonInput)
    }
}


