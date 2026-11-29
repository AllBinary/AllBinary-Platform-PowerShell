# Generated Code Do Not Modify
# package org.allbinary.graphics.paint

class ProcessPaintableSingletonFactory : JObject {
    static [object] $SINGLETON = $null

    static ProcessPaintableSingletonFactory() {
        [ProcessPaintableSingletonFactory]::SINGLETON = [ProcessPaintable]::new().jinit_ProcessPaintable_0()
    }

    [void] initFields_ProcessPaintableSingletonFactory() {
    }
    [object] jinit_ProcessPaintableSingletonFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ProcessPaintableSingletonFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ProcessPaintableSingletonFactory]::SINGLETON
        return $null
    }
}


