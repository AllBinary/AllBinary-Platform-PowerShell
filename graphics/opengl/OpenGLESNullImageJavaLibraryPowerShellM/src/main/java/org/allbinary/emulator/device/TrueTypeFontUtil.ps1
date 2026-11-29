# Generated Code Do Not Modify
# package org.allbinary.emulator.device

class TrueTypeFontUtil : TrueTypeFontUtilBase {
    [object] $fontImage = $null
    static [object] $instance = $null

    static TrueTypeFontUtil() {
        [TrueTypeFontUtil]::instance = [TrueTypeFontUtil]::new().jinit_TrueTypeFontUtil_0()
    }

    [void] initFields_TrueTypeFontUtil() {
        $this.fontImage = [OpenGLESImage]::NULL_OPENGL_IMAGE
    }
    static [object] getInstance_0() {
        return [TrueTypeFontUtil]::instance
        return $null
    }
    [object] jinit_TrueTypeFontUtil_0() {
        $this.jinit_TrueTypeFontUtilBase_1(1)
        $this.initFields_TrueTypeFontUtil()
        return $this
    }
    [object] getAsTextureSize_1($textureSize_l) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getCellSize_1($cellSize_l) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getFontBitmap_4($filename, $fontSize_l, $cellSize_l, $basicColor) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [void] saveFontAtlasAsFile_0() {
    }
    [object] getFontBitmapGL_4($gl, $filename, $cellSize_l, $basicColor) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
    [object] getFontWidths_2($filename, $fontSize_l) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
        return $null
    }
}


