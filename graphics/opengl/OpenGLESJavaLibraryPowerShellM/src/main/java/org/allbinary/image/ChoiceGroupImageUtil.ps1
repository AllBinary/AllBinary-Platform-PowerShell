# Generated Code Do Not Modify
# package org.allbinary.image

class ChoiceGroupImageUtil : JObject {
    static [object] $instance = $null

    static ChoiceGroupImageUtil() {
        [ChoiceGroupImageUtil]::instance = [ChoiceGroupImageUtil]::new().jinit_ChoiceGroupImageUtil_0()
    }

    [void] initFields_ChoiceGroupImageUtil() {
    }

    [object] jinit_ChoiceGroupImageUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ChoiceGroupImageUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ChoiceGroupImageUtil]::instance
        return $null
    }
    [void] init_0() {
        $features = [Features]::getInstance_0()
        $choiceGroupFactory = [ChoiceGroupImageFactory]::getInstance_0()
        $imageArray = $choiceGroupFactory.getImageArray_0()
        if ($features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            $preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
            $size = $imageArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $imageArray[$index] = $preResourceImageUtil.encapsulate_1($imageArray[$index])
            }
            $choiceGroupFactory.init_1($imageArray)
        }
    }
    [void] update_1([object]$gl) {
        $features = [Features]::getInstance_0()
        $choiceGroupFactory = [ChoiceGroupImageFactory]::getInstance_0()
        $imageArray = $choiceGroupFactory.getImageArray_0()
        if ($features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            $preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
            $size = $imageArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $preResourceImageUtil.updateGL_2($gl, $imageArray[$index])
            }
        }
        $choiceGroupFactory.init_1($imageArray)
    }
    [void] update_1([object]$graphics) {
        $features = [Features]::getInstance_0()
        $choiceGroupFactory = [ChoiceGroupImageFactory]::getInstance_0()
        $imageArray = $choiceGroupFactory.getImageArray_0()
        if ($features.isDefault_1([OpenGLFeatureFactory]::getInstance_0().OPENGL)) {
            $preResourceImageUtil = [PreResourceImageUtil]::getInstance_0()
            $size = $imageArray.Length
            $index = 0
            for (; ($index -lt $size); $index++) {
                $preResourceImageUtil.update_2($graphics, $imageArray[$index])
            }
        }
        $choiceGroupFactory.init_1($imageArray)
    }
}


