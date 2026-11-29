# Generated Code Do Not Modify
# package org.allbinary.graphics

class RectangleFactory : JObject {
    static [object] $SINGLETON = $null
    static [object] $ARRAY_OF_ARRAYS = $null

    static RectangleFactory() {
        [RectangleFactory]::SINGLETON = [Rectangle]::new().jinit_Rectangle_3([PointFactory]::getInstance_0().ZERO_ZERO, 0, 0)
        [RectangleFactory]::ARRAY_OF_ARRAYS = [JR]::newArray2('object', 0, 0)
    }

    [void] initFields_RectangleFactory() {
    }

    [object] jinit_RectangleFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_RectangleFactory()
        return $this
    }
}


