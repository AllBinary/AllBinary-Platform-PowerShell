# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageArrayRotationUtil : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $TOTAL_ANGLE = $null
    static [object] $instance = $null

    static ImageArrayRotationUtil() {
        [ImageArrayRotationUtil]::instance = [ImageArrayRotationUtil]::new().jinit_ImageArrayRotationUtil_0()
    }

    [void] initFields_ImageArrayRotationUtil() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.TOTAL_ANGLE = 'totalAngle: '
    }

    [object] jinit_ImageArrayRotationUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageArrayRotationUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageArrayRotationUtil]::instance
        return $null
    }
    [void] process_3($imageProcessorInput, $input_, $visitor) {
        $totalAngle = $null
        if (([JR]::eq($input_, $this.commonStrings.UP))) {
            $totalAngle = [JInteger]::valueOf_1([JR]::i32(-90))
        } elseif (([JR]::eq($input_, $this.commonStrings.DOWN))) {
            $totalAngle = [JInteger]::valueOf_1(90)
        } else {
            $totalAngle = [JInteger]::valueOf_1($input_)
        }
        $generatedBufferedImage = $null
        $bufferedImageArray = $imageProcessorInput.getBufferedImageArray_0()
        $index = 0
        for (; ($index -lt $bufferedImageArray.Length); $index++) {
            $this.logUtil.putF_3(($this.TOTAL_ANGLE + [JR]::str($totalAngle)), $this, $this.commonStrings.RUN)
            $generatedBufferedImage = [ImageJ2SERotationUtil]::getInstance_0().getRotatedImage_2($bufferedImageArray[$index], $totalAngle.intValue_0())
            $visitor.visit_3($generatedBufferedImage, $input_, $index)
        }
    }
}


