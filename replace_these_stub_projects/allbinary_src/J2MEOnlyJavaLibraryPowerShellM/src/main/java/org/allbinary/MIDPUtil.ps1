# Generated Code Do Not Modify
# package org.allbinary

class MIDPUtil : JObject {
    static [object] $instance = $null

    static MIDPUtil() {
        [MIDPUtil]::instance = [MIDPUtil]::new().jinit_MIDPUtil_0()
    }

    [void] initFields_MIDPUtil() {
    }

    [object] jinit_MIDPUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_MIDPUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [MIDPUtil]::instance
        return $null
    }
    [object] createImageWH_2($width, $height) {
        return [Image]::createImage_2($width, $height)
        return $null
    }
    [object] createImageFromByteArray_3($imageData, $imageOffset, $imageLength) {
        return [Image]::createImage_3($imageData, $imageOffset, $imageLength)
        return $null
    }
    [object] createImageFromInputStream_1($inputStream) {
        return [Image]::createImage_1($inputStream)
        return $null
    }
    [object] createPlayerFromInputStream_2($inputStream, $type) {
        return [Manager]::createPlayer_2($inputStream, $type)
        return $null
    }
    [object] appendItem_2($form, $item) {
        return $form.append_1($item)
        return $null
    }
}


