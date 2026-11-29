# Generated Code Do Not Modify
# package org.allbinary.animation

class FillAnimation : IndexedAnimation {
    [object] $pixelBuffer = $null
    [object] $width = 0
    [object] $height = 0

    [void] initFields_FillAnimation() {
    }
    [object] jinit_FillAnimation_4($pixelBuffer_l, $width_l, $height_l, $animationBehavior) {
        $this.jinit_IndexedAnimation_1($animationBehavior)
        $this.initFields_FillAnimation()
        $this.width = 100
        $this.height = 100
        $this.pixelBuffer = $pixelBuffer_l
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getBasicColorP_0())) -or ($this.getBasicColorP_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).setBasicColorP_1($basicColor_l)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] changeBasicColor_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getChangeBasicColor_0())) -or ($this.getChangeBasicColor_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).changeBasicColor_1($basicColor_l)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] setAlpha_1($alpha) {
        $changed = $false
        if ((-not [JR]::eq($this.alphaP, $alpha))) {
            $changed = $true
        }
        ([IndexedAnimation]$this).setAlpha_1($alpha)
        if ($changed) {
            $this.updateModifiers_0()
        }
    }
    [void] setScale_2($scaleX, $scaleY) {
    }
    [void] setMaxScale_2($maxScaleX, $maxScaleY) {
    }
    [void] updateModifiers_0() {
    }
    [void] paint_1($g) {
        $g.drawRGB_8($this.pixelBuffer, 0, $this.width, 0, 0, $this.width, $this.height, $true)
    }
}


