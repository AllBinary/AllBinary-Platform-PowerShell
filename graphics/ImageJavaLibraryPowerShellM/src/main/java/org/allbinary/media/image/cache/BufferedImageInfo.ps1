# Generated Code Do Not Modify
# package org.allbinary.media.image.cache

class BufferedImageInfo : JObject {
    [object] $width = 0
    [object] $height = 0
    [object] $type = 0

    [void] initFields_BufferedImageInfo() {
    }
    [object] jinit_BufferedImageInfo_3($width_l, $height_l, $type_l) {
        $this.jinit_JObject_0()
        $this.initFields_BufferedImageInfo()
        $this.width = $width_l
        $this.height = $height_l
        $this.type = $type_l
        return $this
    }
    [object] getWidth_0() {
        return $this.width
        return $null
    }
    [void] setWidth_1($width_l) {
        $this.width = $width_l
    }
    [object] getHeight_0() {
        return $this.height
        return $null
    }
    [void] setHeight_1($height_l) {
        $this.height = $height_l
    }
    [object] getType_0() {
        return $this.type
        return $null
    }
    [void] setType_1($type_l) {
        $this.type = $type_l
    }
    [object] toString_0() {
        $commonLabels = [CommonLabels]::getInstance_0()
        $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
        $stringBuffer.append_1('BufferedImageInfo -')
        $stringBuffer.append_1($commonLabels.WIDTH_LABEL)
        $stringBuffer.appendint_1($this.getWidth_0())
        $stringBuffer.append_1($commonLabels.HEIGHT_LABEL)
        $stringBuffer.appendint_1($this.getHeight_0())
        $stringBuffer.append_1(' Type: ')
        $stringBuffer.appendint_1($this.getType_0())
        return $stringBuffer.toString_0()
        return $null
    }
}


