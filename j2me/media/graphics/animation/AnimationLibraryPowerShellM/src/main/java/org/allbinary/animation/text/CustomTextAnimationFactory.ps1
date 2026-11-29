# Generated Code Do Not Modify
# package org.allbinary.animation.text

class CustomTextAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $logUtil = $null
    [object] $animationBehaviorFactory = $null
    [object] $basicColor = $null
    [object] $text = $null
    [object] $initScaleHeight = 0
    [object] $dx = 0
    [object] $dy = 0
    [object] $font = $null
    [object] $scaleProperties = $null

    [void] initFields_CustomTextAnimationFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.basicColor = [BasicColorFactory]::getInstance_0().BLACK
        $this.dx = 0
        $this.dy = 0
    }
    static [object] createDXY_5($text_l, $fontSize, $dx_l, $dy_l, $animationBehaviorFactory_l) {
        $customTextAnimationFactory = [CustomTextAnimationFactory]::new().jinit_CustomTextAnimationFactory_3($text_l, $fontSize, $animationBehaviorFactory_l)
        $customTextAnimationFactory.dx = $dx_l
        $customTextAnimationFactory.dy = $dy_l
        return $customTextAnimationFactory
        return $null
    }
    [object] jinit_CustomTextAnimationFactory_3($text_l, $fontSize, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_CustomTextAnimationFactory()
        $this.scaleProperties = [ScaleProperties]::new().jinit_ScaleProperties_0()
        $this.text = $text_l
        $this.scaleProperties.scaleHeight = [JR]::i32($fontSize - ([JR]::idiv($fontSize, 4)))
        $this.initScaleHeight = $this.scaleProperties.scaleHeight
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        $this.font = [Font]::getFont_3([Font]::FACE_SYSTEM, [Font]::STYLE_PLAIN, $this.initScaleHeight)
        return $this
    }
    [object] getInstance_1($instanceId) {
        $customTextAnimation = $null
        if ((($this.dx -ne 0) -or ($this.dy -ne 0))) {
            $customTextAnimation = [AdjustCustomTextAnimation]::new().jinit_AdjustCustomTextAnimation_5($this.text, $this.scaleProperties.scaleHeight, $this.dx, $this.dy, $this.animationBehaviorFactory.getOrCreateInstance_0())
        } else {
            $customTextAnimation = [CustomTextAnimation]::new().jinit_CustomTextAnimation_3($this.text, $this.scaleProperties.scaleHeight, $this.animationBehaviorFactory.getOrCreateInstance_0())
        }
        $customTextAnimation.setBasicColorP_1($this.basicColor)
        return $customTextAnimation
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
    }
    [object] getWidth_0() {
        return $this.font.stringWidth_1($this.text)
        return $null
    }
    [object] getHeight_0() {
        return $this.font.getHeight_0()
        return $null
    }
}


