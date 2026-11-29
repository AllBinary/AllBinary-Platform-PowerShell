# Generated Code Do Not Modify
# package org.allbinary.animation.image

class BaseImageAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $animationFactoryImageScaleUtil = $null
    [object] $image = $null
    [object] $animationBehaviorFactory = $null
    [object] $sequenceArray = $null
    [object] $animationFactoryInitializationVisitor = $null
    [object] $scaleProperties = $null

    [void] initFields_BaseImageAnimationFactory() {
        $this.animationFactoryImageScaleUtil = [AnimationFactoryImageScaleUtil]::getInstance_0()
        $this.scaleProperties = [ScaleProperties]::instance
    }
    static [object] createFactoryBase_5($image_l, $sequenceArray_l, $width, $height, $animationBehaviorFactory_l) {
        return [BaseImageAnimationFactory]::new().jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, 0, 0, $animationBehaviorFactory_l)
        return $null
    }
    [object] jinit_BaseImageAnimationFactory_7($image_l, $sequenceArray_l, $width, $height, $dx, $dy, $animationBehaviorFactory_l) {
        $this.jinit_JObject_0()
        $this.initFields_BaseImageAnimationFactory()
        $this.animationFactoryInitializationVisitor = [AnimationFactoryInitializationVisitor]::new().jinit_AnimationFactoryInitializationVisitor_0()
        $this.image = $image_l
        $this.animationFactoryInitializationVisitor.width = $width
        $this.animationFactoryInitializationVisitor.height = $height
        $this.animationBehaviorFactory = $animationBehaviorFactory_l
        $this.sequenceArray = $sequenceArray_l
        $this.animationFactoryInitializationVisitor.dx = $dx
        $this.animationFactoryInitializationVisitor.dy = $dy
        return $this
    }
    [object] getInstance_1($instanceId) {
        return [NullAnimationFactory]::getFactoryInstance_0().getInstance_1($instanceId)
        return $null
    }
    [object] getImage_0() {
        return $this.image
        return $null
    }
    [object] getSequenceArray_0() {
        return $this.sequenceArray
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
        $this.scaleProperties = $scaleProperties_l
        if ($this.scaleProperties.shouldScale) {
            $this.scaleProperties.scaleWidth = [JR]::d2i(([JR]::f32([JR]::f32($this.animationFactoryInitializationVisitor.width) * $this.scaleProperties.scaleX)))
            $this.scaleProperties.scaleHeight = [JR]::d2i(([JR]::f32([JR]::f32($this.animationFactoryInitializationVisitor.height) * $this.scaleProperties.scaleY)))
        } else {
        }
    }
    [object] getAnimationFactoryInitializationVisitorP_0() {
        return $this.animationFactoryInitializationVisitor
        return $null
    }
    [object] getScalePropertiesP_0() {
        return $this.scaleProperties
        return $null
    }
    [object] toString_0() {
        $commonSeps = [CommonSeps]::getInstance_0()
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1(([JObject]$this).toString_0())
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.image.getHeight_0())
        $stringBuffer.append_1($commonSeps.SPACE)
        $stringBuffer.append_1($this.animationFactoryInitializationVisitor.toString_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


