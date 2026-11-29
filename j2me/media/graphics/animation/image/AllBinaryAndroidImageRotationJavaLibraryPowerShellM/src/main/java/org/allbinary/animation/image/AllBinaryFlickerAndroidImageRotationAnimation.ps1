# Generated Code Do Not Modify
# package org.allbinary.animation.image

class AllBinaryFlickerAndroidImageRotationAnimation : ImageBaseRotationAnimation {
    [object] $imageModifierUtil = $null
    [object] $androidImageUtil = $null
    [object] $matrix = $null
    [object] $halfWidth = 0
    [object] $halfHeight = 0
    [object] $increment = 0
    [object] $originalImage = $null

    [void] initFields_AllBinaryFlickerAndroidImageRotationAnimation() {
        $this.imageModifierUtil = [ImageModifierUtil]::getInstanceOrCreate_0()
        $this.androidImageUtil = [AndroidImageUtil]::getInstance_0()
        $this.matrix = [Matrix]::new().jinit_Matrix_0()
    }
    [object] jinit_AllBinaryFlickerAndroidImageRotationAnimation_5($originalImage_l, $image_l, $angleInfo_l, $totalAngle, $animationBehavior) {
        $this.jinit_ImageBaseRotationAnimation_4($image_l, $angleInfo_l, $totalAngle, $animationBehavior)
        $this.initFields_AllBinaryFlickerAndroidImageRotationAnimation()
        $this.originalImage = $originalImage_l
        $this.halfWidth = (([int]$image_l.getWidth_0() -shr 1))
        $this.halfHeight = (([int]$image_l.getHeight_0() -shr 1))
        $this.increment = ($this.angleInfo.getAngleIncrementInfo_0().getAngleIncrement_0())
        return $this
    }
    [void] setBasicColorP_1($basicColor_l) {
        $changed = $false
        if ((([JR]::isNull($this.getBasicColorP_0())) -or ($this.getBasicColorP_0().intValue_0() -ne $basicColor_l.intValue_0()))) {
            $this.imageModifierUtil.setColor_4($this.originalImage, $this.getImage_0(), 0, $basicColor_l)
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).setBasicColorP_1($basicColor_l)
        if ($changed) {
            $this.matrix.setRotate_3([JR]::f32(0.0), [JR]::f32($this.halfWidth), [JR]::f32($this.halfHeight))
            $this.updateImage_0()
        }
    }
    [void] changeBasicColor_1($basicColor_l) {
        $this.setBasicColorP_1($basicColor_l)
    }
    [void] setAlpha_1($alpha) {
        $changed = $false
        if ((-not [JR]::eq($this.alphaP, $alpha))) {
            $changed = $true
        }
        ([ImageBaseRotationAnimation]$this).setAlpha_1($alpha)
        $this.imageModifierUtil.setAlpha_4($this.originalImage, $this.getImage_0(), 0, $this.alphaP)
        if ($changed) {
            $this.matrix.setRotate_3([JR]::f32(0.0), [JR]::f32($this.halfWidth), [JR]::f32($this.halfHeight))
            $this.updateImage_0()
        }
    }
    [void] nextRotation_0() {
        ([ImageBaseRotationAnimation]$this).nextRotation_0()
        $this.matrix.setRotate_3([JR]::f32($this.increment), [JR]::f32($this.halfWidth), [JR]::f32($this.halfHeight))
        $this.updateImage_0()
    }
    [void] previousRotation_0() {
        ([ImageBaseRotationAnimation]$this).previousRotation_0()
        $this.matrix.setRotate_3([JR]::f32((-$this.increment)), [JR]::f32($this.halfWidth), [JR]::f32($this.halfHeight))
        $this.updateImage_0()
    }
    [void] updateImage_0() {
        $this.androidImageUtil.rotate_4($this.getImage_0(), $this.originalImage, $this.matrix, $this.imageModifierUtil.paint)
    }
    [void] setFrame_1($index) {
        $currentFrame = $this.circularIndexUtil.getIndex_0()
        $this.circularIndexUtil.setIndex_1($index)
        $newFrame = $this.circularIndexUtil.getIndex_0()
        $this.angleInfo.adjustAngle_1($newFrame)
        $this.matrix.setRotate_3([JR]::f32([JR]::f32(([JR]::i32($newFrame - $currentFrame))) * [JR]::f32($this.increment)), [JR]::f32($this.halfWidth), [JR]::f32($this.halfHeight))
        $this.updateImage_0()
    }
}


