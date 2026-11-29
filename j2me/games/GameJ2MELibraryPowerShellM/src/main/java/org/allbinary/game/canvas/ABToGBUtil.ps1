# Generated Code Do Not Modify
# package org.allbinary.game.canvas

class ABToGBUtil : JObject {
    [object] $abCanvas = $null
    [object] $allBinaryGameLayerManager = $null
    static [object] $instance = $null

    static ABToGBUtil() {
        [ABToGBUtil]::instance = [ABToGBUtil]::new().jinit_ABToGBUtil_0()
    }

    [void] initFields_ABToGBUtil() {
        $this.abCanvas = [NullCanvas]::NULL_CANVAS
        $this.allBinaryGameLayerManager = [AllBinaryGameLayerManager]::getNullInstance_0()
    }

    [object] jinit_ABToGBUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ABToGBUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ABToGBUtil]::instance
        return $null
    }
}


