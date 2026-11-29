# Generated Code Do Not Modify
# package org.allbinary.physics.movement

class NoMovementFactory : JObject {
    [object] $movement = $null
    static [object] $instance = $null

    static NoMovementFactory() {
        [NoMovementFactory]::instance = [NoMovementFactory]::new().jinit_NoMovementFactory_0()
    }

    [void] initFields_NoMovementFactory() {
        $this.movement = [Movement]::new().jinit_Movement_0()
    }

    [object] jinit_NoMovementFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_NoMovementFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [NoMovementFactory]::instance
        return $null
    }
    [object] getMovmentInstance_0() {
        return $this.movement
        return $null
    }
}


