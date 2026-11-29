# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL10Image : OpenGLESImage {
    [object] $textureVertexFloatBuffer = $null
    [object] $realOpenGLESImageDraw = $null
    [object] $openGLESImageDraw = $null

    [void] initFields_OpenGLESGL10Image() {
        $this.textureVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 2)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
        $this.realOpenGLESImageDraw = [OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1]::new().jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1($this)
        $this.openGLESImageDraw = [OpenGLESImageDraw]::getInstance_0()
    }
    [object] jinit_OpenGLESGL10Image_3($image, $bitmapFactory, $textureFactory_l) {
        $this.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory_l)
        $this.initFields_OpenGLESGL10Image()
        $this.initVertices_0()
        return $this
    }
    [void] initVertices_0() {
        $this.textureVertexFloatBuffer.put_1([JR]::f32(0.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(1.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(1.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(1.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(0.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(0.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(1.0))
        $this.textureVertexFloatBuffer.put_1([JR]::f32(0.0))
        $this.textureVertexFloatBuffer.rewind_0()
    }
    [void] set_1($gl) {
        $gl10 = $gl
        if (([OpenGLESImage]$this).initTexture_1($gl10)) {
            $this.textureFactory.load_6($gl10, [GL10]::GL_TEXTURE_2D, 0, $this, 0, $true)
            $gl10.glDisable_1([GL10]::GL_TEXTURE_2D)
            $this.openGLESImageDraw = $this.realOpenGLESImageDraw
            [OpenGLLogUtil]::getInstance_0().logError_2($gl10, $this)
        }
    }
    [void] drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width_l, $height_l, $x, $y, $z) {
        $this.openGLESImageDraw.drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width_l, $height_l, $x, $y, $z)
    }
    [void] draw_4($gl, $x, $y, $z) {
        $this.openGLESImageDraw.draw_4($gl, $x, $y, $z)
    }
}

class OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1 : OpenGLESImageDraw {
    [object] $jouter = $null
    [object] $glUtil = $null
    [object] $displayInfoSingleton = $null
    [object] $textureVertexFloatBuffer = $null
    [object] $regionTextureRectangleFloatArray = $null
    [object] $regionTextureVertexFloatBuffer = $null
    [object] $regionRectangleFloatArray = $null
    [object] $regionRectangleVertexFloatBuffer = $null
    [object] $openGLESImageProperties = $null

    [void] initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1() {
    }
        [object] jinit_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1_1($jouter_l) {
            $this.jinit_OpenGLESImageDraw_0()
            $this.initFields_OpenGLESGL10Image_OpenGLESGL10Image_Anon_realOpenGLESImageDraw_1()
            $this.jouter = $jouter_l
            $this.glUtil = [GLUtil]::getInstance_0()
            $this.displayInfoSingleton = [DisplayInfoSingleton]::getInstance_0()
            $this.textureVertexFloatBuffer = $jouter_l.textureVertexFloatBuffer
            $this.regionTextureRectangleFloatArray = [double[]]::new(8)
            $this.regionTextureVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 2)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
            $this.regionRectangleFloatArray = [object[]]@([JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0))
            $this.regionRectangleVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 3)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
            $this.openGLESImageProperties = $jouter_l.openGLESImageProperties
            return $this
        }
        [void] drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width, $height, $x, $y, $z) {
            $imageWidth = $this.jouter.getWidth_0()
            $imageHeight = $this.jouter.getHeight_0()
            $this.regionRectangleFloatArray[7] = [JR]::f32($viewHeight)
            $this.regionRectangleFloatArray[1] = [JR]::f32($this.regionRectangleFloatArray[7] - $height)
            $this.regionRectangleFloatArray[3] = $width
            $this.regionRectangleFloatArray[4] = $this.regionRectangleFloatArray[1]
            $this.regionRectangleFloatArray[9] = $this.regionRectangleFloatArray[3]
            $this.regionRectangleFloatArray[10] = $this.regionRectangleFloatArray[7]
            $this.regionTextureRectangleFloatArray[0] = [JR]::f32($x_src / [JR]::f32($imageWidth))
            $this.regionTextureRectangleFloatArray[1] = [JR]::f32(([JR]::f32($y_src + $height)) / [JR]::f32($imageHeight))
            $this.regionTextureRectangleFloatArray[2] = [JR]::f32(([JR]::f32($x_src + $width)) / [JR]::f32($imageWidth))
            $this.regionTextureRectangleFloatArray[3] = $this.regionTextureRectangleFloatArray[1]
            $this.regionTextureRectangleFloatArray[4] = $this.regionTextureRectangleFloatArray[0]
            $this.regionTextureRectangleFloatArray[5] = [JR]::f32($y_src / [JR]::f32($imageHeight))
            $this.regionTextureRectangleFloatArray[6] = $this.regionTextureRectangleFloatArray[2]
            $this.regionTextureRectangleFloatArray[7] = $this.regionTextureRectangleFloatArray[5]
            $u_center = [JR]::f32(([JR]::f32($this.regionTextureRectangleFloatArray[0] + $this.regionTextureRectangleFloatArray[2])) / [JR]::f32(2.0))
            $v_center = [JR]::f32(([JR]::f32($this.regionTextureRectangleFloatArray[5] + $this.regionTextureRectangleFloatArray[1])) / [JR]::f32(2.0))
            $this.glUtil.rotateUVs_4($this.regionTextureRectangleFloatArray, [JR]::f32([JR]::i32(-$this.openGLESImageProperties.angle)), $u_center, $v_center)
            $gl.glPushMatrix_0()
            $imageProcessor = $this.jouter.imageProcessor
            $this.jouter.openGLESImageTranslate.translate_4($gl, $this.jouter, [JR]::f32($x), [JR]::f32([JR]::i32(-$y)))
            $imageProcessor.scale_3($gl, $this.openGLESImageProperties.scaleX, $this.openGLESImageProperties.scaleY)
            $imageProcessor.colorMask_5($gl, $this.openGLESImageProperties.redf, $this.openGLESImageProperties.greenf, $this.openGLESImageProperties.bluef, $this.openGLESImageProperties.alphaf)
            $this.jouter.openGLESImageTranslate.translate2_2($gl, $this.jouter)
            $this.regionRectangleVertexFloatBuffer.put_1($this.regionRectangleFloatArray)
            $this.glUtil.position_2($this.regionRectangleVertexFloatBuffer, 0)
            $gl.glVertexPointer_4(3, [GL10]::GL_FLOAT, 0, $this.regionRectangleVertexFloatBuffer)
            $gl.glEnableClientState_1([GL10]::GL_VERTEX_ARRAY)
            $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
            $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
            $gl.glEnableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
            $this.regionTextureVertexFloatBuffer.put_1($this.regionTextureRectangleFloatArray)
            $this.glUtil.position_2($this.regionTextureVertexFloatBuffer, 0)
            $gl.glTexCoordPointer_4(2, [GL10]::GL_FLOAT, 0, $this.regionTextureVertexFloatBuffer)
            $gl.glDrawArrays_3([GL10]::GL_TRIANGLE_STRIP, 0, 4)
            $gl.glDisableClientState_1([GL10]::GL_VERTEX_ARRAY)
            $gl.glDisableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
            $gl.glDisable_1([GL10]::GL_TEXTURE_2D)
            $gl.glPopMatrix_0()
        }
        [void] draw_4($gl, $x, $y, $z) {
            $width = $this.jouter.getWidth_0()
            $height = $this.jouter.getHeight_0()
            $this.regionRectangleFloatArray[7] = [JR]::f32($this.displayInfoSingleton.getLastHeight_0())
            $this.regionRectangleFloatArray[1] = [JR]::f32($this.regionRectangleFloatArray[7] - [JR]::f32($height))
            $this.regionRectangleFloatArray[3] = [JR]::f32($width)
            $this.regionRectangleFloatArray[4] = $this.regionRectangleFloatArray[1]
            $this.regionRectangleFloatArray[9] = $this.regionRectangleFloatArray[3]
            $this.regionRectangleFloatArray[10] = $this.regionRectangleFloatArray[7]
            $this.regionTextureRectangleFloatArray[0] = [JR]::f32(0.0)
            $this.regionTextureRectangleFloatArray[1] = [JR]::f32(1.0)
            $this.regionTextureRectangleFloatArray[2] = [JR]::f32(1.0)
            $this.regionTextureRectangleFloatArray[3] = [JR]::f32(1.0)
            $this.regionTextureRectangleFloatArray[4] = [JR]::f32(0.0)
            $this.regionTextureRectangleFloatArray[5] = [JR]::f32(0.0)
            $this.regionTextureRectangleFloatArray[6] = [JR]::f32(1.0)
            $this.regionTextureRectangleFloatArray[7] = [JR]::f32(0.0)
            $gl.glPushMatrix_0()
            $this.jouter.openGLESImageTranslate.translate_4($gl, $this.jouter, [JR]::f32($x), [JR]::f32([JR]::i32(-$y)))
            $imageProcessor = $this.jouter.imageProcessor
            $imageProcessor.scale_3($gl, $this.openGLESImageProperties.scaleX, $this.openGLESImageProperties.scaleY)
            $imageProcessor.colorMask_5($gl, $this.openGLESImageProperties.redf, $this.openGLESImageProperties.greenf, $this.openGLESImageProperties.bluef, $this.openGLESImageProperties.alphaf)
            $this.jouter.openGLESImageTranslate.translate2_2($gl, $this.jouter)
            $this.regionRectangleVertexFloatBuffer.put_1($this.regionRectangleFloatArray)
            $this.glUtil.position_2($this.regionRectangleVertexFloatBuffer, 0)
            $gl.glVertexPointer_4(3, [GL10]::GL_FLOAT, 0, $this.regionRectangleVertexFloatBuffer)
            $gl.glEnableClientState_1([GL10]::GL_VERTEX_ARRAY)
            $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
            $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
            $gl.glEnableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
            $this.glUtil.rotateUVs_4($this.regionTextureRectangleFloatArray, [JR]::f32([JR]::i32(-$this.openGLESImageProperties.angle)), [JR]::f32(0.5), [JR]::f32(0.5))
            $this.glUtil.position_2($this.textureVertexFloatBuffer, 0)
            $this.textureVertexFloatBuffer.put_1($this.regionTextureRectangleFloatArray)
            $this.glUtil.position_2($this.textureVertexFloatBuffer, 0)
            $gl.glTexCoordPointer_4(2, [GL10]::GL_FLOAT, 0, $this.textureVertexFloatBuffer)
            $gl.glDrawArrays_3([GL10]::GL_TRIANGLE_STRIP, 0, 4)
            $gl.glDisableClientState_1([GL10]::GL_VERTEX_ARRAY)
            $gl.glDisableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
            $gl.glDisable_1([GL10]::GL_TEXTURE_2D)
            $gl.glPopMatrix_0()
        }
}


