# Generated Code Do Not Modify
# package org.allbinary.game.terrain

class TerrainEventFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryEventObjectFactoryInterface '

    [void] initFields_TerrainEventFactory() {
    }
    [object] jinit_TerrainEventFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TerrainEventFactory()
        return $this
    }
    [object] getInstance_0() {
        return [TerrainEvent]::new().jinit_TerrainEvent_1([NullUtil]::getInstance_0().NULL_OBJECT)
        return $null
    }
}


