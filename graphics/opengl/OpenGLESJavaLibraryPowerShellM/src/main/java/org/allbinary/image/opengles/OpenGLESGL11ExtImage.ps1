# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL11ExtImage : OpenGLESImage {
    [object] $logUtil = $null
    [object] $a = 0
    [object] $rectangle = $null

    [void] initFields_OpenGLESGL11ExtImage() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_OpenGLESGL11ExtImage_3($image, $bitmapFactory, $textureFactory_l) {
        $this.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory_l)
        $this.initFields_OpenGLESGL11ExtImage()
        $this.onDisplayChangeEvent_1([DisplayInfoSingleton]::getInstance_0().displayChangeEvent)
        $this.rectangle = [int[]]@(0, $this.getHeight_0(), $this.getWidth_0(), [JR]::i32(-$this.getHeight_0()))
        return $this
    }
    [void] onDisplayChangeEvent_1($displayChangeEvent) {
        try {
            $this.logUtil.putF_3($this.commonStrings.START, $this, 'onResize')
            $this.a = [JR]::i32([DisplayInfoSingleton]::getInstance_0().getLastHeight_0() - $this.getHeight_0())
        } catch {
            $jcaughtN76028 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN76028, [Exception])) {
                $e = $jcaughtN76028
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'onResize', $e)
            } else {
                throw $jcaughtN76028
            }
        }
    }
    [void] set_1($gl) {
        $this.onDisplayChangeEvent_1([DisplayInfoSingleton]::getInstance_0().displayChangeEvent)
        $gl11 = $gl
        if (([OpenGLESImage]$this).initTexture_1($gl11)) {
            $this.textureFactory.load_6($gl11, [GL10]::GL_TEXTURE_2D, 0, $this, 0, $true)
            $gl11.glTexParameteriv_4([GL10]::GL_TEXTURE_2D, [GL11Ext]::GL_TEXTURE_CROP_RECT_OES, $this.rectangle, 0)
            $gl11.glDisable_1([GL10]::GL_TEXTURE_2D)
            [OpenGLLogUtil]::getInstance_0().logError_2($gl11, $this)
        }
    }
    [void] draw_4($gl, $x, $y, $z) {
        $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
        $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
        $gl11Ext = $gl
        $gl11Ext.glDrawTexfOES_5([JR]::f32($x), [JR]::f32(([JR]::i32($this.a - $y))), [JR]::f32($z), [JR]::f32($this.getWidth_0()), [JR]::f32($this.getHeight_0()))
        $gl.glDisable_1([GL10]::GL_TEXTURE_2D)
    }
}


