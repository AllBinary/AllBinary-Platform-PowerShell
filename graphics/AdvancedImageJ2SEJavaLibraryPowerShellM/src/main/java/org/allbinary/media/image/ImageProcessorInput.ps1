# Generated Code Do Not Modify
# package org.allbinary.media.image

class ImageProcessorInput : JObject {
    [object] $bufferedImageArray = $null
    [object] $files = $null

    [void] initFields_ImageProcessorInput() {
    }
    [object] jinit_ImageProcessorInput_2($files_l, $bufferedImageArray_l) {
        $this.jinit_JObject_0()
        $this.initFields_ImageProcessorInput()
        $this.bufferedImageArray = $bufferedImageArray_l
        $this.files = $files_l
        return $this
    }
    [object] getBufferedImageArray_0() {
        return $this.bufferedImageArray
        return $null
    }
    [object] getFiles_0() {
        return $this.files
        return $null
    }
}


