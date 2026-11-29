# Generated Code Do Not Modify
# package org.allbinary.game.layer

class SensorActionFactory : JObject {
    [object] $ATTACK = $null
    [object] $EVADE = $null
    static [object] $instance = $null

    static SensorActionFactory() {
        [SensorActionFactory]::instance = [SensorActionFactory]::new().jinit_SensorActionFactory_0()
    }

    [void] initFields_SensorActionFactory() {
        $this.ATTACK = [SensorAction]::new().jinit_SensorAction_1('Attack')
        $this.EVADE = [SensorAction]::new().jinit_SensorAction_1('Evade')
    }
    static [object] getInstance_0() {
        return [SensorActionFactory]::instance
        return $null
    }
    [object] jinit_SensorActionFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_SensorActionFactory()
        return $this
    }
}


