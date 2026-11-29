# Generated Code Do Not Modify
# package org.allbinary.image

class IndexedAnimationToImageArrayUtil : JObject {

    [void] initFields_IndexedAnimationToImageArrayUtil() {
    }

    [object] jinit_IndexedAnimationToImageArrayUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_IndexedAnimationToImageArrayUtil()
        return $this
    }
    static [object] getInstance_3($width, $height, $sequentialAnimationInterface) {
        $size = $sequentialAnimationInterface.getAnimationSize_0()
        $imageArray = [object[]]::new($size)
        $index = 0
        for (; ($index -lt $size); $index++) {
            $sequentialAnimationInterface.setFrame_1($index)
            $imageArray[$index] = [AnimationFrameToImageUtil]::getInstance_0().getInstanceWH_3($width, $height, $sequentialAnimationInterface)
        }
        return $imageArray
        return $null
    }
}


