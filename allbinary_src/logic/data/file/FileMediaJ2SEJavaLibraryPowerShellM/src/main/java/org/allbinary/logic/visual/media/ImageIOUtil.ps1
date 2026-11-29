# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media

class ImageIOUtil : JObject {

    [void] initFields_ImageIOUtil() {
    }

    [object] jinit_ImageIOUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_ImageIOUtil()
        return $this
    }
    static [object] read_1($file) {
        return [ImageIO]::read_1([AbFileNativeUtil]::get_1($file))
        return $null
    }
    static [object] write_3($renderedImage, $name, $file) {
        return [ImageIO]::write_3($renderedImage, $name, [AbFileNativeUtil]::get_1($file))
        return $null
    }
}


