# Generated Code Do Not Modify
# package org.allbinary.graphics.color

class ColorChangeEventHandler : BasicEventHandler {
    static [object] $eventHandler = $null

    static ColorChangeEventHandler() {
        [ColorChangeEventHandler]::eventHandler = [ColorChangeEventHandler]::new().jinit_ColorChangeEventHandler_0()
    }

    [void] initFields_ColorChangeEventHandler() {
    }
    [object] jinit_ColorChangeEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_ColorChangeEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorChangeEventHandler]::eventHandler
        return $null
    }
}


