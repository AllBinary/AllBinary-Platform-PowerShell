# Generated Code Do Not Modify
# package org.allbinary.game.tracking

class TrackingEventFactory : JObject {
    static [string] $jinterfaces = ' AllBinaryEventObjectFactoryInterface '

    [void] initFields_TrackingEventFactory() {
    }
    [object] jinit_TrackingEventFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_TrackingEventFactory()
        return $this
    }
    [object] getInstance_0() {
        return [TrackingEvent]::new().jinit_TrackingEvent_1([TrackingEventHandler]::getInstance_0())
        return $null
    }
}


