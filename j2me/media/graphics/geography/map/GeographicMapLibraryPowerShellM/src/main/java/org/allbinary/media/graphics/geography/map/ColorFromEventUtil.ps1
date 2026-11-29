# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map

class ColorFromEventUtil : JObject {
    [object] $YELLOW = $null
    [object] $COLOR_INT = 0
    static [object] $instance = $null

    static ColorFromEventUtil() {
        [ColorFromEventUtil]::instance = [ColorFromEventUtil]::new().jinit_ColorFromEventUtil_0()
    }

    [void] initFields_ColorFromEventUtil() {
        $this.YELLOW = [BasicColorFactory]::getInstance_0().YELLOW
        $this.COLOR_INT = $this.YELLOW.intValue_0()
    }

    [object] jinit_ColorFromEventUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorFromEventUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorFromEventUtil]::instance
        return $null
    }
    [object] getForegroundColor_1($gameCanvasInterface) {
        $color = $this.YELLOW
        $geographicMapCompositeInterface = $gameCanvasInterface.getLayerManager_0()
        $geographicMapInterface = $geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if ((-not [JR]::isNull($geographicMapInterface))) {
            $foregroundBasicColor = $geographicMapInterface.getForegroundBasicColor_0()
            $color = $foregroundBasicColor
        }
        return $color
        return $null
    }
}


