# Generated Code Do Not Modify
# package org.allbinary.animation.transition.shake

class ShakeEventFactory : JObject {
    [object] $MICRO = $null
    [object] $SMALL = $null
    [object] $MEDIUM = $null
    [object] $LARGE = $null
    static [object] $instance = $null

    static ShakeEventFactory() {
        [ShakeEventFactory]::instance = [ShakeEventFactory]::new().jinit_ShakeEventFactory_0()
    }

    [void] initFields_ShakeEventFactory() {
        $this.MICRO = [ShakeEvent]::new().jinit_ShakeEvent_0()
        $this.SMALL = [ShakeEvent]::new().jinit_ShakeEvent_0()
        $this.MEDIUM = [ShakeEvent]::new().jinit_ShakeEvent_0()
        $this.LARGE = [ShakeEvent]::new().jinit_ShakeEvent_0()
    }

    [object] jinit_ShakeEventFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ShakeEventFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ShakeEventFactory]::instance
        return $null
    }
    [void] init_0() {
    }
}


