# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class MyFormUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $popupMenuRectangle = $null
    static [object] $instance = $null

    static MyFormUtil() {
        [MyFormUtil]::instance = [MyFormUtil]::new().jinit_MyFormUtil_0()
    }

    [void] initFields_MyFormUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.popupMenuRectangle = [RectangleFactory]::SINGLETON
    }

    [object] jinit_MyFormUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MyFormUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [MyFormUtil]::instance
        return $null
    }
    [void] updateMeasurement_1($graphics) {
        $font = $graphics.getFont_0()
        $displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $features = [Features]::getInstance_0()
        $isOpenGL = $features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)
        $TOTAL_CHAR_WIDTH = $(if (([SWTJOGLProcessor]::getInstance_0().isJOGL_0() -and $isOpenGL)) { ,(2) } else { ,(3) })
        $width = [MyFontProcessor]::defaultStringWidth_2($font, $TOTAL_CHAR_WIDTH)
        $pointFactory = [PointFactory]::getInstance_0()
        if (($displayInfo.getLastHeight_0() -lt 320)) {
            $this.popupMenuRectangle = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2(0, 25), $width, [JR]::i32(([JR]::imul($font.getHeight_0(), 4)) + 2))
        } else {
            $this.popupMenuRectangle = [Rectangle]::new().jinit_Rectangle_3($pointFactory.createXY_2(0, [JR]::i32($displayInfo.getLastHalfHeight_0() - 70)), $width, ([JR]::imul($font.getHeight_0(), 5)))
        }
    }
    [object] getPopupMenuRectangle_0() {
        return $this.popupMenuRectangle
        return $null
    }
}


