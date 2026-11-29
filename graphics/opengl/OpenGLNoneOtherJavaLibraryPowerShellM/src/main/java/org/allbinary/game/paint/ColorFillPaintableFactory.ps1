# Generated Code Do Not Modify
# package org.allbinary.game.paint

class ColorFillPaintableFactory : JObject {
    static [object] $instance = $null

    static ColorFillPaintableFactory() {
        [ColorFillPaintableFactory]::instance = [ColorFillPaintableFactory]::new().jinit_ColorFillPaintableFactory_0()
    }

    [void] initFields_ColorFillPaintableFactory() {
    }

    [object] jinit_ColorFillPaintableFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ColorFillPaintableFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ColorFillPaintableFactory]::instance
        return $null
    }
    [object] getInstance_2($basicColor, $forThreedCanvas) {
        $operatingSystem = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
        if ($operatingSystem.isOverScan_0()) {
            return [OverScanColorFillPaintable]::new().jinit_OverScanColorFillPaintable_1($basicColor)
        } else {
            return [ColorFillPaintable]::new().jinit_ColorFillPaintable_1($basicColor)
        }
        return $null
    }
}


