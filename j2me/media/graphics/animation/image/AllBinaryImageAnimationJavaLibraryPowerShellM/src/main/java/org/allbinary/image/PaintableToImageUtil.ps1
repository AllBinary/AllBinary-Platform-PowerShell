# Generated Code Do Not Modify
# package org.allbinary.image

class PaintableToImageUtil : JObject {
    static [object] $instance = $null

    static PaintableToImageUtil() {
        [PaintableToImageUtil]::instance = [PaintableToImageUtil]::new().jinit_PaintableToImageUtil_0()
    }

    [void] initFields_PaintableToImageUtil() {
    }

    [object] jinit_PaintableToImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_PaintableToImageUtil()
        return $this
    }
    static [object] getImage_3($paintableInterface, $width, $height) {
        $image = [GameFeatureImageCacheFactory]::getInstance_0().get_3([JR]::getClass([PaintableToImageUtil]::instance).getName_0(), $width, $height)
        $graphics = $image.getGraphics_0()
        $paintableInterface.paint_1($graphics)
        return $image
        return $null
    }
}


