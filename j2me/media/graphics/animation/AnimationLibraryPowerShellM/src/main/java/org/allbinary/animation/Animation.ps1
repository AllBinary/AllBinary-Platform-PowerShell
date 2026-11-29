# Generated Code Do Not Modify
# package org.allbinary.animation

class Animation : JObject {
    static [string] $jinterfaces = ' AnimationInterface OpenGLSurfaceChangedInterface '
    [object] $basicSetColorUtil = $null
    [object] $basicColor = $null
    [object] $colorP = 0
    [object] $changeBasicColorP = $null
    [object] $changeColorP = 0
    [object] $alphaP = 0

    [void] initFields_Animation() {
        $this.basicSetColorUtil = [BasicColorSetUtil]::getInstance_0()
        $this.basicColor = [BasicColorFactory]::getInstance_0().WHITE
        $this.changeBasicColorP = [BasicColorFactory]::getInstance_0().NULL_COLOR
    }
    [object] jinit_Animation_0() {
        $this.jinit_JObject_0()
        $this.initFields_Animation()
        return $this
    }
    [void] setAlpha_1($alpha) {
        $this.alphaP = $alpha
    }
    [void] nextFrame_0() {
    }
    [void] paintXY_3($graphics, $x, $y) {
        $this.basicSetColorUtil.setBasicColorP3_3($graphics, $this.getBasicColorP_0(), $this.getColor_0())
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
    }
    [object] isThreed_0() {
        return $false
        return $null
    }
    [object] getBasicColorP_0() {
        return $this.basicColor
        return $null
    }
    [void] setBasicColorP_1($basicColor_l) {
        $this.basicColor = $basicColor_l
        $this.colorP = $this.basicColor.intValue_0()
    }
    [void] setBackgroundBasicColorP_1($basicColor_l) {
    }
    [object] getChangeBasicColor_0() {
        return $this.changeBasicColorP
        return $null
    }
    [void] changeBasicColor_1($basicColor_l) {
        $this.changeBasicColorP = $basicColor_l
        $this.changeColorP = $this.changeBasicColorP.intValue_0()
    }
    [object] getChangeColor_0() {
        return $this.changeColorP
        return $null
    }
    [object] getColor_0() {
        return $this.colorP
        return $null
    }
    [void] setScale_2($scaleX, $scaleY) {
    }
    [void] setMaxScale_2($maxScaleX, $maxScaleY) {
    }
    [void] set_1($gl) {
    }
    [void] setDx_1($dx) {
    }
    [object] getDx_0() {
        return 0
        return $null
    }
    [void] setDy_1($dy) {
    }
    [object] getDy_0() {
        return 0
        return $null
    }
}


