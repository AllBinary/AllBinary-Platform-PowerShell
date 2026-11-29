# Generated Code Do Not Modify
# package org.allbinary.input.motion.button

class NoButtonsTouchInputFactory : JObject {
    static [object] $instance = $null

    static NoButtonsTouchInputFactory() {
        [NoButtonsTouchInputFactory]::instance = [BaseTouchInput]::new().jinit_BaseTouchInput_0()
    }

    [void] initFields_NoButtonsTouchInputFactory() {
    }

    [object] jinit_NoButtonsTouchInputFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoButtonsTouchInputFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NoButtonsTouchInputFactory]::instance
        return $null
    }
}


