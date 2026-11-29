# Generated Code Do Not Modify
# package org.allbinary.animation.image

class LazyImageRotationAnimation : RotationAnimation {
    [object] $logUtil = $null
    [object] $layoutIndex = 0
    [object] $instanceId = 0
    [object] $animationInterfaceFactoryInterface = $null
    [object] $NULL_INDEX_ANIMATION = $null
    [object] $animation = $null
    [object] $scaleProperties = $null
    static [object] $SET_REAL_ANIMATION = 'setRealAnimation'

    [void] initFields_LazyImageRotationAnimation() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.scaleProperties = [ScaleProperties]::instance
    }
    [object] jinit_LazyImageRotationAnimation_5($layoutIndex_l, $instanceId_l, $scaleProperties_l, $animationInterfaceFactoryInterface_l, $animationBehavior) {
        $this.jinit_RotationAnimation_3([AngleInfo]::getInstance_1([AngleFactory]::getInstance_0().QUARTER_TOTAL_ANGLE), [CircularIndexUtil]::createInstance_1(4), $animationBehavior)
        $this.initFields_LazyImageRotationAnimation()
        $this.layoutIndex = $layoutIndex_l
        $this.instanceId = $instanceId_l
        $this.animationInterfaceFactoryInterface = $animationInterfaceFactoryInterface_l
        $imageCache = [ImageCacheFactory]::getInstance_0()
        $imageCache.add_1($this)
        $this.scaleProperties = $scaleProperties_l
        $this.NULL_INDEX_ANIMATION = [NullRotationAnimationFactory]::getFactoryInstance_0().getInstance_1(0)
        
        $this.animation = [LazyImageRotationAnimation_ActualRotationAnimation]::new().jinit_LazyImageRotationAnimation_ActualRotationAnimation_1($this)
        return $this
    }
    [void] setRealAnimation_0() {
        try {
            $animation_l = $this.animation
            $this.animationInterfaceFactoryInterface.setInitialScale_1($this.scaleProperties)
            $this.animation = $this.animationInterfaceFactoryInterface.getInstance_1($this.instanceId)
            $this.animation.setState_1($animation_l)
        } catch {
            $jcaughtN77109 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN77109, [Exception])) {
                $e = $jcaughtN77109
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [LazyImageRotationAnimation]::SET_REAL_ANIMATION, $e)
            } else {
                throw $jcaughtN77109
            }
        }
    }
    [void] setScale_2($scaleX, $scaleY) {
        $this.animation.setScale_2($scaleX, $scaleY)
    }
    [object] getAnimationBehavior_0() {
        return $this.animation.getAnimationBehavior_0()
        return $null
    }
    [void] set_1($gl) {
        $this.animation.set_1($gl)
    }
    [void] setAlpha_1($alpha) {
        $this.animation.setAlpha_1($alpha)
    }
    [void] setDx_1($dx) {
        $this.animation.setDx_1($dx)
    }
    [void] setDy_1($dy) {
        $this.animation.setDy_1($dy)
    }
    [void] setMaxScale_2($maxScaleX, $maxScaleY) {
        $this.animation.setMaxScale_2($maxScaleX, $maxScaleY)
    }
    [void] nextRotation_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.nextRotation_0()
    }
    [void] previousRotation_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.previousRotation_0()
    }
    [void] nextRotationX_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.nextRotationX_0()
    }
    [void] previousRotationX_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.previousRotationX_0()
    }
    [void] nextRotationZ_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.nextRotationZ_0()
    }
    [void] previousRotationZ_0() {
        $rotationAnimation = ($this.animation)
        $rotationAnimation.previousRotationZ_0()
    }
    [void] changeBasicColor_1($basicColor_l) {
        $this.animation.changeBasicColor_1($basicColor_l)
    }
    [object] getBasicColorP_0() {
        return $this.animation.getBasicColorP_0()
        return $null
    }
    [object] getChangeBasicColor_0() {
        return $this.animation.getChangeBasicColor_0()
        return $null
    }
    [object] getChangeColor_0() {
        return $this.animation.getChangeColor_0()
        return $null
    }
    [object] getColor_0() {
        return $this.animation.getColor_0()
        return $null
    }
    [object] getDx_0() {
        return $this.animation.getDx_0()
        return $null
    }
    [object] getDy_0() {
        return $this.animation.getDy_0()
        return $null
    }
    [object] isThreed_0() {
        return $this.animation.isThreed_0()
        return $null
    }
    [void] nextFrame_0() {
        $this.animation.nextFrame_0()
    }
    [void] reset_0() {
        $this.animation.reset_0()
    }
    [void] setFrame_1($index) {
        $this.animation.setFrame_1($index)
    }
    [object] getFrame_0() {
        return $this.animation.getFrame_0()
        return $null
    }
    [object] getAnimationSize_0() {
        return $this.animation.getAnimationSize_0()
        return $null
    }
    [object] getSize_0() {
        return $this.animation.getSize_0()
        return $null
    }
    [void] previousFrame_0() {
        $this.animation.previousFrame_0()
    }
    [object] isLastFrame_0() {
        return $this.animation.isLastFrame_0()
        return $null
    }
    [void] setSequence_1($sequence) {
        $this.animation.setSequence_1($sequence)
    }
    [object] getSequence_0() {
        return $this.animation.getSequence_0()
        return $null
    }
    [object] getWidth_0() {
        return $this.animation.getWidth_0()
        return $null
    }
    [void] paintXY_3($graphics, $x, $y) {
        try {
            $this.animation.paintXY_3($graphics, $x, $y)
        } catch {
            $jcaughtN80108 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80108, [Exception])) {
                $e = $jcaughtN80108
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN80108
            }
        }
    }
    [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
        try {
            $this.animation.paintThreedXYZ_4($graphics, $x, $y, $z)
        } catch {
            $jcaughtN80378 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN80378, [Exception])) {
                $e = $jcaughtN80378
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
            } else {
                throw $jcaughtN80378
            }
        }
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $image = $this.animationInterfaceFactoryInterface.getImage_0()
        return [StringMaker]::new().jinit_StringMaker_0().append_1(([RotationAnimation]$this).toString_0()).append_1($commonSeps.SPACE).append_1($image.getName_0()).append_1($commonSeps.SPACE).appendint_1([JR]::d2i($image.getWidth_0())).append_1($commonSeps.SPACE).appendint_1($image.getHeight_0()).toString_0()
        return $null
    }
}

class LazyImageRotationAnimation_ActualRotationAnimation : RotationAnimation {
    [object] $lazyImageRotationAnimation = $null
    [object] $index = 0

    [void] initFields_LazyImageRotationAnimation_ActualRotationAnimation() {
    }
            [object] jinit_LazyImageRotationAnimation_ActualRotationAnimation_1($lazyImageRotationAnimation_l) {
                $this.jinit_RotationAnimation_3([AngleInfo]::getInstance_1([AngleFactory]::getInstance_0().QUARTER_TOTAL_ANGLE), [CircularIndexUtil]::createInstance_1(4), $this.animationBehavior)
                $this.initFields_LazyImageRotationAnimation_ActualRotationAnimation()
                $this.lazyImageRotationAnimation = $lazyImageRotationAnimation_l
                return $this
            }
            [void] setFrame_1($index_l) {
                $this.index = $index_l
            }
            [object] getFrame_0() {
                return $this.index
                return $null
            }
            [void] paintXY_3($graphics, $x, $y) {
                try {
                    [ImageCacheFactory]::getInstance_0().insertFirst_1($this.jouter)
                    $this.lazyImageRotationAnimation.animation = $this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                } catch {
                    $jcaughtN76160 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN76160, [Exception])) {
                        $e = $jcaughtN76160
                    $logUtil_l = [LogUtil]::getInstance_0()
                    $logUtil_l.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
                    } else {
                        throw $jcaughtN76160
                    }
                }
            }
            [void] paintThreedXYZ_4($graphics, $x, $y, $z) {
                try {
                    [ImageCacheFactory]::getInstance_0().insertFirst_1($this.jouter)
                    $this.lazyImageRotationAnimation.animation = $this.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
                } catch {
                    $jcaughtN76513 = [JR]::caught($_)
                    if ([JR]::instanceOf($jcaughtN76513, [Exception])) {
                        $e = $jcaughtN76513
                    $logUtil_l = [LogUtil]::getInstance_0()
                    $logUtil_l.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.PROCESS, $e)
                    } else {
                        throw $jcaughtN76513
                    }
                }
            }
}


