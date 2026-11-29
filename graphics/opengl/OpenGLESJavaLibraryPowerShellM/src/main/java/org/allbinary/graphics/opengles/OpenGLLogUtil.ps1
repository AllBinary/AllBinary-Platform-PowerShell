# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

class OpenGLLogUtil : JObject {
    [object] $MAX_TEXTURE = $null
    [object] $LOG_ERROR = $null
    [object] $IMAGE = $null
    static [object] $instance = $null

    static OpenGLLogUtil() {
        [OpenGLLogUtil]::instance = [OpenGLLogUtil]::new().jinit_OpenGLLogUtil_0()
    }

    [void] initFields_OpenGLLogUtil() {
        $this.MAX_TEXTURE = ' Max Texture Size: '
        $this.LOG_ERROR = 'logError'
        $this.IMAGE = ' Image: '
    }

    [object] jinit_OpenGLLogUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_OpenGLLogUtil()
        return $this
    }
    static [object] getInstance_0() {
        return [OpenGLLogUtil]::instance
        return $null
    }
    [void] logError_1($gl) {
        $error_ = $gl.glGetError_0()
        if (($error_ -ne [GL10]::GL_NO_ERROR)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([OpenGLStrings]::getInstance_0().GL_ERROR_LABEL)
            $stringBuffer.appendint_1($error_)
            if (($error_ -eq 1281)) {
                $stringBuffer.append_1($this.MAX_TEXTURE)
                $maxTextureSize = [int[]]::new(1)
                $gl.glGetIntegerv_3([GL10]::GL_MAX_TEXTURE_SIZE, $maxTextureSize, 0)
                $stringBuffer.appendint_1($maxTextureSize[0])
            }
            if (($error_ -eq 1280)) {
                [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, [OpenGLStrings]::getInstance_0().SET)
            } else {
                [ForcedLogUtil]::log_2($stringBuffer.toString_0(), $this)
            }
        }
    }
    [void] logError_2($gl, $image_l) {
        $error_ = $gl.glGetError_0()
        if (($error_ -ne [GL10]::GL_NO_ERROR)) {
            $stringBuffer = [StringMaker]::new().jinit_StringMaker_0()
            $stringBuffer.append_1([OpenGLStrings]::getInstance_0().GL_ERROR_LABEL)
            $stringBuffer.appendint_1($error_)
            if (($error_ -eq 1281)) {
                $stringBuffer.append_1($this.MAX_TEXTURE)
                $maxTextureSize = [int[]]::new(1)
                $gl.glGetIntegerv_3([GL10]::GL_MAX_TEXTURE_SIZE, $maxTextureSize, 0)
                $stringBuffer.appendint_1($maxTextureSize[0])
            }
            $stringBuffer.append_1($this.IMAGE)
            $stringBuffer.append_1($image_l.toString_0())
            [PreLogUtil]::put_3($stringBuffer.toString_0(), $this, $this.LOG_ERROR)
        }
    }
}


