# Generated Code Do Not Modify
# package org.allbinary.animation.text

class CustomTextBoxIndexedAnimationFactory : JObject {
    static [string] $jinterfaces = ' AnimationInterfaceFactoryInterface '
    [object] $logUtil = $null
    [object] $scaleProperties = $null
    [object] $maxLength = 0

    [void] initFields_CustomTextBoxIndexedAnimationFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_CustomTextBoxIndexedAnimationFactory_2($fontSize, $maxLength_l) {
        $this.jinit_JObject_0()
        $this.initFields_CustomTextBoxIndexedAnimationFactory()
        $this.scaleProperties = [ScaleProperties]::new().jinit_ScaleProperties_0()
        $this.scaleProperties.scaleHeight = $fontSize
        $this.maxLength = $maxLength_l
        return $this
    }
    [object] getInstance_1($instanceId) {
        $abToGBUtil = [ABToGBUtil]::getInstance_0()
        $abCanvas = $abToGBUtil.abCanvas
        $font = [Font]::getFont_3([Font]::FACE_SYSTEM, [Font]::STYLE_PLAIN, $this.scaleProperties.scaleHeight)
        $customTextBox = [CustomTextBox2]::new().jinit_CustomTextBox2_8($abCanvas.getCustomCommandListener_0(), [StringUtil]::getInstance_0().EMPTY_STRING, [StringUtil]::getInstance_0().EMPTY_STRING, $this.maxLength, [TextField]::ANY, $font, $abCanvas.getLayerManager_0().getBackgroundBasicColor_0(), $abCanvas.getLayerManager_0().getForegroundBasicColor_0())
        return [CustomTextBoxIndexedAnimation]::new().jinit_CustomTextBoxIndexedAnimation_1($customTextBox)
        return $null
    }
    [void] setInitialScale_1($scaleProperties_l) {
        $fontSize = $this.scaleProperties.scaleHeight
        $this.scaleProperties = $scaleProperties_l
        if (($this.scaleProperties.scaleHeight -lt 6)) {
            $this.scaleProperties.scaleHeight = $fontSize
        }
    }
}


