# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture

class CapturedImageWorkerResultsEvent : AllBinaryEventObject {
    [object] $frame = $null
    [object] $bufferedImage = $null

    [void] initFields_CapturedImageWorkerResultsEvent() {
    }
    [object] jinit_CapturedImageWorkerResultsEvent_3($anyType, $frame_l, $bufferedImage_l) {
        $this.jinit_AllBinaryEventObject_1($anyType)
        $this.initFields_CapturedImageWorkerResultsEvent()
        $this.frame = $frame_l
        $this.setBufferedImage_1($bufferedImage_l)
        return $this
    }
    [object] getBufferedImage_0() {
        return $this.bufferedImage
        return $null
    }
    [void] setBufferedImage_1($bufferedImage_l) {
        $this.bufferedImage = $bufferedImage_l
    }
    [object] getFrame_0() {
        return $this.frame
        return $null
    }
}


