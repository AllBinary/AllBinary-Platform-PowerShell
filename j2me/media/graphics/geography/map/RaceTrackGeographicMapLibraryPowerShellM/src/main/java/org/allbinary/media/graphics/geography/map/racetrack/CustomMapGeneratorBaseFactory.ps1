# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

class CustomMapGeneratorBaseFactory : JObject {
    static [object] $instance = $null

    static CustomMapGeneratorBaseFactory() {
        [CustomMapGeneratorBaseFactory]::instance = [CustomMapGeneratorBaseFactory]::new().jinit_CustomMapGeneratorBaseFactory_0()
    }

    [void] initFields_CustomMapGeneratorBaseFactory() {
    }
    static [object] getInstance_0() {
        return [CustomMapGeneratorBaseFactory]::instance
        return $null
    }
    [object] jinit_CustomMapGeneratorBaseFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_CustomMapGeneratorBaseFactory()
        return $this
    }
    [object] create_1($raceTrackGeographicMap) {
        return [CustomMapGeneratorBase]::new().jinit_CustomMapGeneratorBase_0()
        return $null
    }
}


