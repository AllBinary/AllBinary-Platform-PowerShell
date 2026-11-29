# Generated Code Do Not Modify
# package org.allbinary.input.media.image

class InputImageIOInterfaceFactory : JObject {

    [void] initFields_InputImageIOInterfaceFactory() {
    }
    [object] jinit_InputImageIOInterfaceFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_InputImageIOInterfaceFactory()
        return $this
    }
    static [object] getInstance_1($imageType) {
        if (([JR]::eq($imageType, [InputImageType]::CAPTURE))) {
            return [CapturedImageInputOutput]::new().jinit_CapturedImageInputOutput_0()
        } elseif (([JR]::eq($imageType, [InputImageType]::COMPARISON))) {
            return [ComparisonImageInputOutput]::new().jinit_ComparisonImageInputOutput_0()
        } elseif (([JR]::eq($imageType, [InputImageType]::MOTION))) {
            return [MotionRectanglesImageInputOutput]::new().jinit_MotionRectanglesImageInputOutput_0()
        } else {
            throw [JR]::throwable([Exception]::new().jinit_Exception_1(('No ImageIOInterface for: ' + $imageType.toString_0())))
        }
        return $null
    }
}


