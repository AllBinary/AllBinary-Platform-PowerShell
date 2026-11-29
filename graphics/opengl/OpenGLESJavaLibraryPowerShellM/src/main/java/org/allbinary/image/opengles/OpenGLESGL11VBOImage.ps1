# Generated Code Do Not Modify
# package org.allbinary.image.opengles

class OpenGLESGL11VBOImage : OpenGLESImage {
    [object] $glUtil = $null
    [object] $textureVertexFloatBuffer = $null
    [object] $regionRectangleFloatArray = $null
    [object] $regionRectangleVertexFloatBuffer = $null
    [object] $regionTextureRectangleFloatArray = $null
    [object] $regionTextureVertexFloatBuffer = $null

    [void] initFields_OpenGLESGL11VBOImage() {
        $this.glUtil = [GLUtil]::getInstance_0()
        $this.textureVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 2)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
        $this.regionRectangleFloatArray = [double[]]@([JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0), [JR]::f32(0.0))
        $this.regionRectangleVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 3)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
        $this.regionTextureRectangleFloatArray = [double[]]::new(8)
        $this.regionTextureVertexFloatBuffer = [ByteBuffer]::allocateDirect_1([JR]::imul([JR]::imul(4, 4), 2)).order_1([ByteOrder]::nativeOrder_0()).asFloatBuffer_0()
    }
    [object] jinit_OpenGLESGL11VBOImage_3($image, $bitmapFactory, $textureFactory_l) {
        $this.jinit_OpenGLESImage_3($image, $bitmapFactory, $textureFactory_l)
        $this.initFields_OpenGLESGL11VBOImage()
        $this.initVertices_0()
        $this.regionRectangleVertexFloatBuffer.put_1([FloatBuffer]::wrap_1($this.regionRectangleFloatArray))
        $this.regionTextureVertexFloatBuffer.put_1([FloatBuffer]::wrap_1($this.regionTextureRectangleFloatArray))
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
            [OpenGLLogUtil]::getInstance_0().logError_2($gl10, $this)
        }
    }
    [void] drawRegion_9($gl, $viewHeight, $x_src, $y_src, $width_l, $height_l, $x, $y, $z) {
        $this.regionRectangleFloatArray[0] = [JR]::f32($x)
        $this.regionRectangleFloatArray[7] = [JR]::f32([JR]::i32($viewHeight - $y))
        $this.regionRectangleFloatArray[1] = [JR]::f32($this.regionRectangleFloatArray[7] - $height_l)
        $this.regionRectangleFloatArray[3] = [JR]::f32([JR]::f32($x) + $width_l)
        $this.regionRectangleFloatArray[4] = $this.regionRectangleFloatArray[1]
        $this.regionRectangleFloatArray[6] = [JR]::f32($x)
        $this.regionRectangleFloatArray[9] = $this.regionRectangleFloatArray[3]
        $this.regionRectangleFloatArray[10] = $this.regionRectangleFloatArray[7]
        $this.regionTextureRectangleFloatArray[0] = [JR]::f32($x_src / [JR]::f32($this.getWidth_0()))
        $this.regionTextureRectangleFloatArray[1] = [JR]::f32(([JR]::f32($y_src + $height_l)) / [JR]::f32($this.getHeight_0()))
        $this.regionTextureRectangleFloatArray[2] = [JR]::f32(([JR]::f32($x_src + $width_l)) / [JR]::f32($this.getWidth_0()))
        $this.regionTextureRectangleFloatArray[3] = $this.regionTextureRectangleFloatArray[1]
        $this.regionTextureRectangleFloatArray[4] = $this.regionTextureRectangleFloatArray[0]
        $this.regionTextureRectangleFloatArray[5] = [JR]::f32($y_src / [JR]::f32($this.getHeight_0()))
        $this.regionTextureRectangleFloatArray[6] = $this.regionTextureRectangleFloatArray[2]
        $this.regionTextureRectangleFloatArray[7] = $this.regionTextureRectangleFloatArray[5]
        $this.glUtil.position_2($this.regionRectangleVertexFloatBuffer, 0)
        $gl.glVertexPointer_4(3, [GL10]::GL_FLOAT, 0, $this.regionRectangleVertexFloatBuffer)
        $gl.glEnableClientState_1([GL10]::GL_VERTEX_ARRAY)
        $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
        $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
        $gl.glEnableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
        $this.glUtil.position_2($this.regionTextureVertexFloatBuffer, 0)
        $gl.glTexCoordPointer_4(2, [GL10]::GL_FLOAT, 0, $this.regionTextureVertexFloatBuffer)
        $gl.glDrawArrays_3([GL10]::GL_TRIANGLE_STRIP, 0, 4)
        $gl.glDisableClientState_1([GL10]::GL_VERTEX_ARRAY)
        $gl.glDisableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
        $gl.glDisable_1([GL10]::GL_TEXTURE_2D)
    }
    [void] draw_4($gl, $x, $y, $z) {
        $this.regionRectangleFloatArray[0] = [JR]::f32($x)
        $this.regionRectangleFloatArray[7] = [JR]::f32(([JR]::i32([DisplayInfoSingleton]::getInstance_0().getLastHeight_0() - $y)))
        $this.regionRectangleFloatArray[1] = [JR]::f32($this.regionRectangleFloatArray[7] - [JR]::f32($this.getHeight_0()))
        $this.regionRectangleFloatArray[3] = [JR]::f32(([JR]::i32($x + $this.getWidth_0())))
        $this.regionRectangleFloatArray[4] = $this.regionRectangleFloatArray[1]
        $this.regionRectangleFloatArray[6] = [JR]::f32($x)
        $this.regionRectangleFloatArray[9] = $this.regionRectangleFloatArray[3]
        $this.regionRectangleFloatArray[10] = $this.regionRectangleFloatArray[7]
        $this.glUtil.position_2($this.regionRectangleVertexFloatBuffer, 0)
        $gl.glVertexPointer_4(3, [GL10]::GL_FLOAT, 0, $this.regionRectangleVertexFloatBuffer)
        $gl.glEnableClientState_1([GL10]::GL_VERTEX_ARRAY)
        $gl.glEnable_1([GL10]::GL_TEXTURE_2D)
        $gl.glBindTexture_2([GL10]::GL_TEXTURE_2D, $this.openGLESImageProperties.textureID)
        $gl.glEnableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
        $this.glUtil.position_2($this.textureVertexFloatBuffer, 0)
        $gl.glTexCoordPointer_4(2, [GL10]::GL_FLOAT, 0, $this.textureVertexFloatBuffer)
        $gl.glDrawArrays_3([GL10]::GL_TRIANGLE_STRIP, 0, 4)
        $gl.glDisableClientState_1([GL10]::GL_VERTEX_ARRAY)
        $gl.glDisableClientState_1([GL10]::GL_TEXTURE_COORD_ARRAY)
        $gl.glDisable_1([GL10]::GL_TEXTURE_2D)
    }
}


