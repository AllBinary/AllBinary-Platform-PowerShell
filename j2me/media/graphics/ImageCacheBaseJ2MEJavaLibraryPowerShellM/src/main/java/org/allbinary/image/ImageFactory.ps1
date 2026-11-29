# Generated Code Do Not Modify
# package org.allbinary.image

class ImageFactory : JObject {
    static [object] $instance = $null

    static ImageFactory() {
        [ImageFactory]::instance = [ImageFactory]::new().jinit_ImageFactory_0()
    }

    [void] initFields_ImageFactory() {
    }

    [object] jinit_ImageFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [ImageFactory]::instance
        return $null
    }
    [object] createImageUrl_1($url) {
        return [Image]::createImage_1($url)
        return $null
    }
    [object] createImage_3($caller, $width, $height) {
        return [MIDPUtil]::getInstance_0().createImageWH_2($width, $height)
        return $null
    }
    [object] createImageFromInputStream_2($key, $inputStream) {
        $image = [MIDPUtil]::getInstance_0().createImageFromInputStream_1($inputStream)
        return $image
        return $null
    }
    [object] createImageFromInputStream_1($inputStream) {
        return [MIDPUtil]::getInstance_0().createImageFromInputStream_1($inputStream)
        return $null
    }
}


