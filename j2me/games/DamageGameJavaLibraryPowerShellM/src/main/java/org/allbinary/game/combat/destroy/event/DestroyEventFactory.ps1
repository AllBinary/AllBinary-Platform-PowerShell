# Generated Code Do Not Modify
# package org.allbinary.game.combat.destroy.event

class DestroyEventFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryEventObjectFactoryInterface '
    [object] $combatGameCanvas = $null

    [void] initFields_DestroyEventFactory() {
    }
    [object] jinit_DestroyEventFactory_1($combatGameCanvas_l) {
        $this.jinit_JObject_0()
        $this.initFields_DestroyEventFactory()
        $this.combatGameCanvas = $combatGameCanvas_l
        return $this
    }
    [object] getInstance_0() {
        return [DestroyedEvent]::new().jinit_DestroyedEvent_1($this.combatGameCanvas)
        return $null
    }
}


